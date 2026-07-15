`timescale 1ns/1ps

module interp_44k1_128x_fir_sdf_tb;

    localparam integer DATA_BITS = 24;
    localparam integer CLK_HALF_NS = 20;  // 40 ns clock, matching implementation constraint.
    localparam integer FLUSH_CYCLES = 80000;

    reg clk;
    reg rst_n;
    reg signed [DATA_BITS-1:0] din;
    reg din_valid;
    wire din_ready;
    wire signed [DATA_BITS-1:0] dout;
    wire dout_valid;

    integer in_count;
    integer out_count;
    integer out_file;

    interp_44k1_128x_fir dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .din_valid(din_valid),
        .din_ready(din_ready),
        .dout(dout),
        .dout_valid(dout_valid)
    );

    initial begin
        clk = 1'b0;
        forever #(CLK_HALF_NS) clk = ~clk;
    end

    task send_sample;
        input signed [DATA_BITS-1:0] sample;
        begin
            @(negedge clk);
            while (!din_ready) @(negedge clk);
            din <= sample;
            din_valid <= 1'b1;
            in_count = in_count + 1;
            @(posedge clk);
            @(negedge clk);
            din_valid <= 1'b0;
            din <= {DATA_BITS{1'b0}};
        end
    endtask

    initial begin
        rst_n = 1'b0;
        din = {DATA_BITS{1'b0}};
        din_valid = 1'b0;
        in_count = 0;
        out_count = 0;
        out_file = $fopen("sdf_postsim_outputs_44k1_128x.txt", "w");

        #200;
        rst_n = 1'b1;

        send_sample(24'sd8388607);
        repeat (8) send_sample(24'sd0);
        send_sample(24'sd1000000);
        send_sample(-24'sd1000000);
        send_sample(24'sd500000);
        send_sample(-24'sd250000);

        repeat (FLUSH_CYCLES) @(posedge clk);

        $display("SDF_POSTSIM_44K1_128X summary: inputs=%0d outputs=%0d expected_outputs=%0d pass=%0d",
                 in_count, out_count, in_count * 128, out_count == in_count * 128);
        $fdisplay(out_file, "summary,inputs,%0d,outputs,%0d,expected_outputs,%0d,pass,%0d",
                  in_count, out_count, in_count * 128, out_count == in_count * 128);
        $fclose(out_file);
        $finish;
    end

    always @(posedge clk) begin
        if (dout_valid) begin
            out_count <= out_count + 1;
            $display("%0t dout=%0d", $time, dout);
            $fdisplay(out_file, "%0d,%0t,%0d", out_count, $time, dout);
        end
    end

endmodule
