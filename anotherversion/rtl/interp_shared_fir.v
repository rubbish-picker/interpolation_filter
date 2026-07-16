`timescale 1ns/1ps

// Runtime-selectable 44.1/48 kHz, 4x/8x/128x interpolation FIR.
// One MAC datapath and one set of circular histories are shared by all modes.
module interp_shared_fir #(
    parameter integer DATA_BITS  = 24,
    parameter integer COEFF_BITS = 18
) (
    input  wire                        clk,
    input  wire                        rst_n,
    input  wire [2:0]                  mode,
    input  wire signed [DATA_BITS-1:0] din,
    input  wire                        din_valid,
    output wire                        din_ready,
    output reg  signed [DATA_BITS-1:0] dout,
    output reg                         dout_valid
);

    localparam integer ACC_BITS = 48;
    localparam integer S1_DEPTH = 55;
    localparam integer S2_DEPTH = 13;
    localparam integer S3_DEPTH = 10;

    localparam [2:0] ST_IDLE    = 3'd0;
    localparam [2:0] ST_S1_MAC  = 3'd1;
    localparam [2:0] ST_S2_LOAD = 3'd2;
    localparam [2:0] ST_S2_MAC  = 3'd3;
    localparam [2:0] ST_S3_LOAD = 3'd4;
    localparam [2:0] ST_S3_MAC  = 3'd5;
    localparam [2:0] ST_S3_OUT  = 3'd6;

    reg [2:0] state;
    reg [2:0] mode_active;
    reg       s1_phase;
    reg       s2_phase;
    reg [5:0] s3_phase;
    reg [5:0] term_index;
    reg       term_valid;
    reg [30:0] active_term_q;

    (* use_dsp = "yes" *) reg signed [ACC_BITS-1:0] mac_acc;
    reg signed [DATA_BITS-1:0] pending_stage1_sample;
    reg signed [DATA_BITS-1:0] pending_stage2_sample;
    reg signed [DATA_BITS-1:0] pending_output;

    // Asynchronous dual reads are needed only by folded 2x stages.  Avoiding a
    // reset on the arrays allows Vivado to implement these as distributed RAM.
    (* ram_style = "distributed" *) reg signed [DATA_BITS-1:0] stage1_history [0:S1_DEPTH-1];
    (* ram_style = "distributed" *) reg signed [DATA_BITS-1:0] stage2_history [0:S2_DEPTH-1];
    (* ram_style = "distributed" *) reg signed [DATA_BITS-1:0] stage3_history [0:S3_DEPTH-1];

    reg [5:0] s1_write_ptr;
    reg [3:0] s2_write_ptr;
    reg [3:0] s3_write_ptr;
    reg [5:0] s1_valid_count;
    reg [3:0] s2_valid_count;
    reg [3:0] s3_valid_count;

`include "interp_shared_fir_rom.vh"

    wire mode_is_48k = (mode_active >= 3'd3);
    wire [1:0] mode_ratio_group = mode_is_48k ? (mode_active - 3'd3) : mode_active[1:0];
    wire s3_bypass = (mode_ratio_group == 2'd0);
    wire [5:0] s3_phase_count = (mode_ratio_group == 2'd1) ? 6'd2 :
                                (mode_ratio_group == 2'd2) ? 6'd32 : 6'd1;

    wire [2:0] s1_bank = mode_is_48k ? 3'd4 : 3'd0;
    wire [2:0] s2_bank = mode_is_48k ? 3'd5 : 3'd1;
    wire [2:0] s3_bank = mode_is_48k ?
                         ((mode_ratio_group == 2'd1) ? 3'd6 : 3'd7) :
                         ((mode_ratio_group == 2'd1) ? 3'd2 : 3'd3);

    reg [2:0] active_bank;
    reg [5:0] active_phase;
    always @* begin
        active_bank = s1_bank;
        active_phase = {5'd0, s1_phase};
        case (state)
            ST_S2_MAC: begin
                active_bank = s2_bank;
                active_phase = {5'd0, s2_phase};
            end
            ST_S3_MAC: begin
                active_bank = s3_bank;
                active_phase = s3_phase;
            end
            default: begin end
        endcase
    end

    wire [14:0] active_term_meta = shared_term_meta(active_bank, active_phase);
    wire [8:0] active_term_base = active_term_meta[14:6];
    wire [5:0] active_term_count = active_term_meta[5:0];
    wire [5:0] next_term_index = term_index + 6'd1;
    wire [8:0] active_term_address = active_term_base +
        (term_valid ? {3'd0, next_term_index} : {3'd0, term_index});
    wire [30:0] active_term = active_term_q;
    wire active_pair = active_term[30];
    wire [5:0] active_age_b = active_term[29:24];
    wire [5:0] active_age_a = active_term[23:18];
    wire signed [COEFF_BITS-1:0] active_coeff = active_term[COEFF_BITS-1:0];

    function automatic [5:0] s1_address;
        input [5:0] pointer;
        input [5:0] age;
        begin
            s1_address = (pointer >= age) ? pointer - age : pointer + S1_DEPTH - age;
        end
    endfunction

    function automatic [3:0] s2_address;
        input [3:0] pointer;
        input [5:0] age;
        begin
            s2_address = (pointer >= age) ? pointer - age : pointer + S2_DEPTH - age;
        end
    endfunction

    function automatic [3:0] s3_address;
        input [3:0] pointer;
        input [5:0] age;
        begin
            s3_address = (pointer >= age) ? pointer - age : pointer + S3_DEPTH - age;
        end
    endfunction

    reg signed [DATA_BITS-1:0] sample_a;
    reg signed [DATA_BITS-1:0] sample_b;
    always @* begin
        sample_a = {DATA_BITS{1'b0}};
        sample_b = {DATA_BITS{1'b0}};
        case (state)
            ST_S1_MAC: begin
                if (active_age_a < s1_valid_count)
                    sample_a = stage1_history[s1_address(s1_write_ptr, active_age_a)];
                if (active_pair && (active_age_b < s1_valid_count))
                    sample_b = stage1_history[s1_address(s1_write_ptr, active_age_b)];
            end
            ST_S2_MAC: begin
                if (active_age_a < s2_valid_count)
                    sample_a = stage2_history[s2_address(s2_write_ptr, active_age_a)];
                if (active_pair && (active_age_b < s2_valid_count))
                    sample_b = stage2_history[s2_address(s2_write_ptr, active_age_b)];
            end
            ST_S3_MAC: begin
                if (active_age_a < s3_valid_count)
                    sample_a = stage3_history[s3_address(s3_write_ptr, active_age_a)];
                if (active_pair && (active_age_b < s3_valid_count))
                    sample_b = stage3_history[s3_address(s3_write_ptr, active_age_b)];
            end
            default: begin end
        endcase
    end

    wire signed [DATA_BITS:0] sample_a_extended = {sample_a[DATA_BITS-1], sample_a};
    wire signed [DATA_BITS:0] sample_b_extended = {sample_b[DATA_BITS-1], sample_b};
    wire signed [DATA_BITS:0] mac_sample = active_pair ?
        sample_a_extended + sample_b_extended : sample_a_extended;
    wire signed [DATA_BITS+COEFF_BITS:0] mac_product = mac_sample * active_coeff;
    wire signed [ACC_BITS-1:0] mac_product_extended =
        {{(ACC_BITS-(DATA_BITS+COEFF_BITS+1)){mac_product[DATA_BITS+COEFF_BITS]}}, mac_product};
    wire signed [ACC_BITS-1:0] mac_sum = mac_acc + mac_product_extended;

    function automatic signed [DATA_BITS-1:0] quantize_acc;
        input signed [ACC_BITS-1:0] acc_in;
        reg signed [ACC_BITS-1:0] rounded;
        reg signed [ACC_BITS-1:0] shifted;
        begin
            rounded = acc_in + (1 <<< (COEFF_BITS-2));
            shifted = rounded >>> (COEFF_BITS-1);
            if (shifted > $signed({1'b0, {(DATA_BITS-1){1'b1}}}))
                quantize_acc = {1'b0, {(DATA_BITS-1){1'b1}}};
            else if (shifted < $signed({1'b1, {(DATA_BITS-1){1'b0}}}))
                quantize_acc = {1'b1, {(DATA_BITS-1){1'b0}}};
            else
                quantize_acc = shifted[DATA_BITS-1:0];
        end
    endfunction

    wire [5:0] s1_next_ptr = (s1_write_ptr == S1_DEPTH-1) ? 6'd0 : s1_write_ptr + 6'd1;
    wire [3:0] s2_next_ptr = (s2_write_ptr == S2_DEPTH-1) ? 4'd0 : s2_write_ptr + 4'd1;
    wire [3:0] s3_next_ptr = (s3_write_ptr == S3_DEPTH-1) ? 4'd0 : s3_write_ptr + 4'd1;

    assign din_ready = (state == ST_IDLE);

    // One-cycle synchronous read maps the complete coefficient/age descriptor
    // table into a single RAMB18.  The MAC states overlap the next descriptor
    // fetch with the current multiply-accumulate.
    always @(posedge clk) begin
        active_term_q <= shared_term_rom[active_term_address];
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            state <= ST_IDLE;
            mode_active <= 3'd0;
            s1_phase <= 1'b0;
            s2_phase <= 1'b0;
            s3_phase <= 6'd0;
            term_index <= 6'd0;
            term_valid <= 1'b0;
            mac_acc <= {ACC_BITS{1'b0}};
            pending_stage1_sample <= {DATA_BITS{1'b0}};
            pending_stage2_sample <= {DATA_BITS{1'b0}};
            pending_output <= {DATA_BITS{1'b0}};
            dout <= {DATA_BITS{1'b0}};
            dout_valid <= 1'b0;
            s1_write_ptr <= S1_DEPTH-1;
            s2_write_ptr <= S2_DEPTH-1;
            s3_write_ptr <= S3_DEPTH-1;
            s1_valid_count <= 6'd0;
            s2_valid_count <= 4'd0;
            s3_valid_count <= 4'd0;
        end else begin
            dout_valid <= 1'b0;
            case (state)
                ST_IDLE: begin
                    if (din_valid) begin
                        mode_active <= mode;
                        stage1_history[s1_next_ptr] <= din;
                        s1_write_ptr <= s1_next_ptr;
                        if (s1_valid_count < S1_DEPTH)
                            s1_valid_count <= s1_valid_count + 6'd1;
                        s1_phase <= 1'b0;
                        s2_phase <= 1'b0;
                        s3_phase <= 6'd0;
                        term_index <= 6'd0;
                        term_valid <= 1'b0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S1_MAC;
                    end
                end

                ST_S1_MAC: begin
                    if (!term_valid) begin
                        term_valid <= 1'b1;
                    end else if (term_index == active_term_count-1) begin
                        pending_stage1_sample <= quantize_acc(mac_sum);
                        term_index <= 6'd0;
                        term_valid <= 1'b0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S2_LOAD;
                    end else begin
                        term_index <= term_index + 6'd1;
                        mac_acc <= mac_sum;
                    end
                end

                ST_S2_LOAD: begin
                    stage2_history[s2_next_ptr] <= pending_stage1_sample;
                    s2_write_ptr <= s2_next_ptr;
                    if (s2_valid_count < S2_DEPTH)
                        s2_valid_count <= s2_valid_count + 4'd1;
                    s2_phase <= 1'b0;
                    term_index <= 6'd0;
                    term_valid <= 1'b0;
                    mac_acc <= {ACC_BITS{1'b0}};
                    state <= ST_S2_MAC;
                end

                ST_S2_MAC: begin
                    if (!term_valid) begin
                        term_valid <= 1'b1;
                    end else if (term_index == active_term_count-1) begin
                        pending_stage2_sample <= quantize_acc(mac_sum);
                        term_index <= 6'd0;
                        term_valid <= 1'b0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_LOAD;
                    end else begin
                        term_index <= term_index + 6'd1;
                        mac_acc <= mac_sum;
                    end
                end

                ST_S3_LOAD: begin
                    s3_phase <= 6'd0;
                    term_index <= 6'd0;
                    term_valid <= 1'b0;
                    mac_acc <= {ACC_BITS{1'b0}};
                    if (s3_bypass) begin
                        pending_output <= pending_stage2_sample;
                        state <= ST_S3_OUT;
                    end else begin
                        stage3_history[s3_next_ptr] <= pending_stage2_sample;
                        s3_write_ptr <= s3_next_ptr;
                        if (s3_valid_count < S3_DEPTH)
                            s3_valid_count <= s3_valid_count + 4'd1;
                        state <= ST_S3_MAC;
                    end
                end

                ST_S3_MAC: begin
                    if (!term_valid) begin
                        term_valid <= 1'b1;
                    end else if (term_index == active_term_count-1) begin
                        pending_output <= quantize_acc(mac_sum);
                        term_index <= 6'd0;
                        term_valid <= 1'b0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_OUT;
                    end else begin
                        term_index <= term_index + 6'd1;
                        mac_acc <= mac_sum;
                    end
                end

                ST_S3_OUT: begin
                    dout <= pending_output;
                    dout_valid <= 1'b1;
                    if (s3_phase < s3_phase_count-1) begin
                        s3_phase <= s3_phase + 6'd1;
                        term_index <= 6'd0;
                        term_valid <= 1'b0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_MAC;
                    end else if (!s2_phase) begin
                        s2_phase <= 1'b1;
                        term_index <= 6'd0;
                        term_valid <= 1'b0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S2_MAC;
                    end else if (!s1_phase) begin
                        s1_phase <= 1'b1;
                        term_index <= 6'd0;
                        term_valid <= 1'b0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S1_MAC;
                    end else begin
                        state <= ST_IDLE;
                    end
                end

                default: state <= ST_IDLE;
            endcase
        end
    end

endmodule
