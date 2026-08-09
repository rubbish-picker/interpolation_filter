`timescale 1ns/1ps

// Fixed-format IPv4/UDP command parser for the computer waveform controls.
// Ethernet byte indices include the 8-byte preamble/SFD. UDP destination port
// is 4001 and the 16-byte payload is:
//   "IFCT", version, flags, waveform, reserved,
//   frequency_hz[31:0], amplitude_q15[15:0], xor_checksum[15:0].
module ifir_udp_control_rx (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        frame_start,
    input  wire        frame_end,
    input  wire        frame_error,
    input  wire [10:0] byte_index,
    input  wire [7:0]  byte_data,
    input  wire        byte_valid,

    output reg         config_toggle,
    output reg         config_enable,
    output reg  [1:0]  config_waveform,
    output reg  [31:0] config_frequency_hz,
    output reg  [15:0] config_amplitude_q15,
    output reg  [31:0] accepted_count
);
    reg        header_valid;
    reg        candidate_valid;
    reg        candidate_enable;
    reg [1:0]  candidate_waveform;
    reg [31:0] candidate_frequency_hz;
    reg [15:0] candidate_amplitude_q15;
    reg [7:0]  checksum_high;
    reg [15:0] checksum_xor;
    reg [7:0]  received_checksum_high;

    always @(posedge clk) begin
        if (!rst_n) begin
            header_valid <= 1'b0;
            candidate_valid <= 1'b0;
            candidate_enable <= 1'b0;
            candidate_waveform <= 2'd0;
            candidate_frequency_hz <= 32'd1_000;
            candidate_amplitude_q15 <= 16'd26_214;
            checksum_high <= 8'd0;
            checksum_xor <= 16'd0;
            received_checksum_high <= 8'd0;
            config_toggle <= 1'b0;
            config_enable <= 1'b0;
            config_waveform <= 2'd0;
            config_frequency_hz <= 32'd1_000;
            config_amplitude_q15 <= 16'd26_214;
            accepted_count <= 32'd0;
        end else begin
            if (frame_start) begin
                header_valid <= 1'b1;
                candidate_valid <= 1'b0;
                checksum_xor <= 16'd0;
            end

            if (byte_valid) begin
                case (byte_index)
                    11'd0, 11'd1, 11'd2, 11'd3,
                    11'd4, 11'd5, 11'd6:
                        if (byte_data != 8'h55) header_valid <= 1'b0;
                    11'd7:
                        if (byte_data != 8'hD5) header_valid <= 1'b0;
                    11'd8, 11'd9, 11'd10, 11'd11, 11'd12, 11'd13:
                        if (byte_data != 8'hFF) header_valid <= 1'b0;
                    11'd20:
                        if (byte_data != 8'h08) header_valid <= 1'b0;
                    11'd21:
                        if (byte_data != 8'h00) header_valid <= 1'b0;
                    11'd22:
                        if (byte_data != 8'h45) header_valid <= 1'b0;
                    11'd31:
                        if (byte_data != 8'h11) header_valid <= 1'b0;
                    11'd44:
                        if (byte_data != 8'h0F) header_valid <= 1'b0;
                    11'd45:
                        if (byte_data != 8'hA1) header_valid <= 1'b0;
                    11'd46:
                        if (byte_data != 8'h00) header_valid <= 1'b0;
                    11'd47:
                        if (byte_data != 8'h18) header_valid <= 1'b0;
                    11'd50:
                        if (byte_data != 8'h49) header_valid <= 1'b0;
                    11'd51:
                        if (byte_data != 8'h46) header_valid <= 1'b0;
                    11'd52:
                        if (byte_data != 8'h43) header_valid <= 1'b0;
                    11'd53:
                        if (byte_data != 8'h54) header_valid <= 1'b0;
                    11'd54:
                        if (byte_data != 8'h01) header_valid <= 1'b0;
                    11'd55:
                        candidate_enable <= byte_data[0];
                    11'd56:
                        candidate_waveform <= byte_data[1:0];
                    11'd57:
                        if (byte_data != 8'h00) header_valid <= 1'b0;
                    11'd58: candidate_frequency_hz[31:24] <= byte_data;
                    11'd59: candidate_frequency_hz[23:16] <= byte_data;
                    11'd60: candidate_frequency_hz[15:8] <= byte_data;
                    11'd61: candidate_frequency_hz[7:0] <= byte_data;
                    11'd62: candidate_amplitude_q15[15:8] <= byte_data;
                    11'd63: candidate_amplitude_q15[7:0] <= byte_data;
                    11'd64: received_checksum_high <= byte_data;
                    11'd65: begin
                        candidate_valid <= header_valid &&
                            ({received_checksum_high, byte_data} == checksum_xor) &&
                            (candidate_waveform <= 2'd2) &&
                            (candidate_frequency_hz >= 32'd1) &&
                            (candidate_frequency_hz <= 32'd20_000) &&
                            (candidate_amplitude_q15 <= 16'd32_767);
                    end
                    default: begin end
                endcase

                if ((byte_index >= 11'd50) && (byte_index <= 11'd63)) begin
                    if (!byte_index[0])
                        checksum_high <= byte_data;
                    else
                        checksum_xor <= checksum_xor ^ {checksum_high, byte_data};
                end
            end

            if (frame_end && candidate_valid && !frame_error) begin
                config_enable <= candidate_enable;
                config_waveform <= candidate_waveform;
                config_frequency_hz <= candidate_frequency_hz;
                config_amplitude_q15 <= candidate_amplitude_q15;
                config_toggle <= !config_toggle;
                accepted_count <= accepted_count + 32'd1;
            end
        end
    end
endmodule
