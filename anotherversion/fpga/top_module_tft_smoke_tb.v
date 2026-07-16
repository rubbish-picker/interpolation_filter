`timescale 1ns/1ps

module top_module_tft_smoke_tb;
    reg clk = 1'b0;
    reg rst_n = 1'b0;
    reg [3:0] key_row = 4'hF;

    wire [7:0] da_data;
    wire da_clk;
    wire [3:0] key_col;
    wire [15:0] tft_data;
    wire tft_rd;
    wire tft_wr;
    wire tft_rs;
    wire tft_cs;
    wire tft_rst;
    wire tft_ct_scl;
    wire tft_ct_sda;
    wire tft_ct_rst;
    wire beep;
    wire led;

    always #10 clk = ~clk;

    interpolation_filter_tft_top dut (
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
        .led(led)
    );

    initial begin
        repeat (16) @(posedge clk);
        rst_n <= 1'b1;
        repeat (350000) @(posedge clk);

        if (!dut.source_external_active)
            $fatal(1, "external mode did not start");
        if (dut.dac_pulse_count < 24'd1000)
            $fatal(1, "too few DAC samples: %0d", dut.dac_pulse_count);
        if (!dut.dac_data_changed)
            $fatal(1, "DAC data never changed");
        if (dut.fifo_overflow)
            $fatal(1, "output FIFO overflowed");
        if (dut.fifo_underflow)
            $fatal(1, "output FIFO underflowed");
        if (dut.wave_valid_count == 0)
            $fatal(1, "wave history was not written");

        $display(
            "TFT_TOP_SMOKE PASS dac_samples=%0d wave_points=%0d fifo_count=%0d",
            dut.dac_pulse_count,
            dut.wave_valid_count,
            dut.fifo_count
        );
        $finish;
    end
endmodule
