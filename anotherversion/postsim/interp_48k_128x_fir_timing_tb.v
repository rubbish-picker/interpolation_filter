`timescale 1ns/1ps

module interp_48k_128x_fir_timing_tb;

    localparam integer DATA_BITS = 24;
`ifdef SLOW_TIMING_CLK
    localparam integer CLK_HALF_NS = 15;
`else
    localparam integer CLK_HALF_NS = 5;
`endif

    reg clk;
    reg rst_n;
    reg signed [DATA_BITS-1:0] din;
    reg din_valid;
    wire din_ready;
    wire signed [DATA_BITS-1:0] dout;
    wire dout_valid;

    integer in_count;
    integer out_count;

    interp_48k_128x_fir dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .din_valid(din_valid),
        .din_ready(din_ready),
        .dout(dout),
        .dout_valid(dout_valid)
    );

`ifdef USE_TB_SDF
    initial begin
        $sdf_annotate("interp_48k_128x_fir_timesim.sdf", dut);
    end
`endif

    initial begin
        clk = 1'b0;
        forever #(CLK_HALF_NS) clk = ~clk;
    end

    task send_sample;
        input signed [DATA_BITS-1:0] sample;
        begin
`ifdef TB_INPUT_SETUP_SAFE
            @(negedge clk);
            while (!din_ready) @(negedge clk);
            din <= sample;
            din_valid <= 1'b1;
            in_count = in_count + 1;
            @(posedge clk);
            @(negedge clk);
            din_valid <= 1'b0;
            din <= {DATA_BITS{1'b0}};
`else
            @(posedge clk);
            while (!din_ready) @(posedge clk);
            din <= sample;
            din_valid <= 1'b1;
            in_count = in_count + 1;
            @(posedge clk);
            din_valid <= 1'b0;
            din <= {DATA_BITS{1'b0}};
`endif
        end
    endtask

    initial begin
        rst_n = 1'b0;
        din = {DATA_BITS{1'b0}};
        din_valid = 1'b0;
        in_count = 0;
        out_count = 0;

        #200;
        rst_n = 1'b1;

        send_sample(24'sd8388607);
        repeat (8) send_sample(24'sd0);
        send_sample(24'sd1000000);
        send_sample(-24'sd1000000);
        send_sample(24'sd500000);
        send_sample(-24'sd250000);

        repeat (30000) @(posedge clk);

        $display("TIMING TB summary: inputs=%0d outputs=%0d", in_count, out_count);
        $finish;
    end

    always @(posedge clk) begin
        if (dout_valid) begin
            out_count <= out_count + 1;
            $display("%0t dout=%0d", $time, dout);
        end
    end

endmodule
