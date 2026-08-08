`timescale 1ns/1ps

// GMII-to-RGMII transmit boundary for a fixed 1 Gbit/s link. The forwarded
// clock is shifted by 90 degrees in the top-level MMCM for RGMII-ID timing.
module rgmii_tx (
    input  wire       clk125,
    input  wire       clk125_shifted,
    input  wire       rst,
    input  wire [7:0] gmii_data,
    input  wire       gmii_tx_en,
    output wire       rgmii_txc,
    output wire       rgmii_tx_ctl,
    output wire [3:0] rgmii_txd
);

    genvar bit_index;
    generate
        for (bit_index = 0; bit_index < 4; bit_index = bit_index + 1) begin : g_txd
            ODDR #(
                .DDR_CLK_EDGE("SAME_EDGE")
            ) u_txd_oddr (
                .Q(rgmii_txd[bit_index]),
                .C(clk125),
                .CE(1'b1),
                .D1(gmii_data[bit_index]),
                .D2(gmii_data[bit_index+4]),
                .R(rst),
                .S(1'b0)
            );
        end
    endgenerate

    ODDR #(
        .DDR_CLK_EDGE("SAME_EDGE")
    ) u_tx_ctl_oddr (
        .Q(rgmii_tx_ctl),
        .C(clk125),
        .CE(1'b1),
        .D1(gmii_tx_en),
        .D2(gmii_tx_en),
        .R(rst),
        .S(1'b0)
    );

    ODDR #(
        .DDR_CLK_EDGE("SAME_EDGE")
    ) u_txc_oddr (
        .Q(rgmii_txc),
        .C(clk125_shifted),
        .CE(1'b1),
        .D1(1'b1),
        .D2(1'b0),
        .R(rst),
        .S(1'b0)
    );

endmodule
