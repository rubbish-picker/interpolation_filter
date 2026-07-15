`timescale 1ns/1ps

module interp_shared_fir_tb;
    localparam integer DATA_BITS = 24;
    localparam integer SAMPLE_COUNT = 192;

    reg clk;
    reg rst_n;
    reg [2:0] mode;
    reg signed [DATA_BITS-1:0] din;
    reg din_valid;
    wire din_ready;
    wire signed [DATA_BITS-1:0] dout;
    wire dout_valid;

    reg signed [DATA_BITS-1:0] samples [0:SAMPLE_COUNT-1];
    reg [1023:0] output_path;
    integer output_file;
    integer mode_arg;
    integer input_index;
    integer output_index;
    integer watchdog;

    interp_shared_fir dut (
        .clk(clk),
        .rst_n(rst_n),
        .mode(mode),
        .din(din),
        .din_valid(din_valid),
        .din_ready(din_ready),
        .dout(dout),
        .dout_valid(dout_valid)
    );

    initial begin
        clk = 1'b0;
        forever #10 clk = ~clk;
    end

    initial begin
        if (!$value$plusargs("MODE=%d", mode_arg))
            mode_arg = 0;
        if (!$value$plusargs("OUT=%s", output_path))
            output_path = "shared_fir_output.txt";
        mode = mode_arg[2:0];
        $readmemh("anotherversion/sim/shared_input_samples.hex", samples);
        output_file = $fopen(output_path, "w");
        if (output_file == 0) begin
            $display("Unable to open output file: %s", output_path);
            $finish;
        end

        rst_n = 1'b0;
        din = {DATA_BITS{1'b0}};
        din_valid = 1'b0;
        input_index = 0;
        output_index = 0;
        watchdog = 0;
        repeat (8) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;

        while (input_index < SAMPLE_COUNT) begin
            @(negedge clk);
            if (din_ready) begin
                din = samples[input_index];
                din_valid = 1'b1;
                input_index = input_index + 1;
            end
            @(negedge clk);
            din_valid = 1'b0;
            din = {DATA_BITS{1'b0}};
        end

        while (!din_ready) begin
            @(posedge clk);
            watchdog = watchdog + 1;
            if (watchdog > 5000) begin
                $display("Timeout waiting for final transaction");
                $finish;
            end
        end
        repeat (4) @(posedge clk);
        $display("mode=%0d inputs=%0d outputs=%0d", mode, input_index, output_index);
        $fclose(output_file);
        $finish;
    end

    always @(posedge clk) begin
        if (dout_valid) begin
            $fdisplay(output_file, "%0d", $signed(dout));
            output_index = output_index + 1;
        end
    end
endmodule
