`timescale 1ns/1ps

// Minimal protocol-v2 Ethernet diagnostic.
//
// This top intentionally excludes the FIR cores, TFT, keypad, DAC, FFT, and
// sweep controller. Two counters provide deterministic input/output samples
// to the production packetizer so the PHY/packetizer path can be tested alone.
module ethernet_packetizer_debug_top (
    input  wire       clk,
    input  wire       rst_n,

    output wire       phy_reset_n,
    output wire       phy_mdc,
    inout  wire       phy_mdio,

    output wire       rgmii_txc,
    output wire       rgmii_tx_ctl,
    output wire [3:0] rgmii_txd,

    output wire       led
);
    wire mmcm_clkfb_raw;
    wire mmcm_clkfb;
    wire mmcm_clk50_raw;
    wire mmcm_clk25_raw;
    wire clk50;
    wire clk25;
    wire mmcm_locked;

    MMCME2_BASE #(
        .BANDWIDTH("OPTIMIZED"),
        .CLKFBOUT_MULT_F(50.000),
        .CLKIN1_PERIOD(50.000),
        .CLKOUT0_DIVIDE_F(20.000),
        .CLKOUT1_DIVIDE(40),
        .DIVCLK_DIVIDE(1),
        .STARTUP_WAIT("FALSE")
    ) u_mmcm (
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

    reg [1:0] reset_release_50 = 2'b00;
    reg [1:0] reset_release_25 = 2'b00;
    reg [1:0] phy_ready_25 = 2'b00;
    reg [19:0] phy_reset_counter = 20'd0;

    always @(posedge clk50) begin
        if (!rst_n || !mmcm_locked)
            reset_release_50 <= 2'b00;
        else
            reset_release_50 <= {reset_release_50[0], 1'b1};
    end

    always @(posedge clk25) begin
        if (!rst_n || !mmcm_locked)
            reset_release_25 <= 2'b00;
        else
            reset_release_25 <= {reset_release_25[0], 1'b1};
    end

    always @(posedge clk50) begin
        if (!reset_release_50[1])
            phy_reset_counter <= 20'd0;
        else if (phy_reset_counter != 20'd500_000)
            phy_reset_counter <= phy_reset_counter + 20'd1;
    end

    assign phy_reset_n = (phy_reset_counter == 20'd500_000);

    (* mark_debug = "true" *) wire phy_init_done;
    rtl8211e_mdio_init u_phy_init (
        .clk(clk50),
        .rst_n(phy_reset_n),
        .mdc(phy_mdc),
        .mdio(phy_mdio),
        .init_done(phy_init_done)
    );

    always @(posedge clk25) begin
        if (!reset_release_25[1])
            phy_ready_25 <= 2'b00;
        else
            phy_ready_25 <= {phy_ready_25[0], phy_init_done};
    end

    reg [10:0] input_divider = 11'd0;
    reg [8:0] output_divider = 9'd0;
    reg signed [23:0] input_sample = -24'sd2_000_000;
    reg signed [23:0] output_sample = -24'sd1_000_000;
    reg [63:0] timestamp = 64'd0;

    (* mark_debug = "true" *) wire input_sample_valid =
        (input_divider == 11'd1133);
    (* mark_debug = "true" *) wire output_sample_valid =
        (output_divider == 9'd282);

    always @(posedge clk50) begin
        if (!reset_release_50[1]) begin
            input_divider <= 11'd0;
            output_divider <= 9'd0;
            input_sample <= -24'sd2_000_000;
            output_sample <= -24'sd1_000_000;
            timestamp <= 64'd0;
        end else begin
            timestamp <= timestamp + 64'd1;

            if (input_sample_valid) begin
                input_divider <= 11'd0;
                input_sample <= input_sample + 24'sd16_000;
            end else begin
                input_divider <= input_divider + 11'd1;
            end

            if (output_sample_valid) begin
                output_divider <= 9'd0;
                output_sample <= output_sample + 24'sd8_000;
            end else begin
                output_divider <= output_divider + 9'd1;
            end
        end
    end

    (* mark_debug = "true" *) wire [7:0] gmii_txd;
    (* mark_debug = "true" *) wire gmii_tx_en;
    (* mark_debug = "true" *) wire gmii_byte_advance;
    (* mark_debug = "true" *) wire [31:0] dropped_samples;

    ifir_dual_udp_packetizer u_packetizer (
        .capture_clk(clk50),
        .tx_clk(clk25),
        .capture_rst_n(reset_release_50[1]),
        .tx_rst_n(reset_release_25[1]),
        .tx_byte_advance(gmii_byte_advance),
        .input_sample_data(input_sample),
        .input_sample_valid(input_sample_valid),
        .input_sample_timestamp(timestamp),
        .input_rate_hz(32'd44_100),
        .output_sample_data(output_sample),
        .output_sample_valid(output_sample_valid),
        .output_sample_timestamp(timestamp),
        .output_rate_hz(32'd176_400),
        .mode_sel(3'd0),
        .status_flags(8'h40),
        .tone_hz(32'd1_000),
        .sweep_point_index(8'hFF),
        .gmii_txd(gmii_txd),
        .gmii_tx_en(gmii_tx_en),
        .dropped_samples(dropped_samples)
    );

    rgmii_tx #(
        .INVERT_TXC(0)
    ) u_rgmii_tx (
        .clk25(clk25),
        .rst(!reset_release_25[1]),
        .gmii_data(gmii_txd),
        .gmii_tx_en(gmii_tx_en),
        .gmii_byte_advance(gmii_byte_advance),
        .rgmii_txc(rgmii_txc),
        .rgmii_tx_ctl(rgmii_tx_ctl),
        .rgmii_txd(rgmii_txd)
    );

    assign led = phy_init_done;
endmodule
