`timescale 1ns/1ps

//==============================================================================
// 44.1kHz -> 0.1764MHz fixed 4x interpolator
// Resource-priority implementation:
//   stage1: 2x linear-phase/polyphase FIR
//   stage2: 2x linear-phase/polyphase FIR
//   stage3: identity/bypass final stage
// Single sequential MAC reused across all phases/stages.
// Auto-generated from MATLAB coefficient exports.
//==============================================================================

module interp_44k1_4x_fir #(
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
    localparam S1_E_TAPS   = 42;
    localparam S1_O_TAPS   = 41;
    localparam S2_E_TAPS   = 9;
    localparam S2_O_TAPS   = 8;
    localparam S3_MAX_TAPS = 1;
    localparam S3_PHASES   = 1;
    localparam S3_BYPASS   = 1;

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

    reg signed [DATA_BITS-1:0] stage1_shift [0:S1_E_TAPS-1];
    reg signed [DATA_BITS-1:0] stage2_shift [0:S2_E_TAPS-1];
    reg signed [DATA_BITS-1:0] stage3_shift [0:S3_MAX_TAPS-1];

    integer idx;

    assign din_ready = (state == ST_IDLE);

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
            0: s3_taps = 7'd1;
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
                    0: coeff=-18'sd28;
                    1: coeff=-18'sd37;
                    2: coeff=18'sd54;
                    3: coeff=-18'sd87;
                    4: coeff=18'sd136;
                    5: coeff=-18'sd201;
                    6: coeff=18'sd286;
                    7: coeff=-18'sd394;
                    8: coeff=18'sd530;
                    9: coeff=-18'sd699;
                    10: coeff=18'sd909;
                    11: coeff=-18'sd1168;
                    12: coeff=18'sd1490;
                    13: coeff=-18'sd1893;
                    14: coeff=18'sd2410;
                    15: coeff=-18'sd3094;
                    16: coeff=18'sd4048;
                    17: coeff=-18'sd5493;
                    18: coeff=18'sd8005;
                    19: coeff=-18'sd13701;
                    20: coeff=18'sd41653;
                    21: coeff=18'sd41653;
                    22: coeff=-18'sd13701;
                    23: coeff=18'sd8005;
                    24: coeff=-18'sd5493;
                    25: coeff=18'sd4048;
                    26: coeff=-18'sd3094;
                    27: coeff=18'sd2410;
                    28: coeff=-18'sd1893;
                    29: coeff=18'sd1490;
                    30: coeff=-18'sd1168;
                    31: coeff=18'sd909;
                    32: coeff=-18'sd699;
                    33: coeff=18'sd530;
                    34: coeff=-18'sd394;
                    35: coeff=18'sd286;
                    36: coeff=-18'sd201;
                    37: coeff=18'sd136;
                    38: coeff=-18'sd87;
                    39: coeff=18'sd54;
                    40: coeff=-18'sd37;
                    41: coeff=-18'sd28;
                    default: coeff={COEFF_BITS{1'b0}};
                endcase
            end else begin
                case (tap)
                    0: coeff=-18'sd76;
                    1: coeff=18'sd63;
                    2: coeff=-18'sd86;
                    3: coeff=18'sd115;
                    4: coeff=-18'sd148;
                    5: coeff=18'sd185;
                    6: coeff=-18'sd226;
                    7: coeff=18'sd270;
                    8: coeff=-18'sd318;
                    9: coeff=18'sd367;
                    10: coeff=-18'sd417;
                    11: coeff=18'sd467;
                    12: coeff=-18'sd516;
                    13: coeff=18'sd563;
                    14: coeff=-18'sd606;
                    15: coeff=18'sd645;
                    16: coeff=-18'sd678;
                    17: coeff=18'sd705;
                    18: coeff=-18'sd725;
                    19: coeff=18'sd737;
                    20: coeff=18'sd64795;
                    21: coeff=18'sd737;
                    22: coeff=-18'sd725;
                    23: coeff=18'sd705;
                    24: coeff=-18'sd678;
                    25: coeff=18'sd645;
                    26: coeff=-18'sd606;
                    27: coeff=18'sd563;
                    28: coeff=-18'sd516;
                    29: coeff=18'sd467;
                    30: coeff=-18'sd417;
                    31: coeff=18'sd367;
                    32: coeff=-18'sd318;
                    33: coeff=18'sd270;
                    34: coeff=-18'sd226;
                    35: coeff=18'sd185;
                    36: coeff=-18'sd148;
                    37: coeff=18'sd115;
                    38: coeff=-18'sd86;
                    39: coeff=18'sd63;
                    40: coeff=-18'sd76;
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
                    0: coeff=-18'sd177;
                    1: coeff=18'sd810;
                    2: coeff=-18'sd1969;
                    3: coeff=18'sd3196;
                    4: coeff=18'sd61804;
                    5: coeff=18'sd3196;
                    6: coeff=-18'sd1969;
                    7: coeff=18'sd810;
                    8: coeff=-18'sd177;
                    default: coeff={COEFF_BITS{1'b0}};
                endcase
            end else begin
                case (tap)
                    0: coeff=-18'sd399;
                    1: coeff=18'sd2452;
                    2: coeff=-18'sd9176;
                    3: coeff=18'sd39884;
                    4: coeff=18'sd39884;
                    5: coeff=-18'sd9176;
                    6: coeff=18'sd2452;
                    7: coeff=-18'sd399;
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
                        0: coeff=18'sd0;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                default: coeff={COEFF_BITS{1'b0}};
            endcase
            s3_coeff = coeff;
        end
    endfunction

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
                        pending_stage1_sample <= quantize_acc(mac_acc + stage1_shift[tap_idx] * s1_coeff(s1_sel, tap_idx));
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S2_LOAD;
                    end else begin
                        mac_acc <= mac_acc + stage1_shift[tap_idx] * s1_coeff(s1_sel, tap_idx);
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
                        pending_stage2_sample <= quantize_acc(mac_acc + stage2_shift[tap_idx] * s2_coeff(s2_sel, tap_idx));
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_LOAD;
                    end else begin
                        mac_acc <= mac_acc + stage2_shift[tap_idx] * s2_coeff(s2_sel, tap_idx);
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
                        pending_output <= quantize_acc(mac_acc + stage3_shift[tap_idx] * s3_coeff(phase_idx, tap_idx));
                        tap_idx <= 7'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_OUT;
                    end else begin
                        mac_acc <= mac_acc + stage3_shift[tap_idx] * s3_coeff(phase_idx, tap_idx);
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
