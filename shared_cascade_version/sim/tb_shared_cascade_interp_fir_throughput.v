`timescale 1ns/1ps

module tb_shared_cascade_interp_fir_throughput;
`ifdef TEST_MODE
    parameter integer MODE = `TEST_MODE;
`else
    parameter integer MODE = 2;
`endif

    localparam integer RATIO = ((MODE == 0) || (MODE == 3)) ? 4 :
                               ((MODE == 1) || (MODE == 4)) ? 8 : 128;
    localparam integer CYCLES_AVAILABLE = (MODE <= 2) ? 1133 : 1041;

    reg clk;
    reg rst_n;
    reg signed [23:0] din;
    reg din_valid;
    wire din_ready;
    wire signed [23:0] dout;
    wire dout_valid;

    integer busy_cycles;
    integer output_count;

    shared_cascade_interp_fir u_dut (
        .clk(clk), .rst_n(rst_n), .mode_sel(MODE[2:0]),
        .din(din), .din_valid(din_valid), .din_ready(din_ready),
        .dout(dout), .dout_valid(dout_valid)
    );

    always #10 clk = ~clk;

    always @(posedge clk) begin
        if (dout_valid)
            output_count <= output_count + 1;
    end

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;
        din = 24'sd1048576;
        din_valid = 1'b0;
        busy_cycles = 0;
        output_count = 0;

        repeat (8) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;
        while (!din_ready)
            @(negedge clk);

        din_valid = 1'b1;
        @(negedge clk);
        din_valid = 1'b0;

        while (!din_ready) begin
            @(negedge clk);
            busy_cycles = busy_cycles + 1;
        end
        repeat (2) @(negedge clk);

        if ((output_count == RATIO) && (busy_cycles <= CYCLES_AVAILABLE))
            $display("PASS mode=%0d ratio=%0d busy_cycles=%0d available_cycles=%0d margin=%0d outputs=%0d",
                     MODE, RATIO, busy_cycles, CYCLES_AVAILABLE,
                     CYCLES_AVAILABLE-busy_cycles, output_count);
        else
            $display("FAIL mode=%0d ratio=%0d busy_cycles=%0d available_cycles=%0d outputs=%0d",
                     MODE, RATIO, busy_cycles, CYCLES_AVAILABLE, output_count);
        $finish;
    end
endmodule
