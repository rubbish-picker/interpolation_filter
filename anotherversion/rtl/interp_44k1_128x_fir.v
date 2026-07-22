`timescale 1ns/1ps

//==============================================================================
// 44.1kHz -> 5.6448MHz fixed 128x interpolator
// Resource-priority implementation:
//   stage1: 2x linear-phase FIR (85 taps)
//   stage2: 2x linear-phase FIR (17 taps)
//   stage3: 32x linear-phase FIR (163 taps, 32 polyphases)
// Each stage uses a sequential MAC reused across its taps/phases.
// The three stages are separate datapaths; synthesis currently uses 3 DSP48s.
//==============================================================================

module interp_44k1_128x_fir #(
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

    localparam ACC_BITS   = DATA_BITS + COEFF_BITS + 8;
    localparam S1_E_TAPS  = 43;
    localparam S1_O_TAPS  = 42;
    localparam S2_E_TAPS  = 9;
    localparam S2_O_TAPS  = 8;
    localparam S3_MAX_TAPS = 6;
    localparam S3_PHASES  = 32;

    localparam ST_IDLE    = 3'd0;
    localparam ST_S1_MAC  = 3'd1;
    localparam ST_S2_LOAD = 3'd2;
    localparam ST_S2_MAC  = 3'd3;
    localparam ST_S3_LOAD = 3'd4;
    localparam ST_S3_MAC  = 3'd5;
    localparam ST_S3_OUT  = 3'd6;

    reg [2:0] state;
    reg       s1_sel;      // 0: even, 1: odd
    reg       s2_sel;      // 0: even, 1: odd
    reg [5:0] phase_idx;   // 0..31
    reg [5:0] tap_idx;

    reg signed [ACC_BITS-1:0] mac_acc;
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

    function automatic [5:0] s1_taps;
        input sel;
        begin
            s1_taps = sel ? S1_O_TAPS : S1_E_TAPS;
        end
    endfunction

    function automatic [5:0] s2_taps;
        input sel;
        begin
            s2_taps = sel ? S2_O_TAPS : S2_E_TAPS;
        end
    endfunction

    function automatic [5:0] s3_taps;
        input [5:0] phase;
        begin
            if (phase <= 6'd2)
                s3_taps = 6;
            else
                s3_taps = 5;
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s1_coeff;
        input sel;
        input [5:0] tap;
        begin
            if (!sel) begin
                case (tap)
                    0: s1_coeff=18'sd19;      1: s1_coeff=-18'sd65;    2: s1_coeff=18'sd49;      3: s1_coeff=-18'sd77;
                    4: s1_coeff=18'sd99;      5: s1_coeff=-18'sd127;   6: s1_coeff=18'sd158;     7: s1_coeff=-18'sd192;
                    8: s1_coeff=18'sd228;     9: s1_coeff=-18'sd267;   10:s1_coeff=18'sd307;     11:s1_coeff=-18'sd348;
                    12:s1_coeff=18'sd389;     13:s1_coeff=-18'sd429;   14:s1_coeff=18'sd467;     15:s1_coeff=-18'sd502;
                    16:s1_coeff=18'sd534;     17:s1_coeff=-18'sd561;   18:s1_coeff=18'sd582;     19:s1_coeff=-18'sd598;
                    20:s1_coeff=18'sd608;     21:s1_coeff=18'sd64925;  22:s1_coeff=18'sd608;     23:s1_coeff=-18'sd598;
                    24:s1_coeff=18'sd582;     25:s1_coeff=-18'sd561;   26:s1_coeff=18'sd534;     27:s1_coeff=-18'sd502;
                    28:s1_coeff=18'sd467;     29:s1_coeff=-18'sd429;   30:s1_coeff=18'sd389;     31:s1_coeff=-18'sd348;
                    32:s1_coeff=18'sd307;     33:s1_coeff=-18'sd267;   34:s1_coeff=18'sd228;     35:s1_coeff=-18'sd192;
                    36:s1_coeff=18'sd158;     37:s1_coeff=-18'sd127;   38:s1_coeff=18'sd99;      39:s1_coeff=-18'sd77;
                    40:s1_coeff=18'sd49;      41:s1_coeff=-18'sd65;    42:s1_coeff=18'sd19;
                    default: s1_coeff={COEFF_BITS{1'b0}};
                endcase
            end else begin
                case (tap)
                    0: s1_coeff=-18'sd5;      1: s1_coeff=-18'sd55;    2: s1_coeff=18'sd64;      3: s1_coeff=-18'sd106;
                    4: s1_coeff=18'sd157;     5: s1_coeff=-18'sd226;   6: s1_coeff=18'sd313;     7: s1_coeff=-18'sd424;
                    8: s1_coeff=18'sd562;     9: s1_coeff=-18'sd733;   10:s1_coeff=18'sd944;     11:s1_coeff=-18'sd1203;
                    12:s1_coeff=18'sd1523;    13:s1_coeff=-18'sd1925;  14:s1_coeff=18'sd2440;    15:s1_coeff=-18'sd3121;
                    16:s1_coeff=18'sd4071;    17:s1_coeff=-18'sd5512;  18:s1_coeff=18'sd8019;    19:s1_coeff=-18'sd13710;
                    20:s1_coeff=18'sd41655;   21:s1_coeff=18'sd41655;  22:s1_coeff=-18'sd13710;  23:s1_coeff=18'sd8019;
                    24:s1_coeff=-18'sd5512;   25:s1_coeff=18'sd4071;   26:s1_coeff=-18'sd3121;   27:s1_coeff=18'sd2440;
                    28:s1_coeff=-18'sd1925;   29:s1_coeff=18'sd1523;   30:s1_coeff=-18'sd1203;   31:s1_coeff=18'sd944;
                    32:s1_coeff=-18'sd733;    33:s1_coeff=18'sd562;    34:s1_coeff=-18'sd424;    35:s1_coeff=18'sd313;
                    36:s1_coeff=-18'sd226;    37:s1_coeff=18'sd157;    38:s1_coeff=-18'sd106;    39:s1_coeff=18'sd64;
                    40:s1_coeff=-18'sd55;     41:s1_coeff=-18'sd5;
                    default: s1_coeff={COEFF_BITS{1'b0}};
                endcase
            end
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s2_coeff;
        input sel;
        input [5:0] tap;
        begin
            if (!sel) begin
                case (tap)
                    0:s2_coeff=-18'sd163; 1:s2_coeff=18'sd749; 2:s2_coeff=-18'sd1821; 3:s2_coeff=18'sd2956;
                    4:s2_coeff=18'sd62085; 5:s2_coeff=18'sd2956; 6:s2_coeff=-18'sd1821; 7:s2_coeff=18'sd749;
                    8:s2_coeff=-18'sd163;
                    default:s2_coeff={COEFF_BITS{1'b0}};
                endcase
            end else begin
                case (tap)
                    0:s2_coeff=-18'sd399; 1:s2_coeff=18'sd2453; 2:s2_coeff=-18'sd9177; 3:s2_coeff=18'sd39884;
                    4:s2_coeff=18'sd39884; 5:s2_coeff=-18'sd9177; 6:s2_coeff=18'sd2453; 7:s2_coeff=-18'sd399;
                    default:s2_coeff={COEFF_BITS{1'b0}};
                endcase
            end
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s3_coeff;
        input [5:0] phase;
        input [5:0] tap;
        begin
            s3_coeff = {COEFF_BITS{1'b0}};
            case (phase)
                0:  case (tap) 0:s3_coeff=18'sd4;    1:s3_coeff=-18'sd276; 2:s3_coeff=18'sd2186; 3:s3_coeff=18'sd2465; 4:s3_coeff=-18'sd281; 5:s3_coeff=-18'sd3; endcase
                1:  case (tap) 0:s3_coeff=-18'sd2;   1:s3_coeff=-18'sd280; 2:s3_coeff=18'sd2327; 3:s3_coeff=18'sd2327; 4:s3_coeff=-18'sd280; 5:s3_coeff=-18'sd2; endcase
                2:  case (tap) 0:s3_coeff=-18'sd3;   1:s3_coeff=-18'sd281; 2:s3_coeff=18'sd2465; 3:s3_coeff=18'sd2186; 4:s3_coeff=-18'sd276; 5:s3_coeff=18'sd4; endcase
                3:  case (tap) 0:s3_coeff=-18'sd4;   1:s3_coeff=-18'sd278; 2:s3_coeff=18'sd2600; 3:s3_coeff=18'sd2043; 4:s3_coeff=-18'sd269; endcase
                4:  case (tap) 0:s3_coeff=-18'sd5;   1:s3_coeff=-18'sd272; 2:s3_coeff=18'sd2730; 3:s3_coeff=18'sd1900; 4:s3_coeff=-18'sd260; endcase
                5:  case (tap) 0:s3_coeff=-18'sd7;   1:s3_coeff=-18'sd262; 2:s3_coeff=18'sd2855; 3:s3_coeff=18'sd1757; 4:s3_coeff=-18'sd250; endcase
                6:  case (tap) 0:s3_coeff=-18'sd10;  1:s3_coeff=-18'sd248; 2:s3_coeff=18'sd2973; 3:s3_coeff=18'sd1614; 4:s3_coeff=-18'sd238; endcase
                7:  case (tap) 0:s3_coeff=-18'sd13;  1:s3_coeff=-18'sd228; 2:s3_coeff=18'sd3085; 3:s3_coeff=18'sd1474; 4:s3_coeff=-18'sd225; endcase
                8:  case (tap) 0:s3_coeff=-18'sd17;  1:s3_coeff=-18'sd203; 2:s3_coeff=18'sd3188; 3:s3_coeff=18'sd1335; 4:s3_coeff=-18'sd211; endcase
                9:  case (tap) 0:s3_coeff=-18'sd21;  1:s3_coeff=-18'sd173; 2:s3_coeff=18'sd3283; 3:s3_coeff=18'sd1200; 4:s3_coeff=-18'sd196; endcase
                10: case (tap) 0:s3_coeff=-18'sd26;  1:s3_coeff=-18'sd137; 2:s3_coeff=18'sd3368; 3:s3_coeff=18'sd1069; 4:s3_coeff=-18'sd181; endcase
                11: case (tap) 0:s3_coeff=-18'sd32;  1:s3_coeff=-18'sd94;  2:s3_coeff=18'sd3444; 3:s3_coeff=18'sd942;  4:s3_coeff=-18'sd167; endcase
                12: case (tap) 0:s3_coeff=-18'sd39;  1:s3_coeff=-18'sd45;  2:s3_coeff=18'sd3508; 3:s3_coeff=18'sd821;  4:s3_coeff=-18'sd152; endcase
                13: case (tap) 0:s3_coeff=-18'sd47;  1:s3_coeff=18'sd11;   2:s3_coeff=18'sd3562; 3:s3_coeff=18'sd705;  4:s3_coeff=-18'sd137; endcase
                14: case (tap) 0:s3_coeff=-18'sd55;  1:s3_coeff=18'sd73;   2:s3_coeff=18'sd3604; 3:s3_coeff=18'sd595;  4:s3_coeff=-18'sd124; endcase
                15: case (tap) 0:s3_coeff=-18'sd64;  1:s3_coeff=18'sd143;  2:s3_coeff=18'sd3635; 3:s3_coeff=18'sd491;  4:s3_coeff=-18'sd110; endcase
                16: case (tap) 0:s3_coeff=-18'sd75;  1:s3_coeff=18'sd220;  2:s3_coeff=18'sd3653; 3:s3_coeff=18'sd394;  4:s3_coeff=-18'sd98; endcase
                17: case (tap) 0:s3_coeff=-18'sd86;  1:s3_coeff=18'sd303;  2:s3_coeff=18'sd3659; 3:s3_coeff=18'sd303;  4:s3_coeff=-18'sd86; endcase
                18: case (tap) 0:s3_coeff=-18'sd98;  1:s3_coeff=18'sd394;  2:s3_coeff=18'sd3653; 3:s3_coeff=18'sd220;  4:s3_coeff=-18'sd75; endcase
                19: case (tap) 0:s3_coeff=-18'sd110; 1:s3_coeff=18'sd491;  2:s3_coeff=18'sd3635; 3:s3_coeff=18'sd143;  4:s3_coeff=-18'sd64; endcase
                20: case (tap) 0:s3_coeff=-18'sd124; 1:s3_coeff=18'sd595;  2:s3_coeff=18'sd3604; 3:s3_coeff=18'sd73;   4:s3_coeff=-18'sd55; endcase
                21: case (tap) 0:s3_coeff=-18'sd137; 1:s3_coeff=18'sd705;  2:s3_coeff=18'sd3562; 3:s3_coeff=18'sd11;   4:s3_coeff=-18'sd47; endcase
                22: case (tap) 0:s3_coeff=-18'sd152; 1:s3_coeff=18'sd821;  2:s3_coeff=18'sd3508; 3:s3_coeff=-18'sd45;  4:s3_coeff=-18'sd39; endcase
                23: case (tap) 0:s3_coeff=-18'sd167; 1:s3_coeff=18'sd942;  2:s3_coeff=18'sd3444; 3:s3_coeff=-18'sd94;  4:s3_coeff=-18'sd32; endcase
                24: case (tap) 0:s3_coeff=-18'sd181; 1:s3_coeff=18'sd1069; 2:s3_coeff=18'sd3368; 3:s3_coeff=-18'sd137; 4:s3_coeff=-18'sd26; endcase
                25: case (tap) 0:s3_coeff=-18'sd196; 1:s3_coeff=18'sd1200; 2:s3_coeff=18'sd3283; 3:s3_coeff=-18'sd173; 4:s3_coeff=-18'sd21; endcase
                26: case (tap) 0:s3_coeff=-18'sd211; 1:s3_coeff=18'sd1335; 2:s3_coeff=18'sd3188; 3:s3_coeff=-18'sd203; 4:s3_coeff=-18'sd17; endcase
                27: case (tap) 0:s3_coeff=-18'sd225; 1:s3_coeff=18'sd1474; 2:s3_coeff=18'sd3085; 3:s3_coeff=-18'sd228; 4:s3_coeff=-18'sd13; endcase
                28: case (tap) 0:s3_coeff=-18'sd238; 1:s3_coeff=18'sd1614; 2:s3_coeff=18'sd2973; 3:s3_coeff=-18'sd248; 4:s3_coeff=-18'sd10; endcase
                29: case (tap) 0:s3_coeff=-18'sd250; 1:s3_coeff=18'sd1757; 2:s3_coeff=18'sd2855; 3:s3_coeff=-18'sd262; 4:s3_coeff=-18'sd7; endcase
                30: case (tap) 0:s3_coeff=-18'sd260; 1:s3_coeff=18'sd1900; 2:s3_coeff=18'sd2730; 3:s3_coeff=-18'sd272; 4:s3_coeff=-18'sd5; endcase
                31: case (tap) 0:s3_coeff=-18'sd269; 1:s3_coeff=18'sd2043; 2:s3_coeff=18'sd2600; 3:s3_coeff=-18'sd278; 4:s3_coeff=-18'sd4; endcase
                default: s3_coeff={COEFF_BITS{1'b0}};
            endcase
        end
    endfunction

    always @(posedge clk) begin
        if (!rst_n) begin
            state <= ST_IDLE;
            s1_sel <= 1'b0;
            s2_sel <= 1'b0;
            phase_idx <= 6'd0;
            tap_idx <= 6'd0;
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
                        phase_idx <= 6'd0;
                        tap_idx <= 6'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S1_MAC;
                    end
                end

                ST_S1_MAC: begin
                    if (tap_idx == s1_taps(s1_sel)-1) begin
                        pending_stage1_sample <= quantize_acc(mac_acc + stage1_shift[tap_idx] * s1_coeff(s1_sel, tap_idx));
                        tap_idx <= 6'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S2_LOAD;
                    end else begin
                        mac_acc <= mac_acc + stage1_shift[tap_idx] * s1_coeff(s1_sel, tap_idx);
                        tap_idx <= tap_idx + 6'd1;
                    end
                end

                ST_S2_LOAD: begin
                    stage2_shift[0] <= pending_stage1_sample;
                    for (idx = 1; idx < S2_E_TAPS; idx = idx + 1)
                        stage2_shift[idx] <= stage2_shift[idx-1];
                    s2_sel <= 1'b0;
                    tap_idx <= 6'd0;
                    mac_acc <= {ACC_BITS{1'b0}};
                    state <= ST_S2_MAC;
                end

                ST_S2_MAC: begin
                    if (tap_idx == s2_taps(s2_sel)-1) begin
                        pending_stage2_sample <= quantize_acc(mac_acc + stage2_shift[tap_idx] * s2_coeff(s2_sel, tap_idx));
                        tap_idx <= 6'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_LOAD;
                    end else begin
                        mac_acc <= mac_acc + stage2_shift[tap_idx] * s2_coeff(s2_sel, tap_idx);
                        tap_idx <= tap_idx + 6'd1;
                    end
                end

                ST_S3_LOAD: begin
                    stage3_shift[0] <= pending_stage2_sample;
                    for (idx = 1; idx < S3_MAX_TAPS; idx = idx + 1)
                        stage3_shift[idx] <= stage3_shift[idx-1];
                    phase_idx <= 6'd0;
                    tap_idx <= 6'd0;
                    mac_acc <= {ACC_BITS{1'b0}};
                    state <= ST_S3_MAC;
                end

                ST_S3_MAC: begin
                    if (tap_idx == s3_taps(phase_idx)-1) begin
                        pending_output <= quantize_acc(mac_acc + stage3_shift[tap_idx] * s3_coeff(phase_idx, tap_idx));
                        tap_idx <= 6'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_OUT;
                    end else begin
                        mac_acc <= mac_acc + stage3_shift[tap_idx] * s3_coeff(phase_idx, tap_idx);
                        tap_idx <= tap_idx + 6'd1;
                    end
                end

                ST_S3_OUT: begin
                    dout <= pending_output;
                    dout_valid <= 1'b1;
                    if (phase_idx < S3_PHASES-1) begin
                        phase_idx <= phase_idx + 6'd1;
                        tap_idx <= 6'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S3_MAC;
                    end else if (!s2_sel) begin
                        s2_sel <= 1'b1;
                        tap_idx <= 6'd0;
                        mac_acc <= {ACC_BITS{1'b0}};
                        state <= ST_S2_MAC;
                    end else if (!s1_sel) begin
                        s1_sel <= 1'b1;
                        tap_idx <= 6'd0;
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
