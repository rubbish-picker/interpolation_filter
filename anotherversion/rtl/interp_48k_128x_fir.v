`timescale 1ns/1ps

//==============================================================================
// 48.0kHz -> 6.1440MHz fixed 128x interpolator
// Resource-priority implementation:
//   stage1: 2x linear-phase/polyphase FIR
//   stage2: 2x linear-phase/polyphase FIR
//   stage3: 32x polyphase FIR
// Single sequential MAC reused across all phases/stages.
// Auto-generated from MATLAB coefficient exports.
//==============================================================================

module interp_48k_128x_fir #(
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
    localparam S3_MAX_TAPS = 5;
    localparam S3_PHASES   = 32;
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
            0: s3_taps = 7'd5;
            1: s3_taps = 7'd5;
            2: s3_taps = 7'd5;
            3: s3_taps = 7'd5;
            4: s3_taps = 7'd5;
            5: s3_taps = 7'd5;
            6: s3_taps = 7'd5;
            7: s3_taps = 7'd5;
            8: s3_taps = 7'd5;
            9: s3_taps = 7'd5;
            10: s3_taps = 7'd5;
            11: s3_taps = 7'd5;
            12: s3_taps = 7'd5;
            13: s3_taps = 7'd5;
            14: s3_taps = 7'd5;
            15: s3_taps = 7'd5;
            16: s3_taps = 7'd5;
            17: s3_taps = 7'd5;
            18: s3_taps = 7'd5;
            19: s3_taps = 7'd5;
            20: s3_taps = 7'd5;
            21: s3_taps = 7'd5;
            22: s3_taps = 7'd5;
            23: s3_taps = 7'd5;
            24: s3_taps = 7'd5;
            25: s3_taps = 7'd5;
            26: s3_taps = 7'd5;
            27: s3_taps = 7'd5;
            28: s3_taps = 7'd5;
            29: s3_taps = 7'd5;
            30: s3_taps = 7'd5;
            31: s3_taps = 7'd4;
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
                        0: coeff=-18'sd4;
                        1: coeff=-18'sd274;
                        2: coeff=18'sd2459;
                        3: coeff=18'sd2182;
                        4: coeff=-18'sd270;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                1: begin
                    case (tap)
                        0: coeff=-18'sd6;
                        1: coeff=-18'sd271;
                        2: coeff=18'sd2592;
                        3: coeff=18'sd2041;
                        4: coeff=-18'sd264;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                2: begin
                    case (tap)
                        0: coeff=-18'sd5;
                        1: coeff=-18'sd265;
                        2: coeff=18'sd2722;
                        3: coeff=18'sd1898;
                        4: coeff=-18'sd256;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                3: begin
                    case (tap)
                        0: coeff=-18'sd9;
                        1: coeff=-18'sd254;
                        2: coeff=18'sd2845;
                        3: coeff=18'sd1756;
                        4: coeff=-18'sd246;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                4: begin
                    case (tap)
                        0: coeff=-18'sd10;
                        1: coeff=-18'sd239;
                        2: coeff=18'sd2963;
                        3: coeff=18'sd1615;
                        4: coeff=-18'sd234;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                5: begin
                    case (tap)
                        0: coeff=-18'sd15;
                        1: coeff=-18'sd219;
                        2: coeff=18'sd3073;
                        3: coeff=18'sd1475;
                        4: coeff=-18'sd222;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                6: begin
                    case (tap)
                        0: coeff=-18'sd18;
                        1: coeff=-18'sd194;
                        2: coeff=18'sd3176;
                        3: coeff=18'sd1338;
                        4: coeff=-18'sd208;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                7: begin
                    case (tap)
                        0: coeff=-18'sd23;
                        1: coeff=-18'sd163;
                        2: coeff=18'sd3270;
                        3: coeff=18'sd1204;
                        4: coeff=-18'sd194;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                8: begin
                    case (tap)
                        0: coeff=-18'sd28;
                        1: coeff=-18'sd127;
                        2: coeff=18'sd3354;
                        3: coeff=18'sd1074;
                        4: coeff=-18'sd180;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                9: begin
                    case (tap)
                        0: coeff=-18'sd34;
                        1: coeff=-18'sd84;
                        2: coeff=18'sd3429;
                        3: coeff=18'sd948;
                        4: coeff=-18'sd166;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                10: begin
                    case (tap)
                        0: coeff=-18'sd40;
                        1: coeff=-18'sd35;
                        2: coeff=18'sd3493;
                        3: coeff=18'sd827;
                        4: coeff=-18'sd151;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                11: begin
                    case (tap)
                        0: coeff=-18'sd48;
                        1: coeff=18'sd21;
                        2: coeff=18'sd3547;
                        3: coeff=18'sd712;
                        4: coeff=-18'sd137;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                12: begin
                    case (tap)
                        0: coeff=-18'sd56;
                        1: coeff=18'sd84;
                        2: coeff=18'sd3588;
                        3: coeff=18'sd603;
                        4: coeff=-18'sd124;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                13: begin
                    case (tap)
                        0: coeff=-18'sd66;
                        1: coeff=18'sd153;
                        2: coeff=18'sd3619;
                        3: coeff=18'sd499;
                        4: coeff=-18'sd111;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                14: begin
                    case (tap)
                        0: coeff=-18'sd76;
                        1: coeff=18'sd229;
                        2: coeff=18'sd3637;
                        3: coeff=18'sd403;
                        4: coeff=-18'sd98;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                15: begin
                    case (tap)
                        0: coeff=-18'sd87;
                        1: coeff=18'sd313;
                        2: coeff=18'sd3643;
                        3: coeff=18'sd313;
                        4: coeff=-18'sd87;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                16: begin
                    case (tap)
                        0: coeff=-18'sd98;
                        1: coeff=18'sd403;
                        2: coeff=18'sd3637;
                        3: coeff=18'sd229;
                        4: coeff=-18'sd76;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                17: begin
                    case (tap)
                        0: coeff=-18'sd111;
                        1: coeff=18'sd499;
                        2: coeff=18'sd3619;
                        3: coeff=18'sd153;
                        4: coeff=-18'sd66;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                18: begin
                    case (tap)
                        0: coeff=-18'sd124;
                        1: coeff=18'sd603;
                        2: coeff=18'sd3588;
                        3: coeff=18'sd84;
                        4: coeff=-18'sd56;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                19: begin
                    case (tap)
                        0: coeff=-18'sd137;
                        1: coeff=18'sd712;
                        2: coeff=18'sd3547;
                        3: coeff=18'sd21;
                        4: coeff=-18'sd48;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                20: begin
                    case (tap)
                        0: coeff=-18'sd151;
                        1: coeff=18'sd827;
                        2: coeff=18'sd3493;
                        3: coeff=-18'sd35;
                        4: coeff=-18'sd40;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                21: begin
                    case (tap)
                        0: coeff=-18'sd166;
                        1: coeff=18'sd948;
                        2: coeff=18'sd3429;
                        3: coeff=-18'sd84;
                        4: coeff=-18'sd34;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                22: begin
                    case (tap)
                        0: coeff=-18'sd180;
                        1: coeff=18'sd1074;
                        2: coeff=18'sd3354;
                        3: coeff=-18'sd127;
                        4: coeff=-18'sd28;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                23: begin
                    case (tap)
                        0: coeff=-18'sd194;
                        1: coeff=18'sd1204;
                        2: coeff=18'sd3270;
                        3: coeff=-18'sd163;
                        4: coeff=-18'sd23;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                24: begin
                    case (tap)
                        0: coeff=-18'sd208;
                        1: coeff=18'sd1338;
                        2: coeff=18'sd3176;
                        3: coeff=-18'sd194;
                        4: coeff=-18'sd18;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                25: begin
                    case (tap)
                        0: coeff=-18'sd222;
                        1: coeff=18'sd1475;
                        2: coeff=18'sd3073;
                        3: coeff=-18'sd219;
                        4: coeff=-18'sd15;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                26: begin
                    case (tap)
                        0: coeff=-18'sd234;
                        1: coeff=18'sd1615;
                        2: coeff=18'sd2963;
                        3: coeff=-18'sd239;
                        4: coeff=-18'sd10;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                27: begin
                    case (tap)
                        0: coeff=-18'sd246;
                        1: coeff=18'sd1756;
                        2: coeff=18'sd2845;
                        3: coeff=-18'sd254;
                        4: coeff=-18'sd9;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                28: begin
                    case (tap)
                        0: coeff=-18'sd256;
                        1: coeff=18'sd1898;
                        2: coeff=18'sd2722;
                        3: coeff=-18'sd265;
                        4: coeff=-18'sd5;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                29: begin
                    case (tap)
                        0: coeff=-18'sd264;
                        1: coeff=18'sd2041;
                        2: coeff=18'sd2592;
                        3: coeff=-18'sd271;
                        4: coeff=-18'sd6;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                30: begin
                    case (tap)
                        0: coeff=-18'sd270;
                        1: coeff=18'sd2182;
                        2: coeff=18'sd2459;
                        3: coeff=-18'sd274;
                        4: coeff=-18'sd4;
                        default: coeff={COEFF_BITS{1'b0}};
                    endcase
                end
                31: begin
                    case (tap)
                        0: coeff=-18'sd273;
                        1: coeff=18'sd2322;
                        2: coeff=18'sd2322;
                        3: coeff=-18'sd273;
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
