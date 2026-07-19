`timescale 1ns/1ps

module tb_shared_cascade_interp_fir;
`ifdef TEST_MODE
    parameter integer MODE = `TEST_MODE;
`else
    parameter integer MODE = 2;
`endif

    localparam integer INPUT_COUNT = 6;
    localparam integer RATIO = ((MODE == 0) || (MODE == 3)) ? 4 :
                               ((MODE == 1) || (MODE == 4)) ? 8 : 128;
    localparam integer EXPECTED_OUTPUTS = INPUT_COUNT * RATIO;

    reg clk;
    reg rst_n;
    reg signed [23:0] din;
    reg din_valid;
    wire din_ready;
    wire signed [23:0] dout;
    wire dout_valid;

    reg signed [23:0] expected [0:767];
    integer input_index;
    integer output_count;
    integer error_count;
    integer cycle_count;

    shared_cascade_interp_fir u_dut (
        .clk(clk), .rst_n(rst_n), .mode_sel(MODE[2:0]),
        .din(din), .din_valid(din_valid), .din_ready(din_ready),
        .dout(dout), .dout_valid(dout_valid)
    );

    function signed [23:0] test_sample;
        input integer sample_number;
        begin
            case (sample_number)
                0: test_sample = 24'sd0;
                1: test_sample = 24'sd1048576;
                2: test_sample = -24'sd524288;
                3: test_sample = 24'sd2097152;
                4: test_sample = -24'sd1572864;
                default: test_sample = 24'sd262144;
            endcase
        end
    endfunction

    always #10 clk = ~clk;

    always @(posedge clk) begin
        cycle_count <= cycle_count + 1;
        if (dout_valid) begin
            if (output_count >= EXPECTED_OUTPUTS) begin
                $display("EXTRA OUTPUT mode=%0d value=%0d", MODE, dout);
                error_count <= error_count + 1;
            end else if (dout !== expected[output_count]) begin
                if (error_count < 12)
                    $display("DATA ERROR mode=%0d index=%0d rtl=%0d reference=%0d",
                             MODE, output_count, dout, expected[output_count]);
                error_count <= error_count + 1;
            end
            output_count <= output_count + 1;
        end
    end

    initial begin
        case (MODE)
            0: $readmemh("matlab/results/expected_mode0.hex", expected, 0, EXPECTED_OUTPUTS-1);
            1: $readmemh("matlab/results/expected_mode1.hex", expected, 0, EXPECTED_OUTPUTS-1);
            2: $readmemh("matlab/results/expected_mode2.hex", expected, 0, EXPECTED_OUTPUTS-1);
            3: $readmemh("matlab/results/expected_mode3.hex", expected, 0, EXPECTED_OUTPUTS-1);
            4: $readmemh("matlab/results/expected_mode4.hex", expected, 0, EXPECTED_OUTPUTS-1);
            default: $readmemh("matlab/results/expected_mode5.hex", expected, 0, EXPECTED_OUTPUTS-1);
        endcase

        clk = 1'b0;
        rst_n = 1'b0;
        din = 24'sd0;
        din_valid = 1'b0;
        input_index = 0;
        output_count = 0;
        error_count = 0;
        cycle_count = 0;

        repeat (8) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;

        for (input_index = 0; input_index < INPUT_COUNT; input_index = input_index + 1) begin
            while (!din_ready)
                @(negedge clk);
            din = test_sample(input_index);
            din_valid = 1'b1;
            @(negedge clk);
            din_valid = 1'b0;
        end

        while ((output_count < EXPECTED_OUTPUTS) && (cycle_count < 100000))
            @(negedge clk);
        repeat (2) @(negedge clk);

        if (output_count != EXPECTED_OUTPUTS) begin
            $display("COUNT ERROR mode=%0d rtl=%0d expected=%0d",
                     MODE, output_count, EXPECTED_OUTPUTS);
            error_count = error_count + 1;
        end

        if (error_count == 0)
            $display("PASS mode=%0d inputs=%0d outputs=%0d cycles=%0d errors=0",
                     MODE, INPUT_COUNT, output_count, cycle_count);
        else
            $display("FAIL mode=%0d errors=%0d", MODE, error_count);
        $finish;
    end
endmodule
