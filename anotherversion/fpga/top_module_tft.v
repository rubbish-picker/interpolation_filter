`timescale 1ns/1ps

//==============================================================================
// Board demo top without external AD/DA.
//
// Flow:
//   internal 1 kHz test source -> selected interpolation FIR -> waveform capture
//   -> 16-bit 8080-style TFT display.
//
// The TFT is used as a slow visualization surface.  It does not consume every
// interpolated sample directly; the capture logic compresses each input-sample
// interval into min/max display points for a 320-pixel-wide waveform.
//==============================================================================

module interpolation_filter_tft_top #(
    parameter integer CLK_HZ       = 50_000_000,
    parameter integer DATA_BITS    = 24,
    parameter integer NCO_BITS     = 32,
    parameter integer KEY_SCAN_DIV = 12_500
) (
    input  wire                 clk,
    input  wire                 rst_n,

    input  wire [3:0]           key_row,
    output reg  [3:0]           key_col,

    output wire [15:0]          tft_data,
    output wire                 tft_rd,
    output wire                 tft_wr,
    output wire                 tft_rs,
    output wire                 tft_cs,
    output wire                 tft_rst,

    output wire                 tft_ct_scl,
    inout  wire                 tft_ct_sda,
    input  wire                 tft_ct_int,
    output wire                 tft_ct_rst,

    output reg                  led
);

    localparam [63:0] NCO_SCALE = (64'd1 << NCO_BITS);
    localparam [NCO_BITS-1:0] NCO_IN_44K1 =
        ((44100 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;
    localparam [NCO_BITS-1:0] NCO_IN_48K =
        ((48000 * NCO_SCALE) + (CLK_HZ / 2)) / CLK_HZ;

    localparam [31:0] TONE_INC_44K1 = ((1000 * 64'd4294967296) + 22050) / 44100;
    localparam [31:0] TONE_INC_48K  = ((1000 * 64'd4294967296) + 24000) / 48000;

    localparam [15:0] C_BLACK  = 16'h0000;
    localparam [15:0] C_BG     = 16'h0841;
    localparam [15:0] C_GRID   = 16'h2945;
    localparam [15:0] C_WHITE  = 16'hFFFF;
    localparam [15:0] C_GREEN  = 16'h07E0;
    localparam [15:0] C_RED    = 16'hF800;
    localparam [15:0] C_CYAN   = 16'h07FF;
    localparam [15:0] C_YELLOW = 16'hFFE0;
    localparam [15:0] C_BLUE   = 16'h001F;

    reg [2:0] mode_sel_active;
    reg [2:0] key_mode;
    reg [15:0] key_scan_cnt;
    reg [1:0] key_col_idx;
    reg [3:0] key_candidate_last;
    reg [2:0] key_stable_cnt;
    reg       soft_rst;

    reg [NCO_BITS-1:0] input_phase;
    wire [NCO_BITS:0]  input_phase_next;
    wire               input_tick;

    reg [31:0] tone_phase;
    reg signed [DATA_BITS-1:0] pending_sample;
    reg                        pending_valid;
    reg signed [DATA_BITS-1:0] fir_din;
    reg                        fir_din_valid;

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

    wire fir_rst_n = rst_n && !soft_rst;
    wire valid_to_44k1_4x   = fir_din_valid && active_mode_44k1_4x;
    wire valid_to_44k1_8x   = fir_din_valid && active_mode_44k1_8x;
    wire valid_to_44k1_128x = fir_din_valid && active_mode_44k1_128x;
    wire valid_to_48k_4x    = fir_din_valid && active_mode_48k_4x;
    wire valid_to_48k_8x    = fir_din_valid && active_mode_48k_8x;
    wire valid_to_48k_128x  = fir_din_valid && active_mode_48k_128x;

    reg [7:0] input_wave_y [0:319];
    reg [7:0] output_min_y [0:319];
    reg [7:0] output_max_y [0:319];
    reg [8:0] capture_x;
    reg [7:0] out_curr_min_y;
    reg [7:0] out_curr_max_y;
    reg       out_curr_seen;

    reg [31:0] sec_cnt;
    reg [23:0] input_count;
    reg [31:0] output_count;
    reg [23:0] input_count_latched;
    reg [31:0] output_count_latched;
    reg        ratio_pass_latched;
    reg        warm_latched;

    wire [8:0] tft_x;
    wire [7:0] tft_y;
    reg  [15:0] pixel_rgb;

    integer i;

    assign tft_ct_scl = 1'b1;
    assign tft_ct_sda = 1'bz;
    assign tft_ct_rst = rst_n;
    wire unused_ct_int = tft_ct_int;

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

    function automatic [31:0] tone_inc_for_mode;
        input [2:0] mode;
        begin
            tone_inc_for_mode = (mode <= 3'd2) ? TONE_INC_44K1 : TONE_INC_48K;
        end
    endfunction

    function automatic [7:0] ratio_for_mode;
        input [2:0] mode;
        begin
            case (mode)
                3'd0, 3'd3: ratio_for_mode = 8'd4;
                3'd1, 3'd4: ratio_for_mode = 8'd8;
                default:    ratio_for_mode = 8'd128;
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

    function automatic signed [DATA_BITS-1:0] triangle_sample;
        input [31:0] phase;
        reg [15:0] mag;
        reg signed [16:0] centered;
        begin
            mag = phase[31] ? ~phase[30:15] : phase[30:15];
            centered = $signed({1'b0, mag}) - 17'sd32768;
            triangle_sample = {{1{centered[16]}}, centered[16:0], 6'd0};
        end
    endfunction

    function automatic [7:0] sample_to_y;
        input signed [DATA_BITS-1:0] sample;
        input [7:0] center_y;
        input [7:0] min_y;
        input [7:0] max_y;
        reg signed [8:0] amp;
        integer yy;
        begin
            amp = sample >>> 16;
            yy = center_y - amp;
            if (yy < min_y)
                sample_to_y = min_y;
            else if (yy > max_y)
                sample_to_y = max_y;
            else
                sample_to_y = yy[7:0];
        end
    endfunction

    function automatic [4:0] font_row;
        input [7:0] ch;
        input [2:0] row;
        begin
            case (ch)
                "0": case (row) 0: font_row=5'b01110; 1: font_row=5'b10001; 2: font_row=5'b10011; 3: font_row=5'b10101; 4: font_row=5'b11001; 5: font_row=5'b10001; default: font_row=5'b01110; endcase
                "1": case (row) 0: font_row=5'b00100; 1: font_row=5'b01100; 2: font_row=5'b00100; 3: font_row=5'b00100; 4: font_row=5'b00100; 5: font_row=5'b00100; default: font_row=5'b01110; endcase
                "2": case (row) 0: font_row=5'b01110; 1: font_row=5'b10001; 2: font_row=5'b00001; 3: font_row=5'b00010; 4: font_row=5'b00100; 5: font_row=5'b01000; default: font_row=5'b11111; endcase
                "3": case (row) 0: font_row=5'b11110; 1: font_row=5'b00001; 2: font_row=5'b00001; 3: font_row=5'b01110; 4: font_row=5'b00001; 5: font_row=5'b00001; default: font_row=5'b11110; endcase
                "4": case (row) 0: font_row=5'b00010; 1: font_row=5'b00110; 2: font_row=5'b01010; 3: font_row=5'b10010; 4: font_row=5'b11111; 5: font_row=5'b00010; default: font_row=5'b00010; endcase
                "5": case (row) 0: font_row=5'b11111; 1: font_row=5'b10000; 2: font_row=5'b10000; 3: font_row=5'b11110; 4: font_row=5'b00001; 5: font_row=5'b00001; default: font_row=5'b11110; endcase
                "6": case (row) 0: font_row=5'b00110; 1: font_row=5'b01000; 2: font_row=5'b10000; 3: font_row=5'b11110; 4: font_row=5'b10001; 5: font_row=5'b10001; default: font_row=5'b01110; endcase
                "7": case (row) 0: font_row=5'b11111; 1: font_row=5'b00001; 2: font_row=5'b00010; 3: font_row=5'b00100; 4: font_row=5'b01000; 5: font_row=5'b01000; default: font_row=5'b01000; endcase
                "8": case (row) 0: font_row=5'b01110; 1: font_row=5'b10001; 2: font_row=5'b10001; 3: font_row=5'b01110; 4: font_row=5'b10001; 5: font_row=5'b10001; default: font_row=5'b01110; endcase
                "9": case (row) 0: font_row=5'b01110; 1: font_row=5'b10001; 2: font_row=5'b10001; 3: font_row=5'b01111; 4: font_row=5'b00001; 5: font_row=5'b00010; default: font_row=5'b01100; endcase
                "A": case (row) 0: font_row=5'b01110; 1: font_row=5'b10001; 2: font_row=5'b10001; 3: font_row=5'b11111; 4: font_row=5'b10001; 5: font_row=5'b10001; default: font_row=5'b10001; endcase
                "E": case (row) 0: font_row=5'b11111; 1: font_row=5'b10000; 2: font_row=5'b10000; 3: font_row=5'b11110; 4: font_row=5'b10000; 5: font_row=5'b10000; default: font_row=5'b11111; endcase
                "F": case (row) 0: font_row=5'b11111; 1: font_row=5'b10000; 2: font_row=5'b10000; 3: font_row=5'b11110; 4: font_row=5'b10000; 5: font_row=5'b10000; default: font_row=5'b10000; endcase
                "I": case (row) 0: font_row=5'b11111; 1: font_row=5'b00100; 2: font_row=5'b00100; 3: font_row=5'b00100; 4: font_row=5'b00100; 5: font_row=5'b00100; default: font_row=5'b11111; endcase
                "K": case (row) 0: font_row=5'b10001; 1: font_row=5'b10010; 2: font_row=5'b10100; 3: font_row=5'b11000; 4: font_row=5'b10100; 5: font_row=5'b10010; default: font_row=5'b10001; endcase
                "L": case (row) 0: font_row=5'b10000; 1: font_row=5'b10000; 2: font_row=5'b10000; 3: font_row=5'b10000; 4: font_row=5'b10000; 5: font_row=5'b10000; default: font_row=5'b11111; endcase
                "M": case (row) 0: font_row=5'b10001; 1: font_row=5'b11011; 2: font_row=5'b10101; 3: font_row=5'b10101; 4: font_row=5'b10001; 5: font_row=5'b10001; default: font_row=5'b10001; endcase
                "N": case (row) 0: font_row=5'b10001; 1: font_row=5'b11001; 2: font_row=5'b10101; 3: font_row=5'b10011; 4: font_row=5'b10001; 5: font_row=5'b10001; default: font_row=5'b10001; endcase
                "O": case (row) 0: font_row=5'b01110; 1: font_row=5'b10001; 2: font_row=5'b10001; 3: font_row=5'b10001; 4: font_row=5'b10001; 5: font_row=5'b10001; default: font_row=5'b01110; endcase
                "P": case (row) 0: font_row=5'b11110; 1: font_row=5'b10001; 2: font_row=5'b10001; 3: font_row=5'b11110; 4: font_row=5'b10000; 5: font_row=5'b10000; default: font_row=5'b10000; endcase
                "R": case (row) 0: font_row=5'b11110; 1: font_row=5'b10001; 2: font_row=5'b10001; 3: font_row=5'b11110; 4: font_row=5'b10100; 5: font_row=5'b10010; default: font_row=5'b10001; endcase
                "S": case (row) 0: font_row=5'b01111; 1: font_row=5'b10000; 2: font_row=5'b10000; 3: font_row=5'b01110; 4: font_row=5'b00001; 5: font_row=5'b00001; default: font_row=5'b11110; endcase
                "T": case (row) 0: font_row=5'b11111; 1: font_row=5'b00100; 2: font_row=5'b00100; 3: font_row=5'b00100; 4: font_row=5'b00100; 5: font_row=5'b00100; default: font_row=5'b00100; endcase
                "U": case (row) 0: font_row=5'b10001; 1: font_row=5'b10001; 2: font_row=5'b10001; 3: font_row=5'b10001; 4: font_row=5'b10001; 5: font_row=5'b10001; default: font_row=5'b01110; endcase
                "X": case (row) 0: font_row=5'b10001; 1: font_row=5'b10001; 2: font_row=5'b01010; 3: font_row=5'b00100; 4: font_row=5'b01010; 5: font_row=5'b10001; default: font_row=5'b10001; endcase
                default: font_row = 5'b00000;
            endcase
        end
    endfunction

    function automatic [7:0] text_char;
        input [2:0] text_id;
        input [5:0] pos;
        input [2:0] mode;
        input       pass;
        begin
            text_char = " ";
            case (text_id)
                3'd0: begin
                    case (pos)
                        0:text_char="I"; 1:text_char="N"; 2:text_char="T"; 3:text_char="E";
                        4:text_char="R"; 5:text_char="P"; 7:text_char="F"; 8:text_char="I";
                        9:text_char="L"; 10:text_char="T"; 11:text_char="E"; 12:text_char="R";
                        default:text_char=" ";
                    endcase
                end
                3'd1: begin
                    case (pos)
                        0:text_char="M";
                        1:text_char={5'd0, mode} + "0";
                        3:text_char=(mode <= 3'd2) ? "4" : "4";
                        4:text_char=(mode <= 3'd2) ? "4" : "8";
                        5:text_char="K";
                        7:text_char="X";
                        8:text_char=(ratio_for_mode(mode) == 8'd128) ? "1" : ((ratio_for_mode(mode) == 8'd8) ? "8" : "4");
                        9:text_char=(ratio_for_mode(mode) == 8'd128) ? "2" : " ";
                        10:text_char=(ratio_for_mode(mode) == 8'd128) ? "8" : " ";
                        default:text_char=" ";
                    endcase
                end
                3'd2: begin
                    case (pos)
                        0:text_char="R"; 1:text_char="A"; 2:text_char="T"; 3:text_char="I"; 4:text_char="O";
                        6:text_char=pass ? "P" : "F";
                        7:text_char=pass ? "A" : "A";
                        8:text_char=pass ? "S" : "I";
                        9:text_char=pass ? "S" : "L";
                        default:text_char=" ";
                    endcase
                end
                3'd3: begin
                    case (pos)
                        0:text_char="I"; 1:text_char="N"; 3:text_char="T"; 4:text_char="R"; 5:text_char="I";
                        7:text_char="O"; 8:text_char="U"; 9:text_char="T"; 11:text_char="M"; 12:text_char="I"; 13:text_char="N"; 14:text_char="M"; 15:text_char="A"; 16:text_char="X";
                        default:text_char=" ";
                    endcase
                end
                default: text_char = " ";
            endcase
        end
    endfunction

    function automatic text_pixel;
        input [8:0] x;
        input [7:0] y;
        input [8:0] x0;
        input [7:0] y0;
        input [2:0] text_id;
        input [2:0] mode;
        input       pass;
        integer lx;
        integer ly;
        integer ci;
        integer col;
        integer row;
        reg [7:0] ch;
        reg [4:0] bits;
        begin
            text_pixel = 1'b0;
            if ((x >= x0) && (y >= y0)) begin
                lx = x - x0;
                ly = y - y0;
                ci = lx / 6;
                col = lx - (ci * 6);
                row = ly;
                if ((ci < 32) && (col < 5) && (row < 7)) begin
                    ch = text_char(text_id, ci[5:0], mode, pass);
                    bits = font_row(ch, row[2:0]);
                    text_pixel = bits[4-col];
                end
            end
        end
    endfunction

    assign input_phase_next = {1'b0, input_phase} + {1'b0, input_nco_inc_for_mode(mode_sel_active)};
    assign input_tick = input_phase_next[NCO_BITS];

    interp_44k1_4x_fir #(.DATA_BITS(DATA_BITS), .COEFF_BITS(18)) u_fir_44k1_4x (
        .clk(clk), .rst_n(fir_rst_n), .din(fir_din), .din_valid(valid_to_44k1_4x),
        .din_ready(ready_44k1_4x), .dout(dout_44k1_4x), .dout_valid(valid_44k1_4x)
    );

    interp_44k1_8x_fir #(.DATA_BITS(DATA_BITS), .COEFF_BITS(18)) u_fir_44k1_8x (
        .clk(clk), .rst_n(fir_rst_n), .din(fir_din), .din_valid(valid_to_44k1_8x),
        .din_ready(ready_44k1_8x), .dout(dout_44k1_8x), .dout_valid(valid_44k1_8x)
    );

    interp_44k1_128x_fir #(.DATA_BITS(DATA_BITS), .COEFF_BITS(18)) u_fir_44k1_128x (
        .clk(clk), .rst_n(fir_rst_n), .din(fir_din), .din_valid(valid_to_44k1_128x),
        .din_ready(ready_44k1_128x), .dout(dout_44k1_128x), .dout_valid(valid_44k1_128x)
    );

    interp_48k_4x_fir #(.DATA_BITS(DATA_BITS), .COEFF_BITS(18)) u_fir_48k_4x (
        .clk(clk), .rst_n(fir_rst_n), .din(fir_din), .din_valid(valid_to_48k_4x),
        .din_ready(ready_48k_4x), .dout(dout_48k_4x), .dout_valid(valid_48k_4x)
    );

    interp_48k_8x_fir #(.DATA_BITS(DATA_BITS), .COEFF_BITS(18)) u_fir_48k_8x (
        .clk(clk), .rst_n(fir_rst_n), .din(fir_din), .din_valid(valid_to_48k_8x),
        .din_ready(ready_48k_8x), .dout(dout_48k_8x), .dout_valid(valid_48k_8x)
    );

    interp_48k_128x_fir #(.DATA_BITS(DATA_BITS), .COEFF_BITS(18)) u_fir_48k_128x (
        .clk(clk), .rst_n(fir_rst_n), .din(fir_din), .din_valid(valid_to_48k_128x),
        .din_ready(ready_48k_128x), .dout(dout_48k_128x), .dout_valid(valid_48k_128x)
    );

    tft_8080_scan_driver u_tft (
        .clk(clk),
        .rst_n(rst_n),
        .pixel_rgb(pixel_rgb),
        .pixel_x(tft_x),
        .pixel_y(tft_y),
        .tft_data(tft_data),
        .tft_rd(tft_rd),
        .tft_wr(tft_wr),
        .tft_rs(tft_rs),
        .tft_cs(tft_cs),
        .tft_rst(tft_rst)
    );

    always @(posedge clk) begin
        if (!rst_n) begin
            key_mode <= 3'd5;
            key_scan_cnt <= 16'd0;
            key_col_idx <= 2'd0;
            key_col <= 4'b1110;
            key_candidate_last <= 4'hF;
            key_stable_cnt <= 3'd0;
        end else begin
            if (key_scan_cnt == KEY_SCAN_DIV-1) begin
                key_scan_cnt <= 16'd0;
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
            mode_sel_active <= sanitize_mode(key_mode);
            soft_rst <= 1'b1;
        end else begin
            soft_rst <= 1'b0;
        end
    end

    always @(posedge clk) begin
        if (!rst_n || soft_rst) begin
            input_phase <= {NCO_BITS{1'b0}};
            tone_phase <= 32'd0;
            pending_sample <= {DATA_BITS{1'b0}};
            pending_valid <= 1'b0;
            fir_din <= {DATA_BITS{1'b0}};
            fir_din_valid <= 1'b0;
        end else begin
            input_phase <= input_phase_next[NCO_BITS-1:0];
            fir_din_valid <= 1'b0;

            if (pending_valid && fir_din_ready) begin
                fir_din <= pending_sample;
                fir_din_valid <= 1'b1;
                pending_valid <= 1'b0;
            end

            if (input_tick && !pending_valid) begin
                tone_phase <= tone_phase + tone_inc_for_mode(mode_sel_active);
                pending_sample <= triangle_sample(tone_phase);
                pending_valid <= 1'b1;
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n || soft_rst) begin
            capture_x <= 9'd0;
            out_curr_min_y <= 8'd170;
            out_curr_max_y <= 8'd170;
            out_curr_seen <= 1'b0;
            sec_cnt <= 32'd0;
            input_count <= 24'd0;
            output_count <= 32'd0;
            input_count_latched <= 24'd0;
            output_count_latched <= 32'd0;
            ratio_pass_latched <= 1'b0;
            warm_latched <= 1'b0;
            for (i = 0; i < 320; i = i + 1) begin
                input_wave_y[i] <= 8'd70;
                output_min_y[i] <= 8'd170;
                output_max_y[i] <= 8'd170;
            end
        end else begin
            if (fir_dout_valid) begin
                output_count <= output_count + 32'd1;
                if (!out_curr_seen) begin
                    out_curr_min_y <= sample_to_y(fir_dout, 8'd170, 8'd132, 8'd210);
                    out_curr_max_y <= sample_to_y(fir_dout, 8'd170, 8'd132, 8'd210);
                    out_curr_seen <= 1'b1;
                end else begin
                    if (sample_to_y(fir_dout, 8'd170, 8'd132, 8'd210) < out_curr_min_y)
                        out_curr_min_y <= sample_to_y(fir_dout, 8'd170, 8'd132, 8'd210);
                    if (sample_to_y(fir_dout, 8'd170, 8'd132, 8'd210) > out_curr_max_y)
                        out_curr_max_y <= sample_to_y(fir_dout, 8'd170, 8'd132, 8'd210);
                end
            end

            if (fir_din_valid) begin
                input_count <= input_count + 24'd1;
                input_wave_y[capture_x] <= sample_to_y(fir_din, 8'd70, 8'd36, 8'd104);
                output_min_y[capture_x] <= out_curr_seen ? out_curr_min_y : 8'd170;
                output_max_y[capture_x] <= out_curr_seen ? out_curr_max_y : 8'd170;
                out_curr_min_y <= 8'd170;
                out_curr_max_y <= 8'd170;
                out_curr_seen <= 1'b0;
                capture_x <= (capture_x == 9'd319) ? 9'd0 : capture_x + 9'd1;
            end

            if (sec_cnt == CLK_HZ-1) begin
                sec_cnt <= 32'd0;
                input_count_latched <= input_count;
                output_count_latched <= output_count;
                warm_latched <= (input_count > 24'd100);
                if (output_count + {24'd0, ratio_for_mode(mode_sel_active)} * 8'd8 >= input_count * ratio_for_mode(mode_sel_active) &&
                    output_count <= input_count * ratio_for_mode(mode_sel_active) + {24'd0, ratio_for_mode(mode_sel_active)} * 8'd8)
                    ratio_pass_latched <= (input_count > 24'd100);
                else
                    ratio_pass_latched <= 1'b0;
                input_count <= 24'd0;
                output_count <= 32'd0;
            end else begin
                sec_cnt <= sec_cnt + 32'd1;
            end
        end
    end

    always @* begin
        pixel_rgb = C_BG;

        if ((tft_y < 24) || (tft_y >= 220))
            pixel_rgb = C_BLACK;

        if ((tft_y == 35) || (tft_y == 105) || (tft_y == 125) || (tft_y == 211))
            pixel_rgb = C_GRID;
        if ((tft_x[5:0] == 6'd0) && (((tft_y >= 36) && (tft_y <= 104)) || ((tft_y >= 126) && (tft_y <= 210))))
            pixel_rgb = C_GRID;
        if ((tft_y == 70) || (tft_y == 170))
            pixel_rgb = C_GRID;

        if ((tft_y >= input_wave_y[tft_x]) && (tft_y <= input_wave_y[tft_x] + 8'd1))
            pixel_rgb = C_GREEN;
        if ((tft_y >= output_min_y[tft_x]) && (tft_y <= output_max_y[tft_x]))
            pixel_rgb = C_CYAN;

        if ((tft_y >= 222) && (tft_y <= 238)) begin
            if (tft_x < 9'd52)
                pixel_rgb = (mode_sel_active == 3'd0) ? C_GREEN : C_BLUE;
            else if (tft_x < 9'd104)
                pixel_rgb = (mode_sel_active == 3'd1) ? C_GREEN : C_BLUE;
            else if (tft_x < 9'd156)
                pixel_rgb = (mode_sel_active == 3'd2) ? C_GREEN : C_BLUE;
            else if (tft_x < 9'd208)
                pixel_rgb = (mode_sel_active == 3'd3) ? C_GREEN : C_BLUE;
            else if (tft_x < 9'd260)
                pixel_rgb = (mode_sel_active == 3'd4) ? C_GREEN : C_BLUE;
            else
                pixel_rgb = (mode_sel_active == 3'd5) ? C_GREEN : C_BLUE;
        end

        if ((tft_x >= 9'd230) && (tft_x <= 9'd310) && (tft_y >= 8'd4) && (tft_y <= 8'd19))
            pixel_rgb = (warm_latched && ratio_pass_latched) ? C_GREEN : C_RED;

        if ((tft_x >= 9'd8) && (tft_x <= 9'd140) && (tft_y >= 8'd8) && (tft_y <= 8'd15))
            pixel_rgb = C_WHITE;
        if ((tft_x >= 9'd8) && (tft_x <= 9'd40 + {6'd0, mode_sel_active, 3'd0}) && (tft_y >= 8'd27) && (tft_y <= 8'd31))
            pixel_rgb = C_YELLOW;
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            led <= 1'b0;
        end else begin
            led <= warm_latched && ratio_pass_latched;
        end
    end

endmodule

module tft_8080_scan_driver #(
    parameter integer CLK_HZ = 50_000_000
) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [15:0] pixel_rgb,
    output reg  [8:0]  pixel_x,
    output reg  [7:0]  pixel_y,
    output reg  [15:0] tft_data,
    output reg         tft_rd,
    output reg         tft_wr,
    output reg         tft_rs,
    output reg         tft_cs,
    output reg         tft_rst
);

    localparam [4:0] S_RESET_LOW  = 5'd0;
    localparam [4:0] S_RESET_HIGH = 5'd1;
    localparam [4:0] S_INIT       = 5'd2;
    localparam [4:0] S_DELAY      = 5'd3;
    localparam [4:0] S_WIN        = 5'd4;
    localparam [4:0] S_PIXEL      = 5'd5;
    localparam [4:0] S_PIXEL_WR   = 5'd6;
    localparam [4:0] S_PIXEL_ADV  = 5'd7;
    localparam [4:0] S_WR_SETUP   = 5'd8;
    localparam [4:0] S_WR_LOW     = 5'd9;
    localparam [4:0] S_WR_HIGH    = 5'd10;
    localparam [4:0] S_INIT_DONE  = 5'd11;
    localparam [4:0] S_WIN_DONE   = 5'd12;

    reg [4:0] state;
    reg [4:0] return_state;
    reg [4:0] after_write_state;
    reg [4:0] init_step;
    reg [3:0] win_step;
    reg [31:0] delay_count;
    reg [31:0] delay_reload;
    reg [15:0] pixel_rgb_latched;

    task begin_write;
        input        rs_in;
        input [15:0] data_in;
        input [4:0]  next_state;
        begin
            tft_rs <= rs_in;
            tft_data <= data_in;
            tft_wr <= 1'b1;
            after_write_state <= next_state;
            state <= S_WR_SETUP;
        end
    endtask

    always @(posedge clk) begin
        if (!rst_n) begin
            state <= S_RESET_LOW;
            return_state <= S_INIT;
            after_write_state <= S_INIT;
            init_step <= 5'd0;
            win_step <= 4'd0;
            delay_count <= 32'd0;
            delay_reload <= 32'd0;
            pixel_rgb_latched <= 16'd0;
            pixel_x <= 9'd0;
            pixel_y <= 8'd0;
            tft_data <= 16'd0;
            tft_rd <= 1'b1;
            tft_wr <= 1'b1;
            tft_rs <= 1'b1;
            tft_cs <= 1'b0;
            tft_rst <= 1'b0;
        end else begin
            tft_rd <= 1'b1;
            tft_cs <= 1'b0;

            case (state)
                S_RESET_LOW: begin
                    tft_rst <= 1'b0;
                    if (delay_count == (CLK_HZ / 1000)) begin
                        delay_count <= 32'd0;
                        state <= S_RESET_HIGH;
                    end else begin
                        delay_count <= delay_count + 32'd1;
                    end
                end

                S_RESET_HIGH: begin
                    tft_rst <= 1'b1;
                    if (delay_count == (CLK_HZ / 100)) begin
                        delay_count <= 32'd0;
                        state <= S_INIT;
                    end else begin
                        delay_count <= delay_count + 32'd1;
                    end
                end

                S_INIT: begin
                    case (init_step)
                        5'd0:  begin_write(1'b0, 16'h0001, S_INIT_DONE); // software reset
                        5'd1:  begin delay_reload <= CLK_HZ / 200; return_state <= S_INIT; state <= S_DELAY; end
                        5'd2:  begin_write(1'b0, 16'h0011, S_INIT_DONE); // sleep out
                        5'd3:  begin delay_reload <= (CLK_HZ * 12) / 100; return_state <= S_INIT; state <= S_DELAY; end
                        5'd4:  begin_write(1'b0, 16'h003A, S_INIT_DONE); // pixel format
                        5'd5:  begin_write(1'b1, 16'h0055, S_INIT_DONE); // RGB565
                        5'd6:  begin_write(1'b0, 16'h0036, S_INIT_DONE); // memory access control
                        5'd7:  begin_write(1'b1, 16'h0048, S_INIT_DONE);
                        5'd8:  begin_write(1'b0, 16'h0029, S_INIT_DONE); // display on
                        5'd9:  begin delay_reload <= CLK_HZ / 200; return_state <= S_WIN; state <= S_DELAY; end
                        default: begin
                            win_step <= 4'd0;
                            state <= S_WIN;
                        end
                    endcase
                end

                S_INIT_DONE: begin
                    init_step <= init_step + 5'd1;
                    state <= S_INIT;
                end

                S_WIN_DONE: begin
                    win_step <= win_step + 4'd1;
                    state <= S_WIN;
                end

                S_DELAY: begin
                    if (delay_count >= delay_reload) begin
                        delay_count <= 32'd0;
                        init_step <= init_step + 5'd1;
                        state <= return_state;
                    end else begin
                        delay_count <= delay_count + 32'd1;
                    end
                end

                S_WIN: begin
                    case (win_step)
                        4'd0: begin_write(1'b0, 16'h002A, S_WIN_DONE);
                        4'd1: begin_write(1'b1, 16'h0000, S_WIN_DONE);
                        4'd2: begin_write(1'b1, 16'h013F, S_WIN_DONE);
                        4'd3: begin_write(1'b0, 16'h002B, S_WIN_DONE);
                        4'd4: begin_write(1'b1, 16'h0000, S_WIN_DONE);
                        4'd5: begin_write(1'b1, 16'h00EF, S_WIN_DONE);
                        4'd6: begin_write(1'b0, 16'h002C, S_WIN_DONE);
                        default: begin
                            pixel_x <= 9'd0;
                            pixel_y <= 8'd0;
                            state <= S_PIXEL;
                        end
                    endcase
                end

                S_PIXEL: begin
                    pixel_rgb_latched <= pixel_rgb;
                    state <= S_PIXEL_WR;
                end

                S_PIXEL_WR: begin
                    begin_write(1'b1, pixel_rgb_latched, S_PIXEL_ADV);
                end

                S_PIXEL_ADV: begin
                    if ((pixel_x == 9'd319) && (pixel_y == 8'd239)) begin
                        win_step <= 4'd0;
                        state <= S_WIN;
                    end else begin
                        if (pixel_x == 9'd319) begin
                            pixel_x <= 9'd0;
                            pixel_y <= pixel_y + 8'd1;
                        end else begin
                            pixel_x <= pixel_x + 9'd1;
                        end
                        state <= S_PIXEL;
                    end
                end

                S_WR_SETUP: begin
                    tft_wr <= 1'b1;
                    state <= S_WR_LOW;
                end

                S_WR_LOW: begin
                    tft_wr <= 1'b0;
                    state <= S_WR_HIGH;
                end

                S_WR_HIGH: begin
                    tft_wr <= 1'b1;
                    state <= after_write_state;
                end

                default: state <= S_RESET_LOW;
            endcase
        end
    end

endmodule
