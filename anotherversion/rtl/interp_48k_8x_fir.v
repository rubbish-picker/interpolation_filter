`timescale 1ns/1ps

//==============================================================================
// 48.0kHz -> 0.3840MHz fixed 8x interpolator
// Resource-priority implementation:
//   stage1: 2x linear-phase/polyphase FIR
//   stage2: 2x linear-phase/polyphase FIR
//   stage3: 2x polyphase FIR
// Single sequential MAC reused across all phases/stages.
// Auto-generated from MATLAB coefficient exports.
//==============================================================================

module interp_48k_8x_fir #(
    parameter DATA_BITS  = 24,
    parameter COEFF_BITS = 18
) (
    input  wire                        clk,
    input  wire                        rst_n,
    input  wire signed [DATA_BITS-1:0] din,
    input  wire                        din_valid,
    output wire                        din_ready,
    output reg  signed [DATA_BITS-1:0] dout,
    output reg                         dout_valid
);

    localparam ACC_BITS    = DATA_BITS + COEFF_BITS + 8;
    localparam S1_E_TAPS   = 24;
    localparam S1_O_TAPS   = 23;
    localparam S2_E_TAPS   = 9;
    localparam S2_O_TAPS   = 8;
    localparam S3_MAX_TAPS = 9;
    localparam S3_PHASES   = 2;
    localparam S3_BYPASS   = 0;

    localparam ST_IDLE    = 3'd0;
    localparam ST_S1_MAC  = 3'd1;
    localparam ST_S2_LOAD = 3'd2;
    localparam ST_S2_MAC  = 3'd3;
    localparam ST_S3_LOAD = 3'd4;
    localparam ST_S3_MAC  = 3'd5;
    localparam ST_S3_OUT  = 3'd6;

    reg [2:0] state;
    reg       s1_sel;
    reg       s2_sel;
    reg [6:0] phase_idx;
    reg [6:0] tap_idx;

    reg signed [ACC_BITS-1:0]  mac_acc;
    reg signed [DATA_BITS-1:0] pending_stage1_sample;
    reg signed [DATA_BITS-1:0] pending_stage2_sample;
    reg signed [DATA_BITS-1:0] pending_output;
    reg signed [DATA_BITS-1:0] mac_sample_sel;
    reg signed [COEFF_BITS-1:0] mac_coeff_sel;

    reg signed [DATA_BITS-1:0] stage1_shift [0:S1_E_TAPS-1];
    reg signed [DATA_BITS-1:0] stage2_shift [0:S2_E_TAPS-1];
    reg signed [DATA_BITS-1:0] stage3_shift [0:S3_MAX_TAPS-1];

    integer idx;

    assign din_ready = (state == ST_IDLE);
    wire signed [ACC_BITS-1:0] mac_term;
    assign mac_term = mac_sample_sel * mac_coeff_sel;

    function automatic signed [DATA_BITS-1:0] quantize_acc;
        input signed [ACC_BITS-1:0] acc_in;
        reg   signed [ACC_BITS-1:0] rounded;
        reg   signed [ACC_BITS-1:0] shifted;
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

    function automatic [6:0] s1_taps;
        input sel;
        begin
            s1_taps = sel ? S1_O_TAPS : S1_E_TAPS;
        end
    endfunction

    function automatic [6:0] s2_taps;
        input sel;
        begin
            s2_taps = sel ? S2_O_TAPS : S2_E_TAPS;
        end
    endfunction

    function automatic [6:0] s3_taps;
        input [6:0] phase;
        begin
            case (phase)
            0: s3_taps = 7'd9;
            1: s3_taps = 7'd8;
            default: s3_taps = 7'd0;
            endcase
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s1_coeff;
        input sel;
        input [6:0] tap;
        reg signed [COEFF_BITS-1:0] coeff;
        begin
            coeff = {COEFF_BITS{1'b0}};
            if (!sel) begin
                case (tap)
                    0: coeff=18'sd12;
                    1: coeff=18'sd90;
                    2: coeff=-18'sd203;
                    3: coeff=18'sd408;
                    4: coeff=-18'sd732;
                    5: coeff=18'sd1219;
                    6: coeff=-18'sd1932;
                    7: coeff=18'sd2978;
                    8: coeff=-18'sd4579;
                    9: coeff=18'sd7306;
                    10: coeff=-18'sd13262;
                    11: coeff=18'sd41503;
                    12: coeff=18'sd41503;
                    13: coeff=-18'sd13262;
                    14: coeff=18'sd7306;
                    15: coeff=-18'sd4579;
                    16: coeff=18'sd2978;
                    17: coeff=-18'sd1932;
                    18: coeff=18'sd1219;
                    19: coeff=-18'sd732;
                    20: coeff=18'sd408;
                    21: coeff=-18'sd203;
                    22: coeff=18'sd90;
                    23: coeff=18'sd12;
                    default: coeff={COEFF_BITS{1'b0}};
                endcase
            end else begin
                case (tap)
                    0: coeff=18'sd96;
                    1: coeff=-18'sd135;
                    2: coeff=18'sd220;
                    3: coeff=-18'sd326;
                    4: coeff=18'sd449;
                    5: coeff=-18'sd585;
                    6: coeff=18'sd724;
                    7: coeff=-18'sd858;
                    8: coeff=18'sd975;
                    9: coeff=-18'sd1067;
                    10: coeff=18'sd1126;
                    11: coeff=18'sd64390;
                    12: coeff=18'sd1126;
                    13: coeff=-18'sd1067;
                    14: coeff=18'sd975;
                    15: coeff=-18'sd858;
                    16: coeff=18'sd724;
                    17: coeff=-18'sd585;
                    18: coeff=18'sd449;
                    19: coeff=-18'sd326;
                    20: coeff=18'sd220;
                    21: coeff=-18'sd135;
                    22: coeff=18'sd96;
                    default: coeff={COEFF_BITS{1'b0}};
                endcase
            end
            s1_coeff = coeff;
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s2_coeff;
        input sel;
        input [6:0] tap;
        reg signed [COEFF_BITS-1:0] coeff;
        begin
            coeff = {COEFF_BITS{1'b0}};
            if (!sel) begin
                case (tap)
                    0: coeff=-18'sd138;
                    1: coeff=18'sd696;
                    2: coeff=-18'sd1792;
                    3: coeff=18'sd3002;
                    4: coeff=18'sd61995;
                    5: coeff=18'sd3002;
                    6: coeff=-18'sd1792;
                    7: coeff=18'sd696;
                    8: coeff=-18'sd138;
                    default: coeff={COEFF_BITS{1'b0}};
                endcase
            end else begin
                case (tap)
                    0: coeff=-18'sd344;
                    1: coeff=18'sd2289;
                    2: coeff=-18'sd8960;
                    3: coeff=18'sd39781;
                    4: coeff=18'sd39781;
                    5: coeff=-18'sd8960;
                    6: coeff=18'sd2289;
                    7: coeff=-18'sd344;
                    default: coeff={COEFF_BITS{1'b0}};
                endcase
            end
            s2_coeff = coeff;
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s3_coeff;
        input [6:0] phase;
        input [6:0] tap;
        reg signed [COEFF_BITS-1:0] coeff;
        begin
            coeff = {COEFF_BITS{1'b0}};
            case (phase)
                0: begin
                    case (tap)
                        0: coeff=-18'sd71;
                        1: coeff=18'sd507;
                        2: coeff=-18'sd1644;
                        3: coeff=18'sd3141;
                        4: coeff=18'sd61668;
                        5: coeff=18'sd3141;
                        6: coeff=-18'sd1644;
                        7: coeff=18'sd507;
                        8: coeff=-18'sd71;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                1: begin
                    case (tap)
                        0: coeff=-18'sd193;
                        1: coeff=18'sd1725;
                        2: coeff=-18'sd8113;
                        3: coeff=18'sd39349;
                        4: coeff=18'sd39349;
                        5: coeff=-18'sd8113;
                        6: coeff=18'sd1725;
                        7: coeff=-18'sd193;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                default: coeff={COEFF_BITS{1'b0}};
            endcase
            s3_coeff = coeff;
        end
    endfunction

    always @* begin
        mac_sample_sel = {DATA_BITS{1'b0}};
        mac_coeff_sel  = {COEFF_BITS{1'b0}};

        case (state)
            ST_S1_MAC: begin
                mac_sample_sel = stage1_shift[tap_idx];
                mac_coeff_sel  = s1_coeff(s1_sel, tap_idx);
            end

            ST_S2_MAC: begin
                mac_sample_sel = stage2_shift[tap_idx];
                mac_coeff_sel  = s2_coeff(s2_sel, tap_idx);
            end

            ST_S3_MAC: begin
                mac_sample_sel = stage3_shift[tap_idx];
                mac_coeff_sel  = s3_coeff(phase_idx, tap_idx);
            end

            default: begin
                mac_sample_sel = {DATA_BITS{1'b0}};
                mac_coeff_sel  = {COEFF_BITS{1'b0}};
            end
        endcase
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            state <= ST_IDLE;
            s1_sel <= 1'b0;
            s2_sel <= 1'b0;
            phase_idx <= 7'd0;
            tap_idx <= 7'd0;
            mac_acc <= {ACC_BITS{1'b0}};
            pending_stage1_sample <= {DATA_BITS{1'b0}};
            pending_stage2_sample <= {DATA_BITS{1'b0}};
            pending_output <= {DATA_BITS{1'b0}};
            dout <= {DATA_BITS{1'b0}};
            dout_valid <= 1'b0;
            for (idx = 0; idx < S1_E_TAPS; idx = idx + 1)
                stage1_shift[idx] <= {DATA_BITS{1'b0}};
            for (idx = 0; idx < S2_E_TAPS; idx = idx + 1)
                stage2_shift[idx] <= {DATA_BITS{1'b0}};
            for (idx = 0; idx < S3_MAX_TAPS; idx = idx + 1)
                stage3_shift[idx] <= {DATA_BITS{1'b0}};
        end else begin
            dout_valid <= 1'b0;

            case (state)
                ST_IDLE: begin
                    if (din_valid) begin
                        stage1_shift[0] <= din;
                        for (idx = 1; idx < S1_E_TAPS; idx = idx + 1)
                            stage1_shift[idx] <= stage1_shift[idx-1];
                        s1_sel <= 1'b0;
                        s2_sel <= 1'b0;
                        phase_idx <= 7'd0;
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S1_MAC;
                    end
                end

                ST_S1_MAC: begin
                    if (tap_idx == s1_taps(s1_sel)-1) begin
                        pending_stage1_sample <= quantize_acc(mac_acc + mac_term);
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S2_LOAD;
                    end else begin
                        mac_acc <= mac_acc + mac_term;
                        tap_idx <= tap_idx + 7'd1;
                    end
                end

                ST_S2_LOAD: begin
                    stage2_shift[0] <= pending_stage1_sample;
                    for (idx = 1; idx < S2_E_TAPS; idx = idx + 1)
                        stage2_shift[idx] <= stage2_shift[idx-1];
                    s2_sel <= 1'b0;
                    tap_idx <= 7'd0;
                    mac_acc <= {ACC_BITS{1'b0}};
                    state <= ST_S2_MAC;
                end

                ST_S2_MAC: begin
                    if (tap_idx == s2_taps(s2_sel)-1) begin
                        pending_stage2_sample <= quantize_acc(mac_acc + mac_term);
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_LOAD;
                    end else begin
                        mac_acc <= mac_acc + mac_term;
                        tap_idx <= tap_idx + 7'd1;
                    end
                end

                ST_S3_LOAD: begin
                    if (S3_BYPASS) begin
                        phase_idx <= 7'd0;
                        pending_output <= pending_stage2_sample;
                        state <= ST_S3_OUT;
                    end else begin
                        stage3_shift[0] <= pending_stage2_sample;
                        for (idx = 1; idx < S3_MAX_TAPS; idx = idx + 1)
                            stage3_shift[idx] <= stage3_shift[idx-1];
                        phase_idx <= 7'd0;
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_MAC;
                    end
                end

                ST_S3_MAC: begin
                    if (tap_idx == s3_taps(phase_idx)-1) begin
                        pending_output <= quantize_acc(mac_acc + mac_term);
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_OUT;
                    end else begin
                        mac_acc <= mac_acc + mac_term;
                        tap_idx <= tap_idx + 7'd1;
                    end
                end

                ST_S3_OUT: begin
                    dout <= pending_output;
                    dout_valid <= 1'b1;
                    if (phase_idx < S3_PHASES-1) begin
                        phase_idx <= phase_idx + 7'd1;
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= S3_BYPASS ? ST_S3_OUT : ST_S3_MAC;
                    end else if (!s2_sel) begin
                        s2_sel <= 1'b1;
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S2_MAC;
                    end else if (!s1_sel) begin
                        s1_sel <= 1'b1;
                        tap_idx <= 7'd0;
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
