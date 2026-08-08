`timescale 1ns/1ps

// Byte-stream-to-RGMII transmit boundary for a fixed 100 Mbit/s link.
// At 100 Mbit/s RGMII carries one MII nibble per 25 MHz clock period and
// repeats that nibble on both DDR edges. A byte therefore advances after the
// high nibble has occupied the second clock period. TXC leaves the FPGA
// source-synchronous with TXD/TX_CTL; the RTL8211E adds the required TX clock
// sampling delay internally.
module rgmii_tx #(
    parameter integer INVERT_TXC = 0
) (
    input  wire       clk25,
    input  wire       rst,
    input  wire [7:0] gmii_data,
    input  wire       gmii_tx_en,
    output wire       gmii_byte_advance,
    output wire       rgmii_txc,
    output wire       rgmii_tx_ctl,
    output wire [3:0] rgmii_txd
);

    reg nibble_high = 1'b0;
    wire [3:0] rgmii_nibble =
        nibble_high ? gmii_data[7:4] : gmii_data[3:0];

    always @(posedge clk25) begin
        if (rst)
            nibble_high <= 1'b0;
        else
            nibble_high <= !nibble_high;
    end

    assign gmii_byte_advance = nibble_high;

    genvar bit_index;
    generate
        for (bit_index = 0; bit_index < 4; bit_index = bit_index + 1) begin : g_txd
            ODDR #(
                .DDR_CLK_EDGE("SAME_EDGE")
            ) u_txd_oddr (
                .Q(rgmii_txd[bit_index]),
                .C(clk25),
                .CE(1'b1),
                .D1(rgmii_nibble[bit_index]),
                .D2(rgmii_nibble[bit_index]),
                .R(rst),
                .S(1'b0)
            );
        end
    endgenerate

    ODDR #(
        .DDR_CLK_EDGE("SAME_EDGE")
    ) u_tx_ctl_oddr (
        .Q(rgmii_tx_ctl),
        .C(clk25),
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
        .C(clk25),
        .CE(1'b1),
        .D1(INVERT_TXC ? 1'b0 : 1'b1),
        .D2(INVERT_TXC ? 1'b1 : 1'b0),
        .R(rst),
        .S(1'b0)
    );

endmodule
