`timescale 1ns/1ps

//==============================================================================
// Clock wrapper for the physical 20 MHz board oscillator. The shared FIR was
// verified at 50 MHz, so an MMCM restores that working clock without changing
// its arithmetic or six-mode scheduling.
//==============================================================================
module interpolation_filter_tft_top #(
    parameter integer CLK_HZ         = 50_000_000,
    parameter integer DATA_BITS      = 24,
    parameter integer NCO_BITS       = 32,
    parameter integer FIFO_ADDR_BITS = 8,
    parameter integer FIFO_PREFILL   = 16,
    parameter integer KEY_SCAN_DIV   = 12_500
) (
    input  wire                 clk,
    input  wire                 rst_n,

    output wire [7:0]           da_data,
    output wire                 da_clk,

    output wire                 phy_reset_n,
    output wire                 phy_mdc,
    inout  wire                 phy_mdio,
    output wire                 rgmii_txc,
    output wire                 rgmii_tx_ctl,
    output wire [3:0]           rgmii_txd,
    input  wire                 rgmii_rxc,
    input  wire                 rgmii_rx_ctl,
    input  wire [3:0]           rgmii_rxd,

    input  wire [3:0]           key_row,
    output wire [3:0]           key_col,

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

    output wire                 beep,
    output wire                 led
);

    wire mmcm_clkfb_raw;
    wire mmcm_clkfb;
    wire mmcm_clk50_raw;
    wire mmcm_clk25_raw;
    wire clk50;
    wire clk25;
    wire mmcm_locked;
    reg [1:0] reset_release = 2'b00;
    reg [1:0] reset_release_25 = 2'b00;
    reg [1:0] phy_init_release_25 = 2'b00;
    reg [19:0] phy_reset_counter = 20'd0;

    MMCME2_BASE #(
        .BANDWIDTH("OPTIMIZED"),
        .CLKFBOUT_MULT_F(50.000),
        .CLKIN1_PERIOD(50.000),
        .CLKOUT0_DIVIDE_F(20.000),
        .CLKOUT1_DIVIDE(40),
        .CLKOUT1_PHASE(0.000),
        .CLKOUT2_DIVIDE(40),
        .CLKOUT2_PHASE(0.000),
        .DIVCLK_DIVIDE(1),
        .STARTUP_WAIT("FALSE")
    ) u_sys_mmcm (
        .CLKIN1(clk),
        .CLKFBIN(mmcm_clkfb),
        .RST(!rst_n),
        .PWRDWN(1'b0),
        .CLKFBOUT(mmcm_clkfb_raw),
        .CLKFBOUTB(),
        .CLKOUT0(mmcm_clk50_raw),
        .CLKOUT0B(),
        .CLKOUT1(mmcm_clk25_raw),
        .CLKOUT1B(),
        .CLKOUT2(),
        .CLKOUT2B(),
        .CLKOUT3(),
        .CLKOUT3B(),
        .CLKOUT4(),
        .CLKOUT5(),
        .CLKOUT6(),
        .LOCKED(mmcm_locked)
    );

    BUFG u_mmcm_feedback_bufg (
        .I(mmcm_clkfb_raw),
        .O(mmcm_clkfb)
    );

    BUFG u_clk50_bufg (
        .I(mmcm_clk50_raw),
        .O(clk50)
    );

    BUFG u_clk25_bufg (
        .I(mmcm_clk25_raw),
        .O(clk25)
    );

    always @(posedge clk50) begin
        if (!rst_n || !mmcm_locked)
            reset_release <= 2'b00;
        else
            reset_release <= {reset_release[0], 1'b1};
    end

    always @(posedge clk25) begin
        if (!rst_n || !mmcm_locked)
            reset_release_25 <= 2'b00;
        else
            reset_release_25 <= {reset_release_25[0], 1'b1};
    end

    always @(posedge clk50) begin
        if (!reset_release[1])
            phy_reset_counter <= 20'd0;
        else if (phy_reset_counter != 20'd500_000)
            phy_reset_counter <= phy_reset_counter + 20'd1;
    end

    assign phy_reset_n = (phy_reset_counter == 20'd500_000);

    wire phy_init_done;

    rtl8211e_mdio_init #(
        .CLK_HZ(CLK_HZ),
        .MDC_HZ(1_000_000)
    ) u_phy_init (
        .clk(clk50),
        .rst_n(phy_reset_n),
        .mdc(phy_mdc),
        .mdio(phy_mdio),
        .init_done(phy_init_done)
    );

    always @(posedge clk25) begin
        if (!reset_release_25[1])
            phy_init_release_25 <= 2'b00;
        else
            phy_init_release_25 <= {
                phy_init_release_25[0], phy_init_done
            };
    end

    wire signed [DATA_BITS-1:0] telemetry_input_sample;
    wire                        telemetry_input_sample_valid;
    wire [63:0]                 telemetry_input_timestamp;
    wire [31:0]                 telemetry_input_rate_hz;
    wire signed [DATA_BITS-1:0] telemetry_output_sample;
    wire                        telemetry_output_sample_valid;
    wire [63:0]                 telemetry_output_timestamp;
    wire [2:0]                  telemetry_mode;
    wire [7:0]                  telemetry_flags;
    wire [31:0]                 telemetry_tone_hz;
    wire [31:0]                 telemetry_output_rate_hz;
    wire [7:0]                  telemetry_sweep_point;
    wire [7:0]                  telemetry_gmii_txd;
    wire                        telemetry_gmii_tx_en;
    wire                        telemetry_gmii_byte_advance;
    wire [31:0]                 telemetry_dropped_samples;
    wire                        control_frame_start;
    wire                        control_frame_end;
    wire                        control_frame_error;
    wire [10:0]                 control_rx_byte_index;
    wire [7:0]                  control_rx_byte;
    wire                        control_rx_byte_valid;
    wire                        control_config_toggle_rx;
    wire                        control_config_enable_rx;
    wire [1:0]                  control_config_waveform_rx;
    wire [31:0]                 control_config_frequency_rx;
    wire [15:0]                 control_config_amplitude_rx;
    wire [31:0]                 control_accepted_count_rx;
    reg [2:0]                   control_toggle_sync50 = 3'b000;
    reg                         control_toggle_seen50 = 1'b0;
    reg                         control_enable50 = 1'b0;
    reg [1:0]                   control_waveform50 = 2'd0;
    reg [31:0]                  control_frequency50 = 32'd1_000;
    reg [15:0]                  control_amplitude50 = 16'd26_214;
    reg                         control_update50 = 1'b0;
    reg  [1:0]                  telemetry_tx_en_sync50 = 2'b00;
    reg                         telemetry_input_seen = 1'b0;
    reg                         telemetry_output_seen = 1'b0;
    reg                         telemetry_packet_seen = 1'b0;
    (* mark_debug = "true" *) wire [15:0] ethernet_debug_status;

    always @(posedge clk50) begin
        if (!reset_release[1]) begin
            telemetry_tx_en_sync50 <= 2'b00;
            telemetry_input_seen <= 1'b0;
            telemetry_output_seen <= 1'b0;
            telemetry_packet_seen <= 1'b0;
        end else begin
            telemetry_tx_en_sync50 <= {
                telemetry_tx_en_sync50[0], telemetry_gmii_tx_en
            };
            if (telemetry_input_sample_valid)
                telemetry_input_seen <= 1'b1;
            if (telemetry_output_sample_valid)
                telemetry_output_seen <= 1'b1;
            if (telemetry_tx_en_sync50[1])
                telemetry_packet_seen <= 1'b1;
        end
    end

    assign ethernet_debug_status = {
        |telemetry_dropped_samples,
        telemetry_gmii_txd,
        telemetry_gmii_byte_advance,
        telemetry_gmii_tx_en,
        telemetry_packet_seen,
        telemetry_output_seen,
        telemetry_input_seen,
        phy_init_release_25[1],
        phy_init_done
    };

    rgmii_rx_100m u_rgmii_rx (
        .rst_n(phy_reset_n),
        .rgmii_rxc(rgmii_rxc),
        .rgmii_rx_ctl(rgmii_rx_ctl),
        .rgmii_rxd(rgmii_rxd),
        .frame_start(control_frame_start),
        .frame_end(control_frame_end),
        .frame_error(control_frame_error),
        .byte_index(control_rx_byte_index),
        .byte_data(control_rx_byte),
        .byte_valid(control_rx_byte_valid)
    );

    ifir_udp_control_rx u_udp_control_rx (
        .clk(rgmii_rxc),
        .rst_n(phy_reset_n),
        .frame_start(control_frame_start),
        .frame_end(control_frame_end),
        .frame_error(control_frame_error),
        .byte_index(control_rx_byte_index),
        .byte_data(control_rx_byte),
        .byte_valid(control_rx_byte_valid),
        .config_toggle(control_config_toggle_rx),
        .config_enable(control_config_enable_rx),
        .config_waveform(control_config_waveform_rx),
        .config_frequency_hz(control_config_frequency_rx),
        .config_amplitude_q15(control_config_amplitude_rx),
        .accepted_count(control_accepted_count_rx)
    );

    always @(posedge clk50) begin
        if (!reset_release[1]) begin
            control_toggle_sync50 <= 3'b000;
            control_toggle_seen50 <= 1'b0;
            control_enable50 <= 1'b0;
            control_waveform50 <= 2'd0;
            control_frequency50 <= 32'd1_000;
            control_amplitude50 <= 16'd26_214;
            control_update50 <= 1'b0;
        end else begin
            control_update50 <= 1'b0;
            control_toggle_sync50 <= {
                control_toggle_sync50[1:0], control_config_toggle_rx
            };
            if (control_toggle_sync50[2] != control_toggle_seen50) begin
                control_toggle_seen50 <= control_toggle_sync50[2];
                control_enable50 <= control_config_enable_rx;
                control_waveform50 <= control_config_waveform_rx;
                control_frequency50 <= control_config_frequency_rx;
                control_amplitude50 <= control_config_amplitude_rx;
                control_update50 <= 1'b1;
            end
        end
    end

    interpolation_filter_tft_core #(
        .CLK_HZ(CLK_HZ),
        .DATA_BITS(DATA_BITS),
        .NCO_BITS(NCO_BITS),
        .FIFO_ADDR_BITS(FIFO_ADDR_BITS),
        .FIFO_PREFILL(FIFO_PREFILL),
        .KEY_SCAN_DIV(KEY_SCAN_DIV)
    ) u_core (
        .clk(clk50),
        .rst_n(reset_release[1]),
        .da_data(da_data),
        .da_clk(da_clk),
        .key_row(key_row),
        .key_col(key_col),
        .tft_data(tft_data),
        .tft_rd(tft_rd),
        .tft_wr(tft_wr),
        .tft_rs(tft_rs),
        .tft_cs(tft_cs),
        .tft_rst(tft_rst),
        .tft_ct_scl(tft_ct_scl),
        .tft_ct_sda(tft_ct_sda),
        .tft_ct_int(tft_ct_int),
        .tft_ct_rst(tft_ct_rst),
        .beep(beep),
        .led(led),
        .telemetry_input_sample(telemetry_input_sample),
        .telemetry_input_sample_valid(telemetry_input_sample_valid),
        .telemetry_input_timestamp(telemetry_input_timestamp),
        .telemetry_input_rate_hz(telemetry_input_rate_hz),
        .telemetry_output_sample(telemetry_output_sample),
        .telemetry_output_sample_valid(telemetry_output_sample_valid),
        .telemetry_output_timestamp(telemetry_output_timestamp),
        .telemetry_mode(telemetry_mode),
        .telemetry_flags(telemetry_flags),
        .telemetry_tone_hz(telemetry_tone_hz),
        .telemetry_output_rate_hz(telemetry_output_rate_hz),
        .telemetry_sweep_point(telemetry_sweep_point),
        .computer_control_enable(control_enable50),
        .computer_waveform(control_waveform50),
        .computer_frequency_hz(control_frequency50),
        .computer_amplitude_q15(control_amplitude50),
        .computer_control_update(control_update50)
    );

    ifir_dual_udp_packetizer u_udp_packetizer (
        .capture_clk(clk50),
        .tx_clk(clk25),
        .capture_rst_n(reset_release[1]),
        .tx_rst_n(phy_init_release_25[1]),
        .tx_byte_advance(telemetry_gmii_byte_advance),
        .input_sample_data(telemetry_input_sample),
        .input_sample_valid(telemetry_input_sample_valid),
        .input_sample_timestamp(telemetry_input_timestamp),
        .input_rate_hz(telemetry_input_rate_hz),
        .output_sample_data(telemetry_output_sample),
        .output_sample_valid(telemetry_output_sample_valid),
        .output_sample_timestamp(telemetry_output_timestamp),
        .output_rate_hz(telemetry_output_rate_hz),
        .mode_sel(telemetry_mode),
        .status_flags(telemetry_flags),
        .tone_hz(telemetry_tone_hz),
        .sweep_point_index(telemetry_sweep_point),
        .gmii_txd(telemetry_gmii_txd),
        .gmii_tx_en(telemetry_gmii_tx_en),
        .dropped_samples(telemetry_dropped_samples)
    );

    rgmii_tx u_rgmii_tx (
        .clk25(clk25),
        .rst(!phy_init_release_25[1]),
        .gmii_data(telemetry_gmii_txd),
        .gmii_tx_en(telemetry_gmii_tx_en),
        .gmii_byte_advance(telemetry_gmii_byte_advance),
        .rgmii_txc(rgmii_txc),
        .rgmii_tx_ctl(rgmii_tx_ctl),
        .rgmii_txd(rgmii_txd)
    );

endmodule

//==============================================================================
// Board demo core without external AD/DA.
//
// Flow:
//   internal 100 Hz test source -> selected interpolation FIR -> waveform capture
//   -> 16-bit 8080-style TFT display.
//
// The TFT is used as a slow visualization surface.  It does not consume every
// interpolated sample directly; the capture logic compresses each input-sample
// interval into display points for a 480-pixel-wide waveform.
//==============================================================================

module interpolation_filter_tft_core #(
    parameter integer CLK_HZ         = 50_000_000,
    parameter integer DATA_BITS      = 24,
    parameter integer NCO_BITS       = 32,
    parameter integer FIFO_ADDR_BITS = 8,
    parameter integer FIFO_PREFILL   = 16,
    parameter integer KEY_SCAN_DIV   = 12_500
) (
    input  wire                 clk,
    input  wire                 rst_n,

    output reg  [7:0]           da_data,
    output reg                  da_clk,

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

    output wire                 beep,
    output reg                  led,

    output wire signed [DATA_BITS-1:0] telemetry_input_sample,
    output wire                        telemetry_input_sample_valid,
    output wire [63:0]                 telemetry_input_timestamp,
    output wire [31:0]                 telemetry_input_rate_hz,
    output wire signed [DATA_BITS-1:0] telemetry_output_sample,
    output wire                        telemetry_output_sample_valid,
    output wire [63:0]                 telemetry_output_timestamp,
    output wire [2:0]                  telemetry_mode,
    output wire [7:0]                  telemetry_flags,
    output wire [31:0]                 telemetry_tone_hz,
    output wire [31:0]                 telemetry_output_rate_hz,
    output wire [7:0]                  telemetry_sweep_point,
    input  wire                        computer_control_enable,
    input  wire [1:0]                  computer_waveform,
    input  wire [31:0]                 computer_frequency_hz,
    input  wire [15:0]                 computer_amplitude_q15,
    input  wire                        computer_control_update
);

    localparam integer FIFO_DEPTH   = (1 << FIFO_ADDR_BITS);
    localparam [63:0] NCO_SCALE = (64'd1 << NCO_BITS);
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
    localparam [63:0] TIME_FP_SCALE = 64'd4_294_967_296;
    localparam [63:0] TIME_STEP_IN_44K1 =
        ((CLK_HZ * TIME_FP_SCALE) + 22_050) / 44_100;
    localparam [63:0] TIME_STEP_IN_48K =
        ((CLK_HZ * TIME_FP_SCALE) + 24_000) / 48_000;
    localparam [63:0] TIME_STEP_OUT_44K1_4X =
        ((CLK_HZ * TIME_FP_SCALE) + 88_200) / 176_400;
    localparam [63:0] TIME_STEP_OUT_44K1_8X =
        ((CLK_HZ * TIME_FP_SCALE) + 176_400) / 352_800;
    localparam [63:0] TIME_STEP_OUT_44K1_128X =
        ((CLK_HZ * TIME_FP_SCALE) + 2_822_400) / 5_644_800;
    localparam [63:0] TIME_STEP_OUT_48K_4X =
        ((CLK_HZ * TIME_FP_SCALE) + 96_000) / 192_000;
    localparam [63:0] TIME_STEP_OUT_48K_8X =
        ((CLK_HZ * TIME_FP_SCALE) + 192_000) / 384_000;
    localparam [63:0] TIME_STEP_OUT_48K_128X =
        ((CLK_HZ * TIME_FP_SCALE) + 3_072_000) / 6_144_000;

    localparam integer INTERNAL_TEST_TONE_HZ = 100;
    localparam integer EXTERNAL_TEST_TONE_HZ = 8000;
    localparam [31:0] TONE_INC_INTERNAL_44K1 =
        ((INTERNAL_TEST_TONE_HZ * 64'd4294967296) + 22050) / 44100;
    localparam [31:0] TONE_INC_INTERNAL_48K =
        ((INTERNAL_TEST_TONE_HZ * 64'd4294967296) + 24000) / 48000;
    localparam [31:0] TONE_INC_EXTERNAL_44K1 =
        ((EXTERNAL_TEST_TONE_HZ * 64'd4294967296) + 22050) / 44100;
    localparam [31:0] TONE_INC_EXTERNAL_48K =
        ((EXTERNAL_TEST_TONE_HZ * 64'd4294967296) + 24000) / 48000;

    localparam        DAC_LINK_TEST_ONLY     = 1'b0;
    localparam        DAC_DEBUG_KEY_ENABLE   = 1'b0;
    localparam        DAC_OUTPUT_ON_BOOT     = 1'b1;
    localparam [5:0]  DAC_LINK_CLK_HALF_DIV  = 6'd11;
    localparam [9:0]  DAC_LINK_HALF_SAMPLES  = 10'd9;
    localparam [7:0]  DAC_LINK_LOW_CODE      = 8'h00;
    localparam [7:0]  DAC_LINK_HIGH_CODE     = 8'hFF;

    localparam [15:0] C_BLACK  = 16'h0000;
    localparam [15:0] C_BG     = 16'h0841;
    localparam [15:0] C_GRID   = 16'h2945;
    localparam [15:0] C_WHITE  = 16'hFFFF;
    localparam [15:0] C_GREEN  = 16'h07E0;
    localparam [15:0] C_RED    = 16'hF800;
    localparam [15:0] C_CYAN   = 16'h07FF;
    localparam [15:0] C_YELLOW = 16'hFFE0;
    localparam [15:0] C_BLUE   = 16'h001F;
    localparam [15:0] C_PANEL  = 16'h1042;
    localparam [15:0] C_DIM    = 16'h18E3;
    localparam [15:0] C_LINE   = 16'h04B3;

    localparam integer TFT_W = 480;
    localparam integer TFT_H = 320;

    reg [2:0] mode_sel_active;
    reg       source_external_req;
    reg       source_external_active;
    reg       dac_test_req;
    reg       sweep_mode_req;
    reg       sweep_mode_active;
    reg [5:0] sweep_index_active;
    reg [7:0] sweep_dwell_packet_count;
    reg [7:0] sweep_packet_sample_count;
    reg       sweep_advance_pending;
    reg [2:0] key_mode;
    reg [15:0] key_scan_cnt;
    reg [1:0] key_col_idx;
    reg [3:0] key_sample_now;
    reg [3:0] key_frame_sample;
    reg [3:0] key_frame_final;
    reg [3:0] key_candidate_last;
    reg [2:0] key_stable_cnt;
    reg       key_pressed_latched;
    reg       soft_rst;

    reg [NCO_BITS-1:0] input_phase;
    reg [NCO_BITS-1:0] output_phase;
    wire [NCO_BITS:0]  input_phase_next;
    wire [NCO_BITS:0]  output_phase_next;
    wire               input_tick;
    wire               output_tick;

    reg [31:0] tone_phase;
    reg [1:0] telemetry_decim_phase;
    reg [63:0] telemetry_time_counter;
    reg [95:0] telemetry_input_time_fp;
    reg [95:0] telemetry_output_time_fp;
    reg        telemetry_epoch_valid;
    reg signed [DATA_BITS-1:0] pending_sample;
    reg                        pending_valid;
    reg signed [DATA_BITS-1:0] fir_din;
    reg                        fir_din_valid;

    reg signed [DATA_BITS-1:0] out_fifo [0:FIFO_DEPTH-1];
    reg [FIFO_ADDR_BITS-1:0] fifo_wr_ptr;
    reg [FIFO_ADDR_BITS-1:0] fifo_rd_ptr;
    reg [FIFO_ADDR_BITS:0]   fifo_count;
    reg                      output_started;
    reg                      fifo_overflow;
    reg                      fifo_underflow;
    reg [5:0]                dac_test_div;
    reg [9:0]                dac_test_sample_count;
    reg                      dac_test_level;
    reg [23:0]               dac_pulse_count;
    reg [7:0]                da_data_last;
    reg                      dac_data_changed;
    reg                      dac_clk_pending;

    wire                        fir_din_ready;
    wire signed [DATA_BITS-1:0] fir_dout;
    wire                        fir_dout_valid;
    wire datapath_reset = soft_rst || computer_control_update;
    wire fir_rst_n = rst_n && !datapath_reset;
    wire fifo_empty = (fifo_count == 0);
    wire fifo_full = (fifo_count == FIFO_DEPTH_COUNT);
    wire computer_control_active = computer_control_enable && !sweep_mode_active;
    wire external_output_active = source_external_active || computer_control_active;
    wire dac_test_active = external_output_active && dac_test_req && DAC_DEBUG_KEY_ENABLE;
    wire dac_test_output_active = DAC_LINK_TEST_ONLY || dac_test_active;
    wire fifo_read = external_output_active && !dac_test_output_active && output_tick && output_started && !fifo_empty;
    wire fifo_write = external_output_active && !dac_test_output_active && fir_dout_valid && (!fifo_full || fifo_read);

    (* ram_style = "block" *)
    reg [26:0] waveform_memory [0:511];
    reg [26:0] waveform_read_data;
    reg [8:0] capture_x;
    reg [8:0] out_curr_min_y;
    reg [8:0] out_curr_max_y;
    reg       out_curr_seen;

    reg [31:0] sec_cnt;
    reg [23:0] input_count;
    reg [31:0] output_count;
    reg [23:0] input_count_latched;
    reg [31:0] output_count_latched;
    reg        ratio_pass_latched;
    reg        warm_latched;

    wire [8:0] tft_x;
    wire [8:0] tft_y;
    wire [8:0] fir_dout_y;
    wire [9:0] wave_read_sum;
    wire [8:0] wave_read_x;
    wire [8:0] wave_input_y = waveform_read_data[26:18];
    wire [8:0] wave_output_min_y = waveform_read_data[17:9];
    wire [8:0] wave_output_max_y = waveform_read_data[8:0];
    reg  [15:0] pixel_rgb;

    integer i;

    localparam [FIFO_ADDR_BITS:0] FIFO_DEPTH_COUNT = FIFO_DEPTH;
    localparam [FIFO_ADDR_BITS:0] FIFO_PREFILL_COUNT = FIFO_PREFILL;

    assign tft_ct_scl = 1'b1;
    assign tft_ct_sda = 1'bz;
    assign tft_ct_rst = rst_n;
    assign beep = 1'b1;
    wire unused_ct_int = tft_ct_int;
    assign fir_dout_y = sample_to_y_with_gain(fir_dout, ratio_for_mode(mode_sel_active), 9'd236, 9'd172, 9'd300);
    wire [7:0] dac_fifo_code =
        signed24_to_dac(dac_gain_compensate(out_fifo[fifo_rd_ptr], mode_sel_active));
    assign wave_read_sum = {1'b0, tft_x} + {1'b0, capture_x};
    assign wave_read_x = (wave_read_sum >= 10'd480) ?
        (wave_read_sum - 10'd480) : wave_read_sum[8:0];

    always @(posedge clk)
        waveform_read_data <= waveform_memory[wave_read_x];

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

    function automatic [31:0] tone_inc_for_mode;
        input [2:0] mode;
        input       external_mode;
        begin
            if (external_mode)
                tone_inc_for_mode = (mode <= 3'd2) ? TONE_INC_EXTERNAL_44K1 : TONE_INC_EXTERNAL_48K;
            else
                tone_inc_for_mode = (mode <= 3'd2) ? TONE_INC_INTERNAL_44K1 : TONE_INC_INTERNAL_48K;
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

    function automatic [31:0] output_rate_for_mode;
        input [2:0] mode;
        begin
            case (mode)
                3'd0: output_rate_for_mode = 32'd176_400;
                3'd1: output_rate_for_mode = 32'd352_800;
                3'd2: output_rate_for_mode = 32'd5_644_800;
                3'd3: output_rate_for_mode = 32'd192_000;
                3'd4: output_rate_for_mode = 32'd384_000;
                default: output_rate_for_mode = 32'd6_144_000;
            endcase
        end
    endfunction

    function automatic [31:0] input_rate_for_mode;
        input [2:0] mode;
        begin
            input_rate_for_mode = (mode <= 3'd2) ? 32'd44_100 : 32'd48_000;
        end
    endfunction

    function automatic [63:0] input_time_step_for_mode;
        input [2:0] mode;
        begin
            input_time_step_for_mode =
                (mode <= 3'd2) ? TIME_STEP_IN_44K1 : TIME_STEP_IN_48K;
        end
    endfunction

    function automatic [63:0] output_time_step_for_mode;
        input [2:0] mode;
        begin
            case (mode)
                3'd0: output_time_step_for_mode = TIME_STEP_OUT_44K1_4X;
                3'd1: output_time_step_for_mode = TIME_STEP_OUT_44K1_8X;
                3'd2: output_time_step_for_mode = TIME_STEP_OUT_44K1_128X;
                3'd3: output_time_step_for_mode = TIME_STEP_OUT_48K_4X;
                3'd4: output_time_step_for_mode = TIME_STEP_OUT_48K_8X;
                default: output_time_step_for_mode = TIME_STEP_OUT_48K_128X;
            endcase
        end
    endfunction

    wire [31:0] sweep_frequency;
    wire [31:0] sweep_phase_increment;
    wire [7:0] sweep_dwell_packets;

    frequency_sweep_rom u_frequency_sweep_rom (
        .point_index(sweep_index_active),
        .rate_is_48k(mode_sel_active >= 3'd3),
        .frequency_hz(sweep_frequency),
        .phase_increment(sweep_phase_increment),
        .dwell_packets(sweep_dwell_packets)
    );

    assign telemetry_input_sample = fir_din;
    assign telemetry_input_sample_valid = fir_din_valid;
    assign telemetry_input_timestamp = telemetry_epoch_valid ?
        telemetry_input_time_fp[95:32] : telemetry_time_counter;
    assign telemetry_input_rate_hz = input_rate_for_mode(mode_sel_active);
    assign telemetry_output_sample = fir_dout;
    assign telemetry_output_sample_valid = fir_dout_valid &&
        (((mode_sel_active != 3'd2) && (mode_sel_active != 3'd5)) ||
         (telemetry_decim_phase == 2'd0));
    assign telemetry_output_timestamp = telemetry_epoch_valid ?
        telemetry_output_time_fp[95:32] : telemetry_time_counter;
    assign telemetry_mode = mode_sel_active;
    assign telemetry_flags = {
        computer_waveform,
        computer_control_active,
        sweep_mode_active,
        ratio_pass_latched,
        fifo_underflow,
        fifo_overflow,
        external_output_active
    };
    assign telemetry_tone_hz = sweep_mode_active ? sweep_frequency :
        (computer_control_active ? computer_frequency_hz :
         (source_external_active ? 32'd8_000 : 32'd100));
    assign telemetry_output_rate_hz =
        ((mode_sel_active == 3'd2) || (mode_sel_active == 3'd5)) ?
        (output_rate_for_mode(mode_sel_active) >> 2) :
        output_rate_for_mode(mode_sel_active);
    assign telemetry_sweep_point =
        sweep_mode_active ? {2'd0, sweep_index_active} : 8'hFF;

    function automatic input_draw_col;
        input [8:0] x;
        begin
            input_draw_col = (x[3:0] == 4'd0) || (x[3:0] == 4'd1) || (x[3:0] == 4'd15);
        end
    endfunction

    function automatic output_draw_col;
        input [2:0] mode;
        input [8:0] x;
        begin
            case (ratio_for_mode(mode))
                8'd4:  output_draw_col = (x[1:0] == 2'd0);
                8'd8:  output_draw_col = (x[0] == 1'b0);
                default: output_draw_col = 1'b1;
            endcase
        end
    endfunction

    function automatic between_y;
        input [8:0] y;
        input [8:0] a;
        input [8:0] b;
        begin
            between_y = ((a <= b) && (y >= a) && (y <= b)) ||
                        ((a >  b) && (y >= b) && (y <= a));
        end
    endfunction

    function automatic [3:0] active_low_line;
        input [1:0] idx;
        begin
            case (idx)
                2'd0: active_low_line = 4'b1110;
                2'd1: active_low_line = 4'b1101;
                2'd2: active_low_line = 4'b1011;
                default: active_low_line = 4'b0111;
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

    function automatic [2:0] mode_from_key;
        input [3:0] key;
        begin
            case (key)
                4'd0:  mode_from_key = 3'd0;
                4'd4:  mode_from_key = 3'd1;
                4'd8:  mode_from_key = 3'd2;
                4'd12: mode_from_key = 3'd3;
                4'd1:  mode_from_key = 3'd4;
                4'd5:  mode_from_key = 3'd5;
                default: mode_from_key = 3'd7;
            endcase
        end
    endfunction

    function automatic source_toggle_key;
        input [3:0] key;
        begin
            source_toggle_key = (key == 4'd9);
        end
    endfunction

    function automatic sweep_toggle_key;
        input [3:0] key;
        begin
            sweep_toggle_key = (key == 4'd13);
        end
    endfunction

    function automatic signed [DATA_BITS-1:0] sine_sample;
        input [31:0] phase;
        reg [15:0] mag;
        reg [3:0] idx;
        reg signed [23:0] scaled;
        begin
            idx = phase[30] ? ~phase[29:26] : phase[29:26];
            case (idx)
                4'd0:  mag = 16'd0;
                4'd1:  mag = 16'd3212;
                4'd2:  mag = 16'd6393;
                4'd3:  mag = 16'd9512;
                4'd4:  mag = 16'd12539;
                4'd5:  mag = 16'd15446;
                4'd6:  mag = 16'd18205;
                4'd7:  mag = 16'd20787;
                4'd8:  mag = 16'd23170;
                4'd9:  mag = 16'd25330;
                4'd10: mag = 16'd27245;
                4'd11: mag = 16'd28898;
                4'd12: mag = 16'd30274;
                4'd13: mag = 16'd31357;
                4'd14: mag = 16'd32138;
                default: mag = 16'd32610;
            endcase
            scaled = $signed({1'b0, mag, 7'd0});
            sine_sample = phase[31] ? -scaled : scaled;
        end
    endfunction

    function automatic signed [DATA_BITS-1:0] selected_wave_sample;
        input [31:0] phase;
        input [1:0] waveform;
        reg [21:0] triangle_magnitude;
        reg signed [DATA_BITS-1:0] raw_sample;
        begin
            case (waveform)
                2'd1: begin
                    triangle_magnitude = phase[30] ?
                        ~phase[29:8] : phase[29:8];
                    raw_sample = $signed({2'b00, triangle_magnitude});
                    selected_wave_sample = phase[31] ? -raw_sample : raw_sample;
                end
                2'd2: begin
                    selected_wave_sample = phase[31] ?
                        -24'sd4_174_080 : 24'sd4_174_080;
                end
                default: selected_wave_sample = sine_sample(phase);
            endcase
        end
    endfunction

    wire [48:0] computer_phase_product = computer_frequency_hz *
        ((mode_sel_active <= 3'd2) ? 17'd97_392 : 17'd89_478);
    wire [31:0] computer_phase_increment = computer_phase_product[31:0];
    wire signed [DATA_BITS-1:0] computer_unscaled_sample =
        selected_wave_sample(tone_phase, computer_waveform);
    wire signed [40:0] computer_amplitude_product =
        computer_unscaled_sample * $signed({1'b0, computer_amplitude_q15});
    wire signed [DATA_BITS-1:0] computer_scaled_sample =
        computer_amplitude_product >>> 15;

    function automatic [8:0] sample_to_y;
        input signed [DATA_BITS-1:0] sample;
        input [8:0] center_y;
        input [8:0] min_y;
        input [8:0] max_y;
        reg signed [8:0] amp;
        integer yy;
        begin
            amp = sample >>> 16;
            yy = center_y;
            yy = yy - amp;
            if (yy < min_y)
                sample_to_y = min_y;
            else if (yy > max_y)
                sample_to_y = max_y;
            else
                sample_to_y = yy[8:0];
        end
    endfunction

    function automatic [8:0] sample_to_y_with_gain;
        input signed [DATA_BITS-1:0] sample;
        input [7:0] gain;
        input [8:0] center_y;
        input [8:0] min_y;
        input [8:0] max_y;
        reg signed [DATA_BITS+8-1:0] scaled;
        reg signed [8:0] amp;
        integer yy;
        begin
            scaled = sample * $signed({1'b0, gain});
            amp = scaled >>> 16;
            yy = center_y;
            yy = yy - amp;
            if (yy < min_y)
                sample_to_y_with_gain = min_y;
            else if (yy > max_y)
                sample_to_y_with_gain = max_y;
            else
                sample_to_y_with_gain = yy[8:0];
        end
    endfunction

    // The contest algorithm remains 24-bit signed. The on-board AD9708 DAC is
    // an 8-bit offset-binary physical output; this final boundary applies a
    // conservative scope-view gain so high-ratio modes remain visible without
    // forcing the interpolated signal into clipping.
    function automatic signed [DATA_BITS-1:0] dac_gain_compensate;
        input signed [DATA_BITS-1:0] sample;
        input [2:0] mode;
        reg signed [DATA_BITS+7:0] extended;
        reg signed [DATA_BITS+7:0] scaled;
        reg signed [DATA_BITS+7:0] max_sample;
        reg signed [DATA_BITS+7:0] min_sample;
        begin
            extended = {{8{sample[DATA_BITS-1]}}, sample};
            case (ratio_for_mode(mode))
                8'd4:    scaled = extended;
                8'd8:    scaled = extended <<< 1;
                default: scaled = extended <<< 5;
            endcase

            max_sample = {{8{1'b0}}, 1'b0, {(DATA_BITS-1){1'b1}}};
            min_sample = {{8{1'b1}}, 1'b1, {(DATA_BITS-1){1'b0}}};

            if (scaled > max_sample)
                dac_gain_compensate = {1'b0, {(DATA_BITS-1){1'b1}}};
            else if (scaled < min_sample)
                dac_gain_compensate = {1'b1, {(DATA_BITS-1){1'b0}}};
            else
                dac_gain_compensate = scaled[DATA_BITS-1:0];
        end
    endfunction

    function automatic [7:0] signed24_to_dac;
        input signed [DATA_BITS-1:0] sample;
        reg [7:0] signed_msb;
        begin
            signed_msb = sample[DATA_BITS-1:DATA_BITS-8];
            signed24_to_dac = signed_msb + 8'h80;
        end
    endfunction

    function automatic rect_pixel;
        input [8:0] x;
        input [8:0] y;
        input [8:0] x0;
        input [8:0] y0;
        input [8:0] x1;
        input [8:0] y1;
        begin
            rect_pixel = (x >= x0) && (x <= x1) && (y >= y0) && (y <= y1);
        end
    endfunction

    function automatic diag_down_pixel;
        input [8:0] x;
        input [8:0] y;
        input [8:0] x0;
        input [8:0] y0;
        input [8:0] x1;
        input [8:0] y1;
        integer dx;
        integer dy;
        integer err;
        begin
            diag_down_pixel = 1'b0;
            if ((x >= x0) && (x <= x1) && (y >= y0) && (y <= y1)) begin
                dx = x - x0;
                dy = y - y0;
                err = dx - dy;
                diag_down_pixel = (err >= -3) && (err <= 3);
            end
        end
    endfunction

    function automatic diag_up_pixel;
        input [8:0] x;
        input [8:0] y;
        input [8:0] x0;
        input [8:0] y0;
        input [8:0] x1;
        input [8:0] y1;
        integer dx;
        integer dy;
        integer err;
        begin
            diag_up_pixel = 1'b0;
            if ((x >= x0) && (x <= x1) && (y >= y0) && (y <= y1)) begin
                dx = x - x0;
                dy = y1 - y;
                err = dx - dy;
                diag_up_pixel = (err >= -3) && (err <= 3);
            end
        end
    endfunction

    function automatic [47:0] external_glyph_row;
        input [1:0] glyph;
        input [5:0] row;
        begin
            external_glyph_row = 48'h000000000000;
            case (glyph)
                2'd0: begin
                    case (row)
                        6'd0: external_glyph_row = 48'h000000000000;
                        6'd1: external_glyph_row = 48'h000000000000;
                        6'd2: external_glyph_row = 48'h000000000000;
                        6'd3: external_glyph_row = 48'h000000000000;
                        6'd4: external_glyph_row = 48'h0000001E0000;
                        6'd5: external_glyph_row = 48'h0007001E0000;
                        6'd6: external_glyph_row = 48'h0007801E0000;
                        6'd7: external_glyph_row = 48'h000F001E0000;
                        6'd8: external_glyph_row = 48'h000F001E0000;
                        6'd9: external_glyph_row = 48'h000E001E0000;
                        6'd10: external_glyph_row = 48'h001E001E0000;
                        6'd11: external_glyph_row = 48'h001E001E0000;
                        6'd12: external_glyph_row = 48'h001FFF9E0000;
                        6'd13: external_glyph_row = 48'h003FFF1E0000;
                        6'd14: external_glyph_row = 48'h003FFF1E0000;
                        6'd15: external_glyph_row = 48'h00780F1E4000;
                        6'd16: external_glyph_row = 48'h00780F1EE000;
                        6'd17: external_glyph_row = 48'h00F00F1FF000;
                        6'd18: external_glyph_row = 48'h00E00E1EF800;
                        6'd19: external_glyph_row = 48'h01E00E1E7800;
                        6'd20: external_glyph_row = 48'h03C01E1E3C00;
                        6'd21: external_glyph_row = 48'h07CC1E1E1E00;
                        6'd22: external_glyph_row = 48'h0F9E1C1E0F00;
                        6'd23: external_glyph_row = 48'h031FBC1E0F80;
                        6'd24: external_glyph_row = 48'h0007F81E0780;
                        6'd25: external_glyph_row = 48'h0003F81E03C0;
                        6'd26: external_glyph_row = 48'h0001F01E01E0;
                        6'd27: external_glyph_row = 48'h0000F01E01C0;
                        6'd28: external_glyph_row = 48'h0001E01E0080;
                        6'd29: external_glyph_row = 48'h0001E01E0000;
                        6'd30: external_glyph_row = 48'h0003C01E0000;
                        6'd31: external_glyph_row = 48'h0007801E0000;
                        6'd32: external_glyph_row = 48'h000F001E0000;
                        6'd33: external_glyph_row = 48'h001F001E0000;
                        6'd34: external_glyph_row = 48'h003E001E0000;
                        6'd35: external_glyph_row = 48'h007C001E0000;
                        6'd36: external_glyph_row = 48'h01F8001E0000;
                        6'd37: external_glyph_row = 48'h07F0001E0000;
                        6'd38: external_glyph_row = 48'h07C0001E0000;
                        6'd39: external_glyph_row = 48'h0380001E0000;
                        6'd40: external_glyph_row = 48'h0000001E0000;
                        default: external_glyph_row = 48'h000000000000;
                    endcase
                end
                2'd1: begin
                    case (row)
                        6'd3: external_glyph_row = 48'h000100000000;
                        6'd4: external_glyph_row = 48'h000380000000;
                        6'd5: external_glyph_row = 48'h000780000000;
                        6'd6: external_glyph_row = 48'h0003C0000000;
                        6'd7: external_glyph_row = 48'h0001E00FFFC0;
                        6'd8: external_glyph_row = 48'h0001E00FFFC0;
                        6'd9: external_glyph_row = 48'h01FFFFCFFFC0;
                        6'd10: external_glyph_row = 48'h01FFFFC70780;
                        6'd11: external_glyph_row = 48'h01FFFFC70780;
                        6'd12: external_glyph_row = 48'h00100E070780;
                        6'd13: external_glyph_row = 48'h00780F070700;
                        6'd14: external_glyph_row = 48'h00780F070F00;
                        6'd15: external_glyph_row = 48'h003C1E070F00;
                        6'd16: external_glyph_row = 48'h003C1E070E00;
                        6'd17: external_glyph_row = 48'h001E1C070E00;
                        6'd18: external_glyph_row = 48'h001E3C071E00;
                        6'd19: external_glyph_row = 48'h03FFFFE71C00;
                        6'd20: external_glyph_row = 48'h07FFFFE73C00;
                        6'd21: external_glyph_row = 48'h07FFFFE71E00;
                        6'd22: external_glyph_row = 48'h03FFFFE71F00;
                        6'd23: external_glyph_row = 48'h000000070F00;
                        6'd24: external_glyph_row = 48'h000000070780;
                        6'd25: external_glyph_row = 48'h0000000703C0;
                        6'd26: external_glyph_row = 48'h007FFF0703C0;
                        6'd27: external_glyph_row = 48'h007FFF0701E0;
                        6'd28: external_glyph_row = 48'h007FFF0701E0;
                        6'd29: external_glyph_row = 48'h0070070700E0;
                        6'd30: external_glyph_row = 48'h0070070700E0;
                        6'd31: external_glyph_row = 48'h0070070701E0;
                        6'd32: external_glyph_row = 48'h0070070703E0;
                        6'd33: external_glyph_row = 48'h007007073FE0;
                        6'd34: external_glyph_row = 48'h007007073FC0;
                        6'd35: external_glyph_row = 48'h007007073F80;
                        6'd36: external_glyph_row = 48'h007FFF071E00;
                        6'd37: external_glyph_row = 48'h007FFF070000;
                        6'd38: external_glyph_row = 48'h007FFF070000;
                        6'd39: external_glyph_row = 48'h007007070000;
                        6'd40: external_glyph_row = 48'h007007070000;
                        6'd41: external_glyph_row = 48'h0070070F0000;
                        default: external_glyph_row = 48'h000000000000;
                    endcase
                end
                2'd2: begin
                    case (row)
                        6'd4: external_glyph_row = 48'h001C00707000;
                        6'd5: external_glyph_row = 48'h001C00707000;
                        6'd6: external_glyph_row = 48'h001C00707000;
                        6'd7: external_glyph_row = 48'h001C1FFFFFC0;
                        6'd8: external_glyph_row = 48'h001C1FFFFFC0;
                        6'd9: external_glyph_row = 48'h001C1FFFFFC0;
                        6'd10: external_glyph_row = 48'h001C00707000;
                        6'd11: external_glyph_row = 48'h001C00707000;
                        6'd12: external_glyph_row = 48'h001C00707000;
                        6'd13: external_glyph_row = 48'h07FFE0000000;
                        6'd14: external_glyph_row = 48'h07FFE7FFFF00;
                        6'd15: external_glyph_row = 48'h03FFE7FFFF00;
                        6'd16: external_glyph_row = 48'h003C07000700;
                        6'd17: external_glyph_row = 48'h003C07000700;
                        6'd18: external_glyph_row = 48'h003C07000700;
                        6'd19: external_glyph_row = 48'h007C07FFFF00;
                        6'd20: external_glyph_row = 48'h007D87FFFF00;
                        6'd21: external_glyph_row = 48'h007F87FFFF00;
                        6'd22: external_glyph_row = 48'h00FDC7000700;
                        6'd23: external_glyph_row = 48'h00FDE7000700;
                        6'd24: external_glyph_row = 48'h01FCE7FFFF00;
                        6'd25: external_glyph_row = 48'h01DCF7FFFF00;
                        6'd26: external_glyph_row = 48'h03DC47FFFF00;
                        6'd27: external_glyph_row = 48'h079C00070000;
                        6'd28: external_glyph_row = 48'h0F1C00070000;
                        6'd29: external_glyph_row = 48'h071C000F0000;
                        6'd30: external_glyph_row = 48'h021C1FFFFFE0;
                        6'd31: external_glyph_row = 48'h001C1FFFFFE0;
                        6'd32: external_glyph_row = 48'h001C1FFFFFC0;
                        6'd33: external_glyph_row = 48'h001C001FE000;
                        6'd34: external_glyph_row = 48'h001C003CF000;
                        6'd35: external_glyph_row = 48'h001C00787800;
                        6'd36: external_glyph_row = 48'h001C00F03C00;
                        6'd37: external_glyph_row = 48'h001C03E03F00;
                        6'd38: external_glyph_row = 48'h001C0FC01FC0;
                        6'd39: external_glyph_row = 48'h001C7F8007E0;
                        6'd40: external_glyph_row = 48'h001C3E0003E0;
                        6'd41: external_glyph_row = 48'h001C180000C0;
                        default: external_glyph_row = 48'h000000000000;
                    endcase
                end
                default: begin
                    case (row)
                        6'd4: external_glyph_row = 48'h000000F00000;
                        6'd5: external_glyph_row = 48'h000000F06000;
                        6'd6: external_glyph_row = 48'h000000F1F000;
                        6'd7: external_glyph_row = 48'h000000F0F000;
                        6'd8: external_glyph_row = 48'h000000F07800;
                        6'd9: external_glyph_row = 48'h000000F07C00;
                        6'd10: external_glyph_row = 48'h000000F03800;
                        6'd11: external_glyph_row = 48'h000000F01000;
                        6'd12: external_glyph_row = 48'h07FFFFFFFF80;
                        6'd13: external_glyph_row = 48'h07FFFFFFFF80;
                        6'd14: external_glyph_row = 48'h07FFFFFFFF80;
                        6'd15: external_glyph_row = 48'h03E000780F80;
                        6'd16: external_glyph_row = 48'h000000780000;
                        6'd17: external_glyph_row = 48'h000000780000;
                        6'd18: external_glyph_row = 48'h000000780000;
                        6'd19: external_glyph_row = 48'h000000780000;
                        6'd20: external_glyph_row = 48'h000000380000;
                        6'd21: external_glyph_row = 48'h01FFFF3C0000;
                        6'd22: external_glyph_row = 48'h01FFFF3C0000;
                        6'd23: external_glyph_row = 48'h01FFFF3C0000;
                        6'd24: external_glyph_row = 48'h0003C01C0000;
                        6'd25: external_glyph_row = 48'h0003C01E0000;
                        6'd26: external_glyph_row = 48'h0003C01E0000;
                        6'd27: external_glyph_row = 48'h0003C01E0000;
                        6'd28: external_glyph_row = 48'h0003C00F0000;
                        6'd29: external_glyph_row = 48'h0003C00F0000;
                        6'd30: external_glyph_row = 48'h0003C0070000;
                        6'd31: external_glyph_row = 48'h0003C0078000;
                        6'd32: external_glyph_row = 48'h0003C087C180;
                        6'd33: external_glyph_row = 48'h0003CF83C1E0;
                        6'd34: external_glyph_row = 48'h0003FF83E1E0;
                        6'd35: external_glyph_row = 48'h001FFF01F1E0;
                        6'd36: external_glyph_row = 48'h03FFF000F9E0;
                        6'd37: external_glyph_row = 48'h03FF0000FFE0;
                        6'd38: external_glyph_row = 48'h01F800007FC0;
                        6'd39: external_glyph_row = 48'h01C000003FC0;
                        6'd40: external_glyph_row = 48'h000000000F80;
                        6'd41: external_glyph_row = 48'h000000000300;
                        default: external_glyph_row = 48'h000000000000;
                    endcase
                end
            endcase
        end
    endfunction

    function automatic external_mode_pixel;
        input [8:0] x;
        input [8:0] y;
        integer lx;
        integer ly;
        integer pi;
        integer cx;
        integer gx;
        reg [47:0] glyph_bits;
        begin
            external_mode_pixel = 1'b0;
            if ((x >= 9'd96) && (x < 9'd384) && (y >= 9'd136) && (y < 9'd184)) begin
                lx = x - 9'd96;
                ly = y - 9'd136;
                pi = lx / 72;
                cx = lx - (pi * 72);
                if ((cx >= 12) && (cx < 60)) begin
                    gx = cx - 12;
                    glyph_bits = external_glyph_row(pi[1:0], ly[5:0]);
                    external_mode_pixel = glyph_bits[47 - gx];
                end
            end
        end
    endfunction

    function automatic dac_bit_area_pixel;
        input [8:0] x;
        input [8:0] y;
        integer lx;
        begin
            dac_bit_area_pixel = 1'b0;
            if ((x >= 9'd304) && (x < 9'd432) && (y >= 9'd270) && (y <= 9'd287)) begin
                lx = x - 9'd304;
                dac_bit_area_pixel = ((lx & 15) <= 9);
            end
        end
    endfunction

    function automatic dac_bit_on_pixel;
        input [8:0] x;
        input [8:0] y;
        input [7:0] data;
        integer lx;
        integer bit_idx;
        begin
            dac_bit_on_pixel = 1'b0;
            if (dac_bit_area_pixel(x, y)) begin
                lx = x - 9'd304;
                bit_idx = lx >> 4;
                if (bit_idx < 8)
                    dac_bit_on_pixel = data[bit_idx];
            end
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
                        1:text_char={5'd0, mode} + "1";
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
                3'd4: begin
                    case (pos)
                        0:text_char="I"; 1:text_char="N";
                        default:text_char=" ";
                    endcase
                end
                3'd5: begin
                    case (pos)
                        0:text_char="O"; 1:text_char="U"; 2:text_char="T";
                        default:text_char=" ";
                    endcase
                end
                3'd6: begin
                    case (pos)
                        0:text_char="M"; 1:text_char={5'd0, mode} + "1";
                        3:text_char="O"; 4:text_char="U"; 5:text_char="T";
                        7:text_char="F"; 8:text_char="I"; 9:text_char="F"; 10:text_char="O";
                        12:text_char="E"; 13:text_char="R"; 14:text_char="R";
                        16:text_char="T"; 17:text_char="S"; 18:text_char="T";
                        default:text_char=" ";
                    endcase
                end
                default: text_char = " ";
            endcase
        end
    endfunction

    function automatic text_pixel1;
        input [8:0] x;
        input [8:0] y;
        input [8:0] x0;
        input [8:0] y0;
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
            text_pixel1 = 1'b0;
            if ((x >= x0) && (y >= y0)) begin
                lx = x - x0;
                ly = y - y0;
                ci = lx >> 3;
                col = lx & 7;
                row = ly;
                if ((ci < 32) && (col < 5) && (row < 7)) begin
                    ch = text_char(text_id, ci[5:0], mode, pass);
                    bits = font_row(ch, row[2:0]);
                    text_pixel1 = bits[4-col];
                end
            end
        end
    endfunction

    function automatic text_pixel2;
        input [8:0] x;
        input [8:0] y;
        input [8:0] x0;
        input [8:0] y0;
        input [2:0] text_id;
        input [2:0] mode;
        input       pass;
        integer lx;
        integer ly;
        integer sx;
        integer sy;
        integer ci;
        integer col;
        integer row;
        reg [7:0] ch;
        reg [4:0] bits;
        begin
            text_pixel2 = 1'b0;
            if ((x >= x0) && (y >= y0)) begin
                lx = x - x0;
                ly = y - y0;
                sx = lx >> 1;
                sy = ly >> 1;
                ci = sx >> 3;
                col = sx & 7;
                row = sy;
                if ((ci < 32) && (col < 5) && (row < 7)) begin
                    ch = text_char(text_id, ci[5:0], mode, pass);
                    bits = font_row(ch, row[2:0]);
                    text_pixel2 = bits[4-col];
                end
            end
        end
    endfunction

    function automatic [7:0] sweep_index_char;
        input [1:0] pos;
        input [5:0] sweep_index;
        begin
            case (pos)
                2'd0: sweep_index_char = "F";
                2'd1: sweep_index_char = (sweep_index / 10) + "0";
                default: sweep_index_char = (sweep_index % 10) + "0";
            endcase
        end
    endfunction

    function automatic sweep_index_pixel2;
        input [8:0] x;
        input [8:0] y;
        input [8:0] x0;
        input [8:0] y0;
        input [5:0] sweep_index;
        integer lx;
        integer ly;
        integer sx;
        integer sy;
        integer ci;
        integer col;
        integer row;
        reg [7:0] ch;
        reg [4:0] bits;
        begin
            sweep_index_pixel2 = 1'b0;
            if ((x >= x0) && (y >= y0)) begin
                lx = x - x0;
                ly = y - y0;
                sx = lx >> 1;
                sy = ly >> 1;
                ci = sx >> 3;
                col = sx & 7;
                row = sy;
                if ((ci < 3) && (col < 5) && (row < 7)) begin
                    ch = sweep_index_char(ci[1:0], sweep_index);
                    bits = font_row(ch, row[2:0]);
                    sweep_index_pixel2 = bits[4-col];
                end
            end
        end
    endfunction

    assign input_phase_next = {1'b0, input_phase} + {1'b0, input_nco_inc_for_mode(mode_sel_active)};
    assign output_phase_next = {1'b0, output_phase} + {1'b0, output_nco_inc_for_mode(mode_sel_active)};
    assign input_tick = input_phase_next[NCO_BITS];
    assign output_tick = output_phase_next[NCO_BITS];

    shared_cascade_interp_fir #(.DATA_BITS(DATA_BITS), .COEFF_BITS(18)) u_fir (
        .clk(clk), .rst_n(fir_rst_n), .mode_sel(mode_sel_active),
        .din(fir_din), .din_valid(fir_din_valid), .din_ready(fir_din_ready),
        .dout(fir_dout), .dout_valid(fir_dout_valid)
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
            source_external_req <= DAC_OUTPUT_ON_BOOT;
            dac_test_req <= 1'b0;
            sweep_mode_req <= 1'b0;
            key_scan_cnt <= 16'd0;
            key_col_idx <= 2'd0;
            key_col <= 4'b1110;
            key_sample_now <= 4'hF;
            key_frame_sample <= 4'hF;
            key_frame_final <= 4'hF;
            key_candidate_last <= 4'hF;
            key_stable_cnt <= 3'd0;
            key_pressed_latched <= 1'b0;
        end else begin
            if (key_scan_cnt == KEY_SCAN_DIV-1) begin
                key_scan_cnt <= 16'd0;
                key_sample_now = key_from_scan(key_col_idx, key_row);

                if ((key_sample_now != 4'hF) && (key_frame_sample == 4'hF))
                    key_frame_sample <= key_sample_now;

                if (key_col_idx == 2'd3) begin
                    key_frame_final = (key_sample_now != 4'hF) ? key_sample_now : key_frame_sample;

                    if (key_frame_final == key_candidate_last) begin
                        if (key_stable_cnt != 3'd7)
                            key_stable_cnt <= key_stable_cnt + 3'd1;
                    end else begin
                        key_candidate_last <= key_frame_final;
                        key_stable_cnt <= 3'd0;
                    end

                    if (key_frame_final == 4'hF) begin
                        key_pressed_latched <= 1'b0;
                    end else if ((key_stable_cnt >= 3'd1) && !key_pressed_latched) begin
                        if (sweep_toggle_key(key_frame_final)) begin
                            sweep_mode_req <= !sweep_mode_req;
                            key_pressed_latched <= 1'b1;
                        end else if (!sweep_mode_req &&
                                     (mode_from_key(key_frame_final) <= 3'd5)) begin
                            key_mode <= mode_from_key(key_frame_final);
                            key_pressed_latched <= 1'b1;
                        end else if (!sweep_mode_req &&
                                     source_toggle_key(key_frame_final)) begin
                            source_external_req <= !source_external_req;
                            key_pressed_latched <= 1'b1;
                        end
                    end

                    key_frame_sample <= 4'hF;
                end

                key_col_idx <= key_col_idx + 2'd1;
                key_col <= active_low_line(key_col_idx + 2'd1);
            end else begin
                key_scan_cnt <= key_scan_cnt + 16'd1;
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            mode_sel_active <= 3'd5;
            source_external_active <= DAC_OUTPUT_ON_BOOT;
            sweep_mode_active <= 1'b0;
            sweep_index_active <= 6'd0;
            soft_rst <= 1'b1;
        end else if (sweep_mode_req != sweep_mode_active) begin
            sweep_mode_active <= sweep_mode_req;
            sweep_index_active <= 6'd0;
            if (sweep_mode_req) begin
                mode_sel_active <= 3'd0;
                source_external_active <= 1'b1;
            end else begin
                mode_sel_active <= sanitize_mode(key_mode);
                source_external_active <= source_external_req;
            end
            soft_rst <= 1'b1;
        end else if (sweep_mode_active) begin
            source_external_active <= 1'b1;
            if (sweep_advance_pending) begin
                if (sweep_index_active == 6'd63) begin
                    sweep_index_active <= 6'd0;
                    mode_sel_active <= (mode_sel_active == 3'd5) ?
                        3'd0 : mode_sel_active + 3'd1;
                end else begin
                    sweep_index_active <= sweep_index_active + 6'd1;
                end
                soft_rst <= 1'b1;
            end else begin
                soft_rst <= 1'b0;
            end
        end else if ((key_mode != mode_sel_active) ||
                     (source_external_req != source_external_active)) begin
            mode_sel_active <= sanitize_mode(key_mode);
            source_external_active <= source_external_req;
            sweep_index_active <= 6'd0;
            soft_rst <= 1'b1;
        end else begin
            soft_rst <= 1'b0;
        end
    end

    always @(posedge clk) begin
        if (!rst_n || datapath_reset || !sweep_mode_active) begin
            sweep_dwell_packet_count <= 8'd0;
            sweep_packet_sample_count <= 8'd0;
            sweep_advance_pending <= 1'b0;
        end else if (sweep_advance_pending) begin
            sweep_advance_pending <= 1'b0;
        end else if (fir_din_valid) begin
            if (sweep_packet_sample_count == 8'd255) begin
                sweep_packet_sample_count <= 8'd0;
                if (sweep_dwell_packet_count + 8'd1 >= sweep_dwell_packets) begin
                    sweep_dwell_packet_count <= 8'd0;
                    sweep_advance_pending <= 1'b1;
                end else begin
                    sweep_dwell_packet_count <= sweep_dwell_packet_count + 8'd1;
                end
            end else begin
                sweep_packet_sample_count <= sweep_packet_sample_count + 8'd1;
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n || datapath_reset) begin
            input_phase <= {NCO_BITS{1'b0}};
            output_phase <= {NCO_BITS{1'b0}};
            tone_phase <= 32'd0;
            pending_sample <= {DATA_BITS{1'b0}};
            pending_valid <= 1'b0;
            fir_din <= {DATA_BITS{1'b0}};
            fir_din_valid <= 1'b0;
        end else begin
            input_phase <= input_phase_next[NCO_BITS-1:0];
            output_phase <= output_phase_next[NCO_BITS-1:0];
            fir_din_valid <= 1'b0;

            if (pending_valid && fir_din_ready) begin
                fir_din <= pending_sample;
                fir_din_valid <= 1'b1;
                pending_valid <= 1'b0;
            end

            if (input_tick) begin
                if (!pending_valid) begin
                    tone_phase <= tone_phase +
                        (sweep_mode_active ? sweep_phase_increment :
                         (computer_control_active ? computer_phase_increment :
                          tone_inc_for_mode(mode_sel_active, source_external_active)));
                    pending_sample <= computer_control_active ?
                        computer_scaled_sample : sine_sample(tone_phase);
                    pending_valid <= 1'b1;
                end
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n || datapath_reset)
            telemetry_decim_phase <= 2'd0;
        else if ((mode_sel_active == 3'd2) || (mode_sel_active == 3'd5)) begin
            if (fir_dout_valid)
                telemetry_decim_phase <= telemetry_decim_phase + 2'd1;
        end else begin
            telemetry_decim_phase <= 2'd0;
        end
    end

    always @(posedge clk) begin
        if (!rst_n)
            telemetry_time_counter <= 64'd0;
        else
            telemetry_time_counter <= telemetry_time_counter + 64'd1;
    end

    always @(posedge clk) begin
        if (!rst_n || datapath_reset) begin
            telemetry_input_time_fp <= 96'd0;
            telemetry_output_time_fp <= 96'd0;
            telemetry_epoch_valid <= 1'b0;
        end else begin
            if (fir_din_valid) begin
                if (!telemetry_epoch_valid) begin
                    telemetry_input_time_fp <=
                        {telemetry_time_counter, 32'd0} +
                        input_time_step_for_mode(mode_sel_active);
                    telemetry_output_time_fp <=
                        {telemetry_time_counter, 32'd0};
                    telemetry_epoch_valid <= 1'b1;
                end else begin
                    telemetry_input_time_fp <= telemetry_input_time_fp +
                        input_time_step_for_mode(mode_sel_active);
                end
            end
            if (fir_dout_valid && telemetry_epoch_valid)
                telemetry_output_time_fp <= telemetry_output_time_fp +
                    output_time_step_for_mode(mode_sel_active);
        end
    end

    always @(posedge clk) begin
        if (!rst_n || datapath_reset) begin
            da_data <= 8'd128;
            da_clk <= 1'b0;
            fifo_wr_ptr <= {FIFO_ADDR_BITS{1'b0}};
            fifo_rd_ptr <= {FIFO_ADDR_BITS{1'b0}};
            fifo_count <= {(FIFO_ADDR_BITS+1){1'b0}};
            output_started <= 1'b0;
            fifo_overflow <= 1'b0;
            fifo_underflow <= 1'b0;
            dac_test_div <= 6'd0;
            dac_test_sample_count <= 10'd0;
            dac_test_level <= 1'b0;
            dac_pulse_count <= 24'd0;
            da_data_last <= 8'd128;
            dac_data_changed <= 1'b0;
            dac_clk_pending <= 1'b0;
            for (i = 0; i < FIFO_DEPTH; i = i + 1)
                out_fifo[i] <= {DATA_BITS{1'b0}};
        end else begin
            da_clk <= dac_clk_pending;
            dac_clk_pending <= 1'b0;

            if (sweep_mode_active) begin
                da_data <= 8'd128;
                da_clk <= 1'b0;
                fifo_wr_ptr <= {FIFO_ADDR_BITS{1'b0}};
                fifo_rd_ptr <= {FIFO_ADDR_BITS{1'b0}};
                fifo_count <= {(FIFO_ADDR_BITS+1){1'b0}};
                output_started <= 1'b0;
                fifo_overflow <= 1'b0;
                fifo_underflow <= 1'b0;
                dac_test_div <= 6'd0;
                dac_test_sample_count <= 10'd0;
                dac_test_level <= 1'b0;
                dac_pulse_count <= 24'd0;
                da_data_last <= 8'd128;
                dac_data_changed <= 1'b0;
                dac_clk_pending <= 1'b0;
            end else if (dac_test_output_active) begin
                da_clk <= da_clk;
                output_started <= 1'b0;
                fifo_overflow <= 1'b0;
                fifo_underflow <= 1'b0;
                fifo_wr_ptr <= {FIFO_ADDR_BITS{1'b0}};
                fifo_rd_ptr <= {FIFO_ADDR_BITS{1'b0}};
                fifo_count <= {(FIFO_ADDR_BITS+1){1'b0}};
                dac_clk_pending <= 1'b0;

                if (dac_test_div == DAC_LINK_CLK_HALF_DIV) begin
                    dac_test_div <= 6'd0;
                    da_clk <= !da_clk;

                    if (da_clk) begin
                        dac_pulse_count <= dac_pulse_count + 24'd1;

                        if (dac_test_sample_count == DAC_LINK_HALF_SAMPLES) begin
                            dac_test_sample_count <= 10'd0;
                            dac_test_level <= !dac_test_level;
                            da_data <= (!dac_test_level) ? DAC_LINK_HIGH_CODE : DAC_LINK_LOW_CODE;
                            if (da_data_last != ((!dac_test_level) ? DAC_LINK_HIGH_CODE : DAC_LINK_LOW_CODE))
                                dac_data_changed <= 1'b1;
                            da_data_last <= (!dac_test_level) ? DAC_LINK_HIGH_CODE : DAC_LINK_LOW_CODE;
                        end else begin
                            dac_test_sample_count <= dac_test_sample_count + 10'd1;
                            da_data <= dac_test_level ? DAC_LINK_HIGH_CODE : DAC_LINK_LOW_CODE;
                            if (da_data_last != (dac_test_level ? DAC_LINK_HIGH_CODE : DAC_LINK_LOW_CODE))
                                dac_data_changed <= 1'b1;
                            da_data_last <= dac_test_level ? DAC_LINK_HIGH_CODE : DAC_LINK_LOW_CODE;
                        end
                    end
                end else begin
                    dac_test_div <= dac_test_div + 6'd1;
                end
            end else if (external_output_active) begin
                dac_test_div <= 6'd0;
                dac_test_sample_count <= 10'd0;
                dac_test_level <= 1'b0;

                if (!output_started && (fifo_count >= FIFO_PREFILL_COUNT))
                    output_started <= 1'b1;

                if (fifo_write) begin
                    out_fifo[fifo_wr_ptr] <= fir_dout;
                    fifo_wr_ptr <= fifo_wr_ptr + {{(FIFO_ADDR_BITS-1){1'b0}}, 1'b1};
                end
                if (fir_dout_valid && !fifo_write)
                    fifo_overflow <= 1'b1;

                if (fifo_read) begin
                    da_data <= dac_fifo_code;
                    dac_clk_pending <= 1'b1;
                    dac_pulse_count <= dac_pulse_count + 24'd1;
                    if (da_data_last != dac_fifo_code)
                        dac_data_changed <= 1'b1;
                    da_data_last <= dac_fifo_code;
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

                if (fifo_read && (fifo_count == {{FIFO_ADDR_BITS{1'b0}}, 1'b1}) && !fifo_write)
                    output_started <= 1'b0;
            end else begin
                da_data <= 8'd128;
                dac_test_div <= 6'd0;
                dac_test_sample_count <= 10'd0;
                dac_test_level <= 1'b0;
                dac_pulse_count <= 24'd0;
                da_data_last <= 8'd128;
                dac_data_changed <= 1'b0;
                dac_clk_pending <= 1'b0;
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n || datapath_reset) begin
            capture_x <= 9'd0;
            out_curr_min_y <= 9'd236;
            out_curr_max_y <= 9'd236;
            out_curr_seen <= 1'b0;
            sec_cnt <= 32'd0;
            input_count <= 24'd0;
            output_count <= 32'd0;
            input_count_latched <= 24'd0;
            output_count_latched <= 32'd0;
            ratio_pass_latched <= 1'b0;
            warm_latched <= 1'b0;
        end else begin
            if (fir_dout_valid) begin
                output_count <= output_count + 32'd1;
                out_curr_min_y <= fir_dout_y;
                out_curr_max_y <= fir_dout_y;
                out_curr_seen <= 1'b1;
            end

            if (fir_din_valid) begin
                input_count <= input_count + 24'd1;
                waveform_memory[capture_x] <= {
                    sample_to_y(fir_din, 9'd104, 9'd40, 9'd168),
                    out_curr_seen ? out_curr_min_y : 9'd236,
                    out_curr_seen ? out_curr_max_y : 9'd236
                };
                out_curr_min_y <= 9'd236;
                out_curr_max_y <= 9'd236;
                out_curr_seen <= 1'b0;
                capture_x <= (capture_x == 9'd479) ? 9'd0 : capture_x + 9'd1;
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

        if (external_output_active) begin
            pixel_rgb = C_BLACK;
            if (external_mode_pixel(tft_x, tft_y))
                pixel_rgb = C_WHITE;
            if (text_pixel1(tft_x, tft_y, 9'd58, 9'd222, 3'd6, mode_sel_active, 1'b1))
                pixel_rgb = C_WHITE;
            if (sweep_mode_active &&
                sweep_index_pixel2(tft_x, tft_y, 9'd58, 9'd270, sweep_index_active))
                pixel_rgb = C_YELLOW;
            if ((tft_x >= 9'd82) && (tft_x <= 9'd96) && (tft_y >= 9'd238) && (tft_y <= 9'd247))
                pixel_rgb = (dac_pulse_count != 24'd0) ? (dac_pulse_count[15] ? C_GREEN : C_CYAN) : C_RED;
            if ((tft_x >= 9'd130) && (tft_x <= 9'd258) && (tft_y >= 9'd238) && (tft_y <= 9'd247))
                pixel_rgb = C_DIM;
            if ((tft_x >= 9'd130) && (tft_x < (9'd130 + {2'b00, fifo_count[8:2]})) &&
                (tft_y >= 9'd238) && (tft_y <= 9'd247))
                pixel_rgb = C_GREEN;
            if ((tft_x >= 9'd278) && (tft_x <= 9'd292) && (tft_y >= 9'd238) && (tft_y <= 9'd247))
                pixel_rgb = (fifo_overflow || fifo_underflow) ? C_RED : C_GREEN;
            if ((tft_x >= 9'd326) && (tft_x <= 9'd340) && (tft_y >= 9'd238) && (tft_y <= 9'd247))
                pixel_rgb = dac_test_output_active ? C_YELLOW : C_DIM;
            if (dac_bit_area_pixel(tft_x, tft_y))
                pixel_rgb = dac_bit_on_pixel(tft_x, tft_y, da_data) ? C_YELLOW : C_DIM;
            if (dac_data_changed && (tft_x >= 9'd58) && (tft_x <= 9'd458) &&
                (tft_y >= 9'd300) && (tft_y <= 9'd306))
                pixel_rgb = C_GREEN;
        end else begin
            if (tft_y < 9'd38)
                pixel_rgb = C_BLACK;
            if (((tft_y >= 9'd40) && (tft_y <= 9'd168)) ||
                ((tft_y >= 9'd172) && (tft_y <= 9'd300)))
                pixel_rgb = C_PANEL;

        if ((tft_y == 9'd38) || (tft_y == 9'd39) || (tft_y == 9'd168) ||
            (tft_y == 9'd169) || (tft_y == 9'd300) || (tft_y == 9'd301))
            pixel_rgb = C_LINE;

        if ((((tft_y >= 9'd42) && (tft_y <= 9'd166)) ||
             ((tft_y >= 9'd174) && (tft_y <= 9'd298))) && (tft_x[5:0] == 6'd0))
            pixel_rgb = C_DIM;

        if ((tft_y == 9'd42) || (tft_y == 9'd73) || (tft_y == 9'd104) ||
            (tft_y == 9'd135) || (tft_y == 9'd166) || (tft_y == 9'd174) ||
            (tft_y == 9'd205) || (tft_y == 9'd236) || (tft_y == 9'd267) ||
            (tft_y == 9'd298))
            pixel_rgb = C_GRID;

        if ((tft_x == 9'd470) &&
            (((tft_y >= 9'd42) && (tft_y <= 9'd166)) ||
             ((tft_y >= 9'd174) && (tft_y <= 9'd298))))
            pixel_rgb = C_YELLOW;

        if ((wave_read_x[4:0] == 5'd0) && between_y(tft_y, 9'd104, wave_input_y))
            pixel_rgb = C_DIM;
        if (input_draw_col(wave_read_x) &&
            (tft_y + 9'd2 >= wave_input_y) &&
            (tft_y <= wave_input_y + 9'd2))
            pixel_rgb = C_GREEN;
        if (output_draw_col(mode_sel_active, wave_read_x) &&
            (tft_y + 9'd2 >= wave_output_min_y) &&
            (tft_y <= wave_output_max_y + 9'd2))
            pixel_rgb = C_CYAN;

        if ((tft_x >= 9'd390) && (tft_x <= 9'd468) && (tft_y >= 9'd8) && (tft_y <= 9'd31))
            pixel_rgb = (warm_latched && ratio_pass_latched) ? C_GREEN : C_RED;

        if ((tft_y >= 9'd307) && (tft_y <= 9'd314)) begin
            if (((tft_x >= 9'd33) && (tft_x <= 9'd88) && (mode_sel_active == 3'd0)) ||
                ((tft_x >= 9'd104) && (tft_x <= 9'd159) && (mode_sel_active == 3'd1)) ||
                ((tft_x >= 9'd175) && (tft_x <= 9'd230) && (mode_sel_active == 3'd2)) ||
                ((tft_x >= 9'd250) && (tft_x <= 9'd305) && (mode_sel_active == 3'd3)) ||
                ((tft_x >= 9'd321) && (tft_x <= 9'd376) && (mode_sel_active == 3'd4)) ||
                ((tft_x >= 9'd392) && (tft_x <= 9'd447) && (mode_sel_active == 3'd5)))
                pixel_rgb = C_YELLOW;
            else if (((tft_x >= 9'd33) && (tft_x <= 9'd88)) ||
                     ((tft_x >= 9'd104) && (tft_x <= 9'd159)) ||
                     ((tft_x >= 9'd175) && (tft_x <= 9'd230)) ||
                     ((tft_x >= 9'd250) && (tft_x <= 9'd305)) ||
                     ((tft_x >= 9'd321) && (tft_x <= 9'd376)) ||
                     ((tft_x >= 9'd392) && (tft_x <= 9'd447)))
                pixel_rgb = C_DIM;
        end

            if (text_pixel2(tft_x, tft_y, 9'd8, 9'd8, 3'd0, mode_sel_active, ratio_pass_latched))
                pixel_rgb = C_WHITE;
            if (text_pixel2(tft_x, tft_y, 9'd284, 9'd8, 3'd1, mode_sel_active, ratio_pass_latched))
                pixel_rgb = C_YELLOW;
            if (text_pixel1(tft_x, tft_y, 9'd8, 9'd46, 3'd4, mode_sel_active, ratio_pass_latched))
                pixel_rgb = C_GREEN;
            if (text_pixel1(tft_x, tft_y, 9'd8, 9'd178, 3'd5, mode_sel_active, ratio_pass_latched))
                pixel_rgb = C_CYAN;
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            led <= 1'b0;
        end else begin
            if (dac_test_output_active)
                led <= dac_pulse_count[20];
            else if (external_output_active)
                led <= dac_pulse_count[15] && !(fifo_overflow || fifo_underflow);
            else
                led <= warm_latched && ratio_pass_latched;
        end
    end

endmodule

module tft_8080_scan_driver #(
    parameter integer CLK_HZ = 50_000_000,
    parameter integer TFT_W  = 480,
    parameter integer TFT_H  = 320,
    parameter integer RENDER_WAIT_CYCLES = 4
) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [15:0] pixel_rgb,
    output reg  [8:0]  pixel_x,
    output reg  [8:0]  pixel_y,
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
    localparam [4:0] S_PIXEL_WAIT = 5'd13;

    reg [4:0] state;
    reg [4:0] return_state;
    reg [4:0] after_write_state;
    reg [4:0] init_step;
    reg [3:0] win_step;
    reg [31:0] delay_count;
    reg [31:0] delay_reload;
    reg [2:0] render_wait_count;
    reg [15:0] pixel_rgb_latched;
    reg [8:0] panel_x;
    reg [8:0] panel_y;

    localparam [8:0] PANEL_W = 9'd320;
    localparam [8:0] PANEL_H = 9'd480;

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
            render_wait_count <= 3'd0;
            pixel_rgb_latched <= 16'd0;
            panel_x <= 9'd0;
            panel_y <= 9'd0;
            pixel_x <= 9'd0;
            pixel_y <= 9'd0;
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
                        5'd7:  begin_write(1'b1, 16'h0000, S_INIT_DONE);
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
                        4'd5: begin_write(1'b1, 16'h01DF, S_WIN_DONE);
                        4'd6: begin_write(1'b0, 16'h002C, S_WIN_DONE);
                        default: begin
                            panel_x <= 9'd0;
                            panel_y <= 9'd0;
                            pixel_x <= 9'd0;
                            pixel_y <= 9'd0;
                            render_wait_count <= 3'd0;
                            state <= S_PIXEL_WAIT;
                        end
                    endcase
                end

                S_PIXEL_WAIT: begin
                    if (render_wait_count == RENDER_WAIT_CYCLES-1) begin
                        render_wait_count <= 3'd0;
                        state <= S_PIXEL;
                    end else begin
                        render_wait_count <= render_wait_count + 3'd1;
                    end
                end

                S_PIXEL: begin
                    pixel_rgb_latched <= pixel_rgb;
                    state <= S_PIXEL_WR;
                end

                S_PIXEL_WR: begin
                    begin_write(1'b1, pixel_rgb_latched, S_PIXEL_ADV);
                end

                S_PIXEL_ADV: begin
                    if ((panel_x == PANEL_W-1) && (panel_y == PANEL_H-1)) begin
                        win_step <= 4'd0;
                        state <= S_WIN;
                    end else begin
                        if (panel_x == PANEL_W-1) begin
                            panel_x <= 9'd0;
                            panel_y <= panel_y + 9'd1;
                            pixel_x <= panel_y + 9'd1;
                            pixel_y <= 9'd0;
                        end else begin
                            panel_x <= panel_x + 9'd1;
                            pixel_x <= panel_y;
                            pixel_y <= panel_x + 9'd1;
                        end
                        render_wait_count <= 3'd0;
                        state <= S_PIXEL_WAIT;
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
