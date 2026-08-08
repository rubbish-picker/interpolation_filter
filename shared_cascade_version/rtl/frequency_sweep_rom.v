`timescale 1ns/1ps

// 64 logarithmically spaced points from 10 Hz to 20 kHz. Dwell time is at
// least three tone periods and at least 50 ms, rounded up to a 256-input-sample
// packet boundary.
module frequency_sweep_rom (
    input  wire [5:0]  point_index,
    input  wire        rate_is_48k,
    output reg  [31:0] frequency_hz,
    output reg  [31:0] phase_increment,
    output reg  [7:0]  dwell_packets
);
    reg [31:0] phase_inc_44k1;
    reg [31:0] phase_inc_48k;
    reg [7:0] dwell_packets_44k1;
    reg [7:0] dwell_packets_48k;

    always @* begin
        frequency_hz = 32'd10;
        phase_inc_44k1 = 32'd973915;
        phase_inc_48k = 32'd894785;
        dwell_packets_44k1 = 8'd52;
        dwell_packets_48k = 8'd57;
        case (point_index)
            6'd0:  begin frequency_hz = 32'd10;     phase_inc_44k1 = 32'd973915;     phase_inc_48k = 32'd894785;     dwell_packets_44k1 = 8'd52; dwell_packets_48k = 8'd57; end
            6'd1:  begin frequency_hz = 32'd11;     phase_inc_44k1 = 32'd1071307;    phase_inc_48k = 32'd984263;     dwell_packets_44k1 = 8'd47; dwell_packets_48k = 8'd52; end
            6'd2:  begin frequency_hz = 32'd13;     phase_inc_44k1 = 32'd1266090;    phase_inc_48k = 32'd1163220;    dwell_packets_44k1 = 8'd40; dwell_packets_48k = 8'd44; end
            6'd3:  begin frequency_hz = 32'd14;     phase_inc_44k1 = 32'd1363482;    phase_inc_48k = 32'd1252699;    dwell_packets_44k1 = 8'd37; dwell_packets_48k = 8'd41; end
            6'd4:  begin frequency_hz = 32'd16;     phase_inc_44k1 = 32'd1558265;    phase_inc_48k = 32'd1431656;    dwell_packets_44k1 = 8'd33; dwell_packets_48k = 8'd36; end
            6'd5:  begin frequency_hz = 32'd18;     phase_inc_44k1 = 32'd1753048;    phase_inc_48k = 32'd1610613;    dwell_packets_44k1 = 8'd29; dwell_packets_48k = 8'd32; end
            6'd6:  begin frequency_hz = 32'd21;     phase_inc_44k1 = 32'd2045223;    phase_inc_48k = 32'd1879048;    dwell_packets_44k1 = 8'd25; dwell_packets_48k = 8'd27; end
            6'd7:  begin frequency_hz = 32'd23;     phase_inc_44k1 = 32'd2240006;    phase_inc_48k = 32'd2058005;    dwell_packets_44k1 = 8'd23; dwell_packets_48k = 8'd25; end
            6'd8:  begin frequency_hz = 32'd26;     phase_inc_44k1 = 32'd2532180;    phase_inc_48k = 32'd2326441;    dwell_packets_44k1 = 8'd20; dwell_packets_48k = 8'd22; end
            6'd9:  begin frequency_hz = 32'd30;     phase_inc_44k1 = 32'd2921746;    phase_inc_48k = 32'd2684355;    dwell_packets_44k1 = 8'd18; dwell_packets_48k = 8'd19; end
            6'd10: begin frequency_hz = 32'd33;     phase_inc_44k1 = 32'd3213921;    phase_inc_48k = 32'd2952790;    dwell_packets_44k1 = 8'd16; dwell_packets_48k = 8'd18; end
            6'd11: begin frequency_hz = 32'd38;     phase_inc_44k1 = 32'd3700879;    phase_inc_48k = 32'd3400182;    dwell_packets_44k1 = 8'd14; dwell_packets_48k = 8'd15; end
            6'd12: begin frequency_hz = 32'd43;     phase_inc_44k1 = 32'd4187837;    phase_inc_48k = 32'd3847575;    dwell_packets_44k1 = 8'd13; dwell_packets_48k = 8'd14; end
            6'd13: begin frequency_hz = 32'd48;     phase_inc_44k1 = 32'd4674794;    phase_inc_48k = 32'd4294967;    dwell_packets_44k1 = 8'd11; dwell_packets_48k = 8'd12; end
            6'd14: begin frequency_hz = 32'd54;     phase_inc_44k1 = 32'd5259144;    phase_inc_48k = 32'd4831838;    dwell_packets_44k1 = 8'd10; dwell_packets_48k = 8'd11; end
            6'd15: begin frequency_hz = 32'd61;     phase_inc_44k1 = 32'd5940884;    phase_inc_48k = 32'd5458188;    dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd16: begin frequency_hz = 32'd69;     phase_inc_44k1 = 32'd6720017;    phase_inc_48k = 32'd6174015;    dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd17: begin frequency_hz = 32'd78;     phase_inc_44k1 = 32'd7596541;    phase_inc_48k = 32'd6979322;    dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd18: begin frequency_hz = 32'd88;     phase_inc_44k1 = 32'd8570456;    phase_inc_48k = 32'd7874107;    dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd19: begin frequency_hz = 32'd99;     phase_inc_44k1 = 32'd9641763;    phase_inc_48k = 32'd8858370;    dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd20: begin frequency_hz = 32'd112;    phase_inc_44k1 = 32'd10907853;   phase_inc_48k = 32'd10021590;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd21: begin frequency_hz = 32'd126;    phase_inc_44k1 = 32'd12271335;   phase_inc_48k = 32'd11274289;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd22: begin frequency_hz = 32'd142;    phase_inc_44k1 = 32'd13829600;   phase_inc_48k = 32'd12705945;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd23: begin frequency_hz = 32'd160;    phase_inc_44k1 = 32'd15582648;   phase_inc_48k = 32'd14316558;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd24: begin frequency_hz = 32'd181;    phase_inc_44k1 = 32'd17627870;   phase_inc_48k = 32'd16195606;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd25: begin frequency_hz = 32'd204;    phase_inc_44k1 = 32'd19867876;   phase_inc_48k = 32'd18253611;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd26: begin frequency_hz = 32'd230;    phase_inc_44k1 = 32'd22400056;   phase_inc_48k = 32'd20580052;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd27: begin frequency_hz = 32'd260;    phase_inc_44k1 = 32'd25321803;   phase_inc_48k = 32'd23264406;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd28: begin frequency_hz = 32'd293;    phase_inc_44k1 = 32'd28535724;   phase_inc_48k = 32'd26217196;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd29: begin frequency_hz = 32'd331;    phase_inc_44k1 = 32'd32236603;   phase_inc_48k = 32'd29617379;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd30: begin frequency_hz = 32'd373;    phase_inc_44k1 = 32'd36327048;   phase_inc_48k = 32'd33375475;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd31: begin frequency_hz = 32'd421;    phase_inc_44k1 = 32'd41001842;   phase_inc_48k = 32'd37670442;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd32: begin frequency_hz = 32'd475;    phase_inc_44k1 = 32'd46260986;   phase_inc_48k = 32'd42502281;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd33: begin frequency_hz = 32'd536;    phase_inc_44k1 = 32'd52201870;   phase_inc_48k = 32'd47960468;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd34: begin frequency_hz = 32'd605;    phase_inc_44k1 = 32'd58921887;   phase_inc_48k = 32'd54134484;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd35: begin frequency_hz = 32'd682;    phase_inc_44k1 = 32'd66421036;   phase_inc_48k = 32'd61024327;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd36: begin frequency_hz = 32'd770;    phase_inc_44k1 = 32'd74991492;   phase_inc_48k = 32'd68898434;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd37: begin frequency_hz = 32'd868;    phase_inc_44k1 = 32'd84535864;   phase_inc_48k = 32'd77667325;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd38: begin frequency_hz = 32'd980;    phase_inc_44k1 = 32'd95443718;   phase_inc_48k = 32'd87688916;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd39: begin frequency_hz = 32'd1_105;  phase_inc_44k1 = 32'd107617661;  phase_inc_48k = 32'd98873726;   dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd40: begin frequency_hz = 32'd1_247;  phase_inc_44k1 = 32'd121447261;  phase_inc_48k = 32'd111579671;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd41: begin frequency_hz = 32'd1_407;  phase_inc_44k1 = 32'd137029909;  phase_inc_48k = 32'd125896229;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd42: begin frequency_hz = 32'd1_587;  phase_inc_44k1 = 32'd154560388;  phase_inc_48k = 32'd142002356;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd43: begin frequency_hz = 32'd1_791;  phase_inc_44k1 = 32'd174428264;  phase_inc_48k = 32'd160255967;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd44: begin frequency_hz = 32'd2_021;  phase_inc_44k1 = 32'd196828320;  phase_inc_48k = 32'd180836019;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd45: begin frequency_hz = 32'd2_280;  phase_inc_44k1 = 32'd222052731;  phase_inc_48k = 32'd204010947;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd46: begin frequency_hz = 32'd2_572;  phase_inc_44k1 = 32'd250491063;  phase_inc_48k = 32'd230138664;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd47: begin frequency_hz = 32'd2_902;  phase_inc_44k1 = 32'd282630274;  phase_inc_48k = 32'd259666564;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd48: begin frequency_hz = 32'd3_274;  phase_inc_44k1 = 32'd318859930;  phase_inc_48k = 32'd292952561;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd49: begin frequency_hz = 32'd3_694;  phase_inc_44k1 = 32'd359764381;  phase_inc_48k = 32'd330533525;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd50: begin frequency_hz = 32'd4_167;  phase_inc_44k1 = 32'd405830583;  phase_inc_48k = 32'd372856848;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd51: begin frequency_hz = 32'd4_702;  phase_inc_44k1 = 32'd457935062;  phase_inc_48k = 32'd420727838;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd52: begin frequency_hz = 32'd5_305;  phase_inc_44k1 = 32'd516662166;  phase_inc_48k = 32'd474683365;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd53: begin frequency_hz = 32'd5_985;  phase_inc_44k1 = 32'd582888419;  phase_inc_48k = 32'd535528735;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd54: begin frequency_hz = 32'd6_752;  phase_inc_44k1 = 32'd657587737;  phase_inc_48k = 32'd604158733;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd55: begin frequency_hz = 32'd7_618;  phase_inc_44k1 = 32'd741928818;  phase_inc_48k = 32'd681647101;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd56: begin frequency_hz = 32'd8_595;  phase_inc_44k1 = 32'd837080361;  phase_inc_48k = 32'd769067581;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd57: begin frequency_hz = 32'd9_697;  phase_inc_44k1 = 32'd944405847;  phase_inc_48k = 32'd867672872;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd58: begin frequency_hz = 32'd10_941; phase_inc_44k1 = 32'd1065560934; phase_inc_48k = 32'd978984108;  dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd59: begin frequency_hz = 32'd12_344; phase_inc_44k1 = 32'd1202201277; phase_inc_48k = 32'd1104522423; dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd60: begin frequency_hz = 32'd13_926; phase_inc_44k1 = 32'd1356274707; phase_inc_48k = 32'd1246077387; dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd61: begin frequency_hz = 32'd15_712; phase_inc_44k1 = 32'd1530216013; phase_inc_48k = 32'd1405885962; dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd62: begin frequency_hz = 32'd17_727; phase_inc_44k1 = 32'd1726459983; phase_inc_48k = 32'd1586185110; dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
            6'd63: begin frequency_hz = 32'd20_000; phase_inc_44k1 = 32'd1947830973; phase_inc_48k = 32'd1789569707; dwell_packets_44k1 = 8'd9;  dwell_packets_48k = 8'd10; end
        endcase

        phase_increment = rate_is_48k ? phase_inc_48k : phase_inc_44k1;
        dwell_packets = rate_is_48k ? dwell_packets_48k : dwell_packets_44k1;
    end
endmodule
