`timescale 1ns/1ps

module tb_ifir_udp_control_rx;
    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg frame_start = 1'b0;
    reg frame_end = 1'b0;
    reg frame_error = 1'b0;
    reg [10:0] byte_index = 11'd0;
    reg [7:0] byte_data = 8'd0;
    reg byte_valid = 1'b0;

    wire config_toggle;
    wire config_enable;
    wire [1:0] config_waveform;
    wire [31:0] config_frequency_hz;
    wire [15:0] config_amplitude_q15;
    wire [31:0] accepted_count;

    reg [7:0] frame [0:69];
    integer i;
    reg [15:0] checksum;

    always #5 clk = !clk;

    ifir_udp_control_rx dut (
        .clk(clk),
        .rst_n(rst_n),
        .frame_start(frame_start),
        .frame_end(frame_end),
        .frame_error(frame_error),
        .byte_index(byte_index),
        .byte_data(byte_data),
        .byte_valid(byte_valid),
        .config_toggle(config_toggle),
        .config_enable(config_enable),
        .config_waveform(config_waveform),
        .config_frequency_hz(config_frequency_hz),
        .config_amplitude_q15(config_amplitude_q15),
        .accepted_count(accepted_count)
    );

    task build_frame;
        input enable;
        input [1:0] waveform;
        input [31:0] frequency_hz;
        input [15:0] amplitude_q15;
        input corrupt_checksum;
        begin
            for (i = 0; i < 70; i = i + 1)
                frame[i] = 8'd0;
            for (i = 0; i < 7; i = i + 1)
                frame[i] = 8'h55;
            frame[7] = 8'hD5;
            for (i = 8; i < 14; i = i + 1)
                frame[i] = 8'hFF;
            frame[20] = 8'h08;
            frame[21] = 8'h00;
            frame[22] = 8'h45;
            frame[31] = 8'h11;
            frame[44] = 8'h0F;
            frame[45] = 8'hA1;
            frame[46] = 8'h00;
            frame[47] = 8'h18;
            frame[50] = 8'h49;
            frame[51] = 8'h46;
            frame[52] = 8'h43;
            frame[53] = 8'h54;
            frame[54] = 8'h01;
            frame[55] = {7'd0, enable};
            frame[56] = {6'd0, waveform};
            frame[57] = 8'h00;
            frame[58] = frequency_hz[31:24];
            frame[59] = frequency_hz[23:16];
            frame[60] = frequency_hz[15:8];
            frame[61] = frequency_hz[7:0];
            frame[62] = amplitude_q15[15:8];
            frame[63] = amplitude_q15[7:0];
            checksum = 16'd0;
            for (i = 50; i <= 63; i = i + 2)
                checksum = checksum ^ {frame[i], frame[i+1]};
            if (corrupt_checksum)
                checksum = checksum ^ 16'h0001;
            frame[64] = checksum[15:8];
            frame[65] = checksum[7:0];
        end
    endtask

    task send_frame;
        begin
            @(posedge clk);
            frame_start <= 1'b1;
            @(posedge clk);
            frame_start <= 1'b0;
            for (i = 0; i < 70; i = i + 1) begin
                byte_index <= i[10:0];
                byte_data <= frame[i];
                byte_valid <= 1'b1;
                @(posedge clk);
            end
            byte_valid <= 1'b0;
            frame_end <= 1'b1;
            @(posedge clk);
            frame_end <= 1'b0;
            repeat (3) @(posedge clk);
        end
    endtask

    initial begin
        repeat (4) @(posedge clk);
        rst_n <= 1'b1;

        build_frame(1'b1, 2'd2, 32'd1_234, 16'd24_576, 1'b0);
        send_frame();
        if (accepted_count !== 32'd1 || !config_enable ||
            config_waveform !== 2'd2 || config_frequency_hz !== 32'd1_234 ||
            config_amplitude_q15 !== 16'd24_576)
            $fatal(1, "valid computer-control command was not accepted");

        build_frame(1'b1, 2'd1, 32'd2_000, 16'd16_384, 1'b1);
        send_frame();
        if (accepted_count !== 32'd1)
            $fatal(1, "corrupt computer-control checksum was accepted");

        build_frame(1'b0, 2'd1, 32'd2_000, 16'd16_384, 1'b0);
        send_frame();
        if (accepted_count !== 32'd2 || config_enable ||
            config_waveform !== 2'd1 || config_frequency_hz !== 32'd2_000)
            $fatal(1, "disable computer-control command was not accepted");

        $display("PASS: computer-control UDP command parser");
        $finish;
    end
endmodule
