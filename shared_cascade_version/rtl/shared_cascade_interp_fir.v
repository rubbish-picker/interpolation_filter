`timescale 1ns/1ps

// True prefix-shared six-mode interpolation FIR.
//
// One physical MAC executes a common 2x -> 2x -> 2x -> 16x cascade.
// Modes 4x, 8x, and 128x leave the same data path after stage 2, 3, or 4.
// mode_sel 0/1/2 selects 44.1 kHz; 3/4/5 selects 48 kHz.
module shared_cascade_interp_fir #(
    parameter DATA_BITS  = 24,
    parameter COEFF_BITS = 18
) (
    input  wire                        clk,
    input  wire                        rst_n,
    input  wire [2:0]                  mode_sel,
    input  wire signed [DATA_BITS-1:0] din,
    input  wire                        din_valid,
    output wire                        din_ready,
    output reg  signed [DATA_BITS-1:0] dout,
    output reg                         dout_valid
);

    localparam ACC_BITS = DATA_BITS + COEFF_BITS + 8;

    localparam S1_MAX_TAPS = 43;
    localparam S2_MAX_TAPS = 9;
    localparam S3_MAX_TAPS = 9;
    localparam S4_MAX_TAPS = 5;

    localparam ST_IDLE    = 4'd0;
    localparam ST_S1_MAC  = 4'd1;
    localparam ST_S2_LOAD = 4'd2;
    localparam ST_S2_MAC  = 4'd3;
    localparam ST_S3_LOAD = 4'd4;
    localparam ST_S3_MAC  = 4'd5;
    localparam ST_S4_LOAD = 4'd6;
    localparam ST_S4_MAC  = 4'd7;
    localparam ST_OUT     = 4'd8;

    localparam STAGE_1 = 2'd0;
    localparam STAGE_2 = 2'd1;
    localparam STAGE_3 = 2'd2;
    localparam STAGE_4 = 2'd3;

    reg [3:0] state;
    reg [2:0] mode_latched;
    reg       phase1;
    reg       phase2;
    reg       phase3;
    reg [3:0] phase4;
    reg [6:0] tap_idx;

    reg signed [ACC_BITS-1:0] mac_acc;
    reg signed [DATA_BITS-1:0] mac_sample_pipe;
    reg                         mac_pipe_valid;
    reg                         mac_pipe_last;
    reg                         issue_done;

    reg signed [DATA_BITS-1:0] pending_stage1_sample;
    reg signed [DATA_BITS-1:0] pending_stage2_sample;
    reg signed [DATA_BITS-1:0] pending_stage3_sample;
    reg signed [DATA_BITS-1:0] pending_output;

    reg signed [DATA_BITS-1:0] stage1_shift [0:S1_MAX_TAPS-1];
    reg signed [DATA_BITS-1:0] stage2_shift [0:S2_MAX_TAPS-1];
    reg signed [DATA_BITS-1:0] stage3_shift [0:S3_MAX_TAPS-1];
    reg signed [DATA_BITS-1:0] stage4_shift [0:S4_MAX_TAPS-1];

    reg signed [DATA_BITS-1:0] mac_issue_sample;
    reg [8:0]                  mac_issue_coeff_addr;
    reg [8:0]                  coefficient_index;
    reg [1:0]                  coefficient_stage;
    reg [3:0]                  coefficient_phase;

    wire signed [COEFF_BITS-1:0] coeff_rom_data;
    wire signed [DATA_BITS+COEFF_BITS-1:0] multiply_result;
    wire signed [ACC_BITS-1:0] mac_term;
    wire signed [ACC_BITS-1:0] mac_sum;
    wire                       in_mac_state;
    wire [6:0]                 active_tap_count;

    integer idx;

    assign din_ready = (state == ST_IDLE);
    assign in_mac_state = (state == ST_S1_MAC) || (state == ST_S2_MAC) ||
                          (state == ST_S3_MAC) || (state == ST_S4_MAC);
    assign active_tap_count = taps_for_phase(
        mode_latched, coefficient_stage, coefficient_phase
    );

    shared_cascade_coeff_rom u_coeff_rom (
        .clk(clk),
        .addr(mac_issue_coeff_addr),
        .data(coeff_rom_data)
    );

    assign multiply_result = mac_sample_pipe * coeff_rom_data;
    assign mac_term = {
        {(ACC_BITS-(DATA_BITS+COEFF_BITS)){multiply_result[DATA_BITS+COEFF_BITS-1]}},
        multiply_result
    };
    assign mac_sum = mac_acc + mac_term;

    function automatic [2:0] sanitize_mode;
        input [2:0] raw_mode;
        begin
            sanitize_mode = (raw_mode <= 3'd5) ? raw_mode : 3'd5;
        end
    endfunction

    function automatic [1:0] target_stage;
        input [2:0] mode;
        begin
            case (mode)
                3'd0, 3'd3: target_stage = STAGE_2;
                3'd1, 3'd4: target_stage = STAGE_3;
                default:    target_stage = STAGE_4;
            endcase
        end
    endfunction

    function automatic [8:0] coefficient_count;
        input [2:0] mode;
        input [1:0] stage_id;
        begin
            if (mode <= 3'd2) begin
                case (stage_id)
                    STAGE_1: coefficient_count = 9'd85;
                    STAGE_2: coefficient_count = 9'd17;
                    STAGE_3: coefficient_count = 9'd17;
                    default: coefficient_count = 9'd69;
                endcase
            end else begin
                case (stage_id)
                    STAGE_1: coefficient_count = 9'd47;
                    STAGE_2: coefficient_count = 9'd17;
                    STAGE_3: coefficient_count = 9'd17;
                    default: coefficient_count = 9'd69;
                endcase
            end
        end
    endfunction

    function automatic [8:0] coefficient_base;
        input [2:0] mode;
        input [1:0] stage_id;
        begin
            if (mode <= 3'd2) begin
                case (stage_id)
                    STAGE_1: coefficient_base = 9'd0;
                    STAGE_2: coefficient_base = 9'd85;
                    STAGE_3: coefficient_base = 9'd102;
                    default: coefficient_base = 9'd119;
                endcase
            end else begin
                case (stage_id)
                    STAGE_1: coefficient_base = 9'd188;
                    STAGE_2: coefficient_base = 9'd235;
                    STAGE_3: coefficient_base = 9'd252;
                    default: coefficient_base = 9'd269;
                endcase
            end
        end
    endfunction

    function automatic [6:0] taps_for_phase;
        input [2:0] mode;
        input [1:0] stage_id;
        input [3:0] phase;
        reg [8:0] count;
        begin
            count = coefficient_count(mode, stage_id);
            if (stage_id == STAGE_4)
                taps_for_phase = ((count - 9'd1 - {5'd0, phase}) >> 4) + 7'd1;
            else if (phase[0])
                taps_for_phase = count[8:1];
            else
                taps_for_phase = (count + 9'd1) >> 1;
        end
    endfunction

    function automatic signed [DATA_BITS-1:0] quantize_acc;
        input signed [ACC_BITS-1:0] acc_in;
        reg signed [ACC_BITS-1:0] rounded;
        reg signed [ACC_BITS-1:0] shifted;
        begin
            rounded = acc_in + (1 <<< 16);
            shifted = rounded >>> 17;
            if (shifted > $signed({1'b0, {(DATA_BITS-1){1'b1}}}))
                quantize_acc = {1'b0, {(DATA_BITS-1){1'b1}}};
            else if (shifted < $signed({1'b1, {(DATA_BITS-1){1'b0}}}))
                quantize_acc = {1'b1, {(DATA_BITS-1){1'b0}}};
            else
                quantize_acc = shifted[DATA_BITS-1:0];
        end
    endfunction

    always @* begin
        mac_issue_sample = {DATA_BITS{1'b0}};
        coefficient_stage = STAGE_1;
        coefficient_phase = 4'd0;
        coefficient_index = 9'd0;

        case (state)
            ST_S1_MAC: begin
                mac_issue_sample = stage1_shift[tap_idx];
                coefficient_stage = STAGE_1;
                coefficient_phase = {3'd0, phase1};
                coefficient_index = ({2'd0, tap_idx} << 1) + phase1;
            end
            ST_S2_MAC: begin
                mac_issue_sample = stage2_shift[tap_idx];
                coefficient_stage = STAGE_2;
                coefficient_phase = {3'd0, phase2};
                coefficient_index = ({2'd0, tap_idx} << 1) + phase2;
            end
            ST_S3_MAC: begin
                mac_issue_sample = stage3_shift[tap_idx];
                coefficient_stage = STAGE_3;
                coefficient_phase = {3'd0, phase3};
                coefficient_index = ({2'd0, tap_idx} << 1) + phase3;
            end
            ST_S4_MAC: begin
                mac_issue_sample = stage4_shift[tap_idx];
                coefficient_stage = STAGE_4;
                coefficient_phase = phase4;
                coefficient_index = ({2'd0, tap_idx} << 4) + phase4;
            end
            default: begin
                mac_issue_sample = {DATA_BITS{1'b0}};
            end
        endcase

        mac_issue_coeff_addr = coefficient_base(mode_latched, coefficient_stage) +
                               coefficient_index;
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            state <= ST_IDLE;
            mode_latched <= 3'd5;
            phase1 <= 1'b0;
            phase2 <= 1'b0;
            phase3 <= 1'b0;
            phase4 <= 4'd0;
            tap_idx <= 7'd0;
            mac_acc <= {ACC_BITS{1'b0}};
            mac_sample_pipe <= {DATA_BITS{1'b0}};
            mac_pipe_valid <= 1'b0;
            mac_pipe_last <= 1'b0;
            issue_done <= 1'b0;
            pending_stage1_sample <= {DATA_BITS{1'b0}};
            pending_stage2_sample <= {DATA_BITS{1'b0}};
            pending_stage3_sample <= {DATA_BITS{1'b0}};
            pending_output <= {DATA_BITS{1'b0}};
            dout <= {DATA_BITS{1'b0}};
            dout_valid <= 1'b0;
            for (idx = 0; idx < S1_MAX_TAPS; idx = idx + 1)
                stage1_shift[idx] <= {DATA_BITS{1'b0}};
            for (idx = 0; idx < S2_MAX_TAPS; idx = idx + 1)
                stage2_shift[idx] <= {DATA_BITS{1'b0}};
            for (idx = 0; idx < S3_MAX_TAPS; idx = idx + 1)
                stage3_shift[idx] <= {DATA_BITS{1'b0}};
            for (idx = 0; idx < S4_MAX_TAPS; idx = idx + 1)
                stage4_shift[idx] <= {DATA_BITS{1'b0}};
        end else begin
            dout_valid <= 1'b0;

            if (in_mac_state) begin
                if (!issue_done) begin
                    mac_sample_pipe <= mac_issue_sample;
                    mac_pipe_valid <= 1'b1;
                    mac_pipe_last <= (tap_idx == active_tap_count - 7'd1);
                    if (tap_idx == active_tap_count - 7'd1)
                        issue_done <= 1'b1;
                    else
                        tap_idx <= tap_idx + 7'd1;
                end else begin
                    mac_pipe_valid <= 1'b0;
                end

                if (mac_pipe_valid) begin
                    if (mac_pipe_last) begin
                        case (state)
                            ST_S1_MAC: begin
                                pending_stage1_sample <= quantize_acc(mac_sum);
                                state <= ST_S2_LOAD;
                            end
                            ST_S2_MAC: begin
                                if (target_stage(mode_latched) == STAGE_2) begin
                                    pending_output <= quantize_acc(mac_sum);
                                    state <= ST_OUT;
                                end else begin
                                    pending_stage2_sample <= quantize_acc(mac_sum);
                                    state <= ST_S3_LOAD;
                                end
                            end
                            ST_S3_MAC: begin
                                if (target_stage(mode_latched) == STAGE_3) begin
                                    pending_output <= quantize_acc(mac_sum);
                                    state <= ST_OUT;
                                end else begin
                                    pending_stage3_sample <= quantize_acc(mac_sum);
                                    state <= ST_S4_LOAD;
                                end
                            end
                            default: begin
                                pending_output <= quantize_acc(mac_sum);
                                state <= ST_OUT;
                            end
                        endcase
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        mac_pipe_valid <= 1'b0;
                        mac_pipe_last <= 1'b0;
                        issue_done <= 1'b0;
                    end else begin
                        mac_acc <= mac_sum;
                    end
                end
            end else begin
                mac_pipe_valid <= 1'b0;
                mac_pipe_last <= 1'b0;
                issue_done <= 1'b0;

                case (state)
                    ST_IDLE: begin
                        if (din_valid) begin
                            mode_latched <= sanitize_mode(mode_sel);
                            stage1_shift[0] <= din;
                            for (idx = 1; idx < S1_MAX_TAPS; idx = idx + 1)
                                stage1_shift[idx] <= stage1_shift[idx-1];
                            phase1 <= 1'b0;
                            phase2 <= 1'b0;
                            phase3 <= 1'b0;
                            phase4 <= 4'd0;
                            tap_idx <= 7'd0;
                            mac_acc <= {ACC_BITS{1'b0}};
                            state <= ST_S1_MAC;
                        end
                    end

                    ST_S2_LOAD: begin
                        stage2_shift[0] <= pending_stage1_sample;
                        for (idx = 1; idx < S2_MAX_TAPS; idx = idx + 1)
                            stage2_shift[idx] <= stage2_shift[idx-1];
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S2_MAC;
                    end

                    ST_S3_LOAD: begin
                        stage3_shift[0] <= pending_stage2_sample;
                        for (idx = 1; idx < S3_MAX_TAPS; idx = idx + 1)
                            stage3_shift[idx] <= stage3_shift[idx-1];
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_MAC;
                    end

                    ST_S4_LOAD: begin
                        stage4_shift[0] <= pending_stage3_sample;
                        for (idx = 1; idx < S4_MAX_TAPS; idx = idx + 1)
                            stage4_shift[idx] <= stage4_shift[idx-1];
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S4_MAC;
                    end

                    ST_OUT: begin
                        dout <= pending_output;
                        dout_valid <= 1'b1;
                        case (target_stage(mode_latched))
                            STAGE_2: begin
                                if (!phase2) begin
                                    phase2 <= 1'b1;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S2_MAC;
                                end else if (!phase1) begin
                                    phase1 <= 1'b1;
                                    phase2 <= 1'b0;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S1_MAC;
                                end else begin
                                    state <= ST_IDLE;
                                end
                            end

                            STAGE_3: begin
                                if (!phase3) begin
                                    phase3 <= 1'b1;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S3_MAC;
                                end else if (!phase2) begin
                                    phase2 <= 1'b1;
                                    phase3 <= 1'b0;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S2_MAC;
                                end else if (!phase1) begin
                                    phase1 <= 1'b1;
                                    phase2 <= 1'b0;
                                    phase3 <= 1'b0;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S1_MAC;
                                end else begin
                                    state <= ST_IDLE;
                                end
                            end

                            default: begin
                                if (phase4 < 4'd15) begin
                                    phase4 <= phase4 + 4'd1;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S4_MAC;
                                end else if (!phase3) begin
                                    phase3 <= 1'b1;
                                    phase4 <= 4'd0;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S3_MAC;
                                end else if (!phase2) begin
                                    phase2 <= 1'b1;
                                    phase3 <= 1'b0;
                                    phase4 <= 4'd0;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S2_MAC;
                                end else if (!phase1) begin
                                    phase1 <= 1'b1;
                                    phase2 <= 1'b0;
                                    phase3 <= 1'b0;
                                    phase4 <= 4'd0;
                                    tap_idx <= 7'd0;
                                    mac_acc <= {ACC_BITS{1'b0}};
                                    state <= ST_S1_MAC;
                                end else begin
                                    state <= ST_IDLE;
                                end
                            end
                        endcase
                    end

                    default: state <= ST_IDLE;
                endcase
            end
        end
    end

endmodule
