`timescale 1ns/1ps

module tb_rgmii_tx_100;

    reg clk25 = 1'b0;
    reg rst = 1'b1;
    reg [7:0] gmii_data = 8'h12;
    reg gmii_tx_en = 1'b1;

    wire gmii_byte_advance;
    wire rgmii_txc;
    wire rgmii_tx_ctl;
    wire [3:0] rgmii_txd;

    reg [7:0] expected [0:3];
    reg [3:0] first_nibble;
    reg [3:0] rising_nibble;
    reg rising_ctl;
    reg rising_valid = 1'b0;
    reg completed = 1'b0;
    integer source_index = 0;
    integer nibble_count = 0;
    integer byte_count = 0;
    integer failures = 0;
    integer finish_countdown = 0;
    realtime last_clk25_rise = 0.0;

    always #20 clk25 = !clk25;

    rgmii_tx dut (
        .clk25(clk25),
        .rst(rst),
        .gmii_data(gmii_data),
        .gmii_tx_en(gmii_tx_en),
        .gmii_byte_advance(gmii_byte_advance),
        .rgmii_txc(rgmii_txc),
        .rgmii_tx_ctl(rgmii_tx_ctl),
        .rgmii_txd(rgmii_txd)
    );

    initial begin
        expected[0] = 8'h12;
        expected[1] = 8'hAB;
        expected[2] = 8'h55;
        expected[3] = 8'hD5;

        repeat (3) @(posedge clk25);
        rst <= 1'b0;
    end

    always @(posedge clk25) begin
        last_clk25_rise = $realtime;
        if (!rst && gmii_byte_advance) begin
            source_index <= source_index + 1;
            if (source_index == 0)
                gmii_data <= expected[1];
            else if (source_index == 1)
                gmii_data <= expected[2];
            else if (source_index == 2)
                gmii_data <= expected[3];
            else
                gmii_tx_en <= 1'b0;
        end

        #1;
        rising_nibble = rgmii_txd;
        rising_ctl = rgmii_tx_ctl;
        rising_valid = !rst;
        if (!completed && rgmii_tx_ctl) begin
            if (nibble_count == 0) begin
                first_nibble = rgmii_txd;
                nibble_count = 1;
            end else begin
                if ({rgmii_txd, first_nibble} !== expected[byte_count]) begin
                    $display(
                        "FAIL: byte %0d expected %02x got %02x",
                        byte_count,
                        expected[byte_count],
                        {rgmii_txd, first_nibble}
                    );
                    failures = failures + 1;
                end
                byte_count = byte_count + 1;
                nibble_count = 0;
                if (byte_count == 4) begin
                    completed = 1'b1;
                    finish_countdown = 2;
                end
            end
        end

        if (completed && (finish_countdown == 0)) begin
            if (rgmii_tx_ctl !== 1'b0) begin
                $display("FAIL: TX_CTL did not return low");
                failures = failures + 1;
            end
            if (failures == 0)
                $display("PASS: 100 Mbit/s RGMII nibble order and DDR repetition");
            if (failures != 0)
                $fatal(1, "FAIL: %0d RGMII checks failed", failures);
            $finish;
        end else if (completed) begin
            finish_countdown = finish_countdown - 1;
        end
    end

    always @(posedge rgmii_txc) begin
        if (!rst &&
            (($realtime - last_clk25_rise < -0.1) ||
             ($realtime - last_clk25_rise > 0.1))) begin
            $display(
                "FAIL: forwarded clock skew is %0.3f ns, expected 0.0 ns",
                $realtime - last_clk25_rise
            );
            failures = failures + 1;
        end
    end

    always @(negedge clk25) begin
        #1;
        if (rising_valid &&
            ((rgmii_txd !== rising_nibble) ||
            (rgmii_tx_ctl !== rising_ctl))) begin
            $display(
                "FAIL: DDR falling edge did not repeat rising-edge signals at %0t",
                $time
            );
            failures = failures + 1;
        end
    end

    initial begin
        #2_000;
        $fatal(1, "FAIL: timeout");
    end

endmodule
