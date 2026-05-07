`timescale 1ns/1ps

//==============================================================================
// Contest-board AD/DA top module
//
// Target board:
//   FPGA  : XC7A35T-2FGG484C
//   ADC   : AD9280  8-bit parallel, offset-binary output
//   DAC   : AD9708  8-bit parallel, offset-binary input
//
// Default bring-up path:
//   AD9280 -> sign/width conversion -> 48 kHz 128x FIR -> AD9708
//
// The FIR core has been verified independently. This wrapper is intentionally
// small: it gives the board a real AD/DA data path without hiding the FIR.
//==============================================================================

module interpolation_filter_top #(
    parameter integer CLK_HZ     = 50_000_000,
    parameter integer INPUT_FS_HZ = 48_000,
    parameter integer DATA_BITS   = 24
) (
    input  wire                 clk,
    input  wire                 rst_n,

    input  wire [7:0]           ad_data,
    input  wire                 ad_otr,
    output reg                  ad_clk,

    output reg  [7:0]           da_data,
    output reg                  da_clk,

    output reg                  led
);

    localparam integer SAMPLE_DIV = (CLK_HZ + (INPUT_FS_HZ/2)) / INPUT_FS_HZ;
    localparam integer SAMPLE_CNT_BITS = 16;

    reg [SAMPLE_CNT_BITS-1:0] sample_cnt;
    reg signed [DATA_BITS-1:0] fir_din;
    reg                       fir_din_valid;
    wire                      fir_din_ready;
    wire signed [DATA_BITS-1:0] fir_dout;
    wire                      fir_dout_valid;

    reg [23:0] led_cnt;

    // AD9280/AD9708 use offset-binary coding. Convert the 8-bit ADC value to a
    // signed 24-bit sample by removing midscale and left-aligning.
    function automatic signed [DATA_BITS-1:0] adc_to_signed24;
        input [7:0] adc;
        reg signed [8:0] centered;
        begin
            centered = $signed({1'b0, adc}) - 9'sd128;
            adc_to_signed24 = {{(DATA_BITS-8){centered[8]}}, centered[7:0], 16'd0};
        end
    endfunction

    function automatic [7:0] signed24_to_dac;
        input signed [DATA_BITS-1:0] sample;
        reg signed [8:0] clipped;
        begin
            clipped = sample[DATA_BITS-1:DATA_BITS-9];
            signed24_to_dac = clipped[7:0] + 8'd128;
        end
    endfunction

    interp_48k_128x_fir #(
        .DATA_BITS(DATA_BITS),
        .COEFF_BITS(18)
    ) u_fir (
        .clk(clk),
        .rst_n(rst_n),
        .din(fir_din),
        .din_valid(fir_din_valid),
        .din_ready(fir_din_ready),
        .dout(fir_dout),
        .dout_valid(fir_dout_valid)
    );

    always @(posedge clk) begin
        if (!rst_n) begin
            sample_cnt <= {SAMPLE_CNT_BITS{1'b0}};
            ad_clk <= 1'b0;
            fir_din <= {DATA_BITS{1'b0}};
            fir_din_valid <= 1'b0;
        end else begin
            fir_din_valid <= 1'b0;
            ad_clk <= 1'b0;

            if (sample_cnt == SAMPLE_DIV-1) begin
                sample_cnt <= {SAMPLE_CNT_BITS{1'b0}};
                ad_clk <= 1'b1;
                if (fir_din_ready && !ad_otr) begin
                    fir_din <= adc_to_signed24(ad_data);
                    fir_din_valid <= 1'b1;
                end
            end else begin
                sample_cnt <= sample_cnt + {{(SAMPLE_CNT_BITS-1){1'b0}}, 1'b1};
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            da_data <= 8'd128;
            da_clk <= 1'b0;
        end else begin
            da_clk <= 1'b0;
            if (fir_dout_valid) begin
                da_data <= signed24_to_dac(fir_dout);
                da_clk <= 1'b1;
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            led_cnt <= 24'd0;
            led <= 1'b0;
        end else begin
            led_cnt <= led_cnt + 24'd1;
            if (led_cnt == 24'd0)
                led <= ~led;
        end
    end

endmodule
