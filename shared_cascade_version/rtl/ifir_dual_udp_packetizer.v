`timescale 1ns/1ps

// Protocol v2 packetizer. Input and output streams have independent dual-bank
// capture memories, so the low-rate input stream never throttles FIR output
// telemetry. Stable completed banks cross into the RGMII transmit domain by
// toggle handshakes.
module ifir_dual_udp_packetizer #(
    parameter integer DATA_BITS = 24,
    parameter integer SAMPLES_PER_PACKET = 256,
    parameter [47:0] DESTINATION_MAC = 48'hFFFFFFFFFFFF,
    parameter [31:0] SOURCE_IPV4 = 32'hA9FE6402,
    parameter [31:0] DESTINATION_IPV4 = 32'hFFFFFFFF
) (
    input  wire                         capture_clk,
    input  wire                         tx_clk,
    input  wire                         capture_rst_n,
    input  wire                         tx_rst_n,
    input  wire                         tx_byte_advance,

    input  wire signed [DATA_BITS-1:0]  input_sample_data,
    input  wire                         input_sample_valid,
    input  wire [63:0]                  input_sample_timestamp,
    input  wire [31:0]                  input_rate_hz,

    input  wire signed [DATA_BITS-1:0]  output_sample_data,
    input  wire                         output_sample_valid,
    input  wire [63:0]                  output_sample_timestamp,
    input  wire [31:0]                  output_rate_hz,

    input  wire [2:0]                   mode_sel,
    input  wire [7:0]                   status_flags,
    input  wire [31:0]                  tone_hz,
    input  wire [7:0]                   sweep_point_index,

    output reg  [7:0]                   gmii_txd,
    output reg                          gmii_tx_en,
    output wire [31:0]                  dropped_samples
);
    localparam integer TELEMETRY_HEADER_BYTES = 40;
    localparam integer UDP_PAYLOAD_BYTES =
        TELEMETRY_HEADER_BYTES + SAMPLES_PER_PACKET * 3;
    localparam integer UDP_LENGTH = 8 + UDP_PAYLOAD_BYTES;
    localparam integer IP_TOTAL_LENGTH = 20 + UDP_LENGTH;
    localparam integer ETHERNET_FRAME_BYTES = 14 + IP_TOTAL_LENGTH;
    localparam integer SAMPLE_FRAME_OFFSET = 42 + TELEMETRY_HEADER_BYTES;

    function automatic [15:0] ipv4_header_checksum;
        input [15:0] total_length;
        input [31:0] source_ipv4;
        input [31:0] destination_ipv4;
        reg [19:0] checksum_sum;
        begin
            checksum_sum =
                20'h04500 +
                {4'd0, total_length} +
                20'h04000 +
                20'h04011 +
                {4'd0, source_ipv4[31:16]} +
                {4'd0, source_ipv4[15:0]} +
                {4'd0, destination_ipv4[31:16]} +
                {4'd0, destination_ipv4[15:0]};
            checksum_sum =
                {4'd0, checksum_sum[15:0]} + checksum_sum[19:16];
            checksum_sum =
                {4'd0, checksum_sum[15:0]} + checksum_sum[19:16];
            ipv4_header_checksum = ~checksum_sum[15:0];
        end
    endfunction

    localparam [15:0] IP_HEADER_CHECKSUM = ipv4_header_checksum(
        IP_TOTAL_LENGTH[15:0],
        SOURCE_IPV4,
        DESTINATION_IPV4
    );

    localparam [2:0] TX_IDLE     = 3'd0;
    localparam [2:0] TX_PREAMBLE = 3'd1;
    localparam [2:0] TX_FRAME    = 3'd2;
    localparam [2:0] TX_FCS      = 3'd3;
    localparam [2:0] TX_IFG      = 3'd4;

    (* ram_style = "block" *)
    reg signed [DATA_BITS-1:0] input_sample_memory [0:2*SAMPLES_PER_PACKET-1];
    (* ram_style = "block" *)
    reg signed [DATA_BITS-1:0] output_sample_memory [0:2*SAMPLES_PER_PACKET-1];

    reg input_capture_bank;
    reg input_capture_active;
    reg [7:0] input_capture_index;
    reg [31:0] input_sample_sequence;
    reg [31:0] input_first_sequence;
    reg [63:0] input_first_timestamp;
    reg [2:0] input_capture_mode;
    reg [7:0] input_capture_flags;
    reg [31:0] input_capture_tone;
    reg [31:0] input_capture_rate;
    reg [7:0] input_capture_point;
    reg [31:0] input_dropped;

    reg output_capture_bank;
    reg output_capture_active;
    reg [7:0] output_capture_index;
    reg [31:0] output_sample_sequence;
    reg [31:0] output_first_sequence;
    reg [63:0] output_first_timestamp;
    reg [2:0] output_capture_mode;
    reg [7:0] output_capture_flags;
    reg [31:0] output_capture_tone;
    reg [31:0] output_capture_rate;
    reg [7:0] output_capture_point;
    reg [31:0] output_dropped;

    reg input_ready_toggle0;
    reg input_ready_toggle1;
    reg output_ready_toggle0;
    reg output_ready_toggle1;
    reg input_ack_toggle0;
    reg input_ack_toggle1;
    reg output_ack_toggle0;
    reg output_ack_toggle1;

    (* ASYNC_REG = "TRUE" *) reg input_ack0_sync1;
    (* ASYNC_REG = "TRUE" *) reg input_ack0_sync2;
    (* ASYNC_REG = "TRUE" *) reg input_ack1_sync1;
    (* ASYNC_REG = "TRUE" *) reg input_ack1_sync2;
    (* ASYNC_REG = "TRUE" *) reg output_ack0_sync1;
    (* ASYNC_REG = "TRUE" *) reg output_ack0_sync2;
    (* ASYNC_REG = "TRUE" *) reg output_ack1_sync1;
    (* ASYNC_REG = "TRUE" *) reg output_ack1_sync2;

    reg [2:0] input_meta_mode0;
    reg [2:0] input_meta_mode1;
    reg [7:0] input_meta_flags0;
    reg [7:0] input_meta_flags1;
    reg [31:0] input_meta_tone0;
    reg [31:0] input_meta_tone1;
    reg [31:0] input_meta_rate0;
    reg [31:0] input_meta_rate1;
    reg [7:0] input_meta_point0;
    reg [7:0] input_meta_point1;
    reg [31:0] input_meta_first_sequence0;
    reg [31:0] input_meta_first_sequence1;
    reg [63:0] input_meta_first_timestamp0;
    reg [63:0] input_meta_first_timestamp1;
    reg [31:0] input_meta_dropped0;
    reg [31:0] input_meta_dropped1;

    reg [2:0] output_meta_mode0;
    reg [2:0] output_meta_mode1;
    reg [7:0] output_meta_flags0;
    reg [7:0] output_meta_flags1;
    reg [31:0] output_meta_tone0;
    reg [31:0] output_meta_tone1;
    reg [31:0] output_meta_rate0;
    reg [31:0] output_meta_rate1;
    reg [7:0] output_meta_point0;
    reg [7:0] output_meta_point1;
    reg [31:0] output_meta_first_sequence0;
    reg [31:0] output_meta_first_sequence1;
    reg [63:0] output_meta_first_timestamp0;
    reg [63:0] output_meta_first_timestamp1;
    reg [31:0] output_meta_dropped0;
    reg [31:0] output_meta_dropped1;

    wire input_bank0_free = (input_ready_toggle0 == input_ack0_sync2);
    wire input_bank1_free = (input_ready_toggle1 == input_ack1_sync2);
    wire output_bank0_free = (output_ready_toggle0 == output_ack0_sync2);
    wire output_bank1_free = (output_ready_toggle1 == output_ack1_sync2);

    wire input_metadata_changed =
        (mode_sel != input_capture_mode) ||
        (status_flags != input_capture_flags) ||
        (tone_hz != input_capture_tone) ||
        (input_rate_hz != input_capture_rate) ||
        (sweep_point_index != input_capture_point);
    wire output_metadata_changed =
        (mode_sel != output_capture_mode) ||
        (status_flags != output_capture_flags) ||
        (tone_hz != output_capture_tone) ||
        (output_rate_hz != output_capture_rate) ||
        (sweep_point_index != output_capture_point);

    wire input_capture_restart =
        input_capture_active && input_sample_valid &&
        (input_capture_index != 8'd0) && input_metadata_changed;
    wire output_capture_restart =
        output_capture_active && output_sample_valid &&
        (output_capture_index != 8'd0) && output_metadata_changed;

    wire input_capture_write_enable =
        capture_rst_n && input_sample_valid &&
        (input_capture_active || input_bank0_free || input_bank1_free);
    wire output_capture_write_enable =
        capture_rst_n && output_sample_valid &&
        (output_capture_active || output_bank0_free || output_bank1_free);
    wire input_capture_write_bank = input_capture_active ? input_capture_bank :
        (input_bank0_free ? 1'b0 : 1'b1);
    wire output_capture_write_bank = output_capture_active ? output_capture_bank :
        (output_bank0_free ? 1'b0 : 1'b1);
    wire [7:0] input_capture_write_index =
        (!input_capture_active || input_capture_restart) ?
        8'd0 : input_capture_index;
    wire [7:0] output_capture_write_index =
        (!output_capture_active || output_capture_restart) ?
        8'd0 : output_capture_index;
    wire [8:0] input_capture_write_address = {
        input_capture_write_bank, input_capture_write_index
    };
    wire [8:0] output_capture_write_address = {
        output_capture_write_bank, output_capture_write_index
    };

    assign dropped_samples = input_dropped + output_dropped;

    always @(posedge capture_clk) begin
        if (input_capture_write_enable)
            input_sample_memory[input_capture_write_address] <= input_sample_data;
        if (output_capture_write_enable)
            output_sample_memory[output_capture_write_address] <= output_sample_data;
    end

    always @(posedge capture_clk) begin
        if (!capture_rst_n) begin
            input_capture_bank <= 1'b0;
            input_capture_active <= 1'b1;
            input_capture_index <= 8'd0;
            input_sample_sequence <= 32'd0;
            input_first_sequence <= 32'd0;
            input_first_timestamp <= 64'd0;
            input_capture_mode <= 3'd0;
            input_capture_flags <= 8'd0;
            input_capture_tone <= 32'd0;
            input_capture_rate <= 32'd0;
            input_capture_point <= 8'hFF;
            input_dropped <= 32'd0;
            input_ready_toggle0 <= 1'b0;
            input_ready_toggle1 <= 1'b0;
            input_ack0_sync1 <= 1'b0;
            input_ack0_sync2 <= 1'b0;
            input_ack1_sync1 <= 1'b0;
            input_ack1_sync2 <= 1'b0;
            input_meta_mode0 <= 3'd0;
            input_meta_mode1 <= 3'd0;
            input_meta_flags0 <= 8'd0;
            input_meta_flags1 <= 8'd0;
            input_meta_tone0 <= 32'd0;
            input_meta_tone1 <= 32'd0;
            input_meta_rate0 <= 32'd0;
            input_meta_rate1 <= 32'd0;
            input_meta_point0 <= 8'hFF;
            input_meta_point1 <= 8'hFF;
            input_meta_first_sequence0 <= 32'd0;
            input_meta_first_sequence1 <= 32'd0;
            input_meta_first_timestamp0 <= 64'd0;
            input_meta_first_timestamp1 <= 64'd0;
            input_meta_dropped0 <= 32'd0;
            input_meta_dropped1 <= 32'd0;
        end else begin
            input_ack0_sync1 <= input_ack_toggle0;
            input_ack0_sync2 <= input_ack0_sync1;
            input_ack1_sync1 <= input_ack_toggle1;
            input_ack1_sync2 <= input_ack1_sync1;

            if (input_sample_valid) begin
                input_sample_sequence <= input_sample_sequence + 32'd1;
                if (input_capture_active) begin
                    if (input_capture_restart) begin
                        input_dropped <= input_dropped + input_capture_index;
                        input_capture_index <= 8'd1;
                        input_first_sequence <= input_sample_sequence;
                        input_first_timestamp <= input_sample_timestamp;
                        input_capture_mode <= mode_sel;
                        input_capture_flags <= status_flags;
                        input_capture_tone <= tone_hz;
                        input_capture_rate <= input_rate_hz;
                        input_capture_point <= sweep_point_index;
                    end else begin
                        if (input_capture_index == 8'd0) begin
                            input_first_sequence <= input_sample_sequence;
                            input_first_timestamp <= input_sample_timestamp;
                            input_capture_mode <= mode_sel;
                            input_capture_flags <= status_flags;
                            input_capture_tone <= tone_hz;
                            input_capture_rate <= input_rate_hz;
                            input_capture_point <= sweep_point_index;
                        end
                        if (input_capture_index == SAMPLES_PER_PACKET-1) begin
                            if (!input_capture_bank) begin
                                input_meta_mode0 <= input_capture_mode;
                                input_meta_flags0 <= input_capture_flags;
                                input_meta_tone0 <= input_capture_tone;
                                input_meta_rate0 <= input_capture_rate;
                                input_meta_point0 <= input_capture_point;
                                input_meta_first_sequence0 <= input_first_sequence;
                                input_meta_first_timestamp0 <= input_first_timestamp;
                                input_meta_dropped0 <= input_dropped;
                                input_ready_toggle0 <= !input_ready_toggle0;
                                if (input_bank1_free) begin
                                    input_capture_bank <= 1'b1;
                                    input_capture_index <= 8'd0;
                                end else begin
                                    input_capture_active <= 1'b0;
                                end
                            end else begin
                                input_meta_mode1 <= input_capture_mode;
                                input_meta_flags1 <= input_capture_flags;
                                input_meta_tone1 <= input_capture_tone;
                                input_meta_rate1 <= input_capture_rate;
                                input_meta_point1 <= input_capture_point;
                                input_meta_first_sequence1 <= input_first_sequence;
                                input_meta_first_timestamp1 <= input_first_timestamp;
                                input_meta_dropped1 <= input_dropped;
                                input_ready_toggle1 <= !input_ready_toggle1;
                                if (input_bank0_free) begin
                                    input_capture_bank <= 1'b0;
                                    input_capture_index <= 8'd0;
                                end else begin
                                    input_capture_active <= 1'b0;
                                end
                            end
                        end else begin
                            input_capture_index <= input_capture_index + 8'd1;
                        end
                    end
                end else if (input_bank0_free || input_bank1_free) begin
                    input_capture_bank <= input_bank0_free ? 1'b0 : 1'b1;
                    input_capture_active <= 1'b1;
                    input_capture_index <= 8'd1;
                    input_first_sequence <= input_sample_sequence;
                    input_first_timestamp <= input_sample_timestamp;
                    input_capture_mode <= mode_sel;
                    input_capture_flags <= status_flags;
                    input_capture_tone <= tone_hz;
                    input_capture_rate <= input_rate_hz;
                    input_capture_point <= sweep_point_index;
                end else begin
                    input_dropped <= input_dropped + 32'd1;
                end
            end
        end
    end

    always @(posedge capture_clk) begin
        if (!capture_rst_n) begin
            output_capture_bank <= 1'b0;
            output_capture_active <= 1'b1;
            output_capture_index <= 8'd0;
            output_sample_sequence <= 32'd0;
            output_first_sequence <= 32'd0;
            output_first_timestamp <= 64'd0;
            output_capture_mode <= 3'd0;
            output_capture_flags <= 8'd0;
            output_capture_tone <= 32'd0;
            output_capture_rate <= 32'd0;
            output_capture_point <= 8'hFF;
            output_dropped <= 32'd0;
            output_ready_toggle0 <= 1'b0;
            output_ready_toggle1 <= 1'b0;
            output_ack0_sync1 <= 1'b0;
            output_ack0_sync2 <= 1'b0;
            output_ack1_sync1 <= 1'b0;
            output_ack1_sync2 <= 1'b0;
            output_meta_mode0 <= 3'd0;
            output_meta_mode1 <= 3'd0;
            output_meta_flags0 <= 8'd0;
            output_meta_flags1 <= 8'd0;
            output_meta_tone0 <= 32'd0;
            output_meta_tone1 <= 32'd0;
            output_meta_rate0 <= 32'd0;
            output_meta_rate1 <= 32'd0;
            output_meta_point0 <= 8'hFF;
            output_meta_point1 <= 8'hFF;
            output_meta_first_sequence0 <= 32'd0;
            output_meta_first_sequence1 <= 32'd0;
            output_meta_first_timestamp0 <= 64'd0;
            output_meta_first_timestamp1 <= 64'd0;
            output_meta_dropped0 <= 32'd0;
            output_meta_dropped1 <= 32'd0;
        end else begin
            output_ack0_sync1 <= output_ack_toggle0;
            output_ack0_sync2 <= output_ack0_sync1;
            output_ack1_sync1 <= output_ack_toggle1;
            output_ack1_sync2 <= output_ack1_sync1;

            if (output_sample_valid) begin
                output_sample_sequence <= output_sample_sequence + 32'd1;
                if (output_capture_active) begin
                    if (output_capture_restart) begin
                        output_dropped <= output_dropped + output_capture_index;
                        output_capture_index <= 8'd1;
                        output_first_sequence <= output_sample_sequence;
                        output_first_timestamp <= output_sample_timestamp;
                        output_capture_mode <= mode_sel;
                        output_capture_flags <= status_flags;
                        output_capture_tone <= tone_hz;
                        output_capture_rate <= output_rate_hz;
                        output_capture_point <= sweep_point_index;
                    end else begin
                        if (output_capture_index == 8'd0) begin
                            output_first_sequence <= output_sample_sequence;
                            output_first_timestamp <= output_sample_timestamp;
                            output_capture_mode <= mode_sel;
                            output_capture_flags <= status_flags;
                            output_capture_tone <= tone_hz;
                            output_capture_rate <= output_rate_hz;
                            output_capture_point <= sweep_point_index;
                        end
                        if (output_capture_index == SAMPLES_PER_PACKET-1) begin
                            if (!output_capture_bank) begin
                                output_meta_mode0 <= output_capture_mode;
                                output_meta_flags0 <= output_capture_flags;
                                output_meta_tone0 <= output_capture_tone;
                                output_meta_rate0 <= output_capture_rate;
                                output_meta_point0 <= output_capture_point;
                                output_meta_first_sequence0 <= output_first_sequence;
                                output_meta_first_timestamp0 <= output_first_timestamp;
                                output_meta_dropped0 <= output_dropped;
                                output_ready_toggle0 <= !output_ready_toggle0;
                                if (output_bank1_free) begin
                                    output_capture_bank <= 1'b1;
                                    output_capture_index <= 8'd0;
                                end else begin
                                    output_capture_active <= 1'b0;
                                end
                            end else begin
                                output_meta_mode1 <= output_capture_mode;
                                output_meta_flags1 <= output_capture_flags;
                                output_meta_tone1 <= output_capture_tone;
                                output_meta_rate1 <= output_capture_rate;
                                output_meta_point1 <= output_capture_point;
                                output_meta_first_sequence1 <= output_first_sequence;
                                output_meta_first_timestamp1 <= output_first_timestamp;
                                output_meta_dropped1 <= output_dropped;
                                output_ready_toggle1 <= !output_ready_toggle1;
                                if (output_bank0_free) begin
                                    output_capture_bank <= 1'b0;
                                    output_capture_index <= 8'd0;
                                end else begin
                                    output_capture_active <= 1'b0;
                                end
                            end
                        end else begin
                            output_capture_index <= output_capture_index + 8'd1;
                        end
                    end
                end else if (output_bank0_free || output_bank1_free) begin
                    output_capture_bank <= output_bank0_free ? 1'b0 : 1'b1;
                    output_capture_active <= 1'b1;
                    output_capture_index <= 8'd1;
                    output_first_sequence <= output_sample_sequence;
                    output_first_timestamp <= output_sample_timestamp;
                    output_capture_mode <= mode_sel;
                    output_capture_flags <= status_flags;
                    output_capture_tone <= tone_hz;
                    output_capture_rate <= output_rate_hz;
                    output_capture_point <= sweep_point_index;
                end else begin
                    output_dropped <= output_dropped + 32'd1;
                end
            end
        end
    end

    (* ASYNC_REG = "TRUE" *) reg input_ready0_sync1;
    (* ASYNC_REG = "TRUE" *) reg input_ready0_sync2;
    (* ASYNC_REG = "TRUE" *) reg input_ready1_sync1;
    (* ASYNC_REG = "TRUE" *) reg input_ready1_sync2;
    (* ASYNC_REG = "TRUE" *) reg output_ready0_sync1;
    (* ASYNC_REG = "TRUE" *) reg output_ready0_sync2;
    (* ASYNC_REG = "TRUE" *) reg output_ready1_sync1;
    (* ASYNC_REG = "TRUE" *) reg output_ready1_sync2;

    reg [2:0] tx_state;
    reg [3:0] preamble_index;
    reg [9:0] frame_index;
    reg [2:0] fcs_index;
    reg [3:0] ifg_index;
    reg [1:0] tx_bank_select;
    reg [7:0] tx_packet_type;
    reg [7:0] tx_sample_index;
    reg [1:0] tx_sample_byte;
    reg [31:0] crc_state;
    reg [31:0] crc_final;
    reg [31:0] packet_sequence;
    reg [7:0] frame_byte_pending;
    reg [8:0] input_read_address;
    reg [8:0] output_read_address;
    reg prefer_input;

    reg [2:0] tx_mode;
    reg [7:0] tx_flags;
    reg [31:0] tx_tone;
    reg [31:0] tx_rate;
    reg [7:0] tx_point;
    reg [31:0] tx_first_sequence;
    reg [63:0] tx_first_timestamp;
    reg [31:0] tx_dropped;

    reg signed [DATA_BITS-1:0] input_current_sample;
    reg signed [DATA_BITS-1:0] output_current_sample;
    wire signed [DATA_BITS-1:0] current_sample_word =
        (tx_packet_type == 8'd2) ? input_current_sample : output_current_sample;

    reg pending_valid;
    reg [1:0] pending_select;
    wire input_pending0 = (input_ready0_sync2 != input_ack_toggle0);
    wire input_pending1 = (input_ready1_sync2 != input_ack_toggle1);
    wire output_pending0 = (output_ready0_sync2 != output_ack_toggle0);
    wire output_pending1 = (output_ready1_sync2 != output_ack_toggle1);
    wire any_input_pending = input_pending0 || input_pending1;
    wire any_output_pending = output_pending0 || output_pending1;

    reg [7:0] frame_byte_value;
    integer payload_offset;

    always @(posedge tx_clk) begin
        if (tx_byte_advance) begin
            input_current_sample <= input_sample_memory[input_read_address];
            output_current_sample <= output_sample_memory[output_read_address];
        end
    end

    always @* begin
        pending_valid = 1'b0;
        pending_select = 2'd0;
        if (prefer_input && any_input_pending) begin
            pending_valid = 1'b1;
            pending_select = input_pending0 ? 2'd0 : 2'd1;
        end else if (!prefer_input && any_output_pending) begin
            pending_valid = 1'b1;
            pending_select = output_pending0 ? 2'd2 : 2'd3;
        end else if (any_input_pending) begin
            pending_valid = 1'b1;
            pending_select = input_pending0 ? 2'd0 : 2'd1;
        end else if (any_output_pending) begin
            pending_valid = 1'b1;
            pending_select = output_pending0 ? 2'd2 : 2'd3;
        end
    end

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
            10'd0:  frame_byte_value = DESTINATION_MAC[47:40];
            10'd1:  frame_byte_value = DESTINATION_MAC[39:32];
            10'd2:  frame_byte_value = DESTINATION_MAC[31:24];
            10'd3:  frame_byte_value = DESTINATION_MAC[23:16];
            10'd4:  frame_byte_value = DESTINATION_MAC[15:8];
            10'd5:  frame_byte_value = DESTINATION_MAC[7:0];
            10'd6:  frame_byte_value = 8'h02;
            10'd7:  frame_byte_value = 8'h49;
            10'd8:  frame_byte_value = 8'h46;
            10'd9:  frame_byte_value = 8'h49;
            10'd10: frame_byte_value = 8'h52;
            10'd11: frame_byte_value = 8'h02;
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
            10'd24: frame_byte_value = IP_HEADER_CHECKSUM[15:8];
            10'd25: frame_byte_value = IP_HEADER_CHECKSUM[7:0];
            10'd26: frame_byte_value = SOURCE_IPV4[31:24];
            10'd27: frame_byte_value = SOURCE_IPV4[23:16];
            10'd28: frame_byte_value = SOURCE_IPV4[15:8];
            10'd29: frame_byte_value = SOURCE_IPV4[7:0];
            10'd30: frame_byte_value = DESTINATION_IPV4[31:24];
            10'd31: frame_byte_value = DESTINATION_IPV4[23:16];
            10'd32: frame_byte_value = DESTINATION_IPV4[15:8];
            10'd33: frame_byte_value = DESTINATION_IPV4[7:0];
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
                    4:  frame_byte_value = 8'h02;
                    5:  frame_byte_value = tx_packet_type;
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
                    23: frame_byte_value = tx_point;
                    24: frame_byte_value = tx_dropped[31:24];
                    25: frame_byte_value = tx_dropped[23:16];
                    26: frame_byte_value = tx_dropped[15:8];
                    27: frame_byte_value = tx_dropped[7:0];
                    28: frame_byte_value = tx_first_sequence[31:24];
                    29: frame_byte_value = tx_first_sequence[23:16];
                    30: frame_byte_value = tx_first_sequence[15:8];
                    31: frame_byte_value = tx_first_sequence[7:0];
                    32: frame_byte_value = tx_first_timestamp[63:56];
                    33: frame_byte_value = tx_first_timestamp[55:48];
                    34: frame_byte_value = tx_first_timestamp[47:40];
                    35: frame_byte_value = tx_first_timestamp[39:32];
                    36: frame_byte_value = tx_first_timestamp[31:24];
                    37: frame_byte_value = tx_first_timestamp[23:16];
                    38: frame_byte_value = tx_first_timestamp[15:8];
                    39: frame_byte_value = tx_first_timestamp[7:0];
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
            input_ready0_sync1 <= 1'b0;
            input_ready0_sync2 <= 1'b0;
            input_ready1_sync1 <= 1'b0;
            input_ready1_sync2 <= 1'b0;
            output_ready0_sync1 <= 1'b0;
            output_ready0_sync2 <= 1'b0;
            output_ready1_sync1 <= 1'b0;
            output_ready1_sync2 <= 1'b0;
            input_ack_toggle0 <= 1'b0;
            input_ack_toggle1 <= 1'b0;
            output_ack_toggle0 <= 1'b0;
            output_ack_toggle1 <= 1'b0;
            tx_state <= TX_IDLE;
            preamble_index <= 4'd0;
            frame_index <= 10'd0;
            fcs_index <= 3'd0;
            ifg_index <= 4'd0;
            tx_bank_select <= 2'd0;
            tx_packet_type <= 8'd1;
            tx_sample_index <= 8'd0;
            tx_sample_byte <= 2'd0;
            crc_state <= 32'hFFFFFFFF;
            crc_final <= 32'd0;
            packet_sequence <= 32'd0;
            frame_byte_pending <= 8'd0;
            input_read_address <= 9'd0;
            output_read_address <= 9'd0;
            prefer_input <= 1'b0;
            tx_mode <= 3'd0;
            tx_flags <= 8'd0;
            tx_tone <= 32'd0;
            tx_rate <= 32'd0;
            tx_point <= 8'hFF;
            tx_first_sequence <= 32'd0;
            tx_first_timestamp <= 64'd0;
            tx_dropped <= 32'd0;
            gmii_txd <= 8'd0;
            gmii_tx_en <= 1'b0;
        end else begin
            input_ready0_sync1 <= input_ready_toggle0;
            input_ready0_sync2 <= input_ready0_sync1;
            input_ready1_sync1 <= input_ready_toggle1;
            input_ready1_sync2 <= input_ready1_sync1;
            output_ready0_sync1 <= output_ready_toggle0;
            output_ready0_sync2 <= output_ready0_sync1;
            output_ready1_sync1 <= output_ready_toggle1;
            output_ready1_sync2 <= output_ready1_sync1;

            if (tx_byte_advance) begin
            case (tx_state)
                TX_IDLE: begin
                    gmii_tx_en <= 1'b0;
                    gmii_txd <= 8'd0;
                    if (pending_valid) begin
                        tx_bank_select <= pending_select;
                        preamble_index <= 4'd0;
                        prefer_input <= (pending_select >= 2'd2);
                        case (pending_select)
                            2'd0: begin
                                tx_packet_type <= 8'd2;
                                input_read_address <= {1'b0, 8'd0};
                                tx_mode <= input_meta_mode0;
                                tx_flags <= input_meta_flags0;
                                tx_tone <= input_meta_tone0;
                                tx_rate <= input_meta_rate0;
                                tx_point <= input_meta_point0;
                                tx_first_sequence <= input_meta_first_sequence0;
                                tx_first_timestamp <= input_meta_first_timestamp0;
                                tx_dropped <= input_meta_dropped0;
                            end
                            2'd1: begin
                                tx_packet_type <= 8'd2;
                                input_read_address <= {1'b1, 8'd0};
                                tx_mode <= input_meta_mode1;
                                tx_flags <= input_meta_flags1;
                                tx_tone <= input_meta_tone1;
                                tx_rate <= input_meta_rate1;
                                tx_point <= input_meta_point1;
                                tx_first_sequence <= input_meta_first_sequence1;
                                tx_first_timestamp <= input_meta_first_timestamp1;
                                tx_dropped <= input_meta_dropped1;
                            end
                            2'd2: begin
                                tx_packet_type <= 8'd1;
                                output_read_address <= {1'b0, 8'd0};
                                tx_mode <= output_meta_mode0;
                                tx_flags <= output_meta_flags0;
                                tx_tone <= output_meta_tone0;
                                tx_rate <= output_meta_rate0;
                                tx_point <= output_meta_point0;
                                tx_first_sequence <= output_meta_first_sequence0;
                                tx_first_timestamp <= output_meta_first_timestamp0;
                                tx_dropped <= output_meta_dropped0;
                            end
                            default: begin
                                tx_packet_type <= 8'd1;
                                output_read_address <= {1'b1, 8'd0};
                                tx_mode <= output_meta_mode1;
                                tx_flags <= output_meta_flags1;
                                tx_tone <= output_meta_tone1;
                                tx_rate <= output_meta_rate1;
                                tx_point <= output_meta_point1;
                                tx_first_sequence <= output_meta_first_sequence1;
                                tx_first_timestamp <= output_meta_first_timestamp1;
                                tx_dropped <= output_meta_dropped1;
                            end
                        endcase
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
                        frame_byte_pending <= DESTINATION_MAC[47:40];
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
                        if (frame_index >= SAMPLE_FRAME_OFFSET) begin
                            if ((tx_sample_byte == 2'd1) &&
                                (tx_sample_index != SAMPLES_PER_PACKET-1)) begin
                                if (tx_packet_type == 8'd2)
                                    input_read_address <= {
                                        tx_bank_select[0],
                                        tx_sample_index + 8'd1
                                    };
                                else
                                    output_read_address <= {
                                        tx_bank_select[0],
                                        tx_sample_index + 8'd1
                                    };
                            end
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
                        case (tx_bank_select)
                            2'd0: input_ack_toggle0 <= input_ready0_sync2;
                            2'd1: input_ack_toggle1 <= input_ready1_sync2;
                            2'd2: output_ack_toggle0 <= output_ready0_sync2;
                            default: output_ack_toggle1 <= output_ready1_sync2;
                        endcase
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
    end
endmodule
