`timescale 1ns/1ps

// Minimal SAME_EDGE ODDR model for Icarus RTL verification.
module ODDR #(
    parameter DDR_CLK_EDGE = "OPPOSITE_EDGE"
) (
    output wire Q,
    input  wire C,
    input  wire CE,
    input  wire D1,
    input  wire D2,
    input  wire R,
    input  wire S
);
    reg rise_data = 1'b0;
    reg fall_data = 1'b0;

    always @(posedge C or posedge R or posedge S) begin
        if (R) begin
            rise_data <= 1'b0;
            fall_data <= 1'b0;
        end else if (S) begin
            rise_data <= 1'b1;
            fall_data <= 1'b1;
        end else if (CE) begin
            rise_data <= D1;
            fall_data <= D2;
        end
    end

    assign Q = C ? rise_data : fall_data;
endmodule
