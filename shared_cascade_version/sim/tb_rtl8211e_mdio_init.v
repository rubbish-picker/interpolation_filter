`timescale 1ns/1ps

module tb_rtl8211e_mdio_init;
    localparam [4:0] TARGET_PHY_ADDRESS = 5'd3;

    reg clk = 1'b0;
    reg rst_n = 1'b0;
    wire mdc;
    tri1 mdio;
    wire init_done;

    reg [5:0] bit_index = 6'd0;
    reg transaction_read = 1'b0;
    reg [4:0] frame_phy_address = 5'd0;
    reg [4:0] frame_register_address = 5'd0;
    reg [15:0] write_shift = 16'd0;
    reg [15:0] page_select = 16'd0;
    reg [15:0] extension_page = 16'd0;
    reg [15:0] delay_register = 16'h1800;
    reg [15:0] anar_register = 16'd0;
    reg [15:0] gbcr_register = 16'h0300;
    reg [15:0] bmcr_register = 16'd0;
    reg saw_page_select = 1'b0;
    reg saw_extension_select = 1'b0;
    reg saw_delay_write = 1'b0;
    reg saw_anar_write = 1'b0;
    reg saw_gbcr_write = 1'b0;
    reg saw_bmcr_write = 1'b0;

    wire target_read =
        transaction_read && (frame_phy_address == TARGET_PHY_ADDRESS);
    wire [15:0] read_word =
        (frame_register_address == 5'd2) ? 16'h001C :
        (frame_register_address == 5'd1) ? 16'h0024 :
        ((page_select == 16'h0007) &&
         (extension_page == 16'h00A4) &&
         (frame_register_address == 5'd28)) ? delay_register :
        16'h0000;
    wire phy_drive_enable =
        target_read && (bit_index >= 6'd47);
    wire phy_drive_value =
        (bit_index == 6'd47) ? 1'b0 :
        ((bit_index >= 6'd48) ? read_word[6'd63-bit_index] : 1'b1);

    assign mdio = phy_drive_enable ? phy_drive_value : 1'bz;

    always #50 clk = !clk;

    rtl8211e_mdio_init #(
        .CLK_HZ(10_000_000),
        .MDC_HZ(1_000_000)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .mdc(mdc),
        .mdio(mdio),
        .init_done(init_done)
    );

    initial begin
        repeat (10) @(posedge clk);
        rst_n <= 1'b1;

        repeat (200_000) begin
            @(posedge clk);
            if (init_done) begin
                if (!saw_page_select)
                    $fatal(1, "FAIL: extension-page layout was not selected");
                if (!saw_extension_select)
                    $fatal(1, "FAIL: extension page A4 was not selected");
                if (!saw_delay_write)
                    $fatal(1, "FAIL: delay register was not written");
                if ((delay_register & 16'h3800) != 16'h3800)
                    $fatal(
                        1,
                        "FAIL: delay register is %04x, expected TX and RX delays on",
                        delay_register
                    );
                if (page_select != 16'h0000)
                    $fatal(1, "FAIL: page select was not restored");
                if (!saw_anar_write || (anar_register != 16'h0181))
                    $fatal(1, "FAIL: ANAR was not limited to 100BASE-TX");
                if (!saw_gbcr_write || (gbcr_register != 16'h0000))
                    $fatal(1, "FAIL: 1000BASE-T advertisement was not disabled");
                if (!saw_bmcr_write || (bmcr_register != 16'h1200))
                    $fatal(1, "FAIL: auto-negotiation was not restarted");
                $display(
                    "PASS: RTL8211E delay setup and 100BASE-TX auto-negotiation"
                );
                $finish;
            end
        end

        $fatal(
            1,
            "FAIL: MDIO initialization timed out at state %0d, scan address %0d",
            dut.init_state,
            dut.scan_address
        );
    end

    always @(posedge mdc) begin
        if (!rst_n) begin
            bit_index <= 6'd0;
            transaction_read <= 1'b0;
            frame_phy_address <= 5'd0;
            frame_register_address <= 5'd0;
            write_shift <= 16'd0;
        end else begin
            if (bit_index == 6'd34)
                transaction_read <= mdio;
            if ((bit_index >= 6'd36) && (bit_index <= 6'd40))
                frame_phy_address <= {frame_phy_address[3:0], mdio};
            if ((bit_index >= 6'd41) && (bit_index <= 6'd45))
                frame_register_address <= {
                    frame_register_address[3:0], mdio
                };
            if (bit_index >= 6'd48)
                write_shift <= {write_shift[14:0], mdio};

            if (bit_index == 6'd63) begin
                if (!transaction_read &&
                    (frame_phy_address == TARGET_PHY_ADDRESS)) begin
                    case (frame_register_address)
                        5'd31: begin
                            page_select <= {write_shift[14:0], mdio};
                            if ({write_shift[14:0], mdio} == 16'h0007)
                                saw_page_select <= 1'b1;
                        end
                        5'd30: begin
                            extension_page <= {write_shift[14:0], mdio};
                            if ({write_shift[14:0], mdio} == 16'h00A4)
                                saw_extension_select <= 1'b1;
                        end
                        5'd28: begin
                            if ((page_select == 16'h0007) &&
                                (extension_page == 16'h00A4)) begin
                                delay_register <= {write_shift[14:0], mdio};
                                saw_delay_write <= 1'b1;
                            end
                        end
                        5'd4: begin
                            anar_register <= {write_shift[14:0], mdio};
                            saw_anar_write <= 1'b1;
                        end
                        5'd9: begin
                            gbcr_register <= {write_shift[14:0], mdio};
                            saw_gbcr_write <= 1'b1;
                        end
                        5'd0: begin
                            bmcr_register <= {write_shift[14:0], mdio};
                            saw_bmcr_write <= 1'b1;
                        end
                        default: begin
                        end
                    endcase
                end
                bit_index <= 6'd0;
                transaction_read <= 1'b0;
                frame_phy_address <= 5'd0;
                frame_register_address <= 5'd0;
                write_shift <= 16'd0;
            end else begin
                bit_index <= bit_index + 6'd1;
            end
        end
    end
endmodule
