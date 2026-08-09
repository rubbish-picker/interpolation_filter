`timescale 1ns/1ps

// Minimal RTL8211E MAC-side fixed-frame diagnostic.
//
// This design intentionally excludes the interpolation core, TFT renderer,
// packetizer, FFT, and sweep logic. It emits a repeating byte pattern through
// the 100 Mbit/s RGMII TX boundary and records returned PHY activity when the
// diagnostic is built with an ILA.
module ethernet_loopback_debug_top (
    input  wire       clk,
    input  wire       rst_n,

    output wire       phy_reset_n,
    output wire       phy_mdc,
    inout  wire       phy_mdio,

    output wire       rgmii_txc,
    output wire       rgmii_tx_ctl,
    output wire [3:0] rgmii_txd,
    input  wire       rgmii_rxc,
    input  wire       rgmii_rx_ctl,
    input  wire [3:0] rgmii_rxd,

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

    wire       phy_init_done;
    wire       phy_init_error;
    wire [4:0] phy_address;
    wire [5:0] phy_init_state;
    wire [2:0] phy_error_code;
    wire [15:0] phy_last_read;
    wire [15:0] phy_bmsr;
    wire [15:0] phy_anlpar;
    wire [15:0] phy_aner;
    wire [15:0] phy_gbsr;
    wire [15:0] phy_physr;

    rtl8211e_loopback_debug_init u_phy_init (
        .clk(clk50),
        .rst_n(phy_reset_n),
        .mdc(phy_mdc),
        .mdio(phy_mdio),
        .init_done(phy_init_done),
        .init_error(phy_init_error),
        .phy_address(phy_address),
        .debug_state(phy_init_state),
        .error_code(phy_error_code),
        .last_read_data(phy_last_read),
        .bmsr_data(phy_bmsr),
        .anlpar_data(phy_anlpar),
        .aner_data(phy_aner),
        .gbsr_data(phy_gbsr),
        .physr_data(phy_physr)
    );

    reg [1:0] phy_ready_25 = 2'b00;
    always @(posedge clk25) begin
        if (!reset_release_25[1])
            phy_ready_25 <= 2'b00;
        else
            phy_ready_25 <= {phy_ready_25[0], phy_init_done};
    end

    reg [6:0] tx_index = 7'd0;
    reg [4:0] txd_permutation = 5'd0;
    reg [31:0] tx_crc = 32'hFFFFFFFF;
    reg [31:0] tx_crc_final = 32'd0;
    wire      gmii_byte_advance;
    wire      gmii_tx_en = phy_ready_25[1] && (tx_index < 7'd72);
    reg [7:0] gmii_data;

    function automatic [31:0] crc32_next_byte;
        input [31:0] crc_in;
        input [7:0] data_in;
        integer bit_index;
        reg [31:0] crc_work;
        begin
            crc_work = crc_in ^ data_in;
            for (bit_index = 0; bit_index < 8; bit_index = bit_index + 1)
                crc_work = crc_work[0] ?
                    ((crc_work >> 1) ^ 32'hEDB88320) :
                    (crc_work >> 1);
            crc32_next_byte = crc_work;
        end
    endfunction

    always @* begin
        case (tx_index)
            7'd0, 7'd1, 7'd2, 7'd3,
            7'd4, 7'd5, 7'd6: gmii_data = 8'h55;
            7'd7:  gmii_data = 8'hD5;
            7'd8:  gmii_data = 8'h6C;
            7'd9:  gmii_data = 8'h1F;
            7'd10: gmii_data = 8'hF7;
            7'd11: gmii_data = 8'hEA;
            7'd12: gmii_data = 8'hC3;
            7'd13: gmii_data = 8'hBE;
            7'd14: gmii_data = 8'h02;
            7'd15: gmii_data = 8'h00;
            7'd16: gmii_data = 8'h00;
            7'd17: gmii_data = 8'h00;
            7'd18: gmii_data = 8'h00;
            7'd19: gmii_data = 8'h01;
            7'd20: gmii_data = 8'h08;
            7'd21: gmii_data = 8'h00;
            7'd22: gmii_data = 8'h45;
            7'd23: gmii_data = 8'h00;
            7'd24: gmii_data = 8'h00;
            7'd25: gmii_data = 8'h2E;
            7'd26: gmii_data = 8'h12;
            7'd27: gmii_data = 8'h34;
            7'd28: gmii_data = 8'h40;
            7'd29: gmii_data = 8'h00;
            7'd30: gmii_data = 8'h40;
            7'd31: gmii_data = 8'h11;
            7'd32: gmii_data = 8'h05;
            7'd33: gmii_data = 8'h91;
            7'd34: gmii_data = 8'hA9;
            7'd35: gmii_data = 8'hFE;
            7'd36: gmii_data = 8'h64;
            7'd37: gmii_data = 8'h02;
            7'd38: gmii_data = 8'hA9;
            7'd39: gmii_data = 8'hFE;
            7'd40: gmii_data = 8'h6A;
            7'd41: gmii_data = 8'hFB;
            7'd42: gmii_data = 8'h0F;
            7'd43: gmii_data = 8'hA0 + txd_permutation;
            7'd44: gmii_data = 8'h0F;
            7'd45: gmii_data = 8'hA0;
            7'd46: gmii_data = 8'h00;
            7'd47: gmii_data = 8'h1A;
            7'd48: gmii_data = 8'h00;
            7'd49: gmii_data = 8'h00;
            7'd50: gmii_data = 8'h49;
            7'd51: gmii_data = 8'h46;
            7'd52: gmii_data = 8'h49;
            7'd53: gmii_data = 8'h52;
            7'd54: gmii_data = 8'h2D;
            7'd55: gmii_data = 8'h44;
            7'd56: gmii_data = 8'h45;
            7'd57: gmii_data = 8'h42;
            7'd58: gmii_data = 8'h55;
            7'd59: gmii_data = 8'h47;
            7'd60: gmii_data = 8'h2D;
            7'd61: gmii_data = 8'h50;
            7'd62: gmii_data = 8'h41;
            7'd63: gmii_data = 8'h43;
            7'd64: gmii_data = 8'h4B;
            7'd65: gmii_data = 8'h45;
            7'd66: gmii_data = 8'h54;
            7'd67: gmii_data = 8'h21;
            7'd68: gmii_data = tx_crc_final[7:0];
            7'd69: gmii_data = tx_crc_final[15:8];
            7'd70: gmii_data = tx_crc_final[23:16];
            7'd71: gmii_data = tx_crc_final[31:24];
            default: gmii_data = 8'h00;
        endcase
    end

    always @(posedge clk25) begin
        if (!phy_ready_25[1]) begin
            tx_index <= 7'd0;
            txd_permutation <= 5'd0;
            tx_crc <= 32'hFFFFFFFF;
            tx_crc_final <= 32'd0;
        end else if (gmii_byte_advance) begin
            if (tx_index == 7'd7)
                tx_crc <= 32'hFFFFFFFF;
            else if ((tx_index >= 7'd8) && (tx_index <= 7'd67)) begin
                tx_crc <= crc32_next_byte(tx_crc, gmii_data);
                if (tx_index == 7'd67)
                    tx_crc_final <= ~crc32_next_byte(tx_crc, gmii_data);
            end

            if (tx_index == 7'd95) begin
                tx_index <= 7'd0;
                txd_permutation <= 5'd0;
            end else begin
                tx_index <= tx_index + 7'd1;
            end
        end
    end

    function automatic [3:0] permute_nibble;
        input [3:0] nibble;
        input [4:0] permutation;
        begin
            case (permutation)
                5'd0:  permute_nibble = {nibble[3], nibble[2], nibble[1], nibble[0]};
                5'd1:  permute_nibble = {nibble[2], nibble[3], nibble[1], nibble[0]};
                5'd2:  permute_nibble = {nibble[3], nibble[1], nibble[2], nibble[0]};
                5'd3:  permute_nibble = {nibble[1], nibble[3], nibble[2], nibble[0]};
                5'd4:  permute_nibble = {nibble[2], nibble[1], nibble[3], nibble[0]};
                5'd5:  permute_nibble = {nibble[1], nibble[2], nibble[3], nibble[0]};
                5'd6:  permute_nibble = {nibble[3], nibble[2], nibble[0], nibble[1]};
                5'd7:  permute_nibble = {nibble[2], nibble[3], nibble[0], nibble[1]};
                5'd8:  permute_nibble = {nibble[3], nibble[0], nibble[2], nibble[1]};
                5'd9:  permute_nibble = {nibble[0], nibble[3], nibble[2], nibble[1]};
                5'd10: permute_nibble = {nibble[2], nibble[0], nibble[3], nibble[1]};
                5'd11: permute_nibble = {nibble[0], nibble[2], nibble[3], nibble[1]};
                5'd12: permute_nibble = {nibble[3], nibble[1], nibble[0], nibble[2]};
                5'd13: permute_nibble = {nibble[1], nibble[3], nibble[0], nibble[2]};
                5'd14: permute_nibble = {nibble[3], nibble[0], nibble[1], nibble[2]};
                5'd15: permute_nibble = {nibble[0], nibble[3], nibble[1], nibble[2]};
                5'd16: permute_nibble = {nibble[1], nibble[0], nibble[3], nibble[2]};
                5'd17: permute_nibble = {nibble[0], nibble[1], nibble[3], nibble[2]};
                5'd18: permute_nibble = {nibble[2], nibble[1], nibble[0], nibble[3]};
                5'd19: permute_nibble = {nibble[1], nibble[2], nibble[0], nibble[3]};
                5'd20: permute_nibble = {nibble[2], nibble[0], nibble[1], nibble[3]};
                5'd21: permute_nibble = {nibble[0], nibble[2], nibble[1], nibble[3]};
                5'd22: permute_nibble = {nibble[1], nibble[0], nibble[2], nibble[3]};
                default: permute_nibble = {nibble[0], nibble[1], nibble[2], nibble[3]};
            endcase
        end
    endfunction

    wire [7:0] gmii_data_permuted = {
        permute_nibble(gmii_data[7:4], txd_permutation),
        permute_nibble(gmii_data[3:0], txd_permutation)
    };

    rgmii_tx #(
        .INVERT_TXC(0)
    ) u_rgmii_tx (
        .clk25(clk25),
        .rst(!phy_ready_25[1]),
        .gmii_data(gmii_data_permuted),
        .gmii_tx_en(gmii_tx_en),
        .gmii_byte_advance(gmii_byte_advance),
        .rgmii_txc(rgmii_txc),
        .rgmii_tx_ctl(rgmii_tx_ctl),
        .rgmii_txd(rgmii_txd)
    );

    // Toggle markers are generated in the returned PHY clock domain. The
    // 50 MHz diagnostic domain synchronizes them and latches activity.
    reg       rx_edge_toggle = 1'b0;
    reg       rx_ctl_toggle = 1'b0;
    reg       rx_data_toggle = 1'b0;
    reg [3:0] rx_last_data = 4'd0;
    wire [3:0] rx_rise_nibble;
    wire [3:0] rx_fall_nibble;
    wire       rx_rise_ctl;
    wire       rx_fall_ctl;
    reg       rx_frame_active = 1'b0;
    reg       rx_nibble_high = 1'b0;
    reg [3:0] rx_low_nibble = 4'd0;
    reg [7:0] rx_decoded_byte = 8'd0;
    reg [7:0] rx_decoded_index = 8'd0;
    reg [7:0] rx_next_index = 8'd0;
    reg       rx_decoded_valid = 1'b0;
    reg [15:0] rx_frame_count = 16'd0;

    genvar rx_bit_index;
    generate
        for (rx_bit_index = 0; rx_bit_index < 4;
             rx_bit_index = rx_bit_index + 1) begin : g_rxd_iddr
            IDDR #(
                .DDR_CLK_EDGE("SAME_EDGE_PIPELINED")
            ) u_rxd_iddr (
                .Q1(rx_rise_nibble[rx_bit_index]),
                .Q2(rx_fall_nibble[rx_bit_index]),
                .C(rgmii_rxc),
                .CE(1'b1),
                .D(rgmii_rxd[rx_bit_index]),
                .R(!phy_reset_n),
                .S(1'b0)
            );
        end
    endgenerate

    IDDR #(
        .DDR_CLK_EDGE("SAME_EDGE_PIPELINED")
    ) u_rx_ctl_iddr (
        .Q1(rx_rise_ctl),
        .Q2(rx_fall_ctl),
        .C(rgmii_rxc),
        .CE(1'b1),
        .D(rgmii_rx_ctl),
        .R(!phy_reset_n),
        .S(1'b0)
    );

    always @(posedge rgmii_rxc) begin
        rx_edge_toggle <= !rx_edge_toggle;
        if (rgmii_rx_ctl)
            rx_ctl_toggle <= !rx_ctl_toggle;
        if (rgmii_rxd != rx_last_data)
            rx_data_toggle <= !rx_data_toggle;
        rx_last_data <= rgmii_rxd;
    end

    // At 100 Mbit/s RGMII repeats each MII nibble on both clock edges.
    // Sampling the rising edge therefore yields one nibble per RXC period.
    always @(posedge rgmii_rxc) begin
        rx_decoded_valid <= 1'b0;
        if (!phy_reset_n) begin
            rx_frame_active <= 1'b0;
            rx_nibble_high <= 1'b0;
            rx_low_nibble <= 4'd0;
            rx_decoded_byte <= 8'd0;
            rx_decoded_index <= 8'd0;
            rx_next_index <= 8'd0;
            rx_frame_count <= 16'd0;
        end else if (!rx_rise_ctl) begin
            if (rx_frame_active)
                rx_frame_count <= rx_frame_count + 16'd1;
            rx_frame_active <= 1'b0;
            rx_nibble_high <= 1'b0;
        end else if (!rx_frame_active) begin
            rx_frame_active <= 1'b1;
            rx_low_nibble <= rx_rise_nibble;
            rx_nibble_high <= 1'b1;
            rx_next_index <= 8'd0;
        end else if (!rx_nibble_high) begin
            rx_low_nibble <= rx_rise_nibble;
            rx_nibble_high <= 1'b1;
        end else begin
            rx_decoded_byte <= {rx_rise_nibble, rx_low_nibble};
            rx_decoded_index <= rx_next_index;
            rx_next_index <= rx_next_index + 8'd1;
            rx_decoded_valid <= 1'b1;
            rx_nibble_high <= 1'b0;
        end
    end

    reg [2:0] rx_edge_sync = 3'b000;
    reg [2:0] rx_ctl_toggle_sync = 3'b000;
    reg [2:0] rx_data_toggle_sync = 3'b000;
    reg [1:0] rx_clock_level_sync = 2'b00;
    reg [1:0] rx_ctl_level_sync = 2'b00;
    reg [7:0] rx_data_level_sync = 8'd0;
    reg       rx_clock_seen = 1'b0;
    reg       rx_ctl_seen = 1'b0;
    reg       rx_data_seen = 1'b0;

    always @(posedge clk50) begin
        if (!reset_release_50[1]) begin
            rx_edge_sync <= 3'b000;
            rx_ctl_toggle_sync <= 3'b000;
            rx_data_toggle_sync <= 3'b000;
            rx_clock_level_sync <= 2'b00;
            rx_ctl_level_sync <= 2'b00;
            rx_data_level_sync <= 8'd0;
            rx_clock_seen <= 1'b0;
            rx_ctl_seen <= 1'b0;
            rx_data_seen <= 1'b0;
        end else begin
            rx_edge_sync <= {rx_edge_sync[1:0], rx_edge_toggle};
            rx_ctl_toggle_sync <= {
                rx_ctl_toggle_sync[1:0], rx_ctl_toggle
            };
            rx_data_toggle_sync <= {
                rx_data_toggle_sync[1:0], rx_data_toggle
            };
            rx_clock_level_sync <= {
                rx_clock_level_sync[0], rgmii_rxc
            };
            rx_ctl_level_sync <= {
                rx_ctl_level_sync[0], rgmii_rx_ctl
            };
            rx_data_level_sync <= {
                rx_data_level_sync[3:0], rgmii_rxd
            };

            if (rx_edge_sync[2] != rx_edge_sync[1])
                rx_clock_seen <= 1'b1;
            if (rx_ctl_toggle_sync[2] != rx_ctl_toggle_sync[1])
                rx_ctl_seen <= 1'b1;
            if (rx_data_toggle_sync[2] != rx_data_toggle_sync[1])
                rx_data_seen <= 1'b1;
        end
    end

    // Keep each diagnostic separately named so an ILA capture can be read
    // directly without reconstructing a synthesis-dependent packed bus.
    (* mark_debug = "true" *) wire        dbg_phy_init_error = phy_init_error;
    (* mark_debug = "true" *) wire        dbg_phy_init_done = phy_init_done;
    (* mark_debug = "true" *) wire        dbg_phy_reset_n = phy_reset_n;
    (* mark_debug = "true" *) wire [5:0]  dbg_phy_init_state = phy_init_state;
    (* mark_debug = "true" *) wire [2:0]  dbg_phy_error_code = phy_error_code;
    (* mark_debug = "true" *) wire [15:0] dbg_phy_last_read = phy_last_read;
    (* mark_debug = "true" *) wire [15:0] dbg_phy_bmsr = phy_bmsr;
    (* mark_debug = "true" *) wire [15:0] dbg_phy_anlpar = phy_anlpar;
    (* mark_debug = "true" *) wire [15:0] dbg_phy_aner = phy_aner;
    (* mark_debug = "true" *) wire [15:0] dbg_phy_gbsr = phy_gbsr;
    (* mark_debug = "true" *) wire [15:0] dbg_phy_physr = phy_physr;
    (* mark_debug = "true" *) wire        dbg_phy_ready_25 = phy_ready_25[1];
    (* mark_debug = "true" *) wire [6:0]  dbg_tx_index = tx_index;
    (* mark_debug = "true" *) wire [7:0]  dbg_gmii_data = gmii_data;
    (* mark_debug = "true" *) wire        dbg_gmii_tx_en = gmii_tx_en;
    (* mark_debug = "true" *) wire        dbg_gmii_byte_advance =
        gmii_byte_advance;
    (* mark_debug = "true" *) wire        dbg_rx_clock_seen = rx_clock_seen;
    (* mark_debug = "true" *) wire        dbg_rx_ctl_seen = rx_ctl_seen;
    (* mark_debug = "true" *) wire        dbg_rx_data_seen = rx_data_seen;
    (* mark_debug = "true" *) wire [7:0]  dbg_rx_decoded_byte =
        rx_decoded_byte;
    (* mark_debug = "true" *) wire [7:0]  dbg_rx_decoded_index =
        rx_decoded_index;
    (* mark_debug = "true" *) wire        dbg_rx_decoded_valid =
        rx_decoded_valid;
    (* mark_debug = "true" *) wire [15:0] dbg_rx_frame_count =
        rx_frame_count;
    (* mark_debug = "true" *) wire [3:0]  dbg_rx_rise_nibble =
        rx_rise_nibble;
    (* mark_debug = "true" *) wire [3:0]  dbg_rx_fall_nibble =
        rx_fall_nibble;
    (* mark_debug = "true" *) wire        dbg_rx_rise_ctl = rx_rise_ctl;
    (* mark_debug = "true" *) wire        dbg_rx_fall_ctl = rx_fall_ctl;

    assign led = phy_init_done && rx_clock_seen && rx_ctl_seen && rx_data_seen;
endmodule

module rtl8211e_loopback_debug_init #(
    parameter integer CLK_HZ = 50_000_000,
    parameter integer MDC_HZ = 1_000_000
) (
    input  wire       clk,
    input  wire       rst_n,
    output wire       mdc,
    inout  wire       mdio,
    output reg        init_done,
    output reg        init_error,
    output reg  [4:0] phy_address,
    output wire [5:0] debug_state,
    output reg  [2:0] error_code,
    output reg [15:0] last_read_data,
    output reg [15:0] bmsr_data,
    output reg [15:0] anlpar_data,
    output reg [15:0] aner_data,
    output reg [15:0] gbsr_data,
    output reg [15:0] physr_data
);
    localparam [5:0] S_WAIT              = 6'd0;
    localparam [5:0] S_SCAN_START        = 6'd1;
    localparam [5:0] S_SCAN_WAIT         = 6'd2;
    localparam [5:0] S_PAGE_START        = 6'd3;
    localparam [5:0] S_PAGE_WAIT         = 6'd4;
    localparam [5:0] S_EXT_START         = 6'd5;
    localparam [5:0] S_EXT_WAIT          = 6'd6;
    localparam [5:0] S_DELAY_READ_START  = 6'd7;
    localparam [5:0] S_DELAY_READ_WAIT   = 6'd8;
    localparam [5:0] S_DELAY_WRITE_START = 6'd9;
    localparam [5:0] S_DELAY_WRITE_WAIT  = 6'd10;
    localparam [5:0] S_DELAY_CHECK_START = 6'd11;
    localparam [5:0] S_DELAY_CHECK_WAIT  = 6'd12;
    localparam [5:0] S_RESTORE_START     = 6'd13;
    localparam [5:0] S_RESTORE_WAIT      = 6'd14;
    localparam [5:0] S_BMCR_WRITE_START  = 6'd15;
    localparam [5:0] S_BMCR_WRITE_WAIT   = 6'd16;
    localparam [5:0] S_BMCR_CHECK_START  = 6'd17;
    localparam [5:0] S_BMCR_CHECK_WAIT   = 6'd18;
    localparam [5:0] S_ANAR_WRITE_START  = 6'd19;
    localparam [5:0] S_ANAR_WRITE_WAIT   = 6'd20;
    localparam [5:0] S_GBCR_WRITE_START  = 6'd21;
    localparam [5:0] S_GBCR_WRITE_WAIT   = 6'd22;
    localparam [5:0] S_DONE              = 6'd23;
    localparam [5:0] S_BMSR_WAIT         = 6'd24;
    localparam [5:0] S_ERROR             = 6'd25;
    localparam [5:0] S_ANLPAR_START      = 6'd26;
    localparam [5:0] S_ANLPAR_WAIT       = 6'd27;
    localparam [5:0] S_ANER_START        = 6'd28;
    localparam [5:0] S_ANER_WAIT         = 6'd29;
    localparam [5:0] S_GBSR_START        = 6'd30;
    localparam [5:0] S_GBSR_WAIT         = 6'd31;
    localparam [5:0] S_PHYSR_START       = 6'd32;
    localparam [5:0] S_PHYSR_WAIT        = 6'd33;
    localparam [15:0] BMCR_CONFIG        = 16'h1200;
    localparam [15:0] BMCR_VERIFY_MASK   = 16'h1000;

    reg [5:0] state = S_WAIT;
    assign debug_state = state;

    localparam integer STARTUP_WAIT_CYCLES = CLK_HZ / 10;
    reg [31:0] startup_counter = 32'd0;
    reg [4:0] scan_address = 5'd0;
    reg [15:0] delay_register_value = 16'd0;

    reg        transaction_start = 1'b0;
    reg        transaction_read = 1'b0;
    reg [4:0]  transaction_phy_address = 5'd0;
    reg [4:0]  transaction_register_address = 5'd0;
    reg [15:0] transaction_write_data = 16'd0;
    wire       transaction_busy;
    wire       transaction_done;
    wire       transaction_read_ack;
    wire [15:0] transaction_read_data;

    debug_mdio_clause22_master #(
        .CLK_HZ(CLK_HZ),
        .MDC_HZ(MDC_HZ)
    ) u_mdio (
        .clk(clk),
        .rst_n(rst_n),
        .start(transaction_start),
        .read_not_write(transaction_read),
        .phy_address(transaction_phy_address),
        .register_address(transaction_register_address),
        .write_data(transaction_write_data),
        .busy(transaction_busy),
        .done(transaction_done),
        .read_ack(transaction_read_ack),
        .read_data(transaction_read_data),
        .mdc(mdc),
        .mdio(mdio)
    );

    task start_transaction;
        input       read_not_write;
        input [4:0] register_address;
        input [15:0] write_data;
        begin
            transaction_read <= read_not_write;
            transaction_phy_address <= phy_address;
            transaction_register_address <= register_address;
            transaction_write_data <= write_data;
            transaction_start <= 1'b1;
        end
    endtask

    always @(posedge clk) begin
        if (!rst_n) begin
            state <= S_WAIT;
            startup_counter <= 32'd0;
            scan_address <= 5'd0;
            phy_address <= 5'd0;
            delay_register_value <= 16'd0;
            transaction_start <= 1'b0;
            transaction_read <= 1'b0;
            transaction_phy_address <= 5'd0;
            transaction_register_address <= 5'd0;
            transaction_write_data <= 16'd0;
            init_done <= 1'b0;
            init_error <= 1'b0;
            error_code <= 3'd0;
            last_read_data <= 16'd0;
            bmsr_data <= 16'd0;
            anlpar_data <= 16'd0;
            aner_data <= 16'd0;
            gbsr_data <= 16'd0;
            physr_data <= 16'd0;
        end else begin
            transaction_start <= 1'b0;
            if (transaction_done && transaction_read)
                last_read_data <= transaction_read_data;
            case (state)
                S_WAIT: begin
                    if (startup_counter == STARTUP_WAIT_CYCLES-1) begin
                        startup_counter <= 32'd0;
                        scan_address <= 5'd0;
                        state <= S_SCAN_START;
                    end else begin
                        startup_counter <= startup_counter + 32'd1;
                    end
                end

                S_SCAN_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b1;
                        transaction_phy_address <= scan_address;
                        transaction_register_address <= 5'd2;
                        transaction_write_data <= 16'd0;
                        transaction_start <= 1'b1;
                        state <= S_SCAN_WAIT;
                    end
                end

                S_SCAN_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack &&
                            (transaction_read_data == 16'h001C)) begin
                            phy_address <= scan_address;
                            state <= S_PAGE_START;
                        end else if (scan_address == 5'd31) begin
                            error_code <= 3'd1;
                            state <= S_ERROR;
                        end else begin
                            scan_address <= scan_address + 5'd1;
                            state <= S_SCAN_START;
                        end
                    end
                end

                S_PAGE_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b0, 5'd31, 16'h0007);
                        state <= S_PAGE_WAIT;
                    end
                end
                S_PAGE_WAIT:
                    if (transaction_done)
                        state <= S_EXT_START;

                S_EXT_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b0, 5'd30, 16'h00A4);
                        state <= S_EXT_WAIT;
                    end
                end
                S_EXT_WAIT:
                    if (transaction_done)
                        state <= S_DELAY_READ_START;

                S_DELAY_READ_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b1, 5'd28, 16'd0);
                        state <= S_DELAY_READ_WAIT;
                    end
                end
                S_DELAY_READ_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack) begin
                            delay_register_value <=
                                (transaction_read_data & 16'hC7FF) | 16'h3800;
                            state <= S_DELAY_WRITE_START;
                        end else begin
                            error_code <= 3'd2;
                            state <= S_ERROR;
                        end
                    end
                end

                S_DELAY_WRITE_START: begin
                    if (!transaction_busy) begin
                        start_transaction(
                            1'b0, 5'd28, delay_register_value
                        );
                        state <= S_DELAY_WRITE_WAIT;
                    end
                end
                S_DELAY_WRITE_WAIT:
                    if (transaction_done)
                        state <= S_DELAY_CHECK_START;

                S_DELAY_CHECK_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b1, 5'd28, 16'd0);
                        state <= S_DELAY_CHECK_WAIT;
                    end
                end
                S_DELAY_CHECK_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack &&
                            ((transaction_read_data & 16'h3800) == 16'h3800))
                            state <= S_RESTORE_START;
                        else begin
                            error_code <= 3'd3;
                            state <= S_ERROR;
                        end
                    end
                end

                S_RESTORE_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b0, 5'd31, 16'h0000);
                        state <= S_RESTORE_WAIT;
                    end
                end
                S_RESTORE_WAIT:
                    if (transaction_done)
                        state <= S_ANAR_WRITE_START;

                S_ANAR_WRITE_START: begin
                    if (!transaction_busy) begin
                        // Advertise only 100BASE-TX half/full duplex.
                        start_transaction(1'b0, 5'd4, 16'h0181);
                        state <= S_ANAR_WRITE_WAIT;
                    end
                end
                S_ANAR_WRITE_WAIT:
                    if (transaction_done)
                        state <= S_GBCR_WRITE_START;

                S_GBCR_WRITE_START: begin
                    if (!transaction_busy) begin
                        // Do not advertise any 1000BASE-T capability.
                        start_transaction(1'b0, 5'd9, 16'h0000);
                        state <= S_GBCR_WRITE_WAIT;
                    end
                end
                S_GBCR_WRITE_WAIT:
                    if (transaction_done)
                        state <= S_BMCR_WRITE_START;

                S_BMCR_WRITE_START: begin
                    if (!transaction_busy) begin
                        // Force 100 Mbit/s full duplex with PHY digital
                        // loopback for the MAC-side path diagnostic.
                        start_transaction(1'b0, 5'd0, BMCR_CONFIG);
                        state <= S_BMCR_WRITE_WAIT;
                    end
                end
                S_BMCR_WRITE_WAIT:
                    if (transaction_done)
                        state <= S_BMCR_CHECK_START;

                S_BMCR_CHECK_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b1, 5'd0, 16'd0);
                        state <= S_BMCR_CHECK_WAIT;
                    end
                end
                S_BMCR_CHECK_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack &&
                            ((transaction_read_data & BMCR_VERIFY_MASK) ==
                             BMCR_VERIFY_MASK))
                            state <= S_DONE;
                        else begin
                            error_code <= 3'd4;
                            state <= S_ERROR;
                        end
                    end
                end

                S_DONE: begin
                    init_done <= 1'b1;
                    if (!transaction_busy) begin
                        start_transaction(1'b1, 5'd1, 16'd0);
                        state <= S_BMSR_WAIT;
                    end
                end

                S_BMSR_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack)
                            bmsr_data <= transaction_read_data;
                        state <= S_ANLPAR_START;
                    end
                end

                S_ANLPAR_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b1, 5'd5, 16'd0);
                        state <= S_ANLPAR_WAIT;
                    end
                end
                S_ANLPAR_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack)
                            anlpar_data <= transaction_read_data;
                        state <= S_ANER_START;
                    end
                end

                S_ANER_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b1, 5'd6, 16'd0);
                        state <= S_ANER_WAIT;
                    end
                end
                S_ANER_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack)
                            aner_data <= transaction_read_data;
                        state <= S_GBSR_START;
                    end
                end

                S_GBSR_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b1, 5'd10, 16'd0);
                        state <= S_GBSR_WAIT;
                    end
                end
                S_GBSR_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack)
                            gbsr_data <= transaction_read_data;
                        state <= S_PHYSR_START;
                    end
                end

                S_PHYSR_START: begin
                    if (!transaction_busy) begin
                        start_transaction(1'b1, 5'd26, 16'd0);
                        state <= S_PHYSR_WAIT;
                    end
                end
                S_PHYSR_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack)
                            physr_data <= transaction_read_data;
                        state <= S_DONE;
                    end
                end

                S_ERROR: begin
                    init_error <= 1'b1;
                end

                default: state <= S_ERROR;
            endcase
        end
    end
endmodule

module debug_mdio_clause22_master #(
    parameter integer CLK_HZ = 50_000_000,
    parameter integer MDC_HZ = 1_000_000
) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,
    input  wire        read_not_write,
    input  wire [4:0]  phy_address,
    input  wire [4:0]  register_address,
    input  wire [15:0] write_data,
    output reg         busy,
    output reg         done,
    output reg         read_ack,
    output reg  [15:0] read_data,
    output wire        mdc,
    inout  wire        mdio
);
    localparam integer HALF_PERIOD_CYCLES = CLK_HZ / (2 * MDC_HZ);
    localparam integer DIVIDER_BITS =
        (HALF_PERIOD_CYCLES <= 2) ? 1 : $clog2(HALF_PERIOD_CYCLES);

    reg [DIVIDER_BITS-1:0] divider_count;
    reg mdc_reg;
    reg [5:0] bit_index;
    reg transaction_read;
    reg [4:0] latched_phy_address;
    reg [4:0] latched_register_address;
    reg [15:0] latched_write_data;
    reg mdio_output_enable;
    reg mdio_output_value;
    wire mdio_input_value = mdio;

    assign mdc = mdc_reg;
    assign mdio = mdio_output_enable ? mdio_output_value : 1'bz;

    always @* begin
        mdio_output_enable = 1'b0;
        mdio_output_value = 1'b1;
        if (busy) begin
            mdio_output_enable = 1'b1;
            if (bit_index < 6'd32) begin
                mdio_output_value = 1'b1;
            end else begin
                case (bit_index)
                    6'd32: mdio_output_value = 1'b0;
                    6'd33: mdio_output_value = 1'b1;
                    6'd34: mdio_output_value = transaction_read;
                    6'd35: mdio_output_value = !transaction_read;
                    6'd36: mdio_output_value = latched_phy_address[4];
                    6'd37: mdio_output_value = latched_phy_address[3];
                    6'd38: mdio_output_value = latched_phy_address[2];
                    6'd39: mdio_output_value = latched_phy_address[1];
                    6'd40: mdio_output_value = latched_phy_address[0];
                    6'd41: mdio_output_value = latched_register_address[4];
                    6'd42: mdio_output_value = latched_register_address[3];
                    6'd43: mdio_output_value = latched_register_address[2];
                    6'd44: mdio_output_value = latched_register_address[1];
                    6'd45: mdio_output_value = latched_register_address[0];
                    6'd46: begin
                        mdio_output_enable = !transaction_read;
                        mdio_output_value = 1'b1;
                    end
                    6'd47: begin
                        mdio_output_enable = !transaction_read;
                        mdio_output_value = 1'b0;
                    end
                    default: begin
                        mdio_output_enable = !transaction_read;
                        mdio_output_value =
                            latched_write_data[6'd63-bit_index];
                    end
                endcase
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            divider_count <= {DIVIDER_BITS{1'b0}};
            mdc_reg <= 1'b0;
            bit_index <= 6'd0;
            transaction_read <= 1'b0;
            latched_phy_address <= 5'd0;
            latched_register_address <= 5'd0;
            latched_write_data <= 16'd0;
            busy <= 1'b0;
            done <= 1'b0;
            read_ack <= 1'b0;
            read_data <= 16'd0;
        end else begin
            done <= 1'b0;
            if (!busy) begin
                mdc_reg <= 1'b0;
                divider_count <= {DIVIDER_BITS{1'b0}};
                if (start) begin
                    transaction_read <= read_not_write;
                    latched_phy_address <= phy_address;
                    latched_register_address <= register_address;
                    latched_write_data <= write_data;
                    bit_index <= 6'd0;
                    read_ack <= 1'b0;
                    read_data <= 16'd0;
                    busy <= 1'b1;
                end
            end else if (divider_count == HALF_PERIOD_CYCLES-1) begin
                divider_count <= {DIVIDER_BITS{1'b0}};
                if (!mdc_reg) begin
                    mdc_reg <= 1'b1;
                    if (transaction_read) begin
                        if (bit_index == 6'd47)
                            read_ack <= !mdio_input_value;
                        else if (bit_index >= 6'd48)
                            read_data[6'd63-bit_index] <= mdio_input_value;
                    end
                end else begin
                    mdc_reg <= 1'b0;
                    if (bit_index == 6'd63) begin
                        busy <= 1'b0;
                        done <= 1'b1;
                    end else begin
                        bit_index <= bit_index + 6'd1;
                    end
                end
            end else begin
                divider_count <=
                    divider_count +
                    {{(DIVIDER_BITS-1){1'b0}}, 1'b1};
            end
        end
    end
endmodule
