`timescale 1ns/1ps

// Minimal AD9708 DAC link test: drive a full-scale square wave.
module dac_square_test_top #(
    parameter integer CLK_HZ = 50_000_000
) (
    input  wire       clk,
    input  wire       rst_n,

    output reg  [7:0] da_data,
    output reg        da_clk,

    output wire       beep,
    output reg        led
);

    reg [31:0] counter;

    assign beep = 1'b1;

    always @(posedge clk) begin
        if (!rst_n) begin
            da_data <= 8'h00;
            da_clk <= 1'b0;
            led <= 1'b0;
            counter <= 32'd0;
        end else begin
            counter <= counter + 32'd1;
            da_clk <= counter[5];
            da_data <= counter[15] ? 8'hff : 8'h00;
            led <= counter[24];
        end
    end

endmodule
