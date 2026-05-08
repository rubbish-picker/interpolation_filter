`timescale 1ns/1ps

//==============================================================================
// Contest-board AD/DA top module
//
// Target board:
//   FPGA  : XC7A35T-2FGG484C
//   ADC   : AD9280  8-bit parallel, offset-binary output
//   DAC   : AD9708  8-bit parallel, offset-binary input
//
// Bring-up path:
//   AD9280 -> sign/width conversion -> selected FIR -> output FIFO -> AD9708
//
// 4x4 matrix key mode selection:
//   key 0: 44.1 kHz, 4x    key 1: 44.1 kHz, 8x    key 2: 44.1 kHz, 128x
//   key 3: 48.0 kHz, 4x    key 4: 48.0 kHz, 8x    key 5: 48.0 kHz, 128x
//
// The FIR core runs on the 50 MHz FPGA clock. This wrapper generates separate
// input/output sample ticks and buffers FIR burst output before feeding the DAC.
//==============================================================================

module interpolation_filter_top #(
    parameter integer CLK_HZ         = 50_000_000,
    parameter integer DATA_BITS      = 24,
    parameter integer NCO_BITS       = 32,
    parameter integer FIFO_ADDR_BITS = 8,
    parameter integer FIFO_PREFILL   = 16,
    parameter integer KEY_SCAN_DIV   = 12_500
) (
    input  wire                 clk,
    input  wire                 rst_n,

    input  wire [7:0]           ad_data,
    input  wire                 ad_otr,
    output reg                  ad_clk,

    output reg  [7:0]           da_data,
    output reg                  da_clk,

    input  wire [3:0]           key_row,
    output reg  [3:0]           key_col,

    output reg                  led
);

    localparam integer FIFO_DEPTH   = (1 << FIFO_ADDR_BITS);
    localparam [63:0] NCO_SCALE     = (64'd1 << NCO_BITS);
    localparam [NCO_BITS-1:0] NCO_IN_44K1 =
        ((44100 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;
    localparam [NCO_BITS-1:0] NCO_IN_48K =
        ((48000 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;
    localparam [NCO_BITS-1:0] NCO_OUT_44K1_4X =
        ((176400 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;
    localparam [NCO_BITS-1:0] NCO_OUT_44K1_8X =
        ((352800 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;
    localparam [NCO_BITS-1:0] NCO_OUT_44K1_128X =
        ((5644800 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;
    localparam [NCO_BITS-1:0] NCO_OUT_48K_4X =
        ((192000 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;
    localparam [NCO_BITS-1:0] NCO_OUT_48K_8X =
        ((384000 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;
    localparam [NCO_BITS-1:0] NCO_OUT_48K_128X =
        ((6144000 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;

    reg signed [DATA_BITS-1:0] fir_din;
    reg                       fir_din_valid;

    reg [2:0] mode_sel_active;
    reg       soft_rst;

    reg [2:0] key_mode;
    reg [15:0] key_scan_cnt;
    reg [1:0] key_col_idx;
    reg [3:0] key_candidate;
    reg [3:0] key_candidate_last;
    reg [2:0] key_stable_cnt;

    reg [NCO_BITS-1:0] input_phase;
    reg [NCO_BITS-1:0] output_phase;
    wire [NCO_BITS:0] input_phase_next;
    wire [NCO_BITS:0] output_phase_next;
    wire input_tick;
    wire output_tick;

    reg signed [DATA_BITS-1:0] input_pending_sample;
    reg                       input_pending;
    reg                       input_overrun;

    reg signed [DATA_BITS-1:0] out_fifo [0:FIFO_DEPTH-1];
    reg [FIFO_ADDR_BITS-1:0] fifo_wr_ptr;
    reg [FIFO_ADDR_BITS-1:0] fifo_rd_ptr;
    reg [FIFO_ADDR_BITS:0]   fifo_count;
    reg                      output_started;
    reg                      fifo_overflow;
    reg                      fifo_underflow;

    reg [23:0] led_cnt;
    integer i;

    localparam [FIFO_ADDR_BITS:0] FIFO_DEPTH_COUNT = FIFO_DEPTH;
    localparam [FIFO_ADDR_BITS:0] FIFO_PREFILL_COUNT = FIFO_PREFILL;

    wire active_mode_44k1_4x   = (mode_sel_active == 3'd0);
    wire active_mode_44k1_8x   = (mode_sel_active == 3'd1);
    wire active_mode_44k1_128x = (mode_sel_active == 3'd2);
    wire active_mode_48k_4x    = (mode_sel_active == 3'd3);
    wire active_mode_48k_8x    = (mode_sel_active == 3'd4);
    wire active_mode_48k_128x  = (mode_sel_active == 3'd5);

    wire ready_44k1_4x;
    wire ready_44k1_8x;
    wire ready_44k1_128x;
    wire ready_48k_4x;
    wire ready_48k_8x;
    wire ready_48k_128x;

    wire signed [DATA_BITS-1:0] dout_44k1_4x;
    wire signed [DATA_BITS-1:0] dout_44k1_8x;
    wire signed [DATA_BITS-1:0] dout_44k1_128x;
    wire signed [DATA_BITS-1:0] dout_48k_4x;
    wire signed [DATA_BITS-1:0] dout_48k_8x;
    wire signed [DATA_BITS-1:0] dout_48k_128x;

    wire valid_44k1_4x;
    wire valid_44k1_8x;
    wire valid_44k1_128x;
    wire valid_48k_4x;
    wire valid_48k_8x;
    wire valid_48k_128x;

    wire fir_din_ready =
        active_mode_44k1_4x   ? ready_44k1_4x :
        active_mode_44k1_8x   ? ready_44k1_8x :
        active_mode_44k1_128x ? ready_44k1_128x :
        active_mode_48k_4x    ? ready_48k_4x :
        active_mode_48k_8x    ? ready_48k_8x :
                                ready_48k_128x;

    wire signed [DATA_BITS-1:0] fir_dout =
        active_mode_44k1_4x   ? dout_44k1_4x :
        active_mode_44k1_8x   ? dout_44k1_8x :
        active_mode_44k1_128x ? dout_44k1_128x :
        active_mode_48k_4x    ? dout_48k_4x :
        active_mode_48k_8x    ? dout_48k_8x :
                                dout_48k_128x;

    wire fir_dout_valid =
        active_mode_44k1_4x   ? valid_44k1_4x :
        active_mode_44k1_8x   ? valid_44k1_8x :
        active_mode_44k1_128x ? valid_44k1_128x :
        active_mode_48k_4x    ? valid_48k_4x :
        active_mode_48k_8x    ? valid_48k_8x :
                                valid_48k_128x;

    wire fifo_empty = (fifo_count == 0);
    wire fifo_full = (fifo_count == FIFO_DEPTH_COUNT);
    wire fifo_read = output_tick && output_started && !fifo_empty;
    wire fifo_write = fir_dout_valid && (!fifo_full || fifo_read);

    wire fir_rst_n = rst_n && !soft_rst;
    wire valid_to_44k1_4x   = fir_din_valid && active_mode_44k1_4x;
    wire valid_to_44k1_8x   = fir_din_valid && active_mode_44k1_8x;
    wire valid_to_44k1_128x = fir_din_valid && active_mode_44k1_128x;
    wire valid_to_48k_4x    = fir_din_valid && active_mode_48k_4x;
    wire valid_to_48k_8x    = fir_din_valid && active_mode_48k_8x;
    wire valid_to_48k_128x  = fir_din_valid && active_mode_48k_128x;

    function automatic [2:0] sanitize_mode;
        input [2:0] raw_mode;
        begin
            sanitize_mode = (raw_mode <= 3'd5) ? raw_mode : 3'd5;
        end
    endfunction

    function automatic [NCO_BITS-1:0] input_nco_inc_for_mode;
        input [2:0] mode;
        begin
            input_nco_inc_for_mode = (mode <= 3'd2) ? NCO_IN_44K1 : NCO_IN_48K;
        end
    endfunction

    function automatic [NCO_BITS-1:0] output_nco_inc_for_mode;
        input [2:0] mode;
        begin
            case (mode)
                3'd0: output_nco_inc_for_mode = NCO_OUT_44K1_4X;
                3'd1: output_nco_inc_for_mode = NCO_OUT_44K1_8X;
                3'd2: output_nco_inc_for_mode = NCO_OUT_44K1_128X;
                3'd3: output_nco_inc_for_mode = NCO_OUT_48K_4X;
                3'd4: output_nco_inc_for_mode = NCO_OUT_48K_8X;
                default: output_nco_inc_for_mode = NCO_OUT_48K_128X;
            endcase
        end
    endfunction

    function automatic [3:0] key_from_scan;
        input [1:0] col;
        input [3:0] rows;
        begin
            if (!rows[0])
                key_from_scan = {col, 2'd0};
            else if (!rows[1])
                key_from_scan = {col, 2'd1};
            else if (!rows[2])
                key_from_scan = {col, 2'd2};
            else if (!rows[3])
                key_from_scan = {col, 2'd3};
            else
                key_from_scan = 4'hF;
        end
    endfunction

    assign input_phase_next = {1'b0, input_phase} + {1'b0, input_nco_inc_for_mode(mode_sel_active)};
    assign output_phase_next = {1'b0, output_phase} + {1'b0, output_nco_inc_for_mode(mode_sel_active)};
    assign input_tick = input_phase_next[NCO_BITS];
    assign output_tick = output_phase_next[NCO_BITS];

    // AD9280/AD9708 use offset-binary coding. Convert the 8-bit ADC value to a
    // signed 24-bit sample by removing midscale and left-aligning.
    function automatic signed [DATA_BITS-1:0] adc_to_signed24;
        input [7:0] adc;
        reg signed [8:0] centered;
        begin
            centered = $signed({1'b0, adc}) - 9'sd128;
            adc_to_signed24 = {{(DATA_BITS-8){centered[8]}}, centered[7:0], 16'd0};
        end
    endfunction

    function automatic [7:0] signed24_to_dac;
        input signed [DATA_BITS-1:0] sample;
        reg signed [8:0] clipped;
        begin
            clipped = sample[DATA_BITS-1:DATA_BITS-9];
            signed24_to_dac = clipped[7:0] + 8'd128;
        end
    endfunction

    interp_44k1_4x_fir #(
        .DATA_BITS(DATA_BITS),
        .COEFF_BITS(18)
    ) u_fir_44k1_4x (
        .clk(clk),
        .rst_n(fir_rst_n),
        .din(fir_din),
        .din_valid(valid_to_44k1_4x),
        .din_ready(ready_44k1_4x),
        .dout(dout_44k1_4x),
        .dout_valid(valid_44k1_4x)
    );

    interp_44k1_8x_fir #(
        .DATA_BITS(DATA_BITS),
        .COEFF_BITS(18)
    ) u_fir_44k1_8x (
        .clk(clk),
        .rst_n(fir_rst_n),
        .din(fir_din),
        .din_valid(valid_to_44k1_8x),
        .din_ready(ready_44k1_8x),
        .dout(dout_44k1_8x),
        .dout_valid(valid_44k1_8x)
    );

    interp_44k1_128x_fir #(
        .DATA_BITS(DATA_BITS),
        .COEFF_BITS(18)
    ) u_fir_44k1_128x (
        .clk(clk),
        .rst_n(fir_rst_n),
        .din(fir_din),
        .din_valid(valid_to_44k1_128x),
        .din_ready(ready_44k1_128x),
        .dout(dout_44k1_128x),
        .dout_valid(valid_44k1_128x)
    );

    interp_48k_4x_fir #(
        .DATA_BITS(DATA_BITS),
        .COEFF_BITS(18)
    ) u_fir_48k_4x (
        .clk(clk),
        .rst_n(fir_rst_n),
        .din(fir_din),
        .din_valid(valid_to_48k_4x),
        .din_ready(ready_48k_4x),
        .dout(dout_48k_4x),
        .dout_valid(valid_48k_4x)
    );

    interp_48k_8x_fir #(
        .DATA_BITS(DATA_BITS),
        .COEFF_BITS(18)
    ) u_fir_48k_8x (
        .clk(clk),
        .rst_n(fir_rst_n),
        .din(fir_din),
        .din_valid(valid_to_48k_8x),
        .din_ready(ready_48k_8x),
        .dout(dout_48k_8x),
        .dout_valid(valid_48k_8x)
    );

    interp_48k_128x_fir #(
        .DATA_BITS(DATA_BITS),
        .COEFF_BITS(18)
    ) u_fir_48k_128x (
        .clk(clk),
        .rst_n(fir_rst_n),
        .din(fir_din),
        .din_valid(valid_to_48k_128x),
        .din_ready(ready_48k_128x),
        .dout(dout_48k_128x),
        .dout_valid(valid_48k_128x)
    );

    always @(posedge clk) begin
        if (!rst_n) begin
            key_mode <= 3'd5;
            key_scan_cnt <= 16'd0;
            key_col_idx <= 2'd0;
            key_col <= 4'b1110;
            key_candidate <= 4'hF;
            key_candidate_last <= 4'hF;
            key_stable_cnt <= 3'd0;
        end else begin
            if (key_scan_cnt == KEY_SCAN_DIV-1) begin
                key_scan_cnt <= 16'd0;
                key_candidate <= key_from_scan(key_col_idx, key_row);

                if (key_from_scan(key_col_idx, key_row) == key_candidate_last) begin
                    if (key_stable_cnt != 3'd7)
                        key_stable_cnt <= key_stable_cnt + 3'd1;
                end else begin
                    key_candidate_last <= key_from_scan(key_col_idx, key_row);
                    key_stable_cnt <= 3'd0;
                end

                if ((key_stable_cnt >= 3'd3) && (key_candidate_last <= 4'd5))
                    key_mode <= key_candidate_last[2:0];

                key_col_idx <= key_col_idx + 2'd1;
                case (key_col_idx + 2'd1)
                    2'd0: key_col <= 4'b1110;
                    2'd1: key_col <= 4'b1101;
                    2'd2: key_col <= 4'b1011;
                    default: key_col <= 4'b0111;
                endcase
            end else begin
                key_scan_cnt <= key_scan_cnt + 16'd1;
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            mode_sel_active <= 3'd5;
            soft_rst <= 1'b1;
        end else if (key_mode != mode_sel_active) begin
            mode_sel_active <= key_mode;
            soft_rst <= 1'b1;
        end else begin
            soft_rst <= 1'b0;
        end
    end

    always @(posedge clk) begin
        if (!rst_n || soft_rst) begin
            input_phase <= {NCO_BITS{1'b0}};
            output_phase <= {NCO_BITS{1'b0}};
            ad_clk <= 1'b0;
            fir_din <= {DATA_BITS{1'b0}};
            fir_din_valid <= 1'b0;
            input_pending_sample <= {DATA_BITS{1'b0}};
            input_pending <= 1'b0;
            input_overrun <= 1'b0;
        end else begin
            input_phase <= input_phase_next[NCO_BITS-1:0];
            output_phase <= output_phase_next[NCO_BITS-1:0];
            fir_din_valid <= 1'b0;
            ad_clk <= input_tick;

            if (input_pending && fir_din_ready) begin
                fir_din <= input_pending_sample;
                fir_din_valid <= 1'b1;
                input_pending <= 1'b0;
            end

            if (input_tick && !ad_otr) begin
                if (!input_pending || fir_din_ready) begin
                    input_pending_sample <= adc_to_signed24(ad_data);
                    input_pending <= 1'b1;
                end else begin
                    input_overrun <= 1'b1;
                end
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n || soft_rst) begin
            da_data <= 8'd128;
            da_clk <= 1'b0;
            fifo_wr_ptr <= {FIFO_ADDR_BITS{1'b0}};
            fifo_rd_ptr <= {FIFO_ADDR_BITS{1'b0}};
            fifo_count <= {(FIFO_ADDR_BITS+1){1'b0}};
            output_started <= 1'b0;
            fifo_overflow <= 1'b0;
            fifo_underflow <= 1'b0;
            for (i = 0; i < FIFO_DEPTH; i = i + 1)
                out_fifo[i] <= {DATA_BITS{1'b0}};
        end else begin
            da_clk <= 1'b0;

            if (!output_started && (fifo_count >= FIFO_PREFILL_COUNT))
                output_started <= 1'b1;

            if (fifo_write) begin
                out_fifo[fifo_wr_ptr] <= fir_dout;
                fifo_wr_ptr <= fifo_wr_ptr + {{(FIFO_ADDR_BITS-1){1'b0}}, 1'b1};
            end
            if (fir_dout_valid && !fifo_write)
                fifo_overflow <= 1'b1;

            if (fifo_read) begin
                da_data <= signed24_to_dac(out_fifo[fifo_rd_ptr]);
                da_clk <= 1'b1;
                fifo_rd_ptr <= fifo_rd_ptr + {{(FIFO_ADDR_BITS-1){1'b0}}, 1'b1};
            end else if (output_tick && output_started) begin
                output_started <= 1'b0;
                fifo_underflow <= 1'b1;
            end

            case ({fifo_write, fifo_read})
                2'b10: fifo_count <= fifo_count + {{FIFO_ADDR_BITS{1'b0}}, 1'b1};
                2'b01: fifo_count <= fifo_count - {{FIFO_ADDR_BITS{1'b0}}, 1'b1};
                default: fifo_count <= fifo_count;
            endcase

            if (fifo_read && (fifo_count == {{FIFO_ADDR_BITS{1'b0}}, 1'b1}) && !fifo_write) begin
                output_started <= 1'b0;
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            led_cnt <= 24'd0;
            led <= 1'b0;
        end else begin
            led_cnt <= led_cnt + 24'd1;
            if (input_overrun || fifo_overflow || fifo_underflow)
                led <= 1'b1;
            else if (led_cnt == 24'd0)
                led <= ~led;
        end
    end

endmodule
