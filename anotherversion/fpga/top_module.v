//==============================================================================
// Interpolation filter FPGA top module
// Board-level bring-up path wired to the 44.1kHz -> 5.6448MHz 128x filter.
//==============================================================================

module interpolation_filter_top (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        audio_clk,
    input  wire [23:0] din,
    input  wire        din_valid,
    input  wire [1:0]  rate_sel,
    output wire        audio_clk_out,
    output wire        mclk_out,
    output wire        bclk_out,
    output wire        lrclk_out,
    output wire [23:0] dout,
    output wire        dout_valid
);

    wire clk_100m;
    wire clk_locked;
    wire audio_clk_buf;

    wire [23:0] fir_dout;
    wire        fir_dout_valid;
    wire        fir_din_ready;

    // Keep the board clocking shell simple for current RTL bring-up.
    IBUFG u_audio_ibufg (
        .I(audio_clk),
        .O(audio_clk_buf)
    );

    assign clk_100m = clk;
    assign clk_locked = 1'b1;

    interp_44k1_128x_fir #(
        .DATA_BITS(24),
        .COEFF_BITS(18)
    ) u_fir (
        .clk(clk_100m),
        .rst_n(rst_n & clk_locked),
        .din(din),
        .din_valid(din_valid),
        .din_ready(fir_din_ready),
        .dout(fir_dout),
        .dout_valid(fir_dout_valid)
    );

    assign dout = fir_dout;
    assign dout_valid = fir_dout_valid;

    // Placeholder output clock routing for board bring-up.
    assign audio_clk_out = audio_clk_buf;
    assign mclk_out = clk_100m;
    assign bclk_out = clk_100m;
    assign lrclk_out = rate_sel[0] ^ rate_sel[0];

endmodule
