`timescale 1ns/1ps

module tb_ifir_udp_packetizer;

    reg capture_clk = 1'b0;
    reg tx_clk = 1'b0;
    reg rst_n = 1'b0;
    reg signed [23:0] input_sample_data = 24'sd0;
    reg input_sample_valid = 1'b0;
    reg [63:0] input_sample_timestamp = 64'd0;
    reg signed [23:0] output_sample_data = 24'sd0;
    reg output_sample_valid = 1'b0;
    reg [63:0] output_sample_timestamp = 64'd0;
    reg [2:0] mode_sel = 3'd2;
    reg [7:0] status_flags = 8'h19;
    reg [31:0] tone_hz = 32'd8000;
    reg [7:0] sweep_point_index = 8'd57;

    wire [7:0] gmii_txd;
    wire gmii_tx_en;
    wire [31:0] dropped_samples;

    integer output_file;
    integer sample_index;
    integer byte_count = 0;
    reg [1023:0] output_path;

    always #10 capture_clk = !capture_clk;
    always #4 tx_clk = !tx_clk;

    ifir_dual_udp_packetizer dut (
        .capture_clk(capture_clk),
        .tx_clk(tx_clk),
        .capture_rst_n(rst_n),
        .tx_rst_n(rst_n),
        .input_sample_data(input_sample_data),
        .input_sample_valid(input_sample_valid),
        .input_sample_timestamp(input_sample_timestamp),
        .input_rate_hz(32'd44_100),
        .output_sample_data(output_sample_data),
        .output_sample_valid(output_sample_valid),
        .output_sample_timestamp(output_sample_timestamp),
        .output_rate_hz(32'd1_411_200),
        .mode_sel(mode_sel),
        .status_flags(status_flags),
        .tone_hz(tone_hz),
        .sweep_point_index(sweep_point_index),
        .gmii_txd(gmii_txd),
        .gmii_tx_en(gmii_tx_en),
        .dropped_samples(dropped_samples)
    );

    initial begin
        if (!$value$plusargs("OUTPUT=%s", output_path))
            output_path = "udp_frame_bytes.txt";
        output_file = $fopen(output_path, "w");
        if (output_file == 0) begin
            $display("FAIL: cannot open output file");
            $finish;
        end

        repeat (8) @(posedge capture_clk);
        rst_n <= 1'b1;
        repeat (4) @(posedge capture_clk);

        for (sample_index = 0; sample_index < 256; sample_index = sample_index + 1) begin
            input_sample_data <= sample_index - 128;
            output_sample_data <= sample_index + 1000;
            input_sample_timestamp <= 64'd1_000_000 + sample_index * 64'd1134;
            output_sample_timestamp <= 64'd1_000_000 + sample_index * 64'd35;
            input_sample_valid <= 1'b1;
            output_sample_valid <= 1'b1;
            @(posedge capture_clk);
        end
        input_sample_valid <= 1'b0;
        output_sample_valid <= 1'b0;

        wait (byte_count == 1724);
        wait (!gmii_tx_en);
        repeat (20) @(posedge tx_clk);
        $fclose(output_file);

        if (dropped_samples != 0)
            $display("FAIL: dropped_samples=%0d", dropped_samples);
        else
            $display("PASS: captured two protocol-v2 Ethernet frames (%0d bytes)", byte_count);
        $finish;
    end

    always @(negedge tx_clk) begin
        if (gmii_tx_en) begin
            byte_count <= byte_count + 1;
            $fwrite(output_file, "%02x\n", gmii_txd);
        end
    end

    initial begin
        #2_000_000;
        $display("FAIL: timeout");
        $finish;
    end

endmodule
