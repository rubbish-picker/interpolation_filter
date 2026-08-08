`timescale 1ns/1ps

// Deterministic RTL8211E RGMII delay initialization.
//
// The board leaves the RTL8211E delay selection on multiplexed strap pins.
// Scan all Clause 22 PHY addresses, identify the Realtek PHY from PHYID1,
// then force both TX and RX internal delays through extension page A4,
// register 1C. The FPGA interface has no external clock skew, so the PHY must
// provide the complete RTL8211E RGMII_ID timing relationship.
module rtl8211e_mdio_init #(
    parameter integer CLK_HZ = 50_000_000,
    parameter integer MDC_HZ = 1_000_000
) (
    input  wire clk,
    input  wire rst_n,
    output wire mdc,
    inout  wire mdio,
    output reg  init_done
);
    localparam [4:0] INIT_WAIT        = 5'd0;
    localparam [4:0] INIT_SCAN_START  = 5'd1;
    localparam [4:0] INIT_SCAN_WAIT   = 5'd2;
    localparam [4:0] INIT_PAGE_START  = 5'd3;
    localparam [4:0] INIT_PAGE_WAIT   = 5'd4;
    localparam [4:0] INIT_EXT_START   = 5'd5;
    localparam [4:0] INIT_EXT_WAIT    = 5'd6;
    localparam [4:0] INIT_READ_START  = 5'd7;
    localparam [4:0] INIT_READ_WAIT   = 5'd8;
    localparam [4:0] INIT_WRITE_START = 5'd9;
    localparam [4:0] INIT_WRITE_WAIT  = 5'd10;
    localparam [4:0] INIT_VERIFY_START = 5'd11;
    localparam [4:0] INIT_VERIFY_WAIT  = 5'd12;
    localparam [4:0] INIT_RESTORE_START = 5'd13;
    localparam [4:0] INIT_RESTORE_WAIT  = 5'd14;
    localparam [4:0] INIT_ANAR_START    = 5'd15;
    localparam [4:0] INIT_ANAR_WAIT     = 5'd16;
    localparam [4:0] INIT_GBCR_START    = 5'd17;
    localparam [4:0] INIT_GBCR_WAIT     = 5'd18;
    localparam [4:0] INIT_BMCR_START    = 5'd19;
    localparam [4:0] INIT_BMCR_WAIT     = 5'd20;
    localparam [4:0] INIT_BMSR_START    = 5'd21;
    localparam [4:0] INIT_BMSR_WAIT     = 5'd22;
    localparam [4:0] INIT_COMPLETE      = 5'd23;

    localparam integer STARTUP_WAIT_CYCLES = CLK_HZ / 500;

    reg [4:0] init_state;
    reg [31:0] startup_counter;
    reg [4:0] scan_address;
    reg [4:0] phy_address;
    reg [15:0] delay_register_value;

    reg transaction_start;
    reg transaction_read;
    reg [4:0] transaction_phy_address;
    reg [4:0] transaction_register_address;
    reg [15:0] transaction_write_data;
    wire transaction_busy;
    wire transaction_done;
    wire transaction_read_ack;
    wire [15:0] transaction_read_data;

    mdio_clause22_master #(
        .CLK_HZ(CLK_HZ),
        .MDC_HZ(MDC_HZ)
    ) u_mdio_master (
        .clk(clk),
        .rst_n(rst_n),
        .start(transaction_start),
        .read_not_write(transaction_read),
        .phy_address(transaction_phy_address),
        .register_address(transaction_register_address),
        .write_data(transaction_write_data),
        .busy(transaction_busy),
        .done(transaction_done),
        .read_ack(transaction_read_ack),
        .read_data(transaction_read_data),
        .mdc(mdc),
        .mdio(mdio)
    );

    always @(posedge clk) begin
        if (!rst_n) begin
            init_state <= INIT_WAIT;
            startup_counter <= 32'd0;
            scan_address <= 5'd0;
            phy_address <= 5'd0;
            delay_register_value <= 16'd0;
            transaction_start <= 1'b0;
            transaction_read <= 1'b0;
            transaction_phy_address <= 5'd0;
            transaction_register_address <= 5'd0;
            transaction_write_data <= 16'd0;
            init_done <= 1'b0;
        end else begin
            transaction_start <= 1'b0;

            case (init_state)
                INIT_WAIT: begin
                    init_done <= 1'b0;
                    if (startup_counter == STARTUP_WAIT_CYCLES-1) begin
                        startup_counter <= 32'd0;
                        scan_address <= 5'd0;
                        init_state <= INIT_SCAN_START;
                    end else begin
                        startup_counter <= startup_counter + 32'd1;
                    end
                end

                INIT_SCAN_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b1;
                        transaction_phy_address <= scan_address;
                        transaction_register_address <= 5'd2;
                        transaction_write_data <= 16'd0;
                        transaction_start <= 1'b1;
                        init_state <= INIT_SCAN_WAIT;
                    end
                end

                INIT_SCAN_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack &&
                            (transaction_read_data == 16'h001C)) begin
                            phy_address <= scan_address;
                            init_state <= INIT_PAGE_START;
                        end else if (scan_address == 5'd31) begin
                            startup_counter <= 32'd0;
                            init_state <= INIT_WAIT;
                        end else begin
                            scan_address <= scan_address + 5'd1;
                            init_state <= INIT_SCAN_START;
                        end
                    end
                end

                INIT_PAGE_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b0;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd31;
                        transaction_write_data <= 16'h0007;
                        transaction_start <= 1'b1;
                        init_state <= INIT_PAGE_WAIT;
                    end
                end

                INIT_PAGE_WAIT: begin
                    if (transaction_done)
                        init_state <= INIT_EXT_START;
                end

                INIT_EXT_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b0;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd30;
                        transaction_write_data <= 16'h00A4;
                        transaction_start <= 1'b1;
                        init_state <= INIT_EXT_WAIT;
                    end
                end

                INIT_EXT_WAIT: begin
                    if (transaction_done)
                        init_state <= INIT_READ_START;
                end

                INIT_READ_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b1;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd28;
                        transaction_write_data <= 16'd0;
                        transaction_start <= 1'b1;
                        init_state <= INIT_READ_WAIT;
                    end
                end

                INIT_READ_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack) begin
                            delay_register_value <=
                                (transaction_read_data & 16'hC7FF) | 16'h3800;
                            init_state <= INIT_WRITE_START;
                        end else begin
                            startup_counter <= 32'd0;
                            init_state <= INIT_WAIT;
                        end
                    end
                end

                INIT_WRITE_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b0;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd28;
                        transaction_write_data <= delay_register_value;
                        transaction_start <= 1'b1;
                        init_state <= INIT_WRITE_WAIT;
                    end
                end

                INIT_WRITE_WAIT: begin
                    if (transaction_done)
                        init_state <= INIT_VERIFY_START;
                end

                INIT_VERIFY_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b1;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd28;
                        transaction_write_data <= 16'd0;
                        transaction_start <= 1'b1;
                        init_state <= INIT_VERIFY_WAIT;
                    end
                end

                INIT_VERIFY_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack &&
                            ((transaction_read_data & 16'h3800) == 16'h3800))
                            init_state <= INIT_RESTORE_START;
                        else begin
                            startup_counter <= 32'd0;
                            init_state <= INIT_WAIT;
                        end
                    end
                end

                INIT_RESTORE_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b0;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd31;
                        transaction_write_data <= 16'h0000;
                        transaction_start <= 1'b1;
                        init_state <= INIT_RESTORE_WAIT;
                    end
                end

                INIT_RESTORE_WAIT: begin
                    if (transaction_done)
                        init_state <= INIT_ANAR_START;
                end

                INIT_ANAR_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b0;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd4;
                        transaction_write_data <= 16'h0181;
                        transaction_start <= 1'b1;
                        init_state <= INIT_ANAR_WAIT;
                    end
                end

                INIT_ANAR_WAIT: begin
                    if (transaction_done)
                        init_state <= INIT_GBCR_START;
                end

                INIT_GBCR_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b0;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd9;
                        transaction_write_data <= 16'h0000;
                        transaction_start <= 1'b1;
                        init_state <= INIT_GBCR_WAIT;
                    end
                end

                INIT_GBCR_WAIT: begin
                    if (transaction_done)
                        init_state <= INIT_BMCR_START;
                end

                INIT_BMCR_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b0;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd0;
                        transaction_write_data <= 16'h1200;
                        transaction_start <= 1'b1;
                        init_state <= INIT_BMCR_WAIT;
                    end
                end

                INIT_BMCR_WAIT: begin
                    if (transaction_done)
                        init_state <= INIT_BMSR_START;
                end

                INIT_BMSR_START: begin
                    if (!transaction_busy) begin
                        transaction_read <= 1'b1;
                        transaction_phy_address <= phy_address;
                        transaction_register_address <= 5'd1;
                        transaction_write_data <= 16'd0;
                        transaction_start <= 1'b1;
                        init_state <= INIT_BMSR_WAIT;
                    end
                end

                INIT_BMSR_WAIT: begin
                    if (transaction_done) begin
                        if (transaction_read_ack &&
                            transaction_read_data[5] &&
                            transaction_read_data[2])
                            init_state <= INIT_COMPLETE;
                        else
                            init_state <= INIT_BMSR_START;
                    end
                end

                INIT_COMPLETE: begin
                    init_done <= 1'b1;
                end

                default: init_state <= INIT_WAIT;
            endcase
        end
    end
endmodule

module mdio_clause22_master #(
    parameter integer CLK_HZ = 50_000_000,
    parameter integer MDC_HZ = 1_000_000
) (
    input  wire clk,
    input  wire rst_n,
    input  wire start,
    input  wire read_not_write,
    input  wire [4:0] phy_address,
    input  wire [4:0] register_address,
    input  wire [15:0] write_data,
    output reg  busy,
    output reg  done,
    output reg  read_ack,
    output reg  [15:0] read_data,
    output wire mdc,
    inout  wire mdio
);
    localparam integer HALF_PERIOD_CYCLES = CLK_HZ / (2 * MDC_HZ);
    localparam integer DIVIDER_BITS =
        (HALF_PERIOD_CYCLES <= 2) ? 1 : $clog2(HALF_PERIOD_CYCLES);

    reg [DIVIDER_BITS-1:0] divider_count;
    reg mdc_reg;
    reg [5:0] bit_index;
    reg transaction_read;
    reg [4:0] latched_phy_address;
    reg [4:0] latched_register_address;
    reg [15:0] latched_write_data;

    reg mdio_output_enable;
    reg mdio_output_value;
    wire mdio_input_value = mdio;

    assign mdc = mdc_reg;
    assign mdio = mdio_output_enable ? mdio_output_value : 1'bz;

    always @* begin
        mdio_output_enable = 1'b0;
        mdio_output_value = 1'b1;

        if (busy) begin
            mdio_output_enable = 1'b1;
            if (bit_index < 6'd32) begin
                mdio_output_value = 1'b1;
            end else begin
                case (bit_index)
                    6'd32: mdio_output_value = 1'b0;
                    6'd33: mdio_output_value = 1'b1;
                    6'd34: mdio_output_value = transaction_read;
                    6'd35: mdio_output_value = !transaction_read;
                    6'd36: mdio_output_value = latched_phy_address[4];
                    6'd37: mdio_output_value = latched_phy_address[3];
                    6'd38: mdio_output_value = latched_phy_address[2];
                    6'd39: mdio_output_value = latched_phy_address[1];
                    6'd40: mdio_output_value = latched_phy_address[0];
                    6'd41: mdio_output_value = latched_register_address[4];
                    6'd42: mdio_output_value = latched_register_address[3];
                    6'd43: mdio_output_value = latched_register_address[2];
                    6'd44: mdio_output_value = latched_register_address[1];
                    6'd45: mdio_output_value = latched_register_address[0];
                    6'd46: begin
                        mdio_output_enable = !transaction_read;
                        mdio_output_value = 1'b1;
                    end
                    6'd47: begin
                        mdio_output_enable = !transaction_read;
                        mdio_output_value = 1'b0;
                    end
                    default: begin
                        mdio_output_enable = !transaction_read;
                        mdio_output_value =
                            latched_write_data[6'd63-bit_index];
                    end
                endcase
            end
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            divider_count <= {DIVIDER_BITS{1'b0}};
            mdc_reg <= 1'b0;
            bit_index <= 6'd0;
            transaction_read <= 1'b0;
            latched_phy_address <= 5'd0;
            latched_register_address <= 5'd0;
            latched_write_data <= 16'd0;
            busy <= 1'b0;
            done <= 1'b0;
            read_ack <= 1'b0;
            read_data <= 16'd0;
        end else begin
            done <= 1'b0;

            if (!busy) begin
                mdc_reg <= 1'b0;
                divider_count <= {DIVIDER_BITS{1'b0}};
                if (start) begin
                    transaction_read <= read_not_write;
                    latched_phy_address <= phy_address;
                    latched_register_address <= register_address;
                    latched_write_data <= write_data;
                    bit_index <= 6'd0;
                    read_ack <= 1'b0;
                    read_data <= 16'd0;
                    busy <= 1'b1;
                end
            end else if (divider_count == HALF_PERIOD_CYCLES-1) begin
                divider_count <= {DIVIDER_BITS{1'b0}};
                if (!mdc_reg) begin
                    mdc_reg <= 1'b1;
                    if (transaction_read) begin
                        if (bit_index == 6'd47)
                            read_ack <= !mdio_input_value;
                        else if (bit_index >= 6'd48)
                            read_data[6'd63-bit_index] <= mdio_input_value;
                    end
                end else begin
                    mdc_reg <= 1'b0;
                    if (bit_index == 6'd63) begin
                        busy <= 1'b0;
                        done <= 1'b1;
                    end else begin
                        bit_index <= bit_index + 6'd1;
                    end
                end
            end else begin
                divider_count <= divider_count + {{(DIVIDER_BITS-1){1'b0}}, 1'b1};
            end
        end
    end
endmodule
