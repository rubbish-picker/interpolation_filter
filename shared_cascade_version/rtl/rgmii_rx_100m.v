`timescale 1ns/1ps

// RGMII receive boundary for a negotiated 100 Mbit/s link.
// RTL8211E repeats each MII nibble on both RXC edges at 100 Mbit/s, so the
// rising-edge sample supplies one nibble per 25 MHz clock period.
module rgmii_rx_100m (
    input  wire        rst_n,
    input  wire        rgmii_rxc,
    input  wire        rgmii_rx_ctl,
    input  wire [3:0]  rgmii_rxd,

    output reg         frame_start,
    output reg         frame_end,
    output reg         frame_error,
    output reg  [10:0] byte_index,
    output reg  [7:0]  byte_data,
    output reg         byte_valid
);
    wire [3:0] rise_nibble;
    wire [3:0] fall_nibble;
    wire       rise_ctl;
    wire       fall_ctl;

    genvar bit_index;
    generate
        for (bit_index = 0; bit_index < 4; bit_index = bit_index + 1) begin : g_rxd_iddr
            IDDR #(
                .DDR_CLK_EDGE("SAME_EDGE_PIPELINED")
            ) u_rxd_iddr (
                .Q1(rise_nibble[bit_index]),
                .Q2(fall_nibble[bit_index]),
                .C(rgmii_rxc),
                .CE(1'b1),
                .D(rgmii_rxd[bit_index]),
                .R(!rst_n),
                .S(1'b0)
            );
        end
    endgenerate

    IDDR #(
        .DDR_CLK_EDGE("SAME_EDGE_PIPELINED")
    ) u_rx_ctl_iddr (
        .Q1(rise_ctl),
        .Q2(fall_ctl),
        .C(rgmii_rxc),
        .CE(1'b1),
        .D(rgmii_rx_ctl),
        .R(!rst_n),
        .S(1'b0)
    );

    reg        frame_active = 1'b0;
    reg        nibble_high = 1'b0;
    reg [3:0]  low_nibble = 4'd0;
    reg [10:0] next_byte_index = 11'd0;

    always @(posedge rgmii_rxc) begin
        frame_start <= 1'b0;
        frame_end <= 1'b0;
        byte_valid <= 1'b0;

        if (!rst_n) begin
            frame_active <= 1'b0;
            nibble_high <= 1'b0;
            low_nibble <= 4'd0;
            next_byte_index <= 11'd0;
            byte_index <= 11'd0;
            byte_data <= 8'd0;
            frame_error <= 1'b0;
        end else if (!rise_ctl) begin
            if (frame_active)
                frame_end <= 1'b1;
            frame_active <= 1'b0;
            nibble_high <= 1'b0;
        end else if (!frame_active) begin
            frame_active <= 1'b1;
            frame_start <= 1'b1;
            // SAME_EDGE_PIPELINED presents the first asserted rising-edge
            // RX_DV beside the preceding idle falling-edge sample.  Their
            // mismatch is the normal frame boundary, not RX_ER.
            frame_error <= 1'b0;
            low_nibble <= rise_nibble;
            nibble_high <= 1'b1;
            next_byte_index <= 11'd0;
        end else begin
            if (rise_ctl != fall_ctl)
                frame_error <= 1'b1;
            if (!nibble_high) begin
                low_nibble <= rise_nibble;
                nibble_high <= 1'b1;
            end else begin
                byte_data <= {rise_nibble, low_nibble};
                byte_index <= next_byte_index;
                next_byte_index <= next_byte_index + 11'd1;
                byte_valid <= 1'b1;
                nibble_high <= 1'b0;
            end
        end
    end
endmodule
