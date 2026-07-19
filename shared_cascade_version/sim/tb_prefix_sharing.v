`timescale 1ns/1ps

module tb_prefix_sharing;
`ifdef TEST_FS_GROUP
    parameter integer FS_GROUP = `TEST_FS_GROUP;
`else
    parameter integer FS_GROUP = 0;
`endif

    localparam integer MODE4   = (FS_GROUP == 0) ? 0 : 3;
    localparam integer MODE8   = MODE4 + 1;
    localparam integer MODE128 = MODE4 + 2;
    localparam integer INPUT_COUNT = 6;

    reg clk;
    reg rst_n;
    reg signed [23:0] din;
    reg din_valid;
    wire ready4;
    wire ready8;
    wire ready128;
    wire signed [23:0] dout4;
    wire signed [23:0] dout8;
    wire signed [23:0] dout128;
    wire valid4;
    wire valid8;
    wire valid128;

    reg signed [23:0] output4 [0:23];
    reg signed [23:0] output8 [0:47];
    reg signed [23:0] stage2_from8 [0:23];
    reg signed [23:0] stage2_from128 [0:23];
    reg signed [23:0] stage3_from128 [0:47];
    integer count4;
    integer count8;
    integer count128;
    integer count_s2_8;
    integer count_s2_128;
    integer count_s3_128;
    integer input_index;
    integer compare_index;
    integer error_count;

    shared_cascade_interp_fir u4 (
        .clk(clk), .rst_n(rst_n), .mode_sel(MODE4[2:0]),
        .din(din), .din_valid(din_valid), .din_ready(ready4),
        .dout(dout4), .dout_valid(valid4)
    );
    shared_cascade_interp_fir u8 (
        .clk(clk), .rst_n(rst_n), .mode_sel(MODE8[2:0]),
        .din(din), .din_valid(din_valid), .din_ready(ready8),
        .dout(dout8), .dout_valid(valid8)
    );
    shared_cascade_interp_fir u128 (
        .clk(clk), .rst_n(rst_n), .mode_sel(MODE128[2:0]),
        .din(din), .din_valid(din_valid), .din_ready(ready128),
        .dout(dout128), .dout_valid(valid128)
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
        if (valid4) begin
            output4[count4] <= dout4;
            count4 <= count4 + 1;
        end
        if (valid8) begin
            output8[count8] <= dout8;
            count8 <= count8 + 1;
        end
        if (valid128)
            count128 <= count128 + 1;

        // ST_S3_LOAD holds a completed common stage-2 sample.
        if (u8.state == 4'd4) begin
            stage2_from8[count_s2_8] <= u8.pending_stage2_sample;
            count_s2_8 <= count_s2_8 + 1;
        end
        if (u128.state == 4'd4) begin
            stage2_from128[count_s2_128] <= u128.pending_stage2_sample;
            count_s2_128 <= count_s2_128 + 1;
        end
        // ST_S4_LOAD holds a completed common stage-3 sample.
        if (u128.state == 4'd6) begin
            stage3_from128[count_s3_128] <= u128.pending_stage3_sample;
            count_s3_128 <= count_s3_128 + 1;
        end
    end

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;
        din = 24'sd0;
        din_valid = 1'b0;
        count4 = 0;
        count8 = 0;
        count128 = 0;
        count_s2_8 = 0;
        count_s2_128 = 0;
        count_s3_128 = 0;
        error_count = 0;

        repeat (8) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;

        for (input_index = 0; input_index < INPUT_COUNT; input_index = input_index + 1) begin
            while (!(ready4 && ready8 && ready128))
                @(negedge clk);
            din = test_sample(input_index);
            din_valid = 1'b1;
            @(negedge clk);
            din_valid = 1'b0;
        end

        while (!(ready4 && ready8 && ready128))
            @(negedge clk);
        repeat (3) @(negedge clk);

        if ((count4 != 24) || (count8 != 48) || (count128 != 768) ||
            (count_s2_8 != 24) || (count_s2_128 != 24) || (count_s3_128 != 48)) begin
            $display("COUNT ERROR fs_group=%0d out4=%0d out8=%0d out128=%0d s2_8=%0d s2_128=%0d s3_128=%0d",
                     FS_GROUP, count4, count8, count128, count_s2_8, count_s2_128, count_s3_128);
            error_count = error_count + 1;
        end

        for (compare_index = 0; compare_index < 24; compare_index = compare_index + 1) begin
            if ((output4[compare_index] !== stage2_from8[compare_index]) ||
                (output4[compare_index] !== stage2_from128[compare_index])) begin
                if (error_count < 12)
                    $display("STAGE2 ERROR fs_group=%0d index=%0d 4x=%0d 8x=%0d 128x=%0d",
                             FS_GROUP, compare_index, output4[compare_index],
                             stage2_from8[compare_index], stage2_from128[compare_index]);
                error_count = error_count + 1;
            end
        end
        for (compare_index = 0; compare_index < 48; compare_index = compare_index + 1) begin
            if (output8[compare_index] !== stage3_from128[compare_index]) begin
                if (error_count < 12)
                    $display("STAGE3 ERROR fs_group=%0d index=%0d 8x=%0d 128x=%0d",
                             FS_GROUP, compare_index, output8[compare_index],
                             stage3_from128[compare_index]);
                error_count = error_count + 1;
            end
        end

        if (error_count == 0)
            $display("PASS prefix fs_group=%0d stage2=24 stage3=48 errors=0", FS_GROUP);
        else
            $display("FAIL prefix fs_group=%0d errors=%0d", FS_GROUP, error_count);
        $finish;
    end
endmodule
