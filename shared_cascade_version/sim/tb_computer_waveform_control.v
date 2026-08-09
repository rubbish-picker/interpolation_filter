`timescale 1ns/1ps

module tb_computer_waveform_control;
    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg [3:0] key_row = 4'hF;
    reg computer_control_enable = 1'b1;
    reg [1:0] computer_waveform = 2'd2;
    reg [31:0] computer_frequency_hz = 32'd1_000;
    reg [15:0] computer_amplitude_q15 = 16'd16_384;
    reg computer_control_update = 1'b0;

    wire [7:0] da_data;
    wire da_clk;
    wire [3:0] key_col;
    wire [15:0] tft_data;
    wire tft_rd, tft_wr, tft_rs, tft_cs, tft_rst;
    wire tft_ct_scl, tft_ct_sda, tft_ct_rst;
    wire beep, led;
    wire signed [23:0] telemetry_input_sample;
    wire telemetry_input_sample_valid;
    wire [63:0] telemetry_input_timestamp;
    wire [31:0] telemetry_input_rate_hz;
    wire signed [23:0] telemetry_output_sample;
    wire telemetry_output_sample_valid;
    wire [63:0] telemetry_output_timestamp;
    wire [2:0] telemetry_mode;
    wire [7:0] telemetry_flags;
    wire [31:0] telemetry_tone_hz;
    wire [31:0] telemetry_output_rate_hz;
    wire [7:0] telemetry_sweep_point;

    integer sample_count;
    integer positive_count;
    integer negative_count;
    integer zero_count;
    integer transition_count;
    reg signed [23:0] previous_sample;
    reg signed [23:0] minimum_sample;
    reg signed [23:0] maximum_sample;

    always #10 clk = !clk;

    interpolation_filter_tft_core #(
        .KEY_SCAN_DIV(8)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .da_data(da_data),
        .da_clk(da_clk),
        .key_row(key_row),
        .key_col(key_col),
        .tft_data(tft_data),
        .tft_rd(tft_rd),
        .tft_wr(tft_wr),
        .tft_rs(tft_rs),
        .tft_cs(tft_cs),
        .tft_rst(tft_rst),
        .tft_ct_scl(tft_ct_scl),
        .tft_ct_sda(tft_ct_sda),
        .tft_ct_int(1'b1),
        .tft_ct_rst(tft_ct_rst),
        .beep(beep),
        .led(led),
        .telemetry_input_sample(telemetry_input_sample),
        .telemetry_input_sample_valid(telemetry_input_sample_valid),
        .telemetry_input_timestamp(telemetry_input_timestamp),
        .telemetry_input_rate_hz(telemetry_input_rate_hz),
        .telemetry_output_sample(telemetry_output_sample),
        .telemetry_output_sample_valid(telemetry_output_sample_valid),
        .telemetry_output_timestamp(telemetry_output_timestamp),
        .telemetry_mode(telemetry_mode),
        .telemetry_flags(telemetry_flags),
        .telemetry_tone_hz(telemetry_tone_hz),
        .telemetry_output_rate_hz(telemetry_output_rate_hz),
        .telemetry_sweep_point(telemetry_sweep_point),
        .computer_control_enable(computer_control_enable),
        .computer_waveform(computer_waveform),
        .computer_frequency_hz(computer_frequency_hz),
        .computer_amplitude_q15(computer_amplitude_q15),
        .computer_control_update(computer_control_update)
    );

    task pulse_update;
        begin
            @(posedge clk);
            computer_control_update <= 1'b1;
            @(posedge clk);
            computer_control_update <= 1'b0;
        end
    endtask

    task collect_samples;
        input integer wanted;
        begin
            sample_count = 0;
            positive_count = 0;
            negative_count = 0;
            zero_count = 0;
            transition_count = 0;
            previous_sample = 24'sd0;
            minimum_sample = 24'sh7FFFFF;
            maximum_sample = -24'sh7FFFFF;
            while (sample_count < wanted) begin
                @(posedge clk);
                if (telemetry_input_sample_valid) begin
                    if (telemetry_input_sample > 0) positive_count = positive_count + 1;
                    if (telemetry_input_sample < 0) negative_count = negative_count + 1;
                    if (telemetry_input_sample == 0) zero_count = zero_count + 1;
                    if (telemetry_input_sample != previous_sample)
                        transition_count = transition_count + 1;
                    if (telemetry_input_sample < minimum_sample)
                        minimum_sample = telemetry_input_sample;
                    if (telemetry_input_sample > maximum_sample)
                        maximum_sample = telemetry_input_sample;
                    previous_sample = telemetry_input_sample;
                    sample_count = sample_count + 1;
                end
            end
        end
    endtask

    initial begin
        repeat (8) @(posedge clk);
        rst_n <= 1'b1;
        pulse_update();

        collect_samples(64);
        if (positive_count == 0 || negative_count == 0 || transition_count > 5)
            $fatal(1, "square-wave computer input is invalid");
        if (maximum_sample < 24'sd2_000_000 || maximum_sample > 24'sd2_100_000 ||
            minimum_sample > -24'sd2_000_000 || minimum_sample < -24'sd2_100_000)
            $fatal(1, "square-wave amplitude scaling is invalid");

        computer_waveform <= 2'd1;
        pulse_update();
        collect_samples(64);
        if (positive_count == 0 || negative_count == 0 || transition_count < 40)
            $fatal(1, "triangle-wave computer input is invalid");

        computer_waveform <= 2'd0;
        pulse_update();
        collect_samples(64);
        if (positive_count == 0 || negative_count == 0 || transition_count < 20)
            $fatal(1, "sine-wave computer input is invalid");
        if (!telemetry_flags[5] || telemetry_tone_hz != 32'd1_000)
            $fatal(1, "computer-control telemetry acknowledgement is invalid");

        $display("PASS: computer-controlled sine, triangle, square, and amplitude");
        $finish;
    end
endmodule
