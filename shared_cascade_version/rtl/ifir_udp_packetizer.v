`timescale 1ns/1ps

// Captures the complete 24-bit FIR output stream and emits broadcast UDP
// datagrams. The capture and GMII sides use independent clocks; two stable
// sample banks provide the clock-domain crossing and preserve continuous data.
module ifir_udp_packetizer #(
    parameter integer DATA_BITS = 24,
    parameter integer SAMPLES_PER_PACKET = 256
) (
    input  wire                         capture_clk,
    input  wire                         tx_clk,
    input  wire                         capture_rst_n,
    input  wire                         tx_rst_n,

    input  wire signed [DATA_BITS-1:0]  sample_data,
    input  wire                         sample_valid,
    input  wire [2:0]                   mode_sel,
    input  wire [7:0]                   status_flags,
    input  wire [31:0]                  tone_hz,
    input  wire [31:0]                  output_rate_hz,

    output reg  [7:0]                   gmii_txd,
    output reg                          gmii_tx_en,
    output reg  [31:0]                  dropped_samples
);

    localparam integer TELEMETRY_HEADER_BYTES = 32;
    localparam integer UDP_PAYLOAD_BYTES = TELEMETRY_HEADER_BYTES +
                                               SAMPLES_PER_PACKET * 3;
    localparam integer UDP_LENGTH = 8 + UDP_PAYLOAD_BYTES;
    localparam integer IP_TOTAL_LENGTH = 20 + UDP_LENGTH;
    localparam integer ETHERNET_FRAME_BYTES = 14 + IP_TOTAL_LENGTH;

    localparam [2:0] TX_IDLE     = 3'd0;
    localparam [2:0] TX_PREAMBLE = 3'd1;
    localparam [2:0] TX_FRAME    = 3'd2;
    localparam [2:0] TX_FCS      = 3'd3;
    localparam [2:0] TX_IFG      = 3'd4;

    (* ram_style = "block" *)
    reg signed [DATA_BITS-1:0] sample_memory [0:2*SAMPLES_PER_PACKET-1];

    reg capture_bank;
    reg capture_active;
    reg [7:0] capture_index;
    reg [31:0] sample_sequence;
    reg [31:0] capture_first_sequence;

    reg ready_toggle0;
    reg ready_toggle1;
    reg ack_toggle0;
    reg ack_toggle1;
    (* ASYNC_REG = "TRUE" *) reg ack0_sync1;
    (* ASYNC_REG = "TRUE" *) reg ack0_sync2;
    (* ASYNC_REG = "TRUE" *) reg ack1_sync1;
    (* ASYNC_REG = "TRUE" *) reg ack1_sync2;

    reg [2:0]  meta_mode0;
    reg [2:0]  meta_mode1;
    reg [7:0]  meta_flags0;
    reg [7:0]  meta_flags1;
    reg [31:0] meta_tone0;
    reg [31:0] meta_tone1;
    reg [31:0] meta_rate0;
    reg [31:0] meta_rate1;
    reg [31:0] meta_first_sequence0;
    reg [31:0] meta_first_sequence1;
    reg [31:0] meta_dropped0;
    reg [31:0] meta_dropped1;

    wire bank0_free = (ready_toggle0 == ack0_sync2);
    wire bank1_free = (ready_toggle1 == ack1_sync2);
    wire capture_write_enable = capture_rst_n && sample_valid &&
                                (capture_active || bank0_free || bank1_free);
    wire capture_write_bank = capture_active ? capture_bank :
                              (bank0_free ? 1'b0 : 1'b1);
    wire [7:0] capture_write_index = capture_active ? capture_index : 8'd0;
    wire [8:0] capture_write_address = {
        capture_write_bank, capture_write_index
    };

    always @(posedge capture_clk) begin
        if (capture_write_enable)
            sample_memory[capture_write_address] <= sample_data;
    end

    always @(posedge capture_clk) begin
        if (!capture_rst_n) begin
            capture_bank <= 1'b0;
            capture_active <= 1'b1;
            capture_index <= 8'd0;
            sample_sequence <= 32'd0;
            capture_first_sequence <= 32'd0;
            ready_toggle0 <= 1'b0;
            ready_toggle1 <= 1'b0;
            ack0_sync1 <= 1'b0;
            ack0_sync2 <= 1'b0;
            ack1_sync1 <= 1'b0;
            ack1_sync2 <= 1'b0;
            dropped_samples <= 32'd0;
            meta_mode0 <= 3'd0;
            meta_mode1 <= 3'd0;
            meta_flags0 <= 8'd0;
            meta_flags1 <= 8'd0;
            meta_tone0 <= 32'd0;
            meta_tone1 <= 32'd0;
            meta_rate0 <= 32'd0;
            meta_rate1 <= 32'd0;
            meta_first_sequence0 <= 32'd0;
            meta_first_sequence1 <= 32'd0;
            meta_dropped0 <= 32'd0;
            meta_dropped1 <= 32'd0;
        end else begin
            ack0_sync1 <= ack_toggle0;
            ack0_sync2 <= ack0_sync1;
            ack1_sync1 <= ack_toggle1;
            ack1_sync2 <= ack1_sync1;

            if (sample_valid) begin
                sample_sequence <= sample_sequence + 32'd1;

                if (capture_active) begin
                    if (capture_index == 8'd0)
                        capture_first_sequence <= sample_sequence;

                    if (capture_index == SAMPLES_PER_PACKET-1) begin
                        if (!capture_bank) begin
                            meta_mode0 <= mode_sel;
                            meta_flags0 <= status_flags;
                            meta_tone0 <= tone_hz;
                            meta_rate0 <= output_rate_hz;
                            meta_first_sequence0 <= capture_first_sequence;
                            meta_dropped0 <= dropped_samples;
                            ready_toggle0 <= !ready_toggle0;
                            if (bank1_free) begin
                                capture_bank <= 1'b1;
                                capture_index <= 8'd0;
                            end else begin
                                capture_active <= 1'b0;
                            end
                        end else begin
                            meta_mode1 <= mode_sel;
                            meta_flags1 <= status_flags;
                            meta_tone1 <= tone_hz;
                            meta_rate1 <= output_rate_hz;
                            meta_first_sequence1 <= capture_first_sequence;
                            meta_dropped1 <= dropped_samples;
                            ready_toggle1 <= !ready_toggle1;
                            if (bank0_free) begin
                                capture_bank <= 1'b0;
                                capture_index <= 8'd0;
                            end else begin
                                capture_active <= 1'b0;
                            end
                        end
                    end else begin
                        capture_index <= capture_index + 8'd1;
                    end
                end else if (bank0_free) begin
                    capture_bank <= 1'b0;
                    capture_active <= 1'b1;
                    capture_index <= 8'd1;
                    capture_first_sequence <= sample_sequence;
                end else if (bank1_free) begin
                    capture_bank <= 1'b1;
                    capture_active <= 1'b1;
                    capture_index <= 8'd1;
                    capture_first_sequence <= sample_sequence;
                end else begin
                    dropped_samples <= dropped_samples + 32'd1;
                end
            end
        end
    end

    (* ASYNC_REG = "TRUE" *) reg ready0_sync1;
    (* ASYNC_REG = "TRUE" *) reg ready0_sync2;
    (* ASYNC_REG = "TRUE" *) reg ready1_sync1;
    (* ASYNC_REG = "TRUE" *) reg ready1_sync2;

    reg [2:0] tx_state;
    reg [3:0] preamble_index;
    reg [9:0] frame_index;
    reg [2:0] fcs_index;
    reg [3:0] ifg_index;
    reg tx_bank;
    reg [7:0] tx_sample_index;
    reg [1:0] tx_sample_byte;
    reg [31:0] crc_state;
    reg [31:0] crc_final;
    reg [31:0] packet_sequence;
    reg [7:0] frame_byte_pending;
    reg [8:0] sample_read_address;

    reg [2:0]  tx_mode;
    reg [7:0]  tx_flags;
    reg [31:0] tx_tone;
    reg [31:0] tx_rate;
    reg [31:0] tx_first_sequence;
    reg [31:0] tx_dropped;

    reg [7:0] frame_byte_value;
    reg signed [DATA_BITS-1:0] current_sample_word;
    integer payload_offset;

    always @(posedge tx_clk)
        current_sample_word <= sample_memory[sample_read_address];

    function automatic [31:0] crc32_next_byte;
        input [31:0] crc_in;
        input [7:0] data_in;
        begin
            crc32_next_byte[0] = crc_in[2] ^ crc_in[8] ^ data_in[2];
            crc32_next_byte[1] = crc_in[0] ^ crc_in[3] ^ crc_in[9] ^ data_in[0] ^ data_in[3];
            crc32_next_byte[2] = crc_in[0] ^ crc_in[1] ^ crc_in[4] ^ crc_in[10] ^ data_in[0] ^ data_in[1] ^ data_in[4];
            crc32_next_byte[3] = crc_in[1] ^ crc_in[2] ^ crc_in[5] ^ crc_in[11] ^ data_in[1] ^ data_in[2] ^ data_in[5];
            crc32_next_byte[4] = crc_in[0] ^ crc_in[2] ^ crc_in[3] ^ crc_in[6] ^ crc_in[12] ^ data_in[0] ^ data_in[2] ^ data_in[3] ^ data_in[6];
            crc32_next_byte[5] = crc_in[1] ^ crc_in[3] ^ crc_in[4] ^ crc_in[7] ^ crc_in[13] ^ data_in[1] ^ data_in[3] ^ data_in[4] ^ data_in[7];
            crc32_next_byte[6] = crc_in[4] ^ crc_in[5] ^ crc_in[14] ^ data_in[4] ^ data_in[5];
            crc32_next_byte[7] = crc_in[0] ^ crc_in[5] ^ crc_in[6] ^ crc_in[15] ^ data_in[0] ^ data_in[5] ^ data_in[6];
            crc32_next_byte[8] = crc_in[1] ^ crc_in[6] ^ crc_in[7] ^ crc_in[16] ^ data_in[1] ^ data_in[6] ^ data_in[7];
            crc32_next_byte[9] = crc_in[7] ^ crc_in[17] ^ data_in[7];
            crc32_next_byte[10] = crc_in[2] ^ crc_in[18] ^ data_in[2];
            crc32_next_byte[11] = crc_in[3] ^ crc_in[19] ^ data_in[3];
            crc32_next_byte[12] = crc_in[0] ^ crc_in[4] ^ crc_in[20] ^ data_in[0] ^ data_in[4];
            crc32_next_byte[13] = crc_in[0] ^ crc_in[1] ^ crc_in[5] ^ crc_in[21] ^ data_in[0] ^ data_in[1] ^ data_in[5];
            crc32_next_byte[14] = crc_in[1] ^ crc_in[2] ^ crc_in[6] ^ crc_in[22] ^ data_in[1] ^ data_in[2] ^ data_in[6];
            crc32_next_byte[15] = crc_in[2] ^ crc_in[3] ^ crc_in[7] ^ crc_in[23] ^ data_in[2] ^ data_in[3] ^ data_in[7];
            crc32_next_byte[16] = crc_in[0] ^ crc_in[2] ^ crc_in[3] ^ crc_in[4] ^ crc_in[24] ^ data_in[0] ^ data_in[2] ^ data_in[3] ^ data_in[4];
            crc32_next_byte[17] = crc_in[0] ^ crc_in[1] ^ crc_in[3] ^ crc_in[4] ^ crc_in[5] ^ crc_in[25] ^ data_in[0] ^ data_in[1] ^ data_in[3] ^ data_in[4] ^ data_in[5];
            crc32_next_byte[18] = crc_in[0] ^ crc_in[1] ^ crc_in[2] ^ crc_in[4] ^ crc_in[5] ^ crc_in[6] ^ crc_in[26] ^ data_in[0] ^ data_in[1] ^ data_in[2] ^ data_in[4] ^ data_in[5] ^ data_in[6];
            crc32_next_byte[19] = crc_in[1] ^ crc_in[2] ^ crc_in[3] ^ crc_in[5] ^ crc_in[6] ^ crc_in[7] ^ crc_in[27] ^ data_in[1] ^ data_in[2] ^ data_in[3] ^ data_in[5] ^ data_in[6] ^ data_in[7];
            crc32_next_byte[20] = crc_in[3] ^ crc_in[4] ^ crc_in[6] ^ crc_in[7] ^ crc_in[28] ^ data_in[3] ^ data_in[4] ^ data_in[6] ^ data_in[7];
            crc32_next_byte[21] = crc_in[2] ^ crc_in[4] ^ crc_in[5] ^ crc_in[7] ^ crc_in[29] ^ data_in[2] ^ data_in[4] ^ data_in[5] ^ data_in[7];
            crc32_next_byte[22] = crc_in[2] ^ crc_in[3] ^ crc_in[5] ^ crc_in[6] ^ crc_in[30] ^ data_in[2] ^ data_in[3] ^ data_in[5] ^ data_in[6];
            crc32_next_byte[23] = crc_in[3] ^ crc_in[4] ^ crc_in[6] ^ crc_in[7] ^ crc_in[31] ^ data_in[3] ^ data_in[4] ^ data_in[6] ^ data_in[7];
            crc32_next_byte[24] = crc_in[0] ^ crc_in[2] ^ crc_in[4] ^ crc_in[5] ^ crc_in[7] ^ data_in[0] ^ data_in[2] ^ data_in[4] ^ data_in[5] ^ data_in[7];
            crc32_next_byte[25] = crc_in[0] ^ crc_in[1] ^ crc_in[2] ^ crc_in[3] ^ crc_in[5] ^ crc_in[6] ^ data_in[0] ^ data_in[1] ^ data_in[2] ^ data_in[3] ^ data_in[5] ^ data_in[6];
            crc32_next_byte[26] = crc_in[0] ^ crc_in[1] ^ crc_in[2] ^ crc_in[3] ^ crc_in[4] ^ crc_in[6] ^ crc_in[7] ^ data_in[0] ^ data_in[1] ^ data_in[2] ^ data_in[3] ^ data_in[4] ^ data_in[6] ^ data_in[7];
            crc32_next_byte[27] = crc_in[1] ^ crc_in[3] ^ crc_in[4] ^ crc_in[5] ^ crc_in[7] ^ data_in[1] ^ data_in[3] ^ data_in[4] ^ data_in[5] ^ data_in[7];
            crc32_next_byte[28] = crc_in[0] ^ crc_in[4] ^ crc_in[5] ^ crc_in[6] ^ data_in[0] ^ data_in[4] ^ data_in[5] ^ data_in[6];
            crc32_next_byte[29] = crc_in[0] ^ crc_in[1] ^ crc_in[5] ^ crc_in[6] ^ crc_in[7] ^ data_in[0] ^ data_in[1] ^ data_in[5] ^ data_in[6] ^ data_in[7];
            crc32_next_byte[30] = crc_in[0] ^ crc_in[1] ^ crc_in[6] ^ crc_in[7] ^ data_in[0] ^ data_in[1] ^ data_in[6] ^ data_in[7];
            crc32_next_byte[31] = crc_in[1] ^ crc_in[7] ^ data_in[1] ^ data_in[7];
        end
    endfunction

    always @* begin
        frame_byte_value = 8'h00;
        payload_offset = frame_index - 10'd42;

        case (frame_index)
            10'd0, 10'd1, 10'd2, 10'd3, 10'd4, 10'd5:
                frame_byte_value = 8'hFF;
            10'd6:  frame_byte_value = 8'h02;
            10'd7:  frame_byte_value = 8'h49;
            10'd8:  frame_byte_value = 8'h46;
            10'd9:  frame_byte_value = 8'h49;
            10'd10: frame_byte_value = 8'h52;
            10'd11: frame_byte_value = 8'h01;
            10'd12: frame_byte_value = 8'h08;
            10'd13: frame_byte_value = 8'h00;
            10'd14: frame_byte_value = 8'h45;
            10'd15: frame_byte_value = 8'h00;
            10'd16: frame_byte_value = IP_TOTAL_LENGTH[15:8];
            10'd17: frame_byte_value = IP_TOTAL_LENGTH[7:0];
            10'd18: frame_byte_value = 8'h00;
            10'd19: frame_byte_value = 8'h00;
            10'd20: frame_byte_value = 8'h40;
            10'd21: frame_byte_value = 8'h00;
            10'd22: frame_byte_value = 8'h40;
            10'd23: frame_byte_value = 8'h11;
            10'd24: frame_byte_value = 8'h75;
            10'd25: frame_byte_value = 8'hD7;
            10'd26: frame_byte_value = 8'hC0;
            10'd27: frame_byte_value = 8'hA8;
            10'd28: frame_byte_value = 8'h01;
            10'd29: frame_byte_value = 8'h32;
            10'd30, 10'd31, 10'd32, 10'd33:
                frame_byte_value = 8'hFF;
            10'd34: frame_byte_value = 8'h0F;
            10'd35: frame_byte_value = 8'hA0;
            10'd36: frame_byte_value = 8'h0F;
            10'd37: frame_byte_value = 8'hA0;
            10'd38: frame_byte_value = UDP_LENGTH[15:8];
            10'd39: frame_byte_value = UDP_LENGTH[7:0];
            10'd40: frame_byte_value = 8'h00;
            10'd41: frame_byte_value = 8'h00;
            default: begin
                case (payload_offset)
                    0:  frame_byte_value = 8'h49;
                    1:  frame_byte_value = 8'h46;
                    2:  frame_byte_value = 8'h49;
                    3:  frame_byte_value = 8'h52;
                    4:  frame_byte_value = 8'h01;
                    5:  frame_byte_value = 8'h01;
                    6:  frame_byte_value = {5'd0, tx_mode};
                    7:  frame_byte_value = tx_flags;
                    8:  frame_byte_value = packet_sequence[31:24];
                    9:  frame_byte_value = packet_sequence[23:16];
                    10: frame_byte_value = packet_sequence[15:8];
                    11: frame_byte_value = packet_sequence[7:0];
                    12: frame_byte_value = tx_tone[31:24];
                    13: frame_byte_value = tx_tone[23:16];
                    14: frame_byte_value = tx_tone[15:8];
                    15: frame_byte_value = tx_tone[7:0];
                    16: frame_byte_value = tx_rate[31:24];
                    17: frame_byte_value = tx_rate[23:16];
                    18: frame_byte_value = tx_rate[15:8];
                    19: frame_byte_value = tx_rate[7:0];
                    20: frame_byte_value = SAMPLES_PER_PACKET[15:8];
                    21: frame_byte_value = SAMPLES_PER_PACKET[7:0];
                    22: frame_byte_value = 8'd24;
                    23: frame_byte_value = 8'd0;
                    24: frame_byte_value = tx_dropped[31:24];
                    25: frame_byte_value = tx_dropped[23:16];
                    26: frame_byte_value = tx_dropped[15:8];
                    27: frame_byte_value = tx_dropped[7:0];
                    28: frame_byte_value = tx_first_sequence[31:24];
                    29: frame_byte_value = tx_first_sequence[23:16];
                    30: frame_byte_value = tx_first_sequence[15:8];
                    31: frame_byte_value = tx_first_sequence[7:0];
                    default: begin
                        case (tx_sample_byte)
                            2'd0: frame_byte_value = current_sample_word[23:16];
                            2'd1: frame_byte_value = current_sample_word[15:8];
                            default: frame_byte_value = current_sample_word[7:0];
                        endcase
                    end
                endcase
            end
        endcase
    end

    always @(posedge tx_clk) begin
        if (!tx_rst_n) begin
            ready0_sync1 <= 1'b0;
            ready0_sync2 <= 1'b0;
            ready1_sync1 <= 1'b0;
            ready1_sync2 <= 1'b0;
            ack_toggle0 <= 1'b0;
            ack_toggle1 <= 1'b0;
            tx_state <= TX_IDLE;
            preamble_index <= 4'd0;
            frame_index <= 10'd0;
            fcs_index <= 3'd0;
            ifg_index <= 4'd0;
            tx_bank <= 1'b0;
            tx_sample_index <= 8'd0;
            tx_sample_byte <= 2'd0;
            crc_state <= 32'hFFFFFFFF;
            crc_final <= 32'd0;
            packet_sequence <= 32'd0;
            frame_byte_pending <= 8'd0;
            sample_read_address <= 9'd0;
            tx_mode <= 3'd0;
            tx_flags <= 8'd0;
            tx_tone <= 32'd0;
            tx_rate <= 32'd0;
            tx_first_sequence <= 32'd0;
            tx_dropped <= 32'd0;
            gmii_txd <= 8'd0;
            gmii_tx_en <= 1'b0;
        end else begin
            ready0_sync1 <= ready_toggle0;
            ready0_sync2 <= ready0_sync1;
            ready1_sync1 <= ready_toggle1;
            ready1_sync2 <= ready1_sync1;

            case (tx_state)
                TX_IDLE: begin
                    gmii_tx_en <= 1'b0;
                    gmii_txd <= 8'd0;
                    if (ready0_sync2 != ack_toggle0) begin
                        tx_bank <= 1'b0;
                        sample_read_address <= {1'b0, 8'd0};
                        tx_mode <= meta_mode0;
                        tx_flags <= meta_flags0;
                        tx_tone <= meta_tone0;
                        tx_rate <= meta_rate0;
                        tx_first_sequence <= meta_first_sequence0;
                        tx_dropped <= meta_dropped0;
                        preamble_index <= 4'd0;
                        tx_state <= TX_PREAMBLE;
                    end else if (ready1_sync2 != ack_toggle1) begin
                        tx_bank <= 1'b1;
                        sample_read_address <= {1'b1, 8'd0};
                        tx_mode <= meta_mode1;
                        tx_flags <= meta_flags1;
                        tx_tone <= meta_tone1;
                        tx_rate <= meta_rate1;
                        tx_first_sequence <= meta_first_sequence1;
                        tx_dropped <= meta_dropped1;
                        preamble_index <= 4'd0;
                        tx_state <= TX_PREAMBLE;
                    end
                end

                TX_PREAMBLE: begin
                    gmii_tx_en <= 1'b1;
                    gmii_txd <= (preamble_index == 4'd7) ? 8'hD5 : 8'h55;
                    if (preamble_index == 4'd7) begin
                        frame_index <= 10'd1;
                        tx_sample_index <= 8'd0;
                        tx_sample_byte <= 2'd0;
                        frame_byte_pending <= 8'hFF;
                        crc_state <= 32'hFFFFFFFF;
                        tx_state <= TX_FRAME;
                    end else begin
                        preamble_index <= preamble_index + 4'd1;
                    end
                end

                TX_FRAME: begin
                    gmii_tx_en <= 1'b1;
                    gmii_txd <= frame_byte_pending;
                    crc_state <= crc32_next_byte(crc_state, frame_byte_pending);

                    if (frame_index == ETHERNET_FRAME_BYTES) begin
                        crc_final <= ~crc32_next_byte(crc_state, frame_byte_pending);
                        fcs_index <= 3'd0;
                        tx_state <= TX_FCS;
                    end else begin
                        frame_byte_pending <= frame_byte_value;
                        if (frame_index >= 10'd74) begin
                            if ((tx_sample_byte == 2'd1) &&
                                (tx_sample_index != SAMPLES_PER_PACKET-1))
                                sample_read_address <= {
                                    tx_bank, tx_sample_index + 8'd1
                                };
                            if (tx_sample_byte == 2'd2) begin
                                tx_sample_byte <= 2'd0;
                                tx_sample_index <= tx_sample_index + 8'd1;
                            end else begin
                                tx_sample_byte <= tx_sample_byte + 2'd1;
                            end
                        end
                        frame_index <= frame_index + 10'd1;
                    end
                end

                TX_FCS: begin
                    gmii_tx_en <= 1'b1;
                    case (fcs_index)
                        3'd0: gmii_txd <= crc_final[7:0];
                        3'd1: gmii_txd <= crc_final[15:8];
                        3'd2: gmii_txd <= crc_final[23:16];
                        default: gmii_txd <= crc_final[31:24];
                    endcase
                    if (fcs_index == 3'd3) begin
                        if (!tx_bank)
                            ack_toggle0 <= ready0_sync2;
                        else
                            ack_toggle1 <= ready1_sync2;
                        packet_sequence <= packet_sequence + 32'd1;
                        ifg_index <= 4'd0;
                        tx_state <= TX_IFG;
                    end else begin
                        fcs_index <= fcs_index + 3'd1;
                    end
                end

                TX_IFG: begin
                    gmii_tx_en <= 1'b0;
                    gmii_txd <= 8'd0;
                    if (ifg_index == 4'd11)
                        tx_state <= TX_IDLE;
                    else
                        ifg_index <= ifg_index + 4'd1;
                end

                default: tx_state <= TX_IDLE;
            endcase
        end
    end

endmodule
