// Copyright 1986-2017 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2017.4 (win64) Build 2086221 Fri Dec 15 20:55:39 MST 2017
// Date        : Wed Jul 15 00:51:07 2026
// Host        : OliH-ver running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode timesim {D:/aaaaaa
//               Huang/集创赛/数字作品/interpolation_filter/regional_final/resource_nonproject_20260715/fir_cores/interp_44k1_8x_fir/interp_44k1_8x_fir_timesim.v}
// Design      : interp_44k1_8x_fir
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a35tfgg484-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ACC_BITS = "50" *) (* COEFF_BITS = "18" *) (* DATA_BITS = "24" *) 
(* ECO_CHECKSUM = "c14f7ff3" *) (* POWER_OPT_BRAM_CDC = "0" *) (* POWER_OPT_BRAM_SR_ADDR = "0" *) 
(* POWER_OPT_LOOPED_NET_PERCENTAGE = "0" *) (* S1_E_TAPS = "43" *) (* S1_O_TAPS = "42" *) 
(* S2_E_TAPS = "9" *) (* S2_O_TAPS = "8" *) (* S3_BYPASS = "0" *) 
(* S3_MAX_TAPS = "9" *) (* S3_PHASES = "2" *) (* ST_IDLE = "3'b000" *) 
(* ST_S1_MAC = "3'b001" *) (* ST_S2_LOAD = "3'b010" *) (* ST_S2_MAC = "3'b011" *) 
(* ST_S3_LOAD = "3'b100" *) (* ST_S3_MAC = "3'b101" *) (* ST_S3_OUT = "3'b110" *) 
(* NotValidForBitStream *)
module interp_44k1_8x_fir
   (clk,
    rst_n,
    din,
    din_valid,
    din_ready,
    dout,
    dout_valid);
  input clk;
  input rst_n;
  input [23:0]din;
  input din_valid;
  output din_ready;
  output [23:0]dout;
  output dout_valid;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[0]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire [49:0]acc_in;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire [23:0]din;
  wire [23:0]din_IBUF;
  wire din_ready;
  wire din_ready_OBUF;
  wire din_valid;
  wire din_valid_IBUF;
  wire [23:0]dout;
  wire \dout[23]_i_1_n_0 ;
  wire [23:0]dout_OBUF;
  wire dout_valid;
  wire dout_valid_OBUF;
  wire [49:0]mac_acc;
  wire \mac_acc[0]_i_2_n_0 ;
  wire \mac_acc[10]_i_2_n_0 ;
  wire \mac_acc[11]_i_2_n_0 ;
  wire \mac_acc[11]_i_4_n_0 ;
  wire \mac_acc[11]_i_5_n_0 ;
  wire \mac_acc[11]_i_6_n_0 ;
  wire \mac_acc[11]_i_7_n_0 ;
  wire \mac_acc[12]_i_2_n_0 ;
  wire \mac_acc[13]_i_2_n_0 ;
  wire \mac_acc[14]_i_2_n_0 ;
  wire \mac_acc[15]_i_2_n_0 ;
  wire \mac_acc[15]_i_4_n_0 ;
  wire \mac_acc[15]_i_5_n_0 ;
  wire \mac_acc[15]_i_6_n_0 ;
  wire \mac_acc[15]_i_7_n_0 ;
  wire \mac_acc[16]_i_2_n_0 ;
  wire \mac_acc[17]_i_2_n_0 ;
  wire \mac_acc[18]_i_2_n_0 ;
  wire \mac_acc[19]_i_2_n_0 ;
  wire \mac_acc[19]_i_4_n_0 ;
  wire \mac_acc[19]_i_5_n_0 ;
  wire \mac_acc[19]_i_6_n_0 ;
  wire \mac_acc[19]_i_7_n_0 ;
  wire \mac_acc[1]_i_2_n_0 ;
  wire \mac_acc[20]_i_2_n_0 ;
  wire \mac_acc[21]_i_2_n_0 ;
  wire \mac_acc[22]_i_2_n_0 ;
  wire \mac_acc[23]_i_2_n_0 ;
  wire \mac_acc[23]_i_4_n_0 ;
  wire \mac_acc[23]_i_5_n_0 ;
  wire \mac_acc[23]_i_6_n_0 ;
  wire \mac_acc[23]_i_7_n_0 ;
  wire \mac_acc[24]_i_2_n_0 ;
  wire \mac_acc[25]_i_2_n_0 ;
  wire \mac_acc[26]_i_2_n_0 ;
  wire \mac_acc[27]_i_2_n_0 ;
  wire \mac_acc[27]_i_4_n_0 ;
  wire \mac_acc[27]_i_5_n_0 ;
  wire \mac_acc[27]_i_6_n_0 ;
  wire \mac_acc[27]_i_7_n_0 ;
  wire \mac_acc[28]_i_2_n_0 ;
  wire \mac_acc[29]_i_2_n_0 ;
  wire \mac_acc[2]_i_2_n_0 ;
  wire \mac_acc[30]_i_2_n_0 ;
  wire \mac_acc[31]_i_2_n_0 ;
  wire \mac_acc[31]_i_4_n_0 ;
  wire \mac_acc[31]_i_5_n_0 ;
  wire \mac_acc[31]_i_6_n_0 ;
  wire \mac_acc[31]_i_7_n_0 ;
  wire \mac_acc[32]_i_2_n_0 ;
  wire \mac_acc[33]_i_2_n_0 ;
  wire \mac_acc[34]_i_2_n_0 ;
  wire \mac_acc[35]_i_2_n_0 ;
  wire \mac_acc[35]_i_4_n_0 ;
  wire \mac_acc[35]_i_5_n_0 ;
  wire \mac_acc[35]_i_6_n_0 ;
  wire \mac_acc[35]_i_7_n_0 ;
  wire \mac_acc[36]_i_2_n_0 ;
  wire \mac_acc[37]_i_2_n_0 ;
  wire \mac_acc[38]_i_2_n_0 ;
  wire \mac_acc[39]_i_2_n_0 ;
  wire \mac_acc[39]_i_4_n_0 ;
  wire \mac_acc[39]_i_5_n_0 ;
  wire \mac_acc[39]_i_6_n_0 ;
  wire \mac_acc[39]_i_7_n_0 ;
  wire \mac_acc[3]_i_2_n_0 ;
  wire \mac_acc[3]_i_4_n_0 ;
  wire \mac_acc[3]_i_5_n_0 ;
  wire \mac_acc[3]_i_6_n_0 ;
  wire \mac_acc[3]_i_7_n_0 ;
  wire \mac_acc[40]_i_2_n_0 ;
  wire \mac_acc[41]_i_2_n_0 ;
  wire \mac_acc[42]_i_2_n_0 ;
  wire \mac_acc[43]_i_2_n_0 ;
  wire \mac_acc[43]_i_4_n_0 ;
  wire \mac_acc[43]_i_5_n_0 ;
  wire \mac_acc[43]_i_6_n_0 ;
  wire \mac_acc[43]_i_7_n_0 ;
  wire \mac_acc[43]_i_8_n_0 ;
  wire \mac_acc[44]_i_2_n_0 ;
  wire \mac_acc[45]_i_2_n_0 ;
  wire \mac_acc[46]_i_2_n_0 ;
  wire \mac_acc[47]_i_2_n_0 ;
  wire \mac_acc[47]_i_4_n_0 ;
  wire \mac_acc[47]_i_5_n_0 ;
  wire \mac_acc[47]_i_6_n_0 ;
  wire \mac_acc[47]_i_7_n_0 ;
  wire \mac_acc[48]_i_2_n_0 ;
  wire \mac_acc[49]_i_2_n_0 ;
  wire \mac_acc[49]_i_4_n_0 ;
  wire \mac_acc[49]_i_5_n_0 ;
  wire \mac_acc[4]_i_2_n_0 ;
  wire \mac_acc[5]_i_2_n_0 ;
  wire \mac_acc[6]_i_2_n_0 ;
  wire \mac_acc[7]_i_2_n_0 ;
  wire \mac_acc[7]_i_4_n_0 ;
  wire \mac_acc[7]_i_5_n_0 ;
  wire \mac_acc[7]_i_6_n_0 ;
  wire \mac_acc[7]_i_7_n_0 ;
  wire \mac_acc[8]_i_2_n_0 ;
  wire \mac_acc[9]_i_2_n_0 ;
  wire \mac_acc_reg[11]_i_3_n_0 ;
  wire \mac_acc_reg[15]_i_3_n_0 ;
  wire \mac_acc_reg[19]_i_3_n_0 ;
  wire \mac_acc_reg[23]_i_3_n_0 ;
  wire \mac_acc_reg[27]_i_3_n_0 ;
  wire \mac_acc_reg[31]_i_3_n_0 ;
  wire \mac_acc_reg[35]_i_3_n_0 ;
  wire \mac_acc_reg[39]_i_3_n_0 ;
  wire \mac_acc_reg[3]_i_3_n_0 ;
  wire \mac_acc_reg[43]_i_3_n_0 ;
  wire \mac_acc_reg[47]_i_3_n_0 ;
  wire \mac_acc_reg[7]_i_3_n_0 ;
  wire \mac_acc_reg_n_0_[0] ;
  wire \mac_acc_reg_n_0_[10] ;
  wire \mac_acc_reg_n_0_[11] ;
  wire \mac_acc_reg_n_0_[12] ;
  wire \mac_acc_reg_n_0_[13] ;
  wire \mac_acc_reg_n_0_[14] ;
  wire \mac_acc_reg_n_0_[15] ;
  wire \mac_acc_reg_n_0_[16] ;
  wire \mac_acc_reg_n_0_[17] ;
  wire \mac_acc_reg_n_0_[18] ;
  wire \mac_acc_reg_n_0_[19] ;
  wire \mac_acc_reg_n_0_[1] ;
  wire \mac_acc_reg_n_0_[20] ;
  wire \mac_acc_reg_n_0_[21] ;
  wire \mac_acc_reg_n_0_[22] ;
  wire \mac_acc_reg_n_0_[23] ;
  wire \mac_acc_reg_n_0_[24] ;
  wire \mac_acc_reg_n_0_[25] ;
  wire \mac_acc_reg_n_0_[26] ;
  wire \mac_acc_reg_n_0_[27] ;
  wire \mac_acc_reg_n_0_[28] ;
  wire \mac_acc_reg_n_0_[29] ;
  wire \mac_acc_reg_n_0_[2] ;
  wire \mac_acc_reg_n_0_[30] ;
  wire \mac_acc_reg_n_0_[31] ;
  wire \mac_acc_reg_n_0_[32] ;
  wire \mac_acc_reg_n_0_[33] ;
  wire \mac_acc_reg_n_0_[34] ;
  wire \mac_acc_reg_n_0_[35] ;
  wire \mac_acc_reg_n_0_[36] ;
  wire \mac_acc_reg_n_0_[37] ;
  wire \mac_acc_reg_n_0_[38] ;
  wire \mac_acc_reg_n_0_[39] ;
  wire \mac_acc_reg_n_0_[3] ;
  wire \mac_acc_reg_n_0_[40] ;
  wire \mac_acc_reg_n_0_[41] ;
  wire \mac_acc_reg_n_0_[42] ;
  wire \mac_acc_reg_n_0_[43] ;
  wire \mac_acc_reg_n_0_[44] ;
  wire \mac_acc_reg_n_0_[45] ;
  wire \mac_acc_reg_n_0_[46] ;
  wire \mac_acc_reg_n_0_[47] ;
  wire \mac_acc_reg_n_0_[48] ;
  wire \mac_acc_reg_n_0_[49] ;
  wire \mac_acc_reg_n_0_[4] ;
  wire \mac_acc_reg_n_0_[5] ;
  wire \mac_acc_reg_n_0_[6] ;
  wire \mac_acc_reg_n_0_[7] ;
  wire \mac_acc_reg_n_0_[8] ;
  wire \mac_acc_reg_n_0_[9] ;
  wire [41:0]mac_term__0;
  wire mac_term_i_101_n_0;
  wire mac_term_i_104_n_0;
  wire mac_term_i_107_n_0;
  wire mac_term_i_10_n_0;
  wire mac_term_i_110_n_0;
  wire mac_term_i_113_n_0;
  wire mac_term_i_116_n_0;
  wire mac_term_i_119_n_0;
  wire mac_term_i_11_n_0;
  wire mac_term_i_122_n_0;
  wire mac_term_i_125_n_0;
  wire mac_term_i_128_n_0;
  wire mac_term_i_12_n_0;
  wire mac_term_i_131_n_0;
  wire mac_term_i_134_n_0;
  wire mac_term_i_137_n_0;
  wire mac_term_i_13_n_0;
  wire mac_term_i_140_n_0;
  wire mac_term_i_143_n_0;
  wire mac_term_i_146_n_0;
  wire mac_term_i_149_n_0;
  wire mac_term_i_14_n_0;
  wire mac_term_i_152_n_0;
  wire mac_term_i_153_n_0;
  wire mac_term_i_154_n_0;
  wire mac_term_i_156_n_0;
  wire mac_term_i_157_n_0;
  wire mac_term_i_158_n_0;
  wire mac_term_i_159_n_0;
  wire mac_term_i_15_n_0;
  wire mac_term_i_160_n_0;
  wire mac_term_i_161_n_0;
  wire mac_term_i_162_n_0;
  wire mac_term_i_163_n_0;
  wire mac_term_i_164_n_0;
  wire mac_term_i_165_n_0;
  wire mac_term_i_166_n_0;
  wire mac_term_i_167_n_0;
  wire mac_term_i_168_n_0;
  wire mac_term_i_169_n_0;
  wire mac_term_i_16_n_0;
  wire mac_term_i_170_n_0;
  wire mac_term_i_171_n_0;
  wire mac_term_i_172_n_0;
  wire mac_term_i_173_n_0;
  wire mac_term_i_174_n_0;
  wire mac_term_i_175_n_0;
  wire mac_term_i_176_n_0;
  wire mac_term_i_177_n_0;
  wire mac_term_i_178_n_0;
  wire mac_term_i_179_n_0;
  wire mac_term_i_17_n_0;
  wire mac_term_i_180_n_0;
  wire mac_term_i_181_n_0;
  wire mac_term_i_182_n_0;
  wire mac_term_i_183_n_0;
  wire mac_term_i_184_n_0;
  wire mac_term_i_185_n_0;
  wire mac_term_i_186_n_0;
  wire mac_term_i_187_n_0;
  wire mac_term_i_188_n_0;
  wire mac_term_i_189_n_0;
  wire mac_term_i_18_n_0;
  wire mac_term_i_190_n_0;
  wire mac_term_i_191_n_0;
  wire mac_term_i_192_n_0;
  wire mac_term_i_193_n_0;
  wire mac_term_i_194_n_0;
  wire mac_term_i_195_n_0;
  wire mac_term_i_196_n_0;
  wire mac_term_i_197_n_0;
  wire mac_term_i_198_n_0;
  wire mac_term_i_199_n_0;
  wire mac_term_i_19_n_0;
  wire mac_term_i_1_n_0;
  wire mac_term_i_200_n_0;
  wire mac_term_i_201_n_0;
  wire mac_term_i_202_n_0;
  wire mac_term_i_203_n_0;
  wire mac_term_i_204_n_0;
  wire mac_term_i_205_n_0;
  wire mac_term_i_206_n_0;
  wire mac_term_i_207_n_0;
  wire mac_term_i_208_n_0;
  wire mac_term_i_209_n_0;
  wire mac_term_i_20_n_0;
  wire mac_term_i_210_n_0;
  wire mac_term_i_211_n_0;
  wire mac_term_i_212_n_0;
  wire mac_term_i_213_n_0;
  wire mac_term_i_214_n_0;
  wire mac_term_i_215_n_0;
  wire mac_term_i_216_n_0;
  wire mac_term_i_217_n_0;
  wire mac_term_i_218_n_0;
  wire mac_term_i_219_n_0;
  wire mac_term_i_21_n_0;
  wire mac_term_i_220_n_0;
  wire mac_term_i_221_n_0;
  wire mac_term_i_222_n_0;
  wire mac_term_i_223_n_0;
  wire mac_term_i_224_n_0;
  wire mac_term_i_225_n_0;
  wire mac_term_i_226_n_0;
  wire mac_term_i_227_n_0;
  wire mac_term_i_228_n_0;
  wire mac_term_i_229_n_0;
  wire mac_term_i_22_n_0;
  wire mac_term_i_230_n_0;
  wire mac_term_i_231_n_0;
  wire mac_term_i_232_n_0;
  wire mac_term_i_233_n_0;
  wire mac_term_i_234_n_0;
  wire mac_term_i_235_n_0;
  wire mac_term_i_236_n_0;
  wire mac_term_i_237_n_0;
  wire mac_term_i_238_n_0;
  wire mac_term_i_239_n_0;
  wire mac_term_i_23_n_0;
  wire mac_term_i_240_n_0;
  wire mac_term_i_241_n_0;
  wire mac_term_i_242_n_0;
  wire mac_term_i_243_n_0;
  wire mac_term_i_244_n_0;
  wire mac_term_i_245_n_0;
  wire mac_term_i_246_n_0;
  wire mac_term_i_247_n_0;
  wire mac_term_i_248_n_0;
  wire mac_term_i_249_n_0;
  wire mac_term_i_24_n_0;
  wire mac_term_i_250_n_0;
  wire mac_term_i_251_n_0;
  wire mac_term_i_252_n_0;
  wire mac_term_i_253_n_0;
  wire mac_term_i_254_n_0;
  wire mac_term_i_255_n_0;
  wire mac_term_i_256_n_0;
  wire mac_term_i_257_n_0;
  wire mac_term_i_258_n_0;
  wire mac_term_i_259_n_0;
  wire mac_term_i_25_n_0;
  wire mac_term_i_260_n_0;
  wire mac_term_i_261_n_0;
  wire mac_term_i_262_n_0;
  wire mac_term_i_263_n_0;
  wire mac_term_i_264_n_0;
  wire mac_term_i_265_n_0;
  wire mac_term_i_266_n_0;
  wire mac_term_i_267_n_0;
  wire mac_term_i_268_n_0;
  wire mac_term_i_269_n_0;
  wire mac_term_i_26_n_0;
  wire mac_term_i_270_n_0;
  wire mac_term_i_271_n_0;
  wire mac_term_i_272_n_0;
  wire mac_term_i_273_n_0;
  wire mac_term_i_274_n_0;
  wire mac_term_i_275_n_0;
  wire mac_term_i_276_n_0;
  wire mac_term_i_277_n_0;
  wire mac_term_i_278_n_0;
  wire mac_term_i_279_n_0;
  wire mac_term_i_27_n_0;
  wire mac_term_i_280_n_0;
  wire mac_term_i_281_n_0;
  wire mac_term_i_282_n_0;
  wire mac_term_i_283_n_0;
  wire mac_term_i_284_n_0;
  wire mac_term_i_285_n_0;
  wire mac_term_i_286_n_0;
  wire mac_term_i_287_n_0;
  wire mac_term_i_288_n_0;
  wire mac_term_i_289_n_0;
  wire mac_term_i_28_n_0;
  wire mac_term_i_290_n_0;
  wire mac_term_i_291_n_0;
  wire mac_term_i_292_n_0;
  wire mac_term_i_293_n_0;
  wire mac_term_i_294_n_0;
  wire mac_term_i_295_n_0;
  wire mac_term_i_296_n_0;
  wire mac_term_i_297_n_0;
  wire mac_term_i_298_n_0;
  wire mac_term_i_299_n_0;
  wire mac_term_i_29_n_0;
  wire mac_term_i_2_n_0;
  wire mac_term_i_300_n_0;
  wire mac_term_i_301_n_0;
  wire mac_term_i_302_n_0;
  wire mac_term_i_303_n_0;
  wire mac_term_i_304_n_0;
  wire mac_term_i_305_n_0;
  wire mac_term_i_306_n_0;
  wire mac_term_i_307_n_0;
  wire mac_term_i_308_n_0;
  wire mac_term_i_309_n_0;
  wire mac_term_i_30_n_0;
  wire mac_term_i_310_n_0;
  wire mac_term_i_311_n_0;
  wire mac_term_i_312_n_0;
  wire mac_term_i_313_n_0;
  wire mac_term_i_314_n_0;
  wire mac_term_i_315_n_0;
  wire mac_term_i_316_n_0;
  wire mac_term_i_317_n_0;
  wire mac_term_i_318_n_0;
  wire mac_term_i_319_n_0;
  wire mac_term_i_31_n_0;
  wire mac_term_i_320_n_0;
  wire mac_term_i_321_n_0;
  wire mac_term_i_322_n_0;
  wire mac_term_i_323_n_0;
  wire mac_term_i_324_n_0;
  wire mac_term_i_325_n_0;
  wire mac_term_i_326_n_0;
  wire mac_term_i_327_n_0;
  wire mac_term_i_328_n_0;
  wire mac_term_i_329_n_0;
  wire mac_term_i_32_n_0;
  wire mac_term_i_330_n_0;
  wire mac_term_i_331_n_0;
  wire mac_term_i_332_n_0;
  wire mac_term_i_333_n_0;
  wire mac_term_i_334_n_0;
  wire mac_term_i_335_n_0;
  wire mac_term_i_336_n_0;
  wire mac_term_i_337_n_0;
  wire mac_term_i_338_n_0;
  wire mac_term_i_339_n_0;
  wire mac_term_i_33_n_0;
  wire mac_term_i_340_n_0;
  wire mac_term_i_341_n_0;
  wire mac_term_i_342_n_0;
  wire mac_term_i_343_n_0;
  wire mac_term_i_344_n_0;
  wire mac_term_i_345_n_0;
  wire mac_term_i_346_n_0;
  wire mac_term_i_347_n_0;
  wire mac_term_i_348_n_0;
  wire mac_term_i_349_n_0;
  wire mac_term_i_34_n_0;
  wire mac_term_i_350_n_0;
  wire mac_term_i_351_n_0;
  wire mac_term_i_352_n_0;
  wire mac_term_i_353_n_0;
  wire mac_term_i_354_n_0;
  wire mac_term_i_355_n_0;
  wire mac_term_i_356_n_0;
  wire mac_term_i_357_n_0;
  wire mac_term_i_358_n_0;
  wire mac_term_i_359_n_0;
  wire mac_term_i_35_n_0;
  wire mac_term_i_360_n_0;
  wire mac_term_i_361_n_0;
  wire mac_term_i_362_n_0;
  wire mac_term_i_363_n_0;
  wire mac_term_i_364_n_0;
  wire mac_term_i_365_n_0;
  wire mac_term_i_366_n_0;
  wire mac_term_i_367_n_0;
  wire mac_term_i_368_n_0;
  wire mac_term_i_369_n_0;
  wire mac_term_i_36_n_0;
  wire mac_term_i_370_n_0;
  wire mac_term_i_371_n_0;
  wire mac_term_i_372_n_0;
  wire mac_term_i_373_n_0;
  wire mac_term_i_374_n_0;
  wire mac_term_i_375_n_0;
  wire mac_term_i_376_n_0;
  wire mac_term_i_377_n_0;
  wire mac_term_i_378_n_0;
  wire mac_term_i_379_n_0;
  wire mac_term_i_37_n_0;
  wire mac_term_i_380_n_0;
  wire mac_term_i_381_n_0;
  wire mac_term_i_382_n_0;
  wire mac_term_i_383_n_0;
  wire mac_term_i_384_n_0;
  wire mac_term_i_385_n_0;
  wire mac_term_i_386_n_0;
  wire mac_term_i_387_n_0;
  wire mac_term_i_388_n_0;
  wire mac_term_i_389_n_0;
  wire mac_term_i_38_n_0;
  wire mac_term_i_390_n_0;
  wire mac_term_i_391_n_0;
  wire mac_term_i_392_n_0;
  wire mac_term_i_393_n_0;
  wire mac_term_i_394_n_0;
  wire mac_term_i_395_n_0;
  wire mac_term_i_396_n_0;
  wire mac_term_i_397_n_0;
  wire mac_term_i_398_n_0;
  wire mac_term_i_399_n_0;
  wire mac_term_i_39_n_0;
  wire mac_term_i_3_n_0;
  wire mac_term_i_400_n_0;
  wire mac_term_i_401_n_0;
  wire mac_term_i_402_n_0;
  wire mac_term_i_403_n_0;
  wire mac_term_i_404_n_0;
  wire mac_term_i_405_n_0;
  wire mac_term_i_406_n_0;
  wire mac_term_i_407_n_0;
  wire mac_term_i_408_n_0;
  wire mac_term_i_409_n_0;
  wire mac_term_i_40_n_0;
  wire mac_term_i_410_n_0;
  wire mac_term_i_411_n_0;
  wire mac_term_i_412_n_0;
  wire mac_term_i_413_n_0;
  wire mac_term_i_414_n_0;
  wire mac_term_i_415_n_0;
  wire mac_term_i_416_n_0;
  wire mac_term_i_417_n_0;
  wire mac_term_i_418_n_0;
  wire mac_term_i_419_n_0;
  wire mac_term_i_41_n_0;
  wire mac_term_i_420_n_0;
  wire mac_term_i_421_n_0;
  wire mac_term_i_422_n_0;
  wire mac_term_i_423_n_0;
  wire mac_term_i_424_n_0;
  wire mac_term_i_425_n_0;
  wire mac_term_i_426_n_0;
  wire mac_term_i_427_n_0;
  wire mac_term_i_428_n_0;
  wire mac_term_i_429_n_0;
  wire mac_term_i_430_n_0;
  wire mac_term_i_431_n_0;
  wire mac_term_i_432_n_0;
  wire mac_term_i_433_n_0;
  wire mac_term_i_434_n_0;
  wire mac_term_i_435_n_0;
  wire mac_term_i_436_n_0;
  wire mac_term_i_437_n_0;
  wire mac_term_i_438_n_0;
  wire mac_term_i_439_n_0;
  wire mac_term_i_43_n_0;
  wire mac_term_i_440_n_0;
  wire mac_term_i_441_n_0;
  wire mac_term_i_442_n_0;
  wire mac_term_i_443_n_0;
  wire mac_term_i_444_n_0;
  wire mac_term_i_445_n_0;
  wire mac_term_i_446_n_0;
  wire mac_term_i_447_n_0;
  wire mac_term_i_448_n_0;
  wire mac_term_i_449_n_0;
  wire mac_term_i_44_n_0;
  wire mac_term_i_450_n_0;
  wire mac_term_i_451_n_0;
  wire mac_term_i_452_n_0;
  wire mac_term_i_453_n_0;
  wire mac_term_i_454_n_0;
  wire mac_term_i_455_n_0;
  wire mac_term_i_456_n_0;
  wire mac_term_i_457_n_0;
  wire mac_term_i_458_n_0;
  wire mac_term_i_459_n_0;
  wire mac_term_i_460_n_0;
  wire mac_term_i_461_n_0;
  wire mac_term_i_462_n_0;
  wire mac_term_i_463_n_0;
  wire mac_term_i_464_n_0;
  wire mac_term_i_465_n_0;
  wire mac_term_i_466_n_0;
  wire mac_term_i_467_n_0;
  wire mac_term_i_468_n_0;
  wire mac_term_i_469_n_0;
  wire mac_term_i_46_n_0;
  wire mac_term_i_470_n_0;
  wire mac_term_i_471_n_0;
  wire mac_term_i_472_n_0;
  wire mac_term_i_473_n_0;
  wire mac_term_i_474_n_0;
  wire mac_term_i_475_n_0;
  wire mac_term_i_476_n_0;
  wire mac_term_i_477_n_0;
  wire mac_term_i_478_n_0;
  wire mac_term_i_479_n_0;
  wire mac_term_i_47_n_0;
  wire mac_term_i_480_n_0;
  wire mac_term_i_481_n_0;
  wire mac_term_i_482_n_0;
  wire mac_term_i_483_n_0;
  wire mac_term_i_484_n_0;
  wire mac_term_i_485_n_0;
  wire mac_term_i_486_n_0;
  wire mac_term_i_487_n_0;
  wire mac_term_i_488_n_0;
  wire mac_term_i_489_n_0;
  wire mac_term_i_48_n_0;
  wire mac_term_i_490_n_0;
  wire mac_term_i_491_n_0;
  wire mac_term_i_492_n_0;
  wire mac_term_i_493_n_0;
  wire mac_term_i_494_n_0;
  wire mac_term_i_495_n_0;
  wire mac_term_i_496_n_0;
  wire mac_term_i_497_n_0;
  wire mac_term_i_498_n_0;
  wire mac_term_i_499_n_0;
  wire mac_term_i_49_n_0;
  wire mac_term_i_4_n_0;
  wire mac_term_i_500_n_0;
  wire mac_term_i_501_n_0;
  wire mac_term_i_502_n_0;
  wire mac_term_i_503_n_0;
  wire mac_term_i_504_n_0;
  wire mac_term_i_505_n_0;
  wire mac_term_i_506_n_0;
  wire mac_term_i_507_n_0;
  wire mac_term_i_508_n_0;
  wire mac_term_i_509_n_0;
  wire mac_term_i_50_n_0;
  wire mac_term_i_510_n_0;
  wire mac_term_i_511_n_0;
  wire mac_term_i_512_n_0;
  wire mac_term_i_513_n_0;
  wire mac_term_i_514_n_0;
  wire mac_term_i_515_n_0;
  wire mac_term_i_516_n_0;
  wire mac_term_i_517_n_0;
  wire mac_term_i_518_n_0;
  wire mac_term_i_519_n_0;
  wire mac_term_i_520_n_0;
  wire mac_term_i_521_n_0;
  wire mac_term_i_522_n_0;
  wire mac_term_i_523_n_0;
  wire mac_term_i_524_n_0;
  wire mac_term_i_525_n_0;
  wire mac_term_i_526_n_0;
  wire mac_term_i_527_n_0;
  wire mac_term_i_528_n_0;
  wire mac_term_i_529_n_0;
  wire mac_term_i_52_n_0;
  wire mac_term_i_530_n_0;
  wire mac_term_i_531_n_0;
  wire mac_term_i_532_n_0;
  wire mac_term_i_533_n_0;
  wire mac_term_i_534_n_0;
  wire mac_term_i_535_n_0;
  wire mac_term_i_536_n_0;
  wire mac_term_i_537_n_0;
  wire mac_term_i_538_n_0;
  wire mac_term_i_539_n_0;
  wire mac_term_i_540_n_0;
  wire mac_term_i_541_n_0;
  wire mac_term_i_542_n_0;
  wire mac_term_i_543_n_0;
  wire mac_term_i_544_n_0;
  wire mac_term_i_545_n_0;
  wire mac_term_i_546_n_0;
  wire mac_term_i_547_n_0;
  wire mac_term_i_548_n_0;
  wire mac_term_i_549_n_0;
  wire mac_term_i_54_n_0;
  wire mac_term_i_550_n_0;
  wire mac_term_i_551_n_0;
  wire mac_term_i_552_n_0;
  wire mac_term_i_553_n_0;
  wire mac_term_i_554_n_0;
  wire mac_term_i_555_n_0;
  wire mac_term_i_556_n_0;
  wire mac_term_i_557_n_0;
  wire mac_term_i_558_n_0;
  wire mac_term_i_559_n_0;
  wire mac_term_i_560_n_0;
  wire mac_term_i_561_n_0;
  wire mac_term_i_562_n_0;
  wire mac_term_i_563_n_0;
  wire mac_term_i_564_n_0;
  wire mac_term_i_565_n_0;
  wire mac_term_i_566_n_0;
  wire mac_term_i_567_n_0;
  wire mac_term_i_568_n_0;
  wire mac_term_i_569_n_0;
  wire mac_term_i_570_n_0;
  wire mac_term_i_571_n_0;
  wire mac_term_i_572_n_0;
  wire mac_term_i_573_n_0;
  wire mac_term_i_574_n_0;
  wire mac_term_i_575_n_0;
  wire mac_term_i_576_n_0;
  wire mac_term_i_577_n_0;
  wire mac_term_i_578_n_0;
  wire mac_term_i_579_n_0;
  wire mac_term_i_57_n_0;
  wire mac_term_i_580_n_0;
  wire mac_term_i_581_n_0;
  wire mac_term_i_582_n_0;
  wire mac_term_i_583_n_0;
  wire mac_term_i_584_n_0;
  wire mac_term_i_585_n_0;
  wire mac_term_i_586_n_0;
  wire mac_term_i_587_n_0;
  wire mac_term_i_588_n_0;
  wire mac_term_i_589_n_0;
  wire mac_term_i_590_n_0;
  wire mac_term_i_591_n_0;
  wire mac_term_i_592_n_0;
  wire mac_term_i_593_n_0;
  wire mac_term_i_594_n_0;
  wire mac_term_i_595_n_0;
  wire mac_term_i_596_n_0;
  wire mac_term_i_597_n_0;
  wire mac_term_i_598_n_0;
  wire mac_term_i_599_n_0;
  wire mac_term_i_59_n_0;
  wire mac_term_i_5_n_0;
  wire mac_term_i_600_n_0;
  wire mac_term_i_601_n_0;
  wire mac_term_i_602_n_0;
  wire mac_term_i_603_n_0;
  wire mac_term_i_604_n_0;
  wire mac_term_i_605_n_0;
  wire mac_term_i_606_n_0;
  wire mac_term_i_607_n_0;
  wire mac_term_i_608_n_0;
  wire mac_term_i_609_n_0;
  wire mac_term_i_60_n_0;
  wire mac_term_i_610_n_0;
  wire mac_term_i_611_n_0;
  wire mac_term_i_612_n_0;
  wire mac_term_i_613_n_0;
  wire mac_term_i_614_n_0;
  wire mac_term_i_615_n_0;
  wire mac_term_i_616_n_0;
  wire mac_term_i_617_n_0;
  wire mac_term_i_618_n_0;
  wire mac_term_i_619_n_0;
  wire mac_term_i_61_n_0;
  wire mac_term_i_620_n_0;
  wire mac_term_i_621_n_0;
  wire mac_term_i_622_n_0;
  wire mac_term_i_623_n_0;
  wire mac_term_i_624_n_0;
  wire mac_term_i_625_n_0;
  wire mac_term_i_626_n_0;
  wire mac_term_i_627_n_0;
  wire mac_term_i_628_n_0;
  wire mac_term_i_629_n_0;
  wire mac_term_i_62_n_0;
  wire mac_term_i_630_n_0;
  wire mac_term_i_631_n_0;
  wire mac_term_i_632_n_0;
  wire mac_term_i_633_n_0;
  wire mac_term_i_634_n_0;
  wire mac_term_i_635_n_0;
  wire mac_term_i_636_n_0;
  wire mac_term_i_637_n_0;
  wire mac_term_i_638_n_0;
  wire mac_term_i_639_n_0;
  wire mac_term_i_640_n_0;
  wire mac_term_i_641_n_0;
  wire mac_term_i_642_n_0;
  wire mac_term_i_643_n_0;
  wire mac_term_i_644_n_0;
  wire mac_term_i_645_n_0;
  wire mac_term_i_646_n_0;
  wire mac_term_i_647_n_0;
  wire mac_term_i_648_n_0;
  wire mac_term_i_649_n_0;
  wire mac_term_i_64_n_0;
  wire mac_term_i_650_n_0;
  wire mac_term_i_651_n_0;
  wire mac_term_i_652_n_0;
  wire mac_term_i_653_n_0;
  wire mac_term_i_654_n_0;
  wire mac_term_i_655_n_0;
  wire mac_term_i_656_n_0;
  wire mac_term_i_657_n_0;
  wire mac_term_i_658_n_0;
  wire mac_term_i_659_n_0;
  wire mac_term_i_660_n_0;
  wire mac_term_i_661_n_0;
  wire mac_term_i_662_n_0;
  wire mac_term_i_663_n_0;
  wire mac_term_i_664_n_0;
  wire mac_term_i_665_n_0;
  wire mac_term_i_666_n_0;
  wire mac_term_i_667_n_0;
  wire mac_term_i_668_n_0;
  wire mac_term_i_669_n_0;
  wire mac_term_i_66_n_0;
  wire mac_term_i_670_n_0;
  wire mac_term_i_671_n_0;
  wire mac_term_i_672_n_0;
  wire mac_term_i_673_n_0;
  wire mac_term_i_674_n_0;
  wire mac_term_i_675_n_0;
  wire mac_term_i_676_n_0;
  wire mac_term_i_677_n_0;
  wire mac_term_i_678_n_0;
  wire mac_term_i_679_n_0;
  wire mac_term_i_67_n_0;
  wire mac_term_i_680_n_0;
  wire mac_term_i_681_n_0;
  wire mac_term_i_682_n_0;
  wire mac_term_i_683_n_0;
  wire mac_term_i_684_n_0;
  wire mac_term_i_685_n_0;
  wire mac_term_i_686_n_0;
  wire mac_term_i_68_n_0;
  wire mac_term_i_6_n_0;
  wire mac_term_i_71_n_0;
  wire mac_term_i_73_n_0;
  wire mac_term_i_75_n_0;
  wire mac_term_i_77_n_0;
  wire mac_term_i_79_n_0;
  wire mac_term_i_7_n_0;
  wire mac_term_i_83_n_0;
  wire mac_term_i_86_n_0;
  wire mac_term_i_89_n_0;
  wire mac_term_i_8_n_0;
  wire mac_term_i_92_n_0;
  wire mac_term_i_95_n_0;
  wire mac_term_i_98_n_0;
  wire mac_term_i_9_n_0;
  wire p_0_in0;
  wire pending_output;
  wire \pending_output_reg_n_0_[0] ;
  wire \pending_output_reg_n_0_[10] ;
  wire \pending_output_reg_n_0_[11] ;
  wire \pending_output_reg_n_0_[12] ;
  wire \pending_output_reg_n_0_[13] ;
  wire \pending_output_reg_n_0_[14] ;
  wire \pending_output_reg_n_0_[15] ;
  wire \pending_output_reg_n_0_[16] ;
  wire \pending_output_reg_n_0_[17] ;
  wire \pending_output_reg_n_0_[18] ;
  wire \pending_output_reg_n_0_[19] ;
  wire \pending_output_reg_n_0_[1] ;
  wire \pending_output_reg_n_0_[20] ;
  wire \pending_output_reg_n_0_[21] ;
  wire \pending_output_reg_n_0_[22] ;
  wire \pending_output_reg_n_0_[23] ;
  wire \pending_output_reg_n_0_[2] ;
  wire \pending_output_reg_n_0_[3] ;
  wire \pending_output_reg_n_0_[4] ;
  wire \pending_output_reg_n_0_[5] ;
  wire \pending_output_reg_n_0_[6] ;
  wire \pending_output_reg_n_0_[7] ;
  wire \pending_output_reg_n_0_[8] ;
  wire \pending_output_reg_n_0_[9] ;
  wire pending_stage1_sample;
  wire \pending_stage1_sample[1]_i_3_n_0 ;
  wire \pending_stage1_sample[23]_i_11_n_0 ;
  wire \pending_stage1_sample[23]_i_14_n_0 ;
  wire \pending_stage1_sample[23]_i_15_n_0 ;
  wire \pending_stage1_sample[23]_i_17_n_0 ;
  wire \pending_stage1_sample[23]_i_18_n_0 ;
  wire \pending_stage1_sample[23]_i_19_n_0 ;
  wire \pending_stage1_sample[23]_i_20_n_0 ;
  wire \pending_stage1_sample[23]_i_23_n_0 ;
  wire \pending_stage1_sample[23]_i_24_n_0 ;
  wire \pending_stage1_sample[23]_i_25_n_0 ;
  wire \pending_stage1_sample[23]_i_26_n_0 ;
  wire \pending_stage1_sample[23]_i_28_n_0 ;
  wire \pending_stage1_sample[23]_i_29_n_0 ;
  wire \pending_stage1_sample[23]_i_2_n_0 ;
  wire \pending_stage1_sample[23]_i_30_n_0 ;
  wire \pending_stage1_sample[23]_i_31_n_0 ;
  wire \pending_stage1_sample[23]_i_32_n_0 ;
  wire \pending_stage1_sample[23]_i_34_n_0 ;
  wire \pending_stage1_sample[23]_i_35_n_0 ;
  wire \pending_stage1_sample[23]_i_36_n_0 ;
  wire \pending_stage1_sample[23]_i_37_n_0 ;
  wire \pending_stage1_sample[23]_i_38_n_0 ;
  wire \pending_stage1_sample[23]_i_39_n_0 ;
  wire \pending_stage1_sample[23]_i_40_n_0 ;
  wire \pending_stage1_sample[23]_i_41_n_0 ;
  wire \pending_stage1_sample[23]_i_42_n_0 ;
  wire \pending_stage1_sample[23]_i_43_n_0 ;
  wire \pending_stage1_sample[23]_i_44_n_0 ;
  wire \pending_stage1_sample[23]_i_45_n_0 ;
  wire \pending_stage1_sample[23]_i_46_n_0 ;
  wire \pending_stage1_sample[23]_i_47_n_0 ;
  wire \pending_stage1_sample[23]_i_48_n_0 ;
  wire \pending_stage1_sample[23]_i_49_n_0 ;
  wire \pending_stage1_sample[23]_i_50_n_0 ;
  wire \pending_stage1_sample[23]_i_51_n_0 ;
  wire \pending_stage1_sample[23]_i_52_n_0 ;
  wire \pending_stage1_sample[23]_i_53_n_0 ;
  wire \pending_stage1_sample[23]_i_7_n_0 ;
  wire \pending_stage1_sample[23]_i_8_n_0 ;
  wire \pending_stage1_sample[23]_i_9_n_0 ;
  wire \pending_stage1_sample_reg[13]_i_2_n_0 ;
  wire \pending_stage1_sample_reg[13]_i_2_n_4 ;
  wire \pending_stage1_sample_reg[13]_i_2_n_5 ;
  wire \pending_stage1_sample_reg[13]_i_2_n_6 ;
  wire \pending_stage1_sample_reg[13]_i_2_n_7 ;
  wire \pending_stage1_sample_reg[17]_i_2_n_0 ;
  wire \pending_stage1_sample_reg[17]_i_2_n_4 ;
  wire \pending_stage1_sample_reg[17]_i_2_n_5 ;
  wire \pending_stage1_sample_reg[17]_i_2_n_6 ;
  wire \pending_stage1_sample_reg[17]_i_2_n_7 ;
  wire \pending_stage1_sample_reg[1]_i_2_n_0 ;
  wire \pending_stage1_sample_reg[1]_i_2_n_4 ;
  wire \pending_stage1_sample_reg[1]_i_2_n_5 ;
  wire \pending_stage1_sample_reg[21]_i_2_n_0 ;
  wire \pending_stage1_sample_reg[21]_i_2_n_4 ;
  wire \pending_stage1_sample_reg[21]_i_2_n_5 ;
  wire \pending_stage1_sample_reg[21]_i_2_n_6 ;
  wire \pending_stage1_sample_reg[21]_i_2_n_7 ;
  wire \pending_stage1_sample_reg[23]_i_10_n_0 ;
  wire \pending_stage1_sample_reg[23]_i_12_n_6 ;
  wire \pending_stage1_sample_reg[23]_i_12_n_7 ;
  wire \pending_stage1_sample_reg[23]_i_13_n_0 ;
  wire \pending_stage1_sample_reg[23]_i_16_n_0 ;
  wire \pending_stage1_sample_reg[23]_i_21_n_0 ;
  wire \pending_stage1_sample_reg[23]_i_21_n_4 ;
  wire \pending_stage1_sample_reg[23]_i_21_n_5 ;
  wire \pending_stage1_sample_reg[23]_i_21_n_6 ;
  wire \pending_stage1_sample_reg[23]_i_21_n_7 ;
  wire \pending_stage1_sample_reg[23]_i_22_n_0 ;
  wire \pending_stage1_sample_reg[23]_i_27_n_0 ;
  wire \pending_stage1_sample_reg[23]_i_33_n_0 ;
  wire \pending_stage1_sample_reg[23]_i_4_n_0 ;
  wire \pending_stage1_sample_reg[23]_i_4_n_4 ;
  wire \pending_stage1_sample_reg[23]_i_4_n_5 ;
  wire \pending_stage1_sample_reg[23]_i_4_n_6 ;
  wire \pending_stage1_sample_reg[23]_i_4_n_7 ;
  wire \pending_stage1_sample_reg[5]_i_2_n_0 ;
  wire \pending_stage1_sample_reg[5]_i_2_n_4 ;
  wire \pending_stage1_sample_reg[5]_i_2_n_5 ;
  wire \pending_stage1_sample_reg[5]_i_2_n_6 ;
  wire \pending_stage1_sample_reg[5]_i_2_n_7 ;
  wire \pending_stage1_sample_reg[9]_i_2_n_0 ;
  wire \pending_stage1_sample_reg[9]_i_2_n_4 ;
  wire \pending_stage1_sample_reg[9]_i_2_n_5 ;
  wire \pending_stage1_sample_reg[9]_i_2_n_6 ;
  wire \pending_stage1_sample_reg[9]_i_2_n_7 ;
  wire \pending_stage1_sample_reg_n_0_[0] ;
  wire \pending_stage1_sample_reg_n_0_[10] ;
  wire \pending_stage1_sample_reg_n_0_[11] ;
  wire \pending_stage1_sample_reg_n_0_[12] ;
  wire \pending_stage1_sample_reg_n_0_[13] ;
  wire \pending_stage1_sample_reg_n_0_[14] ;
  wire \pending_stage1_sample_reg_n_0_[15] ;
  wire \pending_stage1_sample_reg_n_0_[16] ;
  wire \pending_stage1_sample_reg_n_0_[17] ;
  wire \pending_stage1_sample_reg_n_0_[18] ;
  wire \pending_stage1_sample_reg_n_0_[19] ;
  wire \pending_stage1_sample_reg_n_0_[1] ;
  wire \pending_stage1_sample_reg_n_0_[20] ;
  wire \pending_stage1_sample_reg_n_0_[21] ;
  wire \pending_stage1_sample_reg_n_0_[22] ;
  wire \pending_stage1_sample_reg_n_0_[23] ;
  wire \pending_stage1_sample_reg_n_0_[2] ;
  wire \pending_stage1_sample_reg_n_0_[3] ;
  wire \pending_stage1_sample_reg_n_0_[4] ;
  wire \pending_stage1_sample_reg_n_0_[5] ;
  wire \pending_stage1_sample_reg_n_0_[6] ;
  wire \pending_stage1_sample_reg_n_0_[7] ;
  wire \pending_stage1_sample_reg_n_0_[8] ;
  wire \pending_stage1_sample_reg_n_0_[9] ;
  wire pending_stage2_sample;
  wire \pending_stage2_sample[23]_i_2_n_0 ;
  wire \pending_stage2_sample[23]_i_3_n_0 ;
  wire \pending_stage2_sample_reg_n_0_[0] ;
  wire \pending_stage2_sample_reg_n_0_[10] ;
  wire \pending_stage2_sample_reg_n_0_[11] ;
  wire \pending_stage2_sample_reg_n_0_[12] ;
  wire \pending_stage2_sample_reg_n_0_[13] ;
  wire \pending_stage2_sample_reg_n_0_[14] ;
  wire \pending_stage2_sample_reg_n_0_[15] ;
  wire \pending_stage2_sample_reg_n_0_[16] ;
  wire \pending_stage2_sample_reg_n_0_[17] ;
  wire \pending_stage2_sample_reg_n_0_[18] ;
  wire \pending_stage2_sample_reg_n_0_[19] ;
  wire \pending_stage2_sample_reg_n_0_[1] ;
  wire \pending_stage2_sample_reg_n_0_[20] ;
  wire \pending_stage2_sample_reg_n_0_[21] ;
  wire \pending_stage2_sample_reg_n_0_[22] ;
  wire \pending_stage2_sample_reg_n_0_[23] ;
  wire \pending_stage2_sample_reg_n_0_[2] ;
  wire \pending_stage2_sample_reg_n_0_[3] ;
  wire \pending_stage2_sample_reg_n_0_[4] ;
  wire \pending_stage2_sample_reg_n_0_[5] ;
  wire \pending_stage2_sample_reg_n_0_[6] ;
  wire \pending_stage2_sample_reg_n_0_[7] ;
  wire \pending_stage2_sample_reg_n_0_[8] ;
  wire \pending_stage2_sample_reg_n_0_[9] ;
  wire [0:0]phase;
  wire [6:1]phase__0;
  wire [6:0]phase_idx;
  wire \phase_idx[6]_i_1_n_0 ;
  wire \phase_idx[6]_i_3_n_0 ;
  wire quantize_acc1;
  wire quantize_acc10_in;
  wire quantize_acc20;
  wire [22:0]quantize_acc_return;
  wire rst_n;
  wire rst_n_IBUF;
  wire [17:4]s1_coeff_return;
  wire s1_sel_i_1_n_0;
  wire s1_sel_i_2_n_0;
  wire [13:0]s2_coeff_return;
  wire s2_sel_i_1_n_0;
  wire s2_sel_i_2_n_0;
  wire s2_sel_reg_n_0;
  wire sel;
  wire [23:0]stage1_shift;
  wire \stage1_shift[0][23]_i_1_n_0 ;
  wire [23:0]\stage1_shift_reg[0]__0 ;
  wire [23:0]\stage1_shift_reg[10]__0 ;
  wire [23:0]\stage1_shift_reg[11]__0 ;
  wire [23:0]\stage1_shift_reg[12]__0 ;
  wire [23:0]\stage1_shift_reg[13]__0 ;
  wire [23:0]\stage1_shift_reg[14]__0 ;
  wire [23:0]\stage1_shift_reg[15]__0 ;
  wire [23:0]\stage1_shift_reg[16]__0 ;
  wire [23:0]\stage1_shift_reg[17]__0 ;
  wire [23:0]\stage1_shift_reg[18]__0 ;
  wire [23:0]\stage1_shift_reg[19]__0 ;
  wire [23:0]\stage1_shift_reg[1]__0 ;
  wire [23:0]\stage1_shift_reg[20]__0 ;
  wire [23:0]\stage1_shift_reg[21]__0 ;
  wire [23:0]\stage1_shift_reg[22]__0 ;
  wire [23:0]\stage1_shift_reg[23]__0 ;
  wire [23:0]\stage1_shift_reg[24]__0 ;
  wire [23:0]\stage1_shift_reg[25]__0 ;
  wire [23:0]\stage1_shift_reg[26]__0 ;
  wire [23:0]\stage1_shift_reg[27]__0 ;
  wire [23:0]\stage1_shift_reg[28]__0 ;
  wire [23:0]\stage1_shift_reg[29]__0 ;
  wire [23:0]\stage1_shift_reg[2]__0 ;
  wire [23:0]\stage1_shift_reg[30]__0 ;
  wire [23:0]\stage1_shift_reg[31]__0 ;
  wire [23:0]\stage1_shift_reg[32]__0 ;
  wire [23:0]\stage1_shift_reg[33]__0 ;
  wire [23:0]\stage1_shift_reg[34]__0 ;
  wire [23:0]\stage1_shift_reg[35]__0 ;
  wire [23:0]\stage1_shift_reg[36]__0 ;
  wire [23:0]\stage1_shift_reg[37]__0 ;
  wire [23:0]\stage1_shift_reg[38]__0 ;
  wire [23:0]\stage1_shift_reg[39]__0 ;
  wire [23:0]\stage1_shift_reg[3]__0 ;
  wire [23:0]\stage1_shift_reg[40]__0 ;
  wire [23:0]\stage1_shift_reg[41]__0 ;
  wire [23:0]\stage1_shift_reg[42]__0 ;
  wire [23:0]\stage1_shift_reg[4]__0 ;
  wire [23:0]\stage1_shift_reg[5]__0 ;
  wire [23:0]\stage1_shift_reg[6]__0 ;
  wire [23:0]\stage1_shift_reg[7]__0 ;
  wire [23:0]\stage1_shift_reg[8]__0 ;
  wire [23:0]\stage1_shift_reg[9]__0 ;
  wire \stage2_shift[0][23]_i_1_n_0 ;
  wire [23:0]\stage2_shift_reg[0]__0 ;
  wire [23:0]\stage2_shift_reg[1]__0 ;
  wire [23:0]\stage2_shift_reg[2]__0 ;
  wire [23:0]\stage2_shift_reg[3]__0 ;
  wire [23:0]\stage2_shift_reg[4]__0 ;
  wire [23:0]\stage2_shift_reg[5]__0 ;
  wire [23:0]\stage2_shift_reg[6]__0 ;
  wire [23:0]\stage2_shift_reg[7]__0 ;
  wire [23:0]\stage2_shift_reg[8]__0 ;
  wire [23:0]stage3_shift;
  wire \stage3_shift[0][23]_i_1_n_0 ;
  wire [23:0]\stage3_shift_reg[0]__0 ;
  wire [23:0]\stage3_shift_reg[1]__0 ;
  wire [23:0]\stage3_shift_reg[2]__0 ;
  wire [23:0]\stage3_shift_reg[3]__0 ;
  wire [23:0]\stage3_shift_reg[4]__0 ;
  wire [23:0]\stage3_shift_reg[5]__0 ;
  wire [23:0]\stage3_shift_reg[6]__0 ;
  wire [23:0]\stage3_shift_reg[7]__0 ;
  wire [23:0]\stage3_shift_reg[8]__0 ;
  (* RTL_KEEP = "yes" *) wire [2:0]state;
  wire state0;
  wire state03_out;
  wire [1:0]state_reg;
  wire [6:0]tap_idx;
  wire \tap_idx[0]_i_2_n_0 ;
  wire \tap_idx[1]_i_2_n_0 ;
  wire \tap_idx[1]_i_3_n_0 ;
  wire \tap_idx[1]_rep__0_i_1_n_0 ;
  wire \tap_idx[1]_rep_i_1_n_0 ;
  wire \tap_idx[2]_i_2_n_0 ;
  wire \tap_idx[2]_i_3_n_0 ;
  wire \tap_idx[3]_i_2_n_0 ;
  wire \tap_idx[3]_i_3_n_0 ;
  wire \tap_idx[4]_i_2_n_0 ;
  wire \tap_idx[4]_i_3_n_0 ;
  wire \tap_idx[5]_i_2_n_0 ;
  wire \tap_idx[5]_i_3_n_0 ;
  wire \tap_idx[6]_i_10_n_0 ;
  wire \tap_idx[6]_i_11_n_0 ;
  wire \tap_idx[6]_i_13_n_0 ;
  wire \tap_idx[6]_i_16_n_0 ;
  wire \tap_idx[6]_i_1_n_0 ;
  wire \tap_idx[6]_i_23_n_0 ;
  wire \tap_idx[6]_i_24_n_0 ;
  wire \tap_idx[6]_i_25_n_0 ;
  wire \tap_idx[6]_i_2_n_0 ;
  wire \tap_idx[6]_i_4_n_0 ;
  wire \tap_idx[6]_i_5_n_0 ;
  wire \tap_idx[6]_i_6_n_0 ;
  wire \tap_idx[6]_i_7_n_0 ;
  wire \tap_idx[6]_i_8_n_0 ;
  wire \tap_idx_reg[1]_rep__0_n_0 ;
  wire \tap_idx_reg[1]_rep_n_0 ;
  wire \tap_idx_reg[6]_i_12_n_0 ;
  wire \tap_idx_reg[6]_i_17_n_0 ;
  wire \tap_idx_reg_n_0_[0] ;
  wire \tap_idx_reg_n_0_[1] ;
  wire \tap_idx_reg_n_0_[2] ;
  wire \tap_idx_reg_n_0_[3] ;
  wire \tap_idx_reg_n_0_[4] ;
  wire \tap_idx_reg_n_0_[5] ;
  wire tap_idx_reg_rep__0_n_0;
  wire tap_idx_reg_rep__0_n_1;
  wire tap_idx_reg_rep__0_n_10;
  wire tap_idx_reg_rep__0_n_11;
  wire tap_idx_reg_rep__0_n_12;
  wire tap_idx_reg_rep__0_n_13;
  wire tap_idx_reg_rep__0_n_14;
  wire tap_idx_reg_rep__0_n_15;
  wire tap_idx_reg_rep__0_n_2;
  wire tap_idx_reg_rep__0_n_3;
  wire tap_idx_reg_rep__0_n_33;
  wire tap_idx_reg_rep__0_n_4;
  wire tap_idx_reg_rep__0_n_5;
  wire tap_idx_reg_rep__0_n_6;
  wire tap_idx_reg_rep__0_n_7;
  wire tap_idx_reg_rep__0_n_8;
  wire tap_idx_reg_rep__0_n_9;
  wire tap_idx_reg_rep_i_10_n_0;
  wire tap_idx_reg_rep_i_11_n_0;
  wire tap_idx_reg_rep_i_12_n_0;
  wire tap_idx_reg_rep_i_13_n_0;
  wire tap_idx_reg_rep_i_14_n_0;
  wire tap_idx_reg_rep_i_15_n_0;
  wire tap_idx_reg_rep_i_1_n_0;
  wire tap_idx_reg_rep_i_2_n_0;
  wire tap_idx_reg_rep_i_3_n_0;
  wire tap_idx_reg_rep_i_4_n_0;
  wire tap_idx_reg_rep_i_5_n_0;
  wire tap_idx_reg_rep_i_6_n_0;
  wire tap_idx_reg_rep_i_7_n_0;
  wire tap_idx_reg_rep_i_8_n_0;
  wire tap_idx_reg_rep_i_9_n_0;
  wire tap_idx_reg_rep_n_0;
  wire tap_idx_reg_rep_n_1;
  wire tap_idx_reg_rep_n_10;
  wire tap_idx_reg_rep_n_11;
  wire tap_idx_reg_rep_n_12;
  wire tap_idx_reg_rep_n_13;
  wire tap_idx_reg_rep_n_14;
  wire tap_idx_reg_rep_n_15;
  wire tap_idx_reg_rep_n_2;
  wire tap_idx_reg_rep_n_3;
  wire tap_idx_reg_rep_n_33;
  wire tap_idx_reg_rep_n_4;
  wire tap_idx_reg_rep_n_5;
  wire tap_idx_reg_rep_n_6;
  wire tap_idx_reg_rep_n_7;
  wire tap_idx_reg_rep_n_8;
  wire tap_idx_reg_rep_n_9;
  wire [2:0]\NLW_mac_acc_reg[11]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[15]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[19]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[23]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[27]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[31]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[35]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[39]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[3]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[43]_i_3_CO_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[47]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_mac_acc_reg[49]_i_3_CO_UNCONNECTED ;
  wire [3:2]\NLW_mac_acc_reg[49]_i_3_O_UNCONNECTED ;
  wire [2:0]\NLW_mac_acc_reg[7]_i_3_CO_UNCONNECTED ;
  wire NLW_mac_term_CARRYCASCOUT_UNCONNECTED;
  wire NLW_mac_term_MULTSIGNOUT_UNCONNECTED;
  wire NLW_mac_term_OVERFLOW_UNCONNECTED;
  wire NLW_mac_term_PATTERNBDETECT_UNCONNECTED;
  wire NLW_mac_term_PATTERNDETECT_UNCONNECTED;
  wire NLW_mac_term_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_mac_term_ACOUT_UNCONNECTED;
  wire [17:0]NLW_mac_term_BCOUT_UNCONNECTED;
  wire [3:0]NLW_mac_term_CARRYOUT_UNCONNECTED;
  wire [47:42]NLW_mac_term_P_UNCONNECTED;
  wire [47:0]NLW_mac_term_PCOUT_UNCONNECTED;
  wire [2:0]\NLW_pending_stage1_sample_reg[13]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[17]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[1]_i_2_CO_UNCONNECTED ;
  wire [1:0]\NLW_pending_stage1_sample_reg[1]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[21]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[23]_i_10_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_10_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_12_CO_UNCONNECTED ;
  wire [3:3]\NLW_pending_stage1_sample_reg[23]_i_12_O_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[23]_i_13_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_13_O_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[23]_i_16_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_16_O_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[23]_i_21_CO_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[23]_i_22_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_22_O_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[23]_i_27_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_27_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_3_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_3_O_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[23]_i_33_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_33_O_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[23]_i_4_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_5_O_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_6_CO_UNCONNECTED ;
  wire [3:0]\NLW_pending_stage1_sample_reg[23]_i_6_O_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[5]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_pending_stage1_sample_reg[9]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_tap_idx_reg[6]_i_12_CO_UNCONNECTED ;
  wire [3:0]\NLW_tap_idx_reg[6]_i_12_O_UNCONNECTED ;
  wire [2:0]\NLW_tap_idx_reg[6]_i_17_CO_UNCONNECTED ;
  wire [3:0]\NLW_tap_idx_reg[6]_i_17_O_UNCONNECTED ;
  wire [3:0]\NLW_tap_idx_reg[6]_i_9_CO_UNCONNECTED ;
  wire [3:0]\NLW_tap_idx_reg[6]_i_9_O_UNCONNECTED ;
  wire [15:0]NLW_tap_idx_reg_rep_DOBDO_UNCONNECTED;
  wire [1:1]NLW_tap_idx_reg_rep_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_tap_idx_reg_rep_DOPBDOP_UNCONNECTED;
  wire [15:0]NLW_tap_idx_reg_rep__0_DOBDO_UNCONNECTED;
  wire [1:1]NLW_tap_idx_reg_rep__0_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_tap_idx_reg_rep__0_DOPBDOP_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFEAE02A200000000)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state[0]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[0]_i_2_n_0 ),
        .I5(rst_n_IBUF),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5555155555555555)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(state[0]),
        .I1(state[2]),
        .I2(state[1]),
        .I3(s2_sel_reg_n_0),
        .I4(\tap_idx[6]_i_4_n_0 ),
        .I5(sel),
        .O(\FSM_sequential_state[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEAE02A200000000)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state[1]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[1]_i_2_n_0 ),
        .I5(rst_n_IBUF),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h22266666)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(s2_sel_reg_n_0),
        .I3(\tap_idx[6]_i_4_n_0 ),
        .I4(state[2]),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFEAE02A200000000)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(state[2]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(rst_n_IBUF),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hAE)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(state0),
        .I1(state[2]),
        .I2(state[0]),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(state[1]),
        .I1(state[2]),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAACCF0CCFFFFFFAA)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(din_valid_IBUF),
        .I1(state03_out),
        .I2(\pending_stage2_sample[23]_i_2_n_0 ),
        .I3(state[1]),
        .I4(state[2]),
        .I5(state[0]),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h38CC)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(\tap_idx[6]_i_4_n_0 ),
        .I1(state[2]),
        .I2(state[0]),
        .I3(state[1]),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  (* FSM_ENCODED_STATES = "ST_IDLE:000,ST_S1_MAC:001,ST_S2_LOAD:010,ST_S2_MAC:011,ST_S3_LOAD:100,ST_S3_MAC:101,ST_S3_OUT:110" *) 
  (* KEEP = "yes" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "ST_IDLE:000,ST_S1_MAC:001,ST_S2_LOAD:010,ST_S2_MAC:011,ST_S3_LOAD:100,ST_S3_MAC:101,ST_S3_OUT:110" *) 
  (* KEEP = "yes" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "ST_IDLE:000,ST_S1_MAC:001,ST_S2_LOAD:010,ST_S2_MAC:011,ST_S3_LOAD:100,ST_S3_MAC:101,ST_S3_OUT:110" *) 
  (* KEEP = "yes" *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state[2]),
        .R(1'b0));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  IBUF \din_IBUF[0]_inst 
       (.I(din[0]),
        .O(din_IBUF[0]));
  IBUF \din_IBUF[10]_inst 
       (.I(din[10]),
        .O(din_IBUF[10]));
  IBUF \din_IBUF[11]_inst 
       (.I(din[11]),
        .O(din_IBUF[11]));
  IBUF \din_IBUF[12]_inst 
       (.I(din[12]),
        .O(din_IBUF[12]));
  IBUF \din_IBUF[13]_inst 
       (.I(din[13]),
        .O(din_IBUF[13]));
  IBUF \din_IBUF[14]_inst 
       (.I(din[14]),
        .O(din_IBUF[14]));
  IBUF \din_IBUF[15]_inst 
       (.I(din[15]),
        .O(din_IBUF[15]));
  IBUF \din_IBUF[16]_inst 
       (.I(din[16]),
        .O(din_IBUF[16]));
  IBUF \din_IBUF[17]_inst 
       (.I(din[17]),
        .O(din_IBUF[17]));
  IBUF \din_IBUF[18]_inst 
       (.I(din[18]),
        .O(din_IBUF[18]));
  IBUF \din_IBUF[19]_inst 
       (.I(din[19]),
        .O(din_IBUF[19]));
  IBUF \din_IBUF[1]_inst 
       (.I(din[1]),
        .O(din_IBUF[1]));
  IBUF \din_IBUF[20]_inst 
       (.I(din[20]),
        .O(din_IBUF[20]));
  IBUF \din_IBUF[21]_inst 
       (.I(din[21]),
        .O(din_IBUF[21]));
  IBUF \din_IBUF[22]_inst 
       (.I(din[22]),
        .O(din_IBUF[22]));
  IBUF \din_IBUF[23]_inst 
       (.I(din[23]),
        .O(din_IBUF[23]));
  IBUF \din_IBUF[2]_inst 
       (.I(din[2]),
        .O(din_IBUF[2]));
  IBUF \din_IBUF[3]_inst 
       (.I(din[3]),
        .O(din_IBUF[3]));
  IBUF \din_IBUF[4]_inst 
       (.I(din[4]),
        .O(din_IBUF[4]));
  IBUF \din_IBUF[5]_inst 
       (.I(din[5]),
        .O(din_IBUF[5]));
  IBUF \din_IBUF[6]_inst 
       (.I(din[6]),
        .O(din_IBUF[6]));
  IBUF \din_IBUF[7]_inst 
       (.I(din[7]),
        .O(din_IBUF[7]));
  IBUF \din_IBUF[8]_inst 
       (.I(din[8]),
        .O(din_IBUF[8]));
  IBUF \din_IBUF[9]_inst 
       (.I(din[9]),
        .O(din_IBUF[9]));
  OBUF din_ready_OBUF_inst
       (.I(din_ready_OBUF),
        .O(din_ready));
  LUT3 #(
    .INIT(8'h01)) 
    din_ready_OBUF_inst_i_1
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .O(din_ready_OBUF));
  IBUF din_valid_IBUF_inst
       (.I(din_valid),
        .O(din_valid_IBUF));
  LUT3 #(
    .INIT(8'h40)) 
    \dout[23]_i_1 
       (.I0(state[0]),
        .I1(state[2]),
        .I2(state[1]),
        .O(\dout[23]_i_1_n_0 ));
  OBUF \dout_OBUF[0]_inst 
       (.I(dout_OBUF[0]),
        .O(dout[0]));
  OBUF \dout_OBUF[10]_inst 
       (.I(dout_OBUF[10]),
        .O(dout[10]));
  OBUF \dout_OBUF[11]_inst 
       (.I(dout_OBUF[11]),
        .O(dout[11]));
  OBUF \dout_OBUF[12]_inst 
       (.I(dout_OBUF[12]),
        .O(dout[12]));
  OBUF \dout_OBUF[13]_inst 
       (.I(dout_OBUF[13]),
        .O(dout[13]));
  OBUF \dout_OBUF[14]_inst 
       (.I(dout_OBUF[14]),
        .O(dout[14]));
  OBUF \dout_OBUF[15]_inst 
       (.I(dout_OBUF[15]),
        .O(dout[15]));
  OBUF \dout_OBUF[16]_inst 
       (.I(dout_OBUF[16]),
        .O(dout[16]));
  OBUF \dout_OBUF[17]_inst 
       (.I(dout_OBUF[17]),
        .O(dout[17]));
  OBUF \dout_OBUF[18]_inst 
       (.I(dout_OBUF[18]),
        .O(dout[18]));
  OBUF \dout_OBUF[19]_inst 
       (.I(dout_OBUF[19]),
        .O(dout[19]));
  OBUF \dout_OBUF[1]_inst 
       (.I(dout_OBUF[1]),
        .O(dout[1]));
  OBUF \dout_OBUF[20]_inst 
       (.I(dout_OBUF[20]),
        .O(dout[20]));
  OBUF \dout_OBUF[21]_inst 
       (.I(dout_OBUF[21]),
        .O(dout[21]));
  OBUF \dout_OBUF[22]_inst 
       (.I(dout_OBUF[22]),
        .O(dout[22]));
  OBUF \dout_OBUF[23]_inst 
       (.I(dout_OBUF[23]),
        .O(dout[23]));
  OBUF \dout_OBUF[2]_inst 
       (.I(dout_OBUF[2]),
        .O(dout[2]));
  OBUF \dout_OBUF[3]_inst 
       (.I(dout_OBUF[3]),
        .O(dout[3]));
  OBUF \dout_OBUF[4]_inst 
       (.I(dout_OBUF[4]),
        .O(dout[4]));
  OBUF \dout_OBUF[5]_inst 
       (.I(dout_OBUF[5]),
        .O(dout[5]));
  OBUF \dout_OBUF[6]_inst 
       (.I(dout_OBUF[6]),
        .O(dout[6]));
  OBUF \dout_OBUF[7]_inst 
       (.I(dout_OBUF[7]),
        .O(dout[7]));
  OBUF \dout_OBUF[8]_inst 
       (.I(dout_OBUF[8]),
        .O(dout[8]));
  OBUF \dout_OBUF[9]_inst 
       (.I(dout_OBUF[9]),
        .O(dout[9]));
  FDRE \dout_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[0] ),
        .Q(dout_OBUF[0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[10] ),
        .Q(dout_OBUF[10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[11] ),
        .Q(dout_OBUF[11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[12] ),
        .Q(dout_OBUF[12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[13] ),
        .Q(dout_OBUF[13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[14] ),
        .Q(dout_OBUF[14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[15] ),
        .Q(dout_OBUF[15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[16] ),
        .Q(dout_OBUF[16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[17] ),
        .Q(dout_OBUF[17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[18] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[18] ),
        .Q(dout_OBUF[18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[19] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[19] ),
        .Q(dout_OBUF[19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[1] ),
        .Q(dout_OBUF[1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[20] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[20] ),
        .Q(dout_OBUF[20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[21] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[21] ),
        .Q(dout_OBUF[21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[22] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[22] ),
        .Q(dout_OBUF[22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[23] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[23] ),
        .Q(dout_OBUF[23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[2] ),
        .Q(dout_OBUF[2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[3] ),
        .Q(dout_OBUF[3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[4] ),
        .Q(dout_OBUF[4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[5] ),
        .Q(dout_OBUF[5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[6] ),
        .Q(dout_OBUF[6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[7] ),
        .Q(dout_OBUF[7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[8] ),
        .Q(dout_OBUF[8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \dout_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(\dout[23]_i_1_n_0 ),
        .D(\pending_output_reg_n_0_[9] ),
        .Q(dout_OBUF[9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  OBUF dout_valid_OBUF_inst
       (.I(dout_valid_OBUF),
        .O(dout_valid));
  FDRE dout_valid_reg
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(\dout[23]_i_1_n_0 ),
        .Q(dout_valid_OBUF),
        .R(\tap_idx[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[0]_i_1 
       (.I0(\mac_acc[0]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[0]),
        .O(mac_acc[0]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[0]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[0]),
        .O(\mac_acc[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[10]_i_1 
       (.I0(\mac_acc[10]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[10]),
        .O(mac_acc[10]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[10]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[10]),
        .O(\mac_acc[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[11]_i_1 
       (.I0(\mac_acc[11]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[11]),
        .O(mac_acc[11]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[11]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[11]),
        .O(\mac_acc[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[11]_i_4 
       (.I0(\mac_acc_reg_n_0_[11] ),
        .I1(mac_term__0[11]),
        .O(\mac_acc[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[11]_i_5 
       (.I0(\mac_acc_reg_n_0_[10] ),
        .I1(mac_term__0[10]),
        .O(\mac_acc[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[11]_i_6 
       (.I0(\mac_acc_reg_n_0_[9] ),
        .I1(mac_term__0[9]),
        .O(\mac_acc[11]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[11]_i_7 
       (.I0(\mac_acc_reg_n_0_[8] ),
        .I1(mac_term__0[8]),
        .O(\mac_acc[11]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[12]_i_1 
       (.I0(\mac_acc[12]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[12]),
        .O(mac_acc[12]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[12]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[12]),
        .O(\mac_acc[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[13]_i_1 
       (.I0(\mac_acc[13]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[13]),
        .O(mac_acc[13]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[13]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[13]),
        .O(\mac_acc[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[14]_i_1 
       (.I0(\mac_acc[14]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[14]),
        .O(mac_acc[14]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[14]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[14]),
        .O(\mac_acc[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[15]_i_1 
       (.I0(\mac_acc[15]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[15]),
        .O(mac_acc[15]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[15]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[15]),
        .O(\mac_acc[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_4 
       (.I0(\mac_acc_reg_n_0_[15] ),
        .I1(mac_term__0[15]),
        .O(\mac_acc[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_5 
       (.I0(\mac_acc_reg_n_0_[14] ),
        .I1(mac_term__0[14]),
        .O(\mac_acc[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_6 
       (.I0(\mac_acc_reg_n_0_[13] ),
        .I1(mac_term__0[13]),
        .O(\mac_acc[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_7 
       (.I0(\mac_acc_reg_n_0_[12] ),
        .I1(mac_term__0[12]),
        .O(\mac_acc[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[16]_i_1 
       (.I0(\mac_acc[16]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[16]),
        .O(mac_acc[16]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[16]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[16]),
        .O(\mac_acc[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[17]_i_1 
       (.I0(\mac_acc[17]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[17]),
        .O(mac_acc[17]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[17]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[17]),
        .O(\mac_acc[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[18]_i_1 
       (.I0(\mac_acc[18]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[18]),
        .O(mac_acc[18]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[18]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[18]),
        .O(\mac_acc[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[19]_i_1 
       (.I0(\mac_acc[19]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[19]),
        .O(mac_acc[19]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[19]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[19]),
        .O(\mac_acc[19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[19]_i_4 
       (.I0(\mac_acc_reg_n_0_[19] ),
        .I1(mac_term__0[19]),
        .O(\mac_acc[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[19]_i_5 
       (.I0(\mac_acc_reg_n_0_[18] ),
        .I1(mac_term__0[18]),
        .O(\mac_acc[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[19]_i_6 
       (.I0(\mac_acc_reg_n_0_[17] ),
        .I1(mac_term__0[17]),
        .O(\mac_acc[19]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[19]_i_7 
       (.I0(\mac_acc_reg_n_0_[16] ),
        .I1(mac_term__0[16]),
        .O(\mac_acc[19]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[1]_i_1 
       (.I0(\mac_acc[1]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[1]),
        .O(mac_acc[1]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[1]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[1]),
        .O(\mac_acc[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[20]_i_1 
       (.I0(\mac_acc[20]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[20]),
        .O(mac_acc[20]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[20]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[20]),
        .O(\mac_acc[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[21]_i_1 
       (.I0(\mac_acc[21]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[21]),
        .O(mac_acc[21]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[21]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[21]),
        .O(\mac_acc[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[22]_i_1 
       (.I0(\mac_acc[22]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[22]),
        .O(mac_acc[22]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[22]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[22]),
        .O(\mac_acc[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[23]_i_1 
       (.I0(\mac_acc[23]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[23]),
        .O(mac_acc[23]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[23]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[23]),
        .O(\mac_acc[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[23]_i_4 
       (.I0(\mac_acc_reg_n_0_[23] ),
        .I1(mac_term__0[23]),
        .O(\mac_acc[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[23]_i_5 
       (.I0(\mac_acc_reg_n_0_[22] ),
        .I1(mac_term__0[22]),
        .O(\mac_acc[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[23]_i_6 
       (.I0(\mac_acc_reg_n_0_[21] ),
        .I1(mac_term__0[21]),
        .O(\mac_acc[23]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[23]_i_7 
       (.I0(\mac_acc_reg_n_0_[20] ),
        .I1(mac_term__0[20]),
        .O(\mac_acc[23]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[24]_i_1 
       (.I0(\mac_acc[24]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[24]),
        .O(mac_acc[24]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[24]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[24]),
        .O(\mac_acc[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[25]_i_1 
       (.I0(\mac_acc[25]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[25]),
        .O(mac_acc[25]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[25]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[25]),
        .O(\mac_acc[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[26]_i_1 
       (.I0(\mac_acc[26]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[26]),
        .O(mac_acc[26]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[26]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[26]),
        .O(\mac_acc[26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[27]_i_1 
       (.I0(\mac_acc[27]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[27]),
        .O(mac_acc[27]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[27]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[27]),
        .O(\mac_acc[27]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[27]_i_4 
       (.I0(\mac_acc_reg_n_0_[27] ),
        .I1(mac_term__0[27]),
        .O(\mac_acc[27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[27]_i_5 
       (.I0(\mac_acc_reg_n_0_[26] ),
        .I1(mac_term__0[26]),
        .O(\mac_acc[27]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[27]_i_6 
       (.I0(\mac_acc_reg_n_0_[25] ),
        .I1(mac_term__0[25]),
        .O(\mac_acc[27]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[27]_i_7 
       (.I0(\mac_acc_reg_n_0_[24] ),
        .I1(mac_term__0[24]),
        .O(\mac_acc[27]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[28]_i_1 
       (.I0(\mac_acc[28]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[28]),
        .O(mac_acc[28]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[28]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[28]),
        .O(\mac_acc[28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[29]_i_1 
       (.I0(\mac_acc[29]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[29]),
        .O(mac_acc[29]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[29]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[29]),
        .O(\mac_acc[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[2]_i_1 
       (.I0(\mac_acc[2]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[2]),
        .O(mac_acc[2]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[2]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[2]),
        .O(\mac_acc[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[30]_i_1 
       (.I0(\mac_acc[30]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[30]),
        .O(mac_acc[30]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[30]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[30]),
        .O(\mac_acc[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[31]_i_1 
       (.I0(\mac_acc[31]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[31]),
        .O(mac_acc[31]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[31]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[31]),
        .O(\mac_acc[31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[31]_i_4 
       (.I0(\mac_acc_reg_n_0_[31] ),
        .I1(mac_term__0[31]),
        .O(\mac_acc[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[31]_i_5 
       (.I0(\mac_acc_reg_n_0_[30] ),
        .I1(mac_term__0[30]),
        .O(\mac_acc[31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[31]_i_6 
       (.I0(\mac_acc_reg_n_0_[29] ),
        .I1(mac_term__0[29]),
        .O(\mac_acc[31]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[31]_i_7 
       (.I0(\mac_acc_reg_n_0_[28] ),
        .I1(mac_term__0[28]),
        .O(\mac_acc[31]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[32]_i_1 
       (.I0(\mac_acc[32]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[32]),
        .O(mac_acc[32]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[32]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[32]),
        .O(\mac_acc[32]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[33]_i_1 
       (.I0(\mac_acc[33]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[33]),
        .O(mac_acc[33]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[33]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[33]),
        .O(\mac_acc[33]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[34]_i_1 
       (.I0(\mac_acc[34]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[34]),
        .O(mac_acc[34]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[34]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[34]),
        .O(\mac_acc[34]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[35]_i_1 
       (.I0(\mac_acc[35]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[35]),
        .O(mac_acc[35]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[35]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[35]),
        .O(\mac_acc[35]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[35]_i_4 
       (.I0(\mac_acc_reg_n_0_[35] ),
        .I1(mac_term__0[35]),
        .O(\mac_acc[35]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[35]_i_5 
       (.I0(\mac_acc_reg_n_0_[34] ),
        .I1(mac_term__0[34]),
        .O(\mac_acc[35]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[35]_i_6 
       (.I0(\mac_acc_reg_n_0_[33] ),
        .I1(mac_term__0[33]),
        .O(\mac_acc[35]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[35]_i_7 
       (.I0(\mac_acc_reg_n_0_[32] ),
        .I1(mac_term__0[32]),
        .O(\mac_acc[35]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[36]_i_1 
       (.I0(\mac_acc[36]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[36]),
        .O(mac_acc[36]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[36]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[36]),
        .O(\mac_acc[36]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[37]_i_1 
       (.I0(\mac_acc[37]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[37]),
        .O(mac_acc[37]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[37]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[37]),
        .O(\mac_acc[37]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[38]_i_1 
       (.I0(\mac_acc[38]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[38]),
        .O(mac_acc[38]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[38]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[38]),
        .O(\mac_acc[38]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[39]_i_1 
       (.I0(\mac_acc[39]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[39]),
        .O(mac_acc[39]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[39]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[39]),
        .O(\mac_acc[39]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[39]_i_4 
       (.I0(\mac_acc_reg_n_0_[39] ),
        .I1(mac_term__0[39]),
        .O(\mac_acc[39]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[39]_i_5 
       (.I0(\mac_acc_reg_n_0_[38] ),
        .I1(mac_term__0[38]),
        .O(\mac_acc[39]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[39]_i_6 
       (.I0(\mac_acc_reg_n_0_[37] ),
        .I1(mac_term__0[37]),
        .O(\mac_acc[39]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[39]_i_7 
       (.I0(\mac_acc_reg_n_0_[36] ),
        .I1(mac_term__0[36]),
        .O(\mac_acc[39]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[3]_i_1 
       (.I0(\mac_acc[3]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[3]),
        .O(mac_acc[3]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[3]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[3]),
        .O(\mac_acc[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[3]_i_4 
       (.I0(\mac_acc_reg_n_0_[3] ),
        .I1(mac_term__0[3]),
        .O(\mac_acc[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[3]_i_5 
       (.I0(\mac_acc_reg_n_0_[2] ),
        .I1(mac_term__0[2]),
        .O(\mac_acc[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[3]_i_6 
       (.I0(\mac_acc_reg_n_0_[1] ),
        .I1(mac_term__0[1]),
        .O(\mac_acc[3]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[3]_i_7 
       (.I0(\mac_acc_reg_n_0_[0] ),
        .I1(mac_term__0[0]),
        .O(\mac_acc[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[40]_i_1 
       (.I0(\mac_acc[40]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[40]),
        .O(mac_acc[40]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[40]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[40]),
        .O(\mac_acc[40]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[41]_i_1 
       (.I0(\mac_acc[41]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[41]),
        .O(mac_acc[41]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[41]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[41]),
        .O(\mac_acc[41]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[42]_i_1 
       (.I0(\mac_acc[42]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[42]),
        .O(mac_acc[42]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[42]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[42]),
        .O(\mac_acc[42]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[43]_i_1 
       (.I0(\mac_acc[43]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[43]),
        .O(mac_acc[43]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[43]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[43]),
        .O(\mac_acc[43]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mac_acc[43]_i_4 
       (.I0(mac_term__0[41]),
        .O(\mac_acc[43]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[43]_i_5 
       (.I0(\mac_acc_reg_n_0_[42] ),
        .I1(\mac_acc_reg_n_0_[43] ),
        .O(\mac_acc[43]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[43]_i_6 
       (.I0(mac_term__0[41]),
        .I1(\mac_acc_reg_n_0_[42] ),
        .O(\mac_acc[43]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[43]_i_7 
       (.I0(mac_term__0[41]),
        .I1(\mac_acc_reg_n_0_[41] ),
        .O(\mac_acc[43]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[43]_i_8 
       (.I0(\mac_acc_reg_n_0_[40] ),
        .I1(mac_term__0[40]),
        .O(\mac_acc[43]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[44]_i_1 
       (.I0(\mac_acc[44]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[44]),
        .O(mac_acc[44]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[44]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[44]),
        .O(\mac_acc[44]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[45]_i_1 
       (.I0(\mac_acc[45]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[45]),
        .O(mac_acc[45]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[45]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[45]),
        .O(\mac_acc[45]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[46]_i_1 
       (.I0(\mac_acc[46]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[46]),
        .O(mac_acc[46]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[46]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[46]),
        .O(\mac_acc[46]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[47]_i_1 
       (.I0(\mac_acc[47]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[47]),
        .O(mac_acc[47]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[47]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[47]),
        .O(\mac_acc[47]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[47]_i_4 
       (.I0(\mac_acc_reg_n_0_[46] ),
        .I1(\mac_acc_reg_n_0_[47] ),
        .O(\mac_acc[47]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[47]_i_5 
       (.I0(\mac_acc_reg_n_0_[45] ),
        .I1(\mac_acc_reg_n_0_[46] ),
        .O(\mac_acc[47]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[47]_i_6 
       (.I0(\mac_acc_reg_n_0_[44] ),
        .I1(\mac_acc_reg_n_0_[45] ),
        .O(\mac_acc[47]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[47]_i_7 
       (.I0(\mac_acc_reg_n_0_[43] ),
        .I1(\mac_acc_reg_n_0_[44] ),
        .O(\mac_acc[47]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[48]_i_1 
       (.I0(\mac_acc[48]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[48]),
        .O(mac_acc[48]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[48]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[48]),
        .O(\mac_acc[48]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[49]_i_1 
       (.I0(\mac_acc[49]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[49]),
        .O(mac_acc[49]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[49]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[49]),
        .O(\mac_acc[49]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[49]_i_4 
       (.I0(\mac_acc_reg_n_0_[48] ),
        .I1(\mac_acc_reg_n_0_[49] ),
        .O(\mac_acc[49]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[49]_i_5 
       (.I0(\mac_acc_reg_n_0_[47] ),
        .I1(\mac_acc_reg_n_0_[48] ),
        .O(\mac_acc[49]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[4]_i_1 
       (.I0(\mac_acc[4]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[4]),
        .O(mac_acc[4]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[4]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[4]),
        .O(\mac_acc[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[5]_i_1 
       (.I0(\mac_acc[5]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[5]),
        .O(mac_acc[5]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[5]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[5]),
        .O(\mac_acc[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[6]_i_1 
       (.I0(\mac_acc[6]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[6]),
        .O(mac_acc[6]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[6]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[6]),
        .O(\mac_acc[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[7]_i_1 
       (.I0(\mac_acc[7]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[7]),
        .O(mac_acc[7]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[7]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[7]),
        .O(\mac_acc[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_4 
       (.I0(\mac_acc_reg_n_0_[7] ),
        .I1(mac_term__0[7]),
        .O(\mac_acc[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_5 
       (.I0(\mac_acc_reg_n_0_[6] ),
        .I1(mac_term__0[6]),
        .O(\mac_acc[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_6 
       (.I0(\mac_acc_reg_n_0_[5] ),
        .I1(mac_term__0[5]),
        .O(\mac_acc[7]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_7 
       (.I0(\mac_acc_reg_n_0_[4] ),
        .I1(mac_term__0[4]),
        .O(\mac_acc[7]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[8]_i_1 
       (.I0(\mac_acc[8]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[8]),
        .O(mac_acc[8]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[8]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[8]),
        .O(\mac_acc[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \mac_acc[9]_i_1 
       (.I0(\mac_acc[9]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(acc_in[9]),
        .O(mac_acc[9]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \mac_acc[9]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(acc_in[9]),
        .O(\mac_acc[9]_i_2_n_0 ));
  FDRE \mac_acc_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[0]),
        .Q(\mac_acc_reg_n_0_[0] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[10]),
        .Q(\mac_acc_reg_n_0_[10] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[11]),
        .Q(\mac_acc_reg_n_0_[11] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[11]_i_3 
       (.CI(\mac_acc_reg[7]_i_3_n_0 ),
        .CO({\mac_acc_reg[11]_i_3_n_0 ,\NLW_mac_acc_reg[11]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[11] ,\mac_acc_reg_n_0_[10] ,\mac_acc_reg_n_0_[9] ,\mac_acc_reg_n_0_[8] }),
        .O(acc_in[11:8]),
        .S({\mac_acc[11]_i_4_n_0 ,\mac_acc[11]_i_5_n_0 ,\mac_acc[11]_i_6_n_0 ,\mac_acc[11]_i_7_n_0 }));
  FDRE \mac_acc_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[12]),
        .Q(\mac_acc_reg_n_0_[12] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[13]),
        .Q(\mac_acc_reg_n_0_[13] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[14]),
        .Q(\mac_acc_reg_n_0_[14] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[15]),
        .Q(\mac_acc_reg_n_0_[15] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[15]_i_3 
       (.CI(\mac_acc_reg[11]_i_3_n_0 ),
        .CO({\mac_acc_reg[15]_i_3_n_0 ,\NLW_mac_acc_reg[15]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[15] ,\mac_acc_reg_n_0_[14] ,\mac_acc_reg_n_0_[13] ,\mac_acc_reg_n_0_[12] }),
        .O(acc_in[15:12]),
        .S({\mac_acc[15]_i_4_n_0 ,\mac_acc[15]_i_5_n_0 ,\mac_acc[15]_i_6_n_0 ,\mac_acc[15]_i_7_n_0 }));
  FDRE \mac_acc_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[16]),
        .Q(\mac_acc_reg_n_0_[16] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[17]),
        .Q(\mac_acc_reg_n_0_[17] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[18] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[18]),
        .Q(\mac_acc_reg_n_0_[18] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[19] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[19]),
        .Q(\mac_acc_reg_n_0_[19] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[19]_i_3 
       (.CI(\mac_acc_reg[15]_i_3_n_0 ),
        .CO({\mac_acc_reg[19]_i_3_n_0 ,\NLW_mac_acc_reg[19]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[19] ,\mac_acc_reg_n_0_[18] ,\mac_acc_reg_n_0_[17] ,\mac_acc_reg_n_0_[16] }),
        .O(acc_in[19:16]),
        .S({\mac_acc[19]_i_4_n_0 ,\mac_acc[19]_i_5_n_0 ,\mac_acc[19]_i_6_n_0 ,\mac_acc[19]_i_7_n_0 }));
  FDRE \mac_acc_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[1]),
        .Q(\mac_acc_reg_n_0_[1] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[20] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[20]),
        .Q(\mac_acc_reg_n_0_[20] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[21] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[21]),
        .Q(\mac_acc_reg_n_0_[21] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[22] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[22]),
        .Q(\mac_acc_reg_n_0_[22] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[23] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[23]),
        .Q(\mac_acc_reg_n_0_[23] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[23]_i_3 
       (.CI(\mac_acc_reg[19]_i_3_n_0 ),
        .CO({\mac_acc_reg[23]_i_3_n_0 ,\NLW_mac_acc_reg[23]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[23] ,\mac_acc_reg_n_0_[22] ,\mac_acc_reg_n_0_[21] ,\mac_acc_reg_n_0_[20] }),
        .O(acc_in[23:20]),
        .S({\mac_acc[23]_i_4_n_0 ,\mac_acc[23]_i_5_n_0 ,\mac_acc[23]_i_6_n_0 ,\mac_acc[23]_i_7_n_0 }));
  FDRE \mac_acc_reg[24] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[24]),
        .Q(\mac_acc_reg_n_0_[24] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[25] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[25]),
        .Q(\mac_acc_reg_n_0_[25] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[26] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[26]),
        .Q(\mac_acc_reg_n_0_[26] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[27] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[27]),
        .Q(\mac_acc_reg_n_0_[27] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[27]_i_3 
       (.CI(\mac_acc_reg[23]_i_3_n_0 ),
        .CO({\mac_acc_reg[27]_i_3_n_0 ,\NLW_mac_acc_reg[27]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[27] ,\mac_acc_reg_n_0_[26] ,\mac_acc_reg_n_0_[25] ,\mac_acc_reg_n_0_[24] }),
        .O(acc_in[27:24]),
        .S({\mac_acc[27]_i_4_n_0 ,\mac_acc[27]_i_5_n_0 ,\mac_acc[27]_i_6_n_0 ,\mac_acc[27]_i_7_n_0 }));
  FDRE \mac_acc_reg[28] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[28]),
        .Q(\mac_acc_reg_n_0_[28] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[29] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[29]),
        .Q(\mac_acc_reg_n_0_[29] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[2]),
        .Q(\mac_acc_reg_n_0_[2] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[30] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[30]),
        .Q(\mac_acc_reg_n_0_[30] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[31] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[31]),
        .Q(\mac_acc_reg_n_0_[31] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[31]_i_3 
       (.CI(\mac_acc_reg[27]_i_3_n_0 ),
        .CO({\mac_acc_reg[31]_i_3_n_0 ,\NLW_mac_acc_reg[31]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[31] ,\mac_acc_reg_n_0_[30] ,\mac_acc_reg_n_0_[29] ,\mac_acc_reg_n_0_[28] }),
        .O(acc_in[31:28]),
        .S({\mac_acc[31]_i_4_n_0 ,\mac_acc[31]_i_5_n_0 ,\mac_acc[31]_i_6_n_0 ,\mac_acc[31]_i_7_n_0 }));
  FDRE \mac_acc_reg[32] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[32]),
        .Q(\mac_acc_reg_n_0_[32] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[33] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[33]),
        .Q(\mac_acc_reg_n_0_[33] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[34] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[34]),
        .Q(\mac_acc_reg_n_0_[34] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[35] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[35]),
        .Q(\mac_acc_reg_n_0_[35] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[35]_i_3 
       (.CI(\mac_acc_reg[31]_i_3_n_0 ),
        .CO({\mac_acc_reg[35]_i_3_n_0 ,\NLW_mac_acc_reg[35]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[35] ,\mac_acc_reg_n_0_[34] ,\mac_acc_reg_n_0_[33] ,\mac_acc_reg_n_0_[32] }),
        .O(acc_in[35:32]),
        .S({\mac_acc[35]_i_4_n_0 ,\mac_acc[35]_i_5_n_0 ,\mac_acc[35]_i_6_n_0 ,\mac_acc[35]_i_7_n_0 }));
  FDRE \mac_acc_reg[36] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[36]),
        .Q(\mac_acc_reg_n_0_[36] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[37] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[37]),
        .Q(\mac_acc_reg_n_0_[37] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[38] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[38]),
        .Q(\mac_acc_reg_n_0_[38] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[39] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[39]),
        .Q(\mac_acc_reg_n_0_[39] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[39]_i_3 
       (.CI(\mac_acc_reg[35]_i_3_n_0 ),
        .CO({\mac_acc_reg[39]_i_3_n_0 ,\NLW_mac_acc_reg[39]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[39] ,\mac_acc_reg_n_0_[38] ,\mac_acc_reg_n_0_[37] ,\mac_acc_reg_n_0_[36] }),
        .O(acc_in[39:36]),
        .S({\mac_acc[39]_i_4_n_0 ,\mac_acc[39]_i_5_n_0 ,\mac_acc[39]_i_6_n_0 ,\mac_acc[39]_i_7_n_0 }));
  FDRE \mac_acc_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[3]),
        .Q(\mac_acc_reg_n_0_[3] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[3]_i_3 
       (.CI(1'b0),
        .CO({\mac_acc_reg[3]_i_3_n_0 ,\NLW_mac_acc_reg[3]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[3] ,\mac_acc_reg_n_0_[2] ,\mac_acc_reg_n_0_[1] ,\mac_acc_reg_n_0_[0] }),
        .O(acc_in[3:0]),
        .S({\mac_acc[3]_i_4_n_0 ,\mac_acc[3]_i_5_n_0 ,\mac_acc[3]_i_6_n_0 ,\mac_acc[3]_i_7_n_0 }));
  FDRE \mac_acc_reg[40] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[40]),
        .Q(\mac_acc_reg_n_0_[40] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[41] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[41]),
        .Q(\mac_acc_reg_n_0_[41] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[42] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[42]),
        .Q(\mac_acc_reg_n_0_[42] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[43] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[43]),
        .Q(\mac_acc_reg_n_0_[43] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[43]_i_3 
       (.CI(\mac_acc_reg[39]_i_3_n_0 ),
        .CO({\mac_acc_reg[43]_i_3_n_0 ,\NLW_mac_acc_reg[43]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[42] ,\mac_acc[43]_i_4_n_0 ,mac_term__0[41],\mac_acc_reg_n_0_[40] }),
        .O(acc_in[43:40]),
        .S({\mac_acc[43]_i_5_n_0 ,\mac_acc[43]_i_6_n_0 ,\mac_acc[43]_i_7_n_0 ,\mac_acc[43]_i_8_n_0 }));
  FDRE \mac_acc_reg[44] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[44]),
        .Q(\mac_acc_reg_n_0_[44] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[45] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[45]),
        .Q(\mac_acc_reg_n_0_[45] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[46] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[46]),
        .Q(\mac_acc_reg_n_0_[46] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[47] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[47]),
        .Q(\mac_acc_reg_n_0_[47] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[47]_i_3 
       (.CI(\mac_acc_reg[43]_i_3_n_0 ),
        .CO({\mac_acc_reg[47]_i_3_n_0 ,\NLW_mac_acc_reg[47]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[46] ,\mac_acc_reg_n_0_[45] ,\mac_acc_reg_n_0_[44] ,\mac_acc_reg_n_0_[43] }),
        .O(acc_in[47:44]),
        .S({\mac_acc[47]_i_4_n_0 ,\mac_acc[47]_i_5_n_0 ,\mac_acc[47]_i_6_n_0 ,\mac_acc[47]_i_7_n_0 }));
  FDRE \mac_acc_reg[48] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[48]),
        .Q(\mac_acc_reg_n_0_[48] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[49] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[49]),
        .Q(\mac_acc_reg_n_0_[49] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[49]_i_3 
       (.CI(\mac_acc_reg[47]_i_3_n_0 ),
        .CO(\NLW_mac_acc_reg[49]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\mac_acc_reg_n_0_[47] }),
        .O({\NLW_mac_acc_reg[49]_i_3_O_UNCONNECTED [3:2],acc_in[49:48]}),
        .S({1'b0,1'b0,\mac_acc[49]_i_4_n_0 ,\mac_acc[49]_i_5_n_0 }));
  FDRE \mac_acc_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[4]),
        .Q(\mac_acc_reg_n_0_[4] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[5]),
        .Q(\mac_acc_reg_n_0_[5] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[6]),
        .Q(\mac_acc_reg_n_0_[6] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[7]),
        .Q(\mac_acc_reg_n_0_[7] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \mac_acc_reg[7]_i_3 
       (.CI(\mac_acc_reg[3]_i_3_n_0 ),
        .CO({\mac_acc_reg[7]_i_3_n_0 ,\NLW_mac_acc_reg[7]_i_3_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\mac_acc_reg_n_0_[7] ,\mac_acc_reg_n_0_[6] ,\mac_acc_reg_n_0_[5] ,\mac_acc_reg_n_0_[4] }),
        .O(acc_in[7:4]),
        .S({\mac_acc[7]_i_4_n_0 ,\mac_acc[7]_i_5_n_0 ,\mac_acc[7]_i_6_n_0 ,\mac_acc[7]_i_7_n_0 }));
  FDRE \mac_acc_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[8]),
        .Q(\mac_acc_reg_n_0_[8] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \mac_acc_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(mac_acc[9]),
        .Q(\mac_acc_reg_n_0_[9] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-13 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(0),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    mac_term
       (.A({mac_term_i_18_n_0,mac_term_i_18_n_0,mac_term_i_18_n_0,mac_term_i_18_n_0,mac_term_i_18_n_0,mac_term_i_18_n_0,mac_term_i_18_n_0,mac_term_i_19_n_0,mac_term_i_20_n_0,mac_term_i_21_n_0,mac_term_i_22_n_0,mac_term_i_23_n_0,mac_term_i_24_n_0,mac_term_i_25_n_0,mac_term_i_26_n_0,mac_term_i_27_n_0,mac_term_i_28_n_0,mac_term_i_29_n_0,mac_term_i_30_n_0,mac_term_i_31_n_0,mac_term_i_32_n_0,mac_term_i_33_n_0,mac_term_i_34_n_0,mac_term_i_35_n_0,mac_term_i_36_n_0,mac_term_i_37_n_0,mac_term_i_38_n_0,mac_term_i_39_n_0,mac_term_i_40_n_0,mac_term_i_41_n_0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_mac_term_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({mac_term_i_1_n_0,mac_term_i_1_n_0,mac_term_i_2_n_0,mac_term_i_3_n_0,mac_term_i_4_n_0,mac_term_i_5_n_0,mac_term_i_6_n_0,mac_term_i_7_n_0,mac_term_i_8_n_0,mac_term_i_9_n_0,mac_term_i_10_n_0,mac_term_i_11_n_0,mac_term_i_12_n_0,mac_term_i_13_n_0,mac_term_i_14_n_0,mac_term_i_15_n_0,mac_term_i_16_n_0,mac_term_i_17_n_0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_mac_term_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_mac_term_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_mac_term_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(1'b0),
        .CLK(1'b0),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_mac_term_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_mac_term_OVERFLOW_UNCONNECTED),
        .P({NLW_mac_term_P_UNCONNECTED[47:42],mac_term__0}),
        .PATTERNBDETECT(NLW_mac_term_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_mac_term_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_mac_term_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_mac_term_UNDERFLOW_UNCONNECTED));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_1
       (.I0(s1_coeff_return[17]),
        .I1(state[2]),
        .I2(mac_term_i_43_n_0),
        .I3(state[1]),
        .I4(mac_term_i_44_n_0),
        .I5(state[0]),
        .O(mac_term_i_1_n_0));
  LUT6 #(
    .INIT(64'h33E200E200000000)) 
    mac_term_i_10
       (.I0(s1_coeff_return[7]),
        .I1(state[2]),
        .I2(mac_term_i_64_n_0),
        .I3(state[1]),
        .I4(s2_coeff_return[7]),
        .I5(state[0]),
        .O(mac_term_i_10_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_100
       (.I0(\stage3_shift_reg[8]__0 [17]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_214_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_215_n_0),
        .O(stage3_shift[17]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_101
       (.I0(mac_term_i_216_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_217_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [17]),
        .I5(state[2]),
        .O(mac_term_i_101_n_0));
  MUXF7 mac_term_i_102
       (.I0(mac_term_i_218_n_0),
        .I1(mac_term_i_219_n_0),
        .O(stage1_shift[16]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_103
       (.I0(\stage3_shift_reg[8]__0 [16]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_220_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_221_n_0),
        .O(stage3_shift[16]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_104
       (.I0(mac_term_i_222_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_223_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [16]),
        .I5(state[2]),
        .O(mac_term_i_104_n_0));
  MUXF7 mac_term_i_105
       (.I0(mac_term_i_224_n_0),
        .I1(mac_term_i_225_n_0),
        .O(stage1_shift[15]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_106
       (.I0(\stage3_shift_reg[8]__0 [15]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_226_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_227_n_0),
        .O(stage3_shift[15]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_107
       (.I0(mac_term_i_228_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_229_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [15]),
        .I5(state[2]),
        .O(mac_term_i_107_n_0));
  MUXF7 mac_term_i_108
       (.I0(mac_term_i_230_n_0),
        .I1(mac_term_i_231_n_0),
        .O(stage1_shift[14]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_109
       (.I0(\stage3_shift_reg[8]__0 [14]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_232_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_233_n_0),
        .O(stage3_shift[14]));
  LUT4 #(
    .INIT(16'hE200)) 
    mac_term_i_11
       (.I0(mac_term_i_66_n_0),
        .I1(state[1]),
        .I2(mac_term_i_67_n_0),
        .I3(state[0]),
        .O(mac_term_i_11_n_0));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_110
       (.I0(mac_term_i_234_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_235_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [14]),
        .I5(state[2]),
        .O(mac_term_i_110_n_0));
  MUXF7 mac_term_i_111
       (.I0(mac_term_i_236_n_0),
        .I1(mac_term_i_237_n_0),
        .O(stage1_shift[13]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_112
       (.I0(\stage3_shift_reg[8]__0 [13]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_238_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_239_n_0),
        .O(stage3_shift[13]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_113
       (.I0(mac_term_i_240_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_241_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [13]),
        .I5(state[2]),
        .O(mac_term_i_113_n_0));
  MUXF7 mac_term_i_114
       (.I0(mac_term_i_242_n_0),
        .I1(mac_term_i_243_n_0),
        .O(stage1_shift[12]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_115
       (.I0(\stage3_shift_reg[8]__0 [12]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_244_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_245_n_0),
        .O(stage3_shift[12]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_116
       (.I0(mac_term_i_246_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_247_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [12]),
        .I5(state[2]),
        .O(mac_term_i_116_n_0));
  MUXF7 mac_term_i_117
       (.I0(mac_term_i_248_n_0),
        .I1(mac_term_i_249_n_0),
        .O(stage1_shift[11]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_118
       (.I0(\stage3_shift_reg[8]__0 [11]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_250_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_251_n_0),
        .O(stage3_shift[11]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_119
       (.I0(mac_term_i_252_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_253_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [11]),
        .I5(state[2]),
        .O(mac_term_i_119_n_0));
  LUT5 #(
    .INIT(32'h2E220000)) 
    mac_term_i_12
       (.I0(mac_term_i_68_n_0),
        .I1(state[1]),
        .I2(state[2]),
        .I3(s2_coeff_return[5]),
        .I4(state[0]),
        .O(mac_term_i_12_n_0));
  MUXF7 mac_term_i_120
       (.I0(mac_term_i_254_n_0),
        .I1(mac_term_i_255_n_0),
        .O(stage1_shift[10]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_121
       (.I0(\stage3_shift_reg[8]__0 [10]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_256_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_257_n_0),
        .O(stage3_shift[10]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_122
       (.I0(mac_term_i_258_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_259_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [10]),
        .I5(state[2]),
        .O(mac_term_i_122_n_0));
  MUXF7 mac_term_i_123
       (.I0(mac_term_i_260_n_0),
        .I1(mac_term_i_261_n_0),
        .O(stage1_shift[9]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_124
       (.I0(\stage3_shift_reg[8]__0 [9]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_262_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_263_n_0),
        .O(stage3_shift[9]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_125
       (.I0(mac_term_i_264_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_265_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [9]),
        .I5(state[2]),
        .O(mac_term_i_125_n_0));
  MUXF7 mac_term_i_126
       (.I0(mac_term_i_266_n_0),
        .I1(mac_term_i_267_n_0),
        .O(stage1_shift[8]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_127
       (.I0(\stage3_shift_reg[8]__0 [8]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_268_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_269_n_0),
        .O(stage3_shift[8]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_128
       (.I0(mac_term_i_270_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_271_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [8]),
        .I5(state[2]),
        .O(mac_term_i_128_n_0));
  MUXF7 mac_term_i_129
       (.I0(mac_term_i_272_n_0),
        .I1(mac_term_i_273_n_0),
        .O(stage1_shift[7]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT6 #(
    .INIT(64'h33E200E200000000)) 
    mac_term_i_13
       (.I0(s1_coeff_return[4]),
        .I1(state[2]),
        .I2(mac_term_i_71_n_0),
        .I3(state[1]),
        .I4(s2_coeff_return[4]),
        .I5(state[0]),
        .O(mac_term_i_13_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_130
       (.I0(\stage3_shift_reg[8]__0 [7]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_274_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_275_n_0),
        .O(stage3_shift[7]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_131
       (.I0(mac_term_i_276_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_277_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [7]),
        .I5(state[2]),
        .O(mac_term_i_131_n_0));
  MUXF7 mac_term_i_132
       (.I0(mac_term_i_278_n_0),
        .I1(mac_term_i_279_n_0),
        .O(stage1_shift[6]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_133
       (.I0(\stage3_shift_reg[8]__0 [6]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_280_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_281_n_0),
        .O(stage3_shift[6]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_134
       (.I0(mac_term_i_282_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_283_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [6]),
        .I5(state[2]),
        .O(mac_term_i_134_n_0));
  MUXF7 mac_term_i_135
       (.I0(mac_term_i_284_n_0),
        .I1(mac_term_i_285_n_0),
        .O(stage1_shift[5]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_136
       (.I0(\stage3_shift_reg[8]__0 [5]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_286_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_287_n_0),
        .O(stage3_shift[5]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_137
       (.I0(mac_term_i_288_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_289_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [5]),
        .I5(state[2]),
        .O(mac_term_i_137_n_0));
  MUXF7 mac_term_i_138
       (.I0(mac_term_i_290_n_0),
        .I1(mac_term_i_291_n_0),
        .O(stage1_shift[4]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_139
       (.I0(\stage3_shift_reg[8]__0 [4]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_292_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_293_n_0),
        .O(stage3_shift[4]));
  LUT5 #(
    .INIT(32'h2E220000)) 
    mac_term_i_14
       (.I0(mac_term_i_73_n_0),
        .I1(state[1]),
        .I2(state[2]),
        .I3(s2_coeff_return[3]),
        .I4(state[0]),
        .O(mac_term_i_14_n_0));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_140
       (.I0(mac_term_i_294_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_295_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [4]),
        .I5(state[2]),
        .O(mac_term_i_140_n_0));
  MUXF7 mac_term_i_141
       (.I0(mac_term_i_296_n_0),
        .I1(mac_term_i_297_n_0),
        .O(stage1_shift[3]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_142
       (.I0(\stage3_shift_reg[8]__0 [3]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_298_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_299_n_0),
        .O(stage3_shift[3]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_143
       (.I0(mac_term_i_300_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_301_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [3]),
        .I5(state[2]),
        .O(mac_term_i_143_n_0));
  MUXF7 mac_term_i_144
       (.I0(mac_term_i_302_n_0),
        .I1(mac_term_i_303_n_0),
        .O(stage1_shift[2]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_145
       (.I0(\stage3_shift_reg[8]__0 [2]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_304_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_305_n_0),
        .O(stage3_shift[2]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_146
       (.I0(mac_term_i_306_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_307_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [2]),
        .I5(state[2]),
        .O(mac_term_i_146_n_0));
  MUXF7 mac_term_i_147
       (.I0(mac_term_i_308_n_0),
        .I1(mac_term_i_309_n_0),
        .O(stage1_shift[1]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_148
       (.I0(\stage3_shift_reg[8]__0 [1]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_310_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_311_n_0),
        .O(stage3_shift[1]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_149
       (.I0(mac_term_i_312_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_313_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [1]),
        .I5(state[2]),
        .O(mac_term_i_149_n_0));
  LUT5 #(
    .INIT(32'h2E220000)) 
    mac_term_i_15
       (.I0(mac_term_i_75_n_0),
        .I1(state[1]),
        .I2(state[2]),
        .I3(s2_coeff_return[2]),
        .I4(state[0]),
        .O(mac_term_i_15_n_0));
  MUXF7 mac_term_i_150
       (.I0(mac_term_i_314_n_0),
        .I1(mac_term_i_315_n_0),
        .O(stage1_shift[0]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_151
       (.I0(\stage3_shift_reg[8]__0 [0]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_316_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_317_n_0),
        .O(stage3_shift[0]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_152
       (.I0(mac_term_i_318_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_319_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [0]),
        .I5(state[2]),
        .O(mac_term_i_152_n_0));
  LUT5 #(
    .INIT(32'h00011101)) 
    mac_term_i_153
       (.I0(\tap_idx_reg_n_0_[0] ),
        .I1(mac_term_i_162_n_0),
        .I2(\tap_idx_reg_n_0_[2] ),
        .I3(\tap_idx_reg_n_0_[1] ),
        .I4(\tap_idx_reg_n_0_[3] ),
        .O(mac_term_i_153_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    mac_term_i_154
       (.I0(\tap_idx_reg_n_0_[5] ),
        .I1(p_0_in0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(\tap_idx_reg_n_0_[3] ),
        .O(mac_term_i_154_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    mac_term_i_155
       (.I0(phase__0[4]),
        .I1(phase__0[6]),
        .I2(phase__0[5]),
        .I3(phase__0[2]),
        .I4(phase__0[3]),
        .I5(phase__0[1]),
        .O(\tap_idx[6]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h0000001F)) 
    mac_term_i_156
       (.I0(\tap_idx_reg_n_0_[1] ),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(mac_term_i_162_n_0),
        .O(mac_term_i_156_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    mac_term_i_157
       (.I0(\tap_idx_reg_n_0_[1] ),
        .I1(\tap_idx_reg_n_0_[2] ),
        .O(mac_term_i_157_n_0));
  LUT6 #(
    .INIT(64'hFF10001000000000)) 
    mac_term_i_158
       (.I0(mac_term_i_162_n_0),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(mac_term_i_320_n_0),
        .I3(phase),
        .I4(mac_term_i_321_n_0),
        .I5(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_158_n_0));
  LUT6 #(
    .INIT(64'hFF10001000000000)) 
    mac_term_i_159
       (.I0(mac_term_i_162_n_0),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(mac_term_i_320_n_0),
        .I3(phase),
        .I4(mac_term_i_322_n_0),
        .I5(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_159_n_0));
  LUT5 #(
    .INIT(32'h2E220000)) 
    mac_term_i_16
       (.I0(mac_term_i_77_n_0),
        .I1(state[1]),
        .I2(state[2]),
        .I3(s2_coeff_return[1]),
        .I4(state[0]),
        .O(mac_term_i_16_n_0));
  LUT5 #(
    .INIT(32'h01030211)) 
    mac_term_i_160
       (.I0(\tap_idx_reg_n_0_[0] ),
        .I1(mac_term_i_162_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[1] ),
        .O(mac_term_i_160_n_0));
  LUT5 #(
    .INIT(32'h00011401)) 
    mac_term_i_161
       (.I0(mac_term_i_162_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[3] ),
        .O(mac_term_i_161_n_0));
  LUT3 #(
    .INIT(8'hFE)) 
    mac_term_i_162
       (.I0(\tap_idx_reg_n_0_[5] ),
        .I1(\tap_idx_reg_n_0_[4] ),
        .I2(p_0_in0),
        .O(mac_term_i_162_n_0));
  LUT6 #(
    .INIT(64'h41004100410041FF)) 
    mac_term_i_163
       (.I0(mac_term_i_154_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(phase),
        .I4(mac_term_i_162_n_0),
        .I5(mac_term_i_323_n_0),
        .O(mac_term_i_163_n_0));
  LUT5 #(
    .INIT(32'h11001115)) 
    mac_term_i_164
       (.I0(mac_term_i_162_n_0),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(\tap_idx_reg_n_0_[2] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[1] ),
        .O(mac_term_i_164_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    mac_term_i_165
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(p_0_in0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(\tap_idx_reg_n_0_[5] ),
        .O(mac_term_i_165_n_0));
  LUT5 #(
    .INIT(32'h06000000)) 
    mac_term_i_166
       (.I0(\tap_idx_reg_n_0_[2] ),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(mac_term_i_154_n_0),
        .I3(phase),
        .I4(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_166_n_0));
  LUT5 #(
    .INIT(32'h00015015)) 
    mac_term_i_167
       (.I0(mac_term_i_162_n_0),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[3] ),
        .O(mac_term_i_167_n_0));
  LUT6 #(
    .INIT(64'h010101F100000000)) 
    mac_term_i_168
       (.I0(mac_term_i_324_n_0),
        .I1(mac_term_i_162_n_0),
        .I2(phase),
        .I3(mac_term_i_325_n_0),
        .I4(mac_term_i_154_n_0),
        .I5(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_168_n_0));
  LUT6 #(
    .INIT(64'h4044443440444404)) 
    mac_term_i_169
       (.I0(mac_term_i_154_n_0),
        .I1(phase),
        .I2(\tap_idx_reg_n_0_[2] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[1] ),
        .I5(mac_term_i_165_n_0),
        .O(mac_term_i_169_n_0));
  LUT5 #(
    .INIT(32'h2E220000)) 
    mac_term_i_17
       (.I0(mac_term_i_79_n_0),
        .I1(state[1]),
        .I2(state[2]),
        .I3(s2_coeff_return[0]),
        .I4(state[0]),
        .O(mac_term_i_17_n_0));
  LUT5 #(
    .INIT(32'h00015501)) 
    mac_term_i_170
       (.I0(mac_term_i_162_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[3] ),
        .O(mac_term_i_170_n_0));
  LUT6 #(
    .INIT(64'h0000444444440003)) 
    mac_term_i_171
       (.I0(mac_term_i_154_n_0),
        .I1(phase),
        .I2(mac_term_i_162_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\tap_idx_reg_n_0_[1] ),
        .O(mac_term_i_171_n_0));
  LUT6 #(
    .INIT(64'h0000000000004153)) 
    mac_term_i_172
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(mac_term_i_162_n_0),
        .I5(phase),
        .O(mac_term_i_172_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    mac_term_i_173
       (.I0(\tap_idx_reg_n_0_[1] ),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(\tap_idx_reg_n_0_[5] ),
        .I3(\tap_idx_reg_n_0_[4] ),
        .I4(p_0_in0),
        .I5(\tap_idx_reg_n_0_[0] ),
        .O(mac_term_i_173_n_0));
  LUT6 #(
    .INIT(64'h0000000000002017)) 
    mac_term_i_174
       (.I0(\tap_idx_reg_n_0_[0] ),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(\tap_idx_reg_n_0_[2] ),
        .I3(\tap_idx_reg_n_0_[1] ),
        .I4(mac_term_i_162_n_0),
        .I5(phase),
        .O(mac_term_i_174_n_0));
  LUT5 #(
    .INIT(32'h00015115)) 
    mac_term_i_175
       (.I0(mac_term_i_162_n_0),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[3] ),
        .O(mac_term_i_175_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_176
       (.I0(mac_term_i_326_n_0),
        .I1(mac_term_i_327_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_328_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_329_n_0),
        .O(mac_term_i_176_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_177
       (.I0(\stage1_shift_reg[42]__0 [23]),
        .I1(mac_term_i_330_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_331_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_333_n_0),
        .O(mac_term_i_177_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_178
       (.I0(\stage3_shift_reg[7]__0 [23]),
        .I1(\stage3_shift_reg[6]__0 [23]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [23]),
        .O(mac_term_i_178_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_179
       (.I0(\stage3_shift_reg[3]__0 [23]),
        .I1(\stage3_shift_reg[2]__0 [23]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [23]),
        .O(mac_term_i_179_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_18
       (.I0(stage1_shift[23]),
        .I1(state[2]),
        .I2(stage3_shift[23]),
        .I3(state[1]),
        .I4(mac_term_i_83_n_0),
        .I5(state[0]),
        .O(mac_term_i_18_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_180
       (.I0(\stage2_shift_reg[3]__0 [23]),
        .I1(\stage2_shift_reg[2]__0 [23]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [23]),
        .O(mac_term_i_180_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_181
       (.I0(\stage2_shift_reg[7]__0 [23]),
        .I1(\stage2_shift_reg[6]__0 [23]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [23]),
        .O(mac_term_i_181_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_182
       (.I0(mac_term_i_334_n_0),
        .I1(mac_term_i_335_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_336_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_337_n_0),
        .O(mac_term_i_182_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_183
       (.I0(\stage1_shift_reg[42]__0 [22]),
        .I1(mac_term_i_338_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_339_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_340_n_0),
        .O(mac_term_i_183_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_184
       (.I0(\stage3_shift_reg[7]__0 [22]),
        .I1(\stage3_shift_reg[6]__0 [22]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [22]),
        .O(mac_term_i_184_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_185
       (.I0(\stage3_shift_reg[3]__0 [22]),
        .I1(\stage3_shift_reg[2]__0 [22]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [22]),
        .O(mac_term_i_185_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_186
       (.I0(\stage2_shift_reg[3]__0 [22]),
        .I1(\stage2_shift_reg[2]__0 [22]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [22]),
        .O(mac_term_i_186_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_187
       (.I0(\stage2_shift_reg[7]__0 [22]),
        .I1(\stage2_shift_reg[6]__0 [22]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [22]),
        .O(mac_term_i_187_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_188
       (.I0(mac_term_i_341_n_0),
        .I1(mac_term_i_342_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_343_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_344_n_0),
        .O(mac_term_i_188_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_189
       (.I0(\stage1_shift_reg[42]__0 [21]),
        .I1(mac_term_i_345_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_346_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_347_n_0),
        .O(mac_term_i_189_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_19
       (.I0(stage1_shift[22]),
        .I1(state[2]),
        .I2(stage3_shift[22]),
        .I3(state[1]),
        .I4(mac_term_i_86_n_0),
        .I5(state[0]),
        .O(mac_term_i_19_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_190
       (.I0(\stage3_shift_reg[7]__0 [21]),
        .I1(\stage3_shift_reg[6]__0 [21]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [21]),
        .O(mac_term_i_190_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_191
       (.I0(\stage3_shift_reg[3]__0 [21]),
        .I1(\stage3_shift_reg[2]__0 [21]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [21]),
        .O(mac_term_i_191_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_192
       (.I0(\stage2_shift_reg[3]__0 [21]),
        .I1(\stage2_shift_reg[2]__0 [21]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [21]),
        .O(mac_term_i_192_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_193
       (.I0(\stage2_shift_reg[7]__0 [21]),
        .I1(\stage2_shift_reg[6]__0 [21]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [21]),
        .O(mac_term_i_193_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_194
       (.I0(mac_term_i_348_n_0),
        .I1(mac_term_i_349_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_350_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_351_n_0),
        .O(mac_term_i_194_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_195
       (.I0(\stage1_shift_reg[42]__0 [20]),
        .I1(mac_term_i_352_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_353_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_354_n_0),
        .O(mac_term_i_195_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_196
       (.I0(\stage3_shift_reg[7]__0 [20]),
        .I1(\stage3_shift_reg[6]__0 [20]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [20]),
        .O(mac_term_i_196_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_197
       (.I0(\stage3_shift_reg[3]__0 [20]),
        .I1(\stage3_shift_reg[2]__0 [20]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [20]),
        .O(mac_term_i_197_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_198
       (.I0(\stage2_shift_reg[3]__0 [20]),
        .I1(\stage2_shift_reg[2]__0 [20]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [20]),
        .O(mac_term_i_198_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_199
       (.I0(\stage2_shift_reg[7]__0 [20]),
        .I1(\stage2_shift_reg[6]__0 [20]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [20]),
        .O(mac_term_i_199_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_2
       (.I0(s1_coeff_return[15]),
        .I1(state[2]),
        .I2(mac_term_i_46_n_0),
        .I3(state[1]),
        .I4(mac_term_i_47_n_0),
        .I5(state[0]),
        .O(mac_term_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_20
       (.I0(stage1_shift[21]),
        .I1(state[2]),
        .I2(stage3_shift[21]),
        .I3(state[1]),
        .I4(mac_term_i_89_n_0),
        .I5(state[0]),
        .O(mac_term_i_20_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_200
       (.I0(mac_term_i_355_n_0),
        .I1(mac_term_i_356_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_357_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_358_n_0),
        .O(mac_term_i_200_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_201
       (.I0(\stage1_shift_reg[42]__0 [19]),
        .I1(mac_term_i_359_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_360_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_361_n_0),
        .O(mac_term_i_201_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_202
       (.I0(\stage3_shift_reg[7]__0 [19]),
        .I1(\stage3_shift_reg[6]__0 [19]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [19]),
        .O(mac_term_i_202_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_203
       (.I0(\stage3_shift_reg[3]__0 [19]),
        .I1(\stage3_shift_reg[2]__0 [19]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [19]),
        .O(mac_term_i_203_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_204
       (.I0(\stage2_shift_reg[3]__0 [19]),
        .I1(\stage2_shift_reg[2]__0 [19]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [19]),
        .O(mac_term_i_204_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_205
       (.I0(\stage2_shift_reg[7]__0 [19]),
        .I1(\stage2_shift_reg[6]__0 [19]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [19]),
        .O(mac_term_i_205_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_206
       (.I0(mac_term_i_362_n_0),
        .I1(mac_term_i_363_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_364_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_365_n_0),
        .O(mac_term_i_206_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_207
       (.I0(\stage1_shift_reg[42]__0 [18]),
        .I1(mac_term_i_366_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_367_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_368_n_0),
        .O(mac_term_i_207_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_208
       (.I0(\stage3_shift_reg[7]__0 [18]),
        .I1(\stage3_shift_reg[6]__0 [18]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [18]),
        .O(mac_term_i_208_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_209
       (.I0(\stage3_shift_reg[3]__0 [18]),
        .I1(\stage3_shift_reg[2]__0 [18]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [18]),
        .O(mac_term_i_209_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_21
       (.I0(stage1_shift[20]),
        .I1(state[2]),
        .I2(stage3_shift[20]),
        .I3(state[1]),
        .I4(mac_term_i_92_n_0),
        .I5(state[0]),
        .O(mac_term_i_21_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_210
       (.I0(\stage2_shift_reg[3]__0 [18]),
        .I1(\stage2_shift_reg[2]__0 [18]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [18]),
        .O(mac_term_i_210_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_211
       (.I0(\stage2_shift_reg[7]__0 [18]),
        .I1(\stage2_shift_reg[6]__0 [18]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [18]),
        .O(mac_term_i_211_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_212
       (.I0(mac_term_i_369_n_0),
        .I1(mac_term_i_370_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_371_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_372_n_0),
        .O(mac_term_i_212_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_213
       (.I0(\stage1_shift_reg[42]__0 [17]),
        .I1(mac_term_i_373_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_374_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_375_n_0),
        .O(mac_term_i_213_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_214
       (.I0(\stage3_shift_reg[7]__0 [17]),
        .I1(\stage3_shift_reg[6]__0 [17]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [17]),
        .O(mac_term_i_214_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_215
       (.I0(\stage3_shift_reg[3]__0 [17]),
        .I1(\stage3_shift_reg[2]__0 [17]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [17]),
        .O(mac_term_i_215_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_216
       (.I0(\stage2_shift_reg[3]__0 [17]),
        .I1(\stage2_shift_reg[2]__0 [17]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [17]),
        .O(mac_term_i_216_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_217
       (.I0(\stage2_shift_reg[7]__0 [17]),
        .I1(\stage2_shift_reg[6]__0 [17]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [17]),
        .O(mac_term_i_217_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_218
       (.I0(mac_term_i_376_n_0),
        .I1(mac_term_i_377_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_378_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_379_n_0),
        .O(mac_term_i_218_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_219
       (.I0(\stage1_shift_reg[42]__0 [16]),
        .I1(mac_term_i_380_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_381_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_382_n_0),
        .O(mac_term_i_219_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_22
       (.I0(stage1_shift[19]),
        .I1(state[2]),
        .I2(stage3_shift[19]),
        .I3(state[1]),
        .I4(mac_term_i_95_n_0),
        .I5(state[0]),
        .O(mac_term_i_22_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_220
       (.I0(\stage3_shift_reg[7]__0 [16]),
        .I1(\stage3_shift_reg[6]__0 [16]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [16]),
        .O(mac_term_i_220_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_221
       (.I0(\stage3_shift_reg[3]__0 [16]),
        .I1(\stage3_shift_reg[2]__0 [16]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [16]),
        .O(mac_term_i_221_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_222
       (.I0(\stage2_shift_reg[3]__0 [16]),
        .I1(\stage2_shift_reg[2]__0 [16]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [16]),
        .O(mac_term_i_222_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_223
       (.I0(\stage2_shift_reg[7]__0 [16]),
        .I1(\stage2_shift_reg[6]__0 [16]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [16]),
        .O(mac_term_i_223_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_224
       (.I0(mac_term_i_383_n_0),
        .I1(mac_term_i_384_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_385_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_386_n_0),
        .O(mac_term_i_224_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_225
       (.I0(\stage1_shift_reg[42]__0 [15]),
        .I1(mac_term_i_387_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_388_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_389_n_0),
        .O(mac_term_i_225_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_226
       (.I0(\stage3_shift_reg[7]__0 [15]),
        .I1(\stage3_shift_reg[6]__0 [15]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [15]),
        .O(mac_term_i_226_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_227
       (.I0(\stage3_shift_reg[3]__0 [15]),
        .I1(\stage3_shift_reg[2]__0 [15]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [15]),
        .O(mac_term_i_227_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_228
       (.I0(\stage2_shift_reg[3]__0 [15]),
        .I1(\stage2_shift_reg[2]__0 [15]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [15]),
        .O(mac_term_i_228_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_229
       (.I0(\stage2_shift_reg[7]__0 [15]),
        .I1(\stage2_shift_reg[6]__0 [15]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [15]),
        .O(mac_term_i_229_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_23
       (.I0(stage1_shift[18]),
        .I1(state[2]),
        .I2(stage3_shift[18]),
        .I3(state[1]),
        .I4(mac_term_i_98_n_0),
        .I5(state[0]),
        .O(mac_term_i_23_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_230
       (.I0(mac_term_i_390_n_0),
        .I1(mac_term_i_391_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_392_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_393_n_0),
        .O(mac_term_i_230_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_231
       (.I0(\stage1_shift_reg[42]__0 [14]),
        .I1(mac_term_i_394_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_395_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_396_n_0),
        .O(mac_term_i_231_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_232
       (.I0(\stage3_shift_reg[7]__0 [14]),
        .I1(\stage3_shift_reg[6]__0 [14]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [14]),
        .O(mac_term_i_232_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_233
       (.I0(\stage3_shift_reg[3]__0 [14]),
        .I1(\stage3_shift_reg[2]__0 [14]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [14]),
        .O(mac_term_i_233_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_234
       (.I0(\stage2_shift_reg[3]__0 [14]),
        .I1(\stage2_shift_reg[2]__0 [14]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [14]),
        .O(mac_term_i_234_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_235
       (.I0(\stage2_shift_reg[7]__0 [14]),
        .I1(\stage2_shift_reg[6]__0 [14]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [14]),
        .O(mac_term_i_235_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_236
       (.I0(mac_term_i_397_n_0),
        .I1(mac_term_i_398_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_399_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_400_n_0),
        .O(mac_term_i_236_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_237
       (.I0(\stage1_shift_reg[42]__0 [13]),
        .I1(mac_term_i_401_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_402_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_403_n_0),
        .O(mac_term_i_237_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_238
       (.I0(\stage3_shift_reg[7]__0 [13]),
        .I1(\stage3_shift_reg[6]__0 [13]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [13]),
        .O(mac_term_i_238_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_239
       (.I0(\stage3_shift_reg[3]__0 [13]),
        .I1(\stage3_shift_reg[2]__0 [13]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [13]),
        .O(mac_term_i_239_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_24
       (.I0(stage1_shift[17]),
        .I1(state[2]),
        .I2(stage3_shift[17]),
        .I3(state[1]),
        .I4(mac_term_i_101_n_0),
        .I5(state[0]),
        .O(mac_term_i_24_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_240
       (.I0(\stage2_shift_reg[3]__0 [13]),
        .I1(\stage2_shift_reg[2]__0 [13]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [13]),
        .O(mac_term_i_240_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_241
       (.I0(\stage2_shift_reg[7]__0 [13]),
        .I1(\stage2_shift_reg[6]__0 [13]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [13]),
        .O(mac_term_i_241_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_242
       (.I0(mac_term_i_404_n_0),
        .I1(mac_term_i_405_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_406_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_407_n_0),
        .O(mac_term_i_242_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_243
       (.I0(\stage1_shift_reg[42]__0 [12]),
        .I1(mac_term_i_408_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_409_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_410_n_0),
        .O(mac_term_i_243_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_244
       (.I0(\stage3_shift_reg[7]__0 [12]),
        .I1(\stage3_shift_reg[6]__0 [12]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [12]),
        .O(mac_term_i_244_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_245
       (.I0(\stage3_shift_reg[3]__0 [12]),
        .I1(\stage3_shift_reg[2]__0 [12]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [12]),
        .O(mac_term_i_245_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_246
       (.I0(\stage2_shift_reg[3]__0 [12]),
        .I1(\stage2_shift_reg[2]__0 [12]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [12]),
        .O(mac_term_i_246_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_247
       (.I0(\stage2_shift_reg[7]__0 [12]),
        .I1(\stage2_shift_reg[6]__0 [12]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [12]),
        .O(mac_term_i_247_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_248
       (.I0(mac_term_i_411_n_0),
        .I1(mac_term_i_412_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_413_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_414_n_0),
        .O(mac_term_i_248_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_249
       (.I0(\stage1_shift_reg[42]__0 [11]),
        .I1(mac_term_i_415_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_416_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_417_n_0),
        .O(mac_term_i_249_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_25
       (.I0(stage1_shift[16]),
        .I1(state[2]),
        .I2(stage3_shift[16]),
        .I3(state[1]),
        .I4(mac_term_i_104_n_0),
        .I5(state[0]),
        .O(mac_term_i_25_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_250
       (.I0(\stage3_shift_reg[7]__0 [11]),
        .I1(\stage3_shift_reg[6]__0 [11]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [11]),
        .O(mac_term_i_250_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_251
       (.I0(\stage3_shift_reg[3]__0 [11]),
        .I1(\stage3_shift_reg[2]__0 [11]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [11]),
        .O(mac_term_i_251_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_252
       (.I0(\stage2_shift_reg[3]__0 [11]),
        .I1(\stage2_shift_reg[2]__0 [11]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [11]),
        .O(mac_term_i_252_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_253
       (.I0(\stage2_shift_reg[7]__0 [11]),
        .I1(\stage2_shift_reg[6]__0 [11]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [11]),
        .O(mac_term_i_253_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_254
       (.I0(mac_term_i_418_n_0),
        .I1(mac_term_i_419_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_420_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_421_n_0),
        .O(mac_term_i_254_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_255
       (.I0(\stage1_shift_reg[42]__0 [10]),
        .I1(mac_term_i_422_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_423_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_424_n_0),
        .O(mac_term_i_255_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_256
       (.I0(\stage3_shift_reg[7]__0 [10]),
        .I1(\stage3_shift_reg[6]__0 [10]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [10]),
        .O(mac_term_i_256_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_257
       (.I0(\stage3_shift_reg[3]__0 [10]),
        .I1(\stage3_shift_reg[2]__0 [10]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [10]),
        .O(mac_term_i_257_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_258
       (.I0(\stage2_shift_reg[3]__0 [10]),
        .I1(\stage2_shift_reg[2]__0 [10]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [10]),
        .O(mac_term_i_258_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_259
       (.I0(\stage2_shift_reg[7]__0 [10]),
        .I1(\stage2_shift_reg[6]__0 [10]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [10]),
        .O(mac_term_i_259_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_26
       (.I0(stage1_shift[15]),
        .I1(state[2]),
        .I2(stage3_shift[15]),
        .I3(state[1]),
        .I4(mac_term_i_107_n_0),
        .I5(state[0]),
        .O(mac_term_i_26_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_260
       (.I0(mac_term_i_425_n_0),
        .I1(mac_term_i_426_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_427_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_428_n_0),
        .O(mac_term_i_260_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_261
       (.I0(\stage1_shift_reg[42]__0 [9]),
        .I1(mac_term_i_429_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_430_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_431_n_0),
        .O(mac_term_i_261_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_262
       (.I0(\stage3_shift_reg[7]__0 [9]),
        .I1(\stage3_shift_reg[6]__0 [9]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [9]),
        .O(mac_term_i_262_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_263
       (.I0(\stage3_shift_reg[3]__0 [9]),
        .I1(\stage3_shift_reg[2]__0 [9]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [9]),
        .O(mac_term_i_263_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_264
       (.I0(\stage2_shift_reg[3]__0 [9]),
        .I1(\stage2_shift_reg[2]__0 [9]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [9]),
        .O(mac_term_i_264_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_265
       (.I0(\stage2_shift_reg[7]__0 [9]),
        .I1(\stage2_shift_reg[6]__0 [9]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [9]),
        .O(mac_term_i_265_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_266
       (.I0(mac_term_i_432_n_0),
        .I1(mac_term_i_433_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_434_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_435_n_0),
        .O(mac_term_i_266_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_267
       (.I0(\stage1_shift_reg[42]__0 [8]),
        .I1(mac_term_i_436_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_437_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_438_n_0),
        .O(mac_term_i_267_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_268
       (.I0(\stage3_shift_reg[7]__0 [8]),
        .I1(\stage3_shift_reg[6]__0 [8]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [8]),
        .O(mac_term_i_268_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_269
       (.I0(\stage3_shift_reg[3]__0 [8]),
        .I1(\stage3_shift_reg[2]__0 [8]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [8]),
        .O(mac_term_i_269_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_27
       (.I0(stage1_shift[14]),
        .I1(state[2]),
        .I2(stage3_shift[14]),
        .I3(state[1]),
        .I4(mac_term_i_110_n_0),
        .I5(state[0]),
        .O(mac_term_i_27_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_270
       (.I0(\stage2_shift_reg[3]__0 [8]),
        .I1(\stage2_shift_reg[2]__0 [8]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [8]),
        .O(mac_term_i_270_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_271
       (.I0(\stage2_shift_reg[7]__0 [8]),
        .I1(\stage2_shift_reg[6]__0 [8]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [8]),
        .O(mac_term_i_271_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_272
       (.I0(mac_term_i_439_n_0),
        .I1(mac_term_i_440_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_441_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_442_n_0),
        .O(mac_term_i_272_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_273
       (.I0(\stage1_shift_reg[42]__0 [7]),
        .I1(mac_term_i_443_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_444_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_445_n_0),
        .O(mac_term_i_273_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_274
       (.I0(\stage3_shift_reg[7]__0 [7]),
        .I1(\stage3_shift_reg[6]__0 [7]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [7]),
        .O(mac_term_i_274_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_275
       (.I0(\stage3_shift_reg[3]__0 [7]),
        .I1(\stage3_shift_reg[2]__0 [7]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [7]),
        .O(mac_term_i_275_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_276
       (.I0(\stage2_shift_reg[3]__0 [7]),
        .I1(\stage2_shift_reg[2]__0 [7]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [7]),
        .O(mac_term_i_276_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_277
       (.I0(\stage2_shift_reg[7]__0 [7]),
        .I1(\stage2_shift_reg[6]__0 [7]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [7]),
        .O(mac_term_i_277_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_278
       (.I0(mac_term_i_446_n_0),
        .I1(mac_term_i_447_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_448_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_449_n_0),
        .O(mac_term_i_278_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_279
       (.I0(\stage1_shift_reg[42]__0 [6]),
        .I1(mac_term_i_450_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_451_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_452_n_0),
        .O(mac_term_i_279_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_28
       (.I0(stage1_shift[13]),
        .I1(state[2]),
        .I2(stage3_shift[13]),
        .I3(state[1]),
        .I4(mac_term_i_113_n_0),
        .I5(state[0]),
        .O(mac_term_i_28_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_280
       (.I0(\stage3_shift_reg[7]__0 [6]),
        .I1(\stage3_shift_reg[6]__0 [6]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [6]),
        .O(mac_term_i_280_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_281
       (.I0(\stage3_shift_reg[3]__0 [6]),
        .I1(\stage3_shift_reg[2]__0 [6]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [6]),
        .O(mac_term_i_281_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_282
       (.I0(\stage2_shift_reg[3]__0 [6]),
        .I1(\stage2_shift_reg[2]__0 [6]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [6]),
        .O(mac_term_i_282_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_283
       (.I0(\stage2_shift_reg[7]__0 [6]),
        .I1(\stage2_shift_reg[6]__0 [6]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [6]),
        .O(mac_term_i_283_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_284
       (.I0(mac_term_i_453_n_0),
        .I1(mac_term_i_454_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_455_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_456_n_0),
        .O(mac_term_i_284_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_285
       (.I0(\stage1_shift_reg[42]__0 [5]),
        .I1(mac_term_i_457_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_458_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_459_n_0),
        .O(mac_term_i_285_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_286
       (.I0(\stage3_shift_reg[7]__0 [5]),
        .I1(\stage3_shift_reg[6]__0 [5]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [5]),
        .O(mac_term_i_286_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_287
       (.I0(\stage3_shift_reg[3]__0 [5]),
        .I1(\stage3_shift_reg[2]__0 [5]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [5]),
        .O(mac_term_i_287_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_288
       (.I0(\stage2_shift_reg[3]__0 [5]),
        .I1(\stage2_shift_reg[2]__0 [5]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [5]),
        .O(mac_term_i_288_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_289
       (.I0(\stage2_shift_reg[7]__0 [5]),
        .I1(\stage2_shift_reg[6]__0 [5]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [5]),
        .O(mac_term_i_289_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_29
       (.I0(stage1_shift[12]),
        .I1(state[2]),
        .I2(stage3_shift[12]),
        .I3(state[1]),
        .I4(mac_term_i_116_n_0),
        .I5(state[0]),
        .O(mac_term_i_29_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_290
       (.I0(mac_term_i_460_n_0),
        .I1(mac_term_i_461_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_462_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_463_n_0),
        .O(mac_term_i_290_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_291
       (.I0(\stage1_shift_reg[42]__0 [4]),
        .I1(mac_term_i_464_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_465_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_466_n_0),
        .O(mac_term_i_291_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_292
       (.I0(\stage3_shift_reg[7]__0 [4]),
        .I1(\stage3_shift_reg[6]__0 [4]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [4]),
        .O(mac_term_i_292_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_293
       (.I0(\stage3_shift_reg[3]__0 [4]),
        .I1(\stage3_shift_reg[2]__0 [4]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [4]),
        .O(mac_term_i_293_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_294
       (.I0(\stage2_shift_reg[3]__0 [4]),
        .I1(\stage2_shift_reg[2]__0 [4]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [4]),
        .O(mac_term_i_294_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_295
       (.I0(\stage2_shift_reg[7]__0 [4]),
        .I1(\stage2_shift_reg[6]__0 [4]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [4]),
        .O(mac_term_i_295_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_296
       (.I0(mac_term_i_467_n_0),
        .I1(mac_term_i_468_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_469_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_470_n_0),
        .O(mac_term_i_296_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_297
       (.I0(\stage1_shift_reg[42]__0 [3]),
        .I1(mac_term_i_471_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_472_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_473_n_0),
        .O(mac_term_i_297_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_298
       (.I0(\stage3_shift_reg[7]__0 [3]),
        .I1(\stage3_shift_reg[6]__0 [3]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [3]),
        .O(mac_term_i_298_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_299
       (.I0(\stage3_shift_reg[3]__0 [3]),
        .I1(\stage3_shift_reg[2]__0 [3]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [3]),
        .O(mac_term_i_299_n_0));
  LUT4 #(
    .INIT(16'hE200)) 
    mac_term_i_3
       (.I0(mac_term_i_48_n_0),
        .I1(state[1]),
        .I2(mac_term_i_49_n_0),
        .I3(state[0]),
        .O(mac_term_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_30
       (.I0(stage1_shift[11]),
        .I1(state[2]),
        .I2(stage3_shift[11]),
        .I3(state[1]),
        .I4(mac_term_i_119_n_0),
        .I5(state[0]),
        .O(mac_term_i_30_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_300
       (.I0(\stage2_shift_reg[3]__0 [3]),
        .I1(\stage2_shift_reg[2]__0 [3]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [3]),
        .O(mac_term_i_300_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_301
       (.I0(\stage2_shift_reg[7]__0 [3]),
        .I1(\stage2_shift_reg[6]__0 [3]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [3]),
        .O(mac_term_i_301_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_302
       (.I0(mac_term_i_474_n_0),
        .I1(mac_term_i_475_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_476_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_477_n_0),
        .O(mac_term_i_302_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_303
       (.I0(\stage1_shift_reg[42]__0 [2]),
        .I1(mac_term_i_478_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_479_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_480_n_0),
        .O(mac_term_i_303_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_304
       (.I0(\stage3_shift_reg[7]__0 [2]),
        .I1(\stage3_shift_reg[6]__0 [2]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [2]),
        .O(mac_term_i_304_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_305
       (.I0(\stage3_shift_reg[3]__0 [2]),
        .I1(\stage3_shift_reg[2]__0 [2]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [2]),
        .O(mac_term_i_305_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_306
       (.I0(\stage2_shift_reg[3]__0 [2]),
        .I1(\stage2_shift_reg[2]__0 [2]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [2]),
        .O(mac_term_i_306_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_307
       (.I0(\stage2_shift_reg[7]__0 [2]),
        .I1(\stage2_shift_reg[6]__0 [2]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [2]),
        .O(mac_term_i_307_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_308
       (.I0(mac_term_i_481_n_0),
        .I1(mac_term_i_482_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_483_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_484_n_0),
        .O(mac_term_i_308_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_309
       (.I0(\stage1_shift_reg[42]__0 [1]),
        .I1(mac_term_i_485_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_486_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_487_n_0),
        .O(mac_term_i_309_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_31
       (.I0(stage1_shift[10]),
        .I1(state[2]),
        .I2(stage3_shift[10]),
        .I3(state[1]),
        .I4(mac_term_i_122_n_0),
        .I5(state[0]),
        .O(mac_term_i_31_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_310
       (.I0(\stage3_shift_reg[7]__0 [1]),
        .I1(\stage3_shift_reg[6]__0 [1]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [1]),
        .O(mac_term_i_310_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_311
       (.I0(\stage3_shift_reg[3]__0 [1]),
        .I1(\stage3_shift_reg[2]__0 [1]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [1]),
        .O(mac_term_i_311_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_312
       (.I0(\stage2_shift_reg[3]__0 [1]),
        .I1(\stage2_shift_reg[2]__0 [1]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [1]),
        .O(mac_term_i_312_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_313
       (.I0(\stage2_shift_reg[7]__0 [1]),
        .I1(\stage2_shift_reg[6]__0 [1]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [1]),
        .O(mac_term_i_313_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_314
       (.I0(mac_term_i_488_n_0),
        .I1(mac_term_i_489_n_0),
        .I2(\tap_idx_reg_n_0_[4] ),
        .I3(mac_term_i_490_n_0),
        .I4(\tap_idx_reg_n_0_[3] ),
        .I5(mac_term_i_491_n_0),
        .O(mac_term_i_314_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_315
       (.I0(\stage1_shift_reg[42]__0 [0]),
        .I1(mac_term_i_492_n_0),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(mac_term_i_493_n_0),
        .I4(mac_term_i_332_n_0),
        .I5(mac_term_i_494_n_0),
        .O(mac_term_i_315_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_316
       (.I0(\stage3_shift_reg[7]__0 [0]),
        .I1(\stage3_shift_reg[6]__0 [0]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[5]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[4]__0 [0]),
        .O(mac_term_i_316_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_317
       (.I0(\stage3_shift_reg[3]__0 [0]),
        .I1(\stage3_shift_reg[2]__0 [0]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage3_shift_reg[1]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage3_shift_reg[0]__0 [0]),
        .O(mac_term_i_317_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_318
       (.I0(\stage2_shift_reg[3]__0 [0]),
        .I1(\stage2_shift_reg[2]__0 [0]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[1]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[0]__0 [0]),
        .O(mac_term_i_318_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_319
       (.I0(\stage2_shift_reg[7]__0 [0]),
        .I1(\stage2_shift_reg[6]__0 [0]),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\stage2_shift_reg[5]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage2_shift_reg[4]__0 [0]),
        .O(mac_term_i_319_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_32
       (.I0(stage1_shift[9]),
        .I1(state[2]),
        .I2(stage3_shift[9]),
        .I3(state[1]),
        .I4(mac_term_i_125_n_0),
        .I5(state[0]),
        .O(mac_term_i_32_n_0));
  LUT3 #(
    .INIT(8'h57)) 
    mac_term_i_320
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .O(mac_term_i_320_n_0));
  LUT6 #(
    .INIT(64'h0001000000000001)) 
    mac_term_i_321
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[4] ),
        .I2(p_0_in0),
        .I3(\tap_idx_reg_n_0_[5] ),
        .I4(\tap_idx_reg_n_0_[2] ),
        .I5(\tap_idx_reg_n_0_[0] ),
        .O(mac_term_i_321_n_0));
  LUT6 #(
    .INIT(64'h0001000000000001)) 
    mac_term_i_322
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[4] ),
        .I2(p_0_in0),
        .I3(\tap_idx_reg_n_0_[5] ),
        .I4(\tap_idx_reg_n_0_[1] ),
        .I5(\tap_idx_reg_n_0_[0] ),
        .O(mac_term_i_322_n_0));
  LUT4 #(
    .INIT(16'hF6EE)) 
    mac_term_i_323
       (.I0(\tap_idx_reg_n_0_[1] ),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[3] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .O(mac_term_i_323_n_0));
  LUT4 #(
    .INIT(16'hFBBC)) 
    mac_term_i_324
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .O(mac_term_i_324_n_0));
  LUT3 #(
    .INIT(8'h7E)) 
    mac_term_i_325
       (.I0(\tap_idx_reg_n_0_[0] ),
        .I1(\tap_idx_reg_n_0_[1] ),
        .I2(\tap_idx_reg_n_0_[2] ),
        .O(mac_term_i_325_n_0));
  MUXF7 mac_term_i_326
       (.I0(mac_term_i_495_n_0),
        .I1(mac_term_i_496_n_0),
        .O(mac_term_i_326_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_327
       (.I0(mac_term_i_497_n_0),
        .I1(mac_term_i_498_n_0),
        .O(mac_term_i_327_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_328
       (.I0(mac_term_i_499_n_0),
        .I1(mac_term_i_500_n_0),
        .O(mac_term_i_328_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_329
       (.I0(mac_term_i_501_n_0),
        .I1(mac_term_i_502_n_0),
        .O(mac_term_i_329_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_33
       (.I0(stage1_shift[8]),
        .I1(state[2]),
        .I2(stage3_shift[8]),
        .I3(state[1]),
        .I4(mac_term_i_128_n_0),
        .I5(state[0]),
        .O(mac_term_i_33_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_330
       (.I0(\stage1_shift_reg[41]__0 [23]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [23]),
        .O(mac_term_i_330_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_331
       (.I0(\stage1_shift_reg[39]__0 [23]),
        .I1(\stage1_shift_reg[38]__0 [23]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [23]),
        .O(mac_term_i_331_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_332
       (.I0(\tap_idx_reg[1]_rep__0_n_0 ),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(\tap_idx_reg_n_0_[2] ),
        .O(mac_term_i_332_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_333
       (.I0(\stage1_shift_reg[35]__0 [23]),
        .I1(\stage1_shift_reg[34]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [23]),
        .O(mac_term_i_333_n_0));
  MUXF7 mac_term_i_334
       (.I0(mac_term_i_503_n_0),
        .I1(mac_term_i_504_n_0),
        .O(mac_term_i_334_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_335
       (.I0(mac_term_i_505_n_0),
        .I1(mac_term_i_506_n_0),
        .O(mac_term_i_335_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_336
       (.I0(mac_term_i_507_n_0),
        .I1(mac_term_i_508_n_0),
        .O(mac_term_i_336_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_337
       (.I0(mac_term_i_509_n_0),
        .I1(mac_term_i_510_n_0),
        .O(mac_term_i_337_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_338
       (.I0(\stage1_shift_reg[41]__0 [22]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [22]),
        .O(mac_term_i_338_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_339
       (.I0(\stage1_shift_reg[39]__0 [22]),
        .I1(\stage1_shift_reg[38]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [22]),
        .O(mac_term_i_339_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_34
       (.I0(stage1_shift[7]),
        .I1(state[2]),
        .I2(stage3_shift[7]),
        .I3(state[1]),
        .I4(mac_term_i_131_n_0),
        .I5(state[0]),
        .O(mac_term_i_34_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_340
       (.I0(\stage1_shift_reg[35]__0 [22]),
        .I1(\stage1_shift_reg[34]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [22]),
        .O(mac_term_i_340_n_0));
  MUXF7 mac_term_i_341
       (.I0(mac_term_i_511_n_0),
        .I1(mac_term_i_512_n_0),
        .O(mac_term_i_341_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_342
       (.I0(mac_term_i_513_n_0),
        .I1(mac_term_i_514_n_0),
        .O(mac_term_i_342_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_343
       (.I0(mac_term_i_515_n_0),
        .I1(mac_term_i_516_n_0),
        .O(mac_term_i_343_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_344
       (.I0(mac_term_i_517_n_0),
        .I1(mac_term_i_518_n_0),
        .O(mac_term_i_344_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_345
       (.I0(\stage1_shift_reg[41]__0 [21]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [21]),
        .O(mac_term_i_345_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_346
       (.I0(\stage1_shift_reg[39]__0 [21]),
        .I1(\stage1_shift_reg[38]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [21]),
        .O(mac_term_i_346_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_347
       (.I0(\stage1_shift_reg[35]__0 [21]),
        .I1(\stage1_shift_reg[34]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [21]),
        .O(mac_term_i_347_n_0));
  MUXF7 mac_term_i_348
       (.I0(mac_term_i_519_n_0),
        .I1(mac_term_i_520_n_0),
        .O(mac_term_i_348_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_349
       (.I0(mac_term_i_521_n_0),
        .I1(mac_term_i_522_n_0),
        .O(mac_term_i_349_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_35
       (.I0(stage1_shift[6]),
        .I1(state[2]),
        .I2(stage3_shift[6]),
        .I3(state[1]),
        .I4(mac_term_i_134_n_0),
        .I5(state[0]),
        .O(mac_term_i_35_n_0));
  MUXF7 mac_term_i_350
       (.I0(mac_term_i_523_n_0),
        .I1(mac_term_i_524_n_0),
        .O(mac_term_i_350_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_351
       (.I0(mac_term_i_525_n_0),
        .I1(mac_term_i_526_n_0),
        .O(mac_term_i_351_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_352
       (.I0(\stage1_shift_reg[41]__0 [20]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [20]),
        .O(mac_term_i_352_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_353
       (.I0(\stage1_shift_reg[39]__0 [20]),
        .I1(\stage1_shift_reg[38]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [20]),
        .O(mac_term_i_353_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_354
       (.I0(\stage1_shift_reg[35]__0 [20]),
        .I1(\stage1_shift_reg[34]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [20]),
        .O(mac_term_i_354_n_0));
  MUXF7 mac_term_i_355
       (.I0(mac_term_i_527_n_0),
        .I1(mac_term_i_528_n_0),
        .O(mac_term_i_355_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_356
       (.I0(mac_term_i_529_n_0),
        .I1(mac_term_i_530_n_0),
        .O(mac_term_i_356_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_357
       (.I0(mac_term_i_531_n_0),
        .I1(mac_term_i_532_n_0),
        .O(mac_term_i_357_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_358
       (.I0(mac_term_i_533_n_0),
        .I1(mac_term_i_534_n_0),
        .O(mac_term_i_358_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_359
       (.I0(\stage1_shift_reg[41]__0 [19]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [19]),
        .O(mac_term_i_359_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_36
       (.I0(stage1_shift[5]),
        .I1(state[2]),
        .I2(stage3_shift[5]),
        .I3(state[1]),
        .I4(mac_term_i_137_n_0),
        .I5(state[0]),
        .O(mac_term_i_36_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_360
       (.I0(\stage1_shift_reg[39]__0 [19]),
        .I1(\stage1_shift_reg[38]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [19]),
        .O(mac_term_i_360_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_361
       (.I0(\stage1_shift_reg[35]__0 [19]),
        .I1(\stage1_shift_reg[34]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [19]),
        .O(mac_term_i_361_n_0));
  MUXF7 mac_term_i_362
       (.I0(mac_term_i_535_n_0),
        .I1(mac_term_i_536_n_0),
        .O(mac_term_i_362_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_363
       (.I0(mac_term_i_537_n_0),
        .I1(mac_term_i_538_n_0),
        .O(mac_term_i_363_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_364
       (.I0(mac_term_i_539_n_0),
        .I1(mac_term_i_540_n_0),
        .O(mac_term_i_364_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_365
       (.I0(mac_term_i_541_n_0),
        .I1(mac_term_i_542_n_0),
        .O(mac_term_i_365_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_366
       (.I0(\stage1_shift_reg[41]__0 [18]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [18]),
        .O(mac_term_i_366_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_367
       (.I0(\stage1_shift_reg[39]__0 [18]),
        .I1(\stage1_shift_reg[38]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [18]),
        .O(mac_term_i_367_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_368
       (.I0(\stage1_shift_reg[35]__0 [18]),
        .I1(\stage1_shift_reg[34]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [18]),
        .O(mac_term_i_368_n_0));
  MUXF7 mac_term_i_369
       (.I0(mac_term_i_543_n_0),
        .I1(mac_term_i_544_n_0),
        .O(mac_term_i_369_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_37
       (.I0(stage1_shift[4]),
        .I1(state[2]),
        .I2(stage3_shift[4]),
        .I3(state[1]),
        .I4(mac_term_i_140_n_0),
        .I5(state[0]),
        .O(mac_term_i_37_n_0));
  MUXF7 mac_term_i_370
       (.I0(mac_term_i_545_n_0),
        .I1(mac_term_i_546_n_0),
        .O(mac_term_i_370_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_371
       (.I0(mac_term_i_547_n_0),
        .I1(mac_term_i_548_n_0),
        .O(mac_term_i_371_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_372
       (.I0(mac_term_i_549_n_0),
        .I1(mac_term_i_550_n_0),
        .O(mac_term_i_372_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_373
       (.I0(\stage1_shift_reg[41]__0 [17]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [17]),
        .O(mac_term_i_373_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_374
       (.I0(\stage1_shift_reg[39]__0 [17]),
        .I1(\stage1_shift_reg[38]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [17]),
        .O(mac_term_i_374_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_375
       (.I0(\stage1_shift_reg[35]__0 [17]),
        .I1(\stage1_shift_reg[34]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [17]),
        .O(mac_term_i_375_n_0));
  MUXF7 mac_term_i_376
       (.I0(mac_term_i_551_n_0),
        .I1(mac_term_i_552_n_0),
        .O(mac_term_i_376_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_377
       (.I0(mac_term_i_553_n_0),
        .I1(mac_term_i_554_n_0),
        .O(mac_term_i_377_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_378
       (.I0(mac_term_i_555_n_0),
        .I1(mac_term_i_556_n_0),
        .O(mac_term_i_378_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_379
       (.I0(mac_term_i_557_n_0),
        .I1(mac_term_i_558_n_0),
        .O(mac_term_i_379_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_38
       (.I0(stage1_shift[3]),
        .I1(state[2]),
        .I2(stage3_shift[3]),
        .I3(state[1]),
        .I4(mac_term_i_143_n_0),
        .I5(state[0]),
        .O(mac_term_i_38_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_380
       (.I0(\stage1_shift_reg[41]__0 [16]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [16]),
        .O(mac_term_i_380_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_381
       (.I0(\stage1_shift_reg[39]__0 [16]),
        .I1(\stage1_shift_reg[38]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [16]),
        .O(mac_term_i_381_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_382
       (.I0(\stage1_shift_reg[35]__0 [16]),
        .I1(\stage1_shift_reg[34]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [16]),
        .O(mac_term_i_382_n_0));
  MUXF7 mac_term_i_383
       (.I0(mac_term_i_559_n_0),
        .I1(mac_term_i_560_n_0),
        .O(mac_term_i_383_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_384
       (.I0(mac_term_i_561_n_0),
        .I1(mac_term_i_562_n_0),
        .O(mac_term_i_384_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_385
       (.I0(mac_term_i_563_n_0),
        .I1(mac_term_i_564_n_0),
        .O(mac_term_i_385_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_386
       (.I0(mac_term_i_565_n_0),
        .I1(mac_term_i_566_n_0),
        .O(mac_term_i_386_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_387
       (.I0(\stage1_shift_reg[41]__0 [15]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [15]),
        .O(mac_term_i_387_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_388
       (.I0(\stage1_shift_reg[39]__0 [15]),
        .I1(\stage1_shift_reg[38]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [15]),
        .O(mac_term_i_388_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_389
       (.I0(\stage1_shift_reg[35]__0 [15]),
        .I1(\stage1_shift_reg[34]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [15]),
        .O(mac_term_i_389_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_39
       (.I0(stage1_shift[2]),
        .I1(state[2]),
        .I2(stage3_shift[2]),
        .I3(state[1]),
        .I4(mac_term_i_146_n_0),
        .I5(state[0]),
        .O(mac_term_i_39_n_0));
  MUXF7 mac_term_i_390
       (.I0(mac_term_i_567_n_0),
        .I1(mac_term_i_568_n_0),
        .O(mac_term_i_390_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_391
       (.I0(mac_term_i_569_n_0),
        .I1(mac_term_i_570_n_0),
        .O(mac_term_i_391_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_392
       (.I0(mac_term_i_571_n_0),
        .I1(mac_term_i_572_n_0),
        .O(mac_term_i_392_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_393
       (.I0(mac_term_i_573_n_0),
        .I1(mac_term_i_574_n_0),
        .O(mac_term_i_393_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_394
       (.I0(\stage1_shift_reg[41]__0 [14]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [14]),
        .O(mac_term_i_394_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_395
       (.I0(\stage1_shift_reg[39]__0 [14]),
        .I1(\stage1_shift_reg[38]__0 [14]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [14]),
        .O(mac_term_i_395_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_396
       (.I0(\stage1_shift_reg[35]__0 [14]),
        .I1(\stage1_shift_reg[34]__0 [14]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [14]),
        .O(mac_term_i_396_n_0));
  MUXF7 mac_term_i_397
       (.I0(mac_term_i_575_n_0),
        .I1(mac_term_i_576_n_0),
        .O(mac_term_i_397_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_398
       (.I0(mac_term_i_577_n_0),
        .I1(mac_term_i_578_n_0),
        .O(mac_term_i_398_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_399
       (.I0(mac_term_i_579_n_0),
        .I1(mac_term_i_580_n_0),
        .O(mac_term_i_399_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT5 #(
    .INIT(32'h2E220000)) 
    mac_term_i_4
       (.I0(mac_term_i_50_n_0),
        .I1(state[1]),
        .I2(state[2]),
        .I3(s2_coeff_return[13]),
        .I4(state[0]),
        .O(mac_term_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_40
       (.I0(stage1_shift[1]),
        .I1(state[2]),
        .I2(stage3_shift[1]),
        .I3(state[1]),
        .I4(mac_term_i_149_n_0),
        .I5(state[0]),
        .O(mac_term_i_40_n_0));
  MUXF7 mac_term_i_400
       (.I0(mac_term_i_581_n_0),
        .I1(mac_term_i_582_n_0),
        .O(mac_term_i_400_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_401
       (.I0(\stage1_shift_reg[41]__0 [13]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [13]),
        .O(mac_term_i_401_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_402
       (.I0(\stage1_shift_reg[39]__0 [13]),
        .I1(\stage1_shift_reg[38]__0 [13]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [13]),
        .O(mac_term_i_402_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_403
       (.I0(\stage1_shift_reg[35]__0 [13]),
        .I1(\stage1_shift_reg[34]__0 [13]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [13]),
        .O(mac_term_i_403_n_0));
  MUXF7 mac_term_i_404
       (.I0(mac_term_i_583_n_0),
        .I1(mac_term_i_584_n_0),
        .O(mac_term_i_404_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_405
       (.I0(mac_term_i_585_n_0),
        .I1(mac_term_i_586_n_0),
        .O(mac_term_i_405_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_406
       (.I0(mac_term_i_587_n_0),
        .I1(mac_term_i_588_n_0),
        .O(mac_term_i_406_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_407
       (.I0(mac_term_i_589_n_0),
        .I1(mac_term_i_590_n_0),
        .O(mac_term_i_407_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_408
       (.I0(\stage1_shift_reg[41]__0 [12]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [12]),
        .O(mac_term_i_408_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_409
       (.I0(\stage1_shift_reg[39]__0 [12]),
        .I1(\stage1_shift_reg[38]__0 [12]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [12]),
        .O(mac_term_i_409_n_0));
  LUT6 #(
    .INIT(64'hFFE200E200000000)) 
    mac_term_i_41
       (.I0(stage1_shift[0]),
        .I1(state[2]),
        .I2(stage3_shift[0]),
        .I3(state[1]),
        .I4(mac_term_i_152_n_0),
        .I5(state[0]),
        .O(mac_term_i_41_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_410
       (.I0(\stage1_shift_reg[35]__0 [12]),
        .I1(\stage1_shift_reg[34]__0 [12]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [12]),
        .O(mac_term_i_410_n_0));
  MUXF7 mac_term_i_411
       (.I0(mac_term_i_591_n_0),
        .I1(mac_term_i_592_n_0),
        .O(mac_term_i_411_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_412
       (.I0(mac_term_i_593_n_0),
        .I1(mac_term_i_594_n_0),
        .O(mac_term_i_412_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_413
       (.I0(mac_term_i_595_n_0),
        .I1(mac_term_i_596_n_0),
        .O(mac_term_i_413_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_414
       (.I0(mac_term_i_597_n_0),
        .I1(mac_term_i_598_n_0),
        .O(mac_term_i_414_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_415
       (.I0(\stage1_shift_reg[41]__0 [11]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [11]),
        .O(mac_term_i_415_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_416
       (.I0(\stage1_shift_reg[39]__0 [11]),
        .I1(\stage1_shift_reg[38]__0 [11]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [11]),
        .O(mac_term_i_416_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_417
       (.I0(\stage1_shift_reg[35]__0 [11]),
        .I1(\stage1_shift_reg[34]__0 [11]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [11]),
        .O(mac_term_i_417_n_0));
  MUXF7 mac_term_i_418
       (.I0(mac_term_i_599_n_0),
        .I1(mac_term_i_600_n_0),
        .O(mac_term_i_418_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_419
       (.I0(mac_term_i_601_n_0),
        .I1(mac_term_i_602_n_0),
        .O(mac_term_i_419_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hAC)) 
    mac_term_i_42
       (.I0(tap_idx_reg_rep_n_33),
        .I1(tap_idx_reg_rep__0_n_33),
        .I2(sel),
        .O(s1_coeff_return[17]));
  MUXF7 mac_term_i_420
       (.I0(mac_term_i_603_n_0),
        .I1(mac_term_i_604_n_0),
        .O(mac_term_i_420_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_421
       (.I0(mac_term_i_605_n_0),
        .I1(mac_term_i_606_n_0),
        .O(mac_term_i_421_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_422
       (.I0(\stage1_shift_reg[41]__0 [10]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [10]),
        .O(mac_term_i_422_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_423
       (.I0(\stage1_shift_reg[39]__0 [10]),
        .I1(\stage1_shift_reg[38]__0 [10]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [10]),
        .O(mac_term_i_423_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_424
       (.I0(\stage1_shift_reg[35]__0 [10]),
        .I1(\stage1_shift_reg[34]__0 [10]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [10]),
        .O(mac_term_i_424_n_0));
  MUXF7 mac_term_i_425
       (.I0(mac_term_i_607_n_0),
        .I1(mac_term_i_608_n_0),
        .O(mac_term_i_425_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_426
       (.I0(mac_term_i_609_n_0),
        .I1(mac_term_i_610_n_0),
        .O(mac_term_i_426_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_427
       (.I0(mac_term_i_611_n_0),
        .I1(mac_term_i_612_n_0),
        .O(mac_term_i_427_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_428
       (.I0(mac_term_i_613_n_0),
        .I1(mac_term_i_614_n_0),
        .O(mac_term_i_428_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_429
       (.I0(\stage1_shift_reg[41]__0 [9]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [9]),
        .O(mac_term_i_429_n_0));
  LUT6 #(
    .INIT(64'h2222E22E00000000)) 
    mac_term_i_43
       (.I0(mac_term_i_153_n_0),
        .I1(phase),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_154_n_0),
        .I5(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_43_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_430
       (.I0(\stage1_shift_reg[39]__0 [9]),
        .I1(\stage1_shift_reg[38]__0 [9]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [9]),
        .O(mac_term_i_430_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_431
       (.I0(\stage1_shift_reg[35]__0 [9]),
        .I1(\stage1_shift_reg[34]__0 [9]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [9]),
        .O(mac_term_i_431_n_0));
  MUXF7 mac_term_i_432
       (.I0(mac_term_i_615_n_0),
        .I1(mac_term_i_616_n_0),
        .O(mac_term_i_432_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_433
       (.I0(mac_term_i_617_n_0),
        .I1(mac_term_i_618_n_0),
        .O(mac_term_i_433_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_434
       (.I0(mac_term_i_619_n_0),
        .I1(mac_term_i_620_n_0),
        .O(mac_term_i_434_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_435
       (.I0(mac_term_i_621_n_0),
        .I1(mac_term_i_622_n_0),
        .O(mac_term_i_435_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_436
       (.I0(\stage1_shift_reg[41]__0 [8]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [8]),
        .O(mac_term_i_436_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_437
       (.I0(\stage1_shift_reg[39]__0 [8]),
        .I1(\stage1_shift_reg[38]__0 [8]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [8]),
        .O(mac_term_i_437_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_438
       (.I0(\stage1_shift_reg[35]__0 [8]),
        .I1(\stage1_shift_reg[34]__0 [8]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [8]),
        .O(mac_term_i_438_n_0));
  MUXF7 mac_term_i_439
       (.I0(mac_term_i_623_n_0),
        .I1(mac_term_i_624_n_0),
        .O(mac_term_i_439_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'h000000002222E22E)) 
    mac_term_i_44
       (.I0(mac_term_i_153_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_154_n_0),
        .I5(state[2]),
        .O(mac_term_i_44_n_0));
  MUXF7 mac_term_i_440
       (.I0(mac_term_i_625_n_0),
        .I1(mac_term_i_626_n_0),
        .O(mac_term_i_440_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_441
       (.I0(mac_term_i_627_n_0),
        .I1(mac_term_i_628_n_0),
        .O(mac_term_i_441_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_442
       (.I0(mac_term_i_629_n_0),
        .I1(mac_term_i_630_n_0),
        .O(mac_term_i_442_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_443
       (.I0(\stage1_shift_reg[41]__0 [7]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [7]),
        .O(mac_term_i_443_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_444
       (.I0(\stage1_shift_reg[39]__0 [7]),
        .I1(\stage1_shift_reg[38]__0 [7]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [7]),
        .O(mac_term_i_444_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_445
       (.I0(\stage1_shift_reg[35]__0 [7]),
        .I1(\stage1_shift_reg[34]__0 [7]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [7]),
        .O(mac_term_i_445_n_0));
  MUXF7 mac_term_i_446
       (.I0(mac_term_i_631_n_0),
        .I1(mac_term_i_632_n_0),
        .O(mac_term_i_446_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_447
       (.I0(mac_term_i_633_n_0),
        .I1(mac_term_i_634_n_0),
        .O(mac_term_i_447_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_448
       (.I0(mac_term_i_635_n_0),
        .I1(mac_term_i_636_n_0),
        .O(mac_term_i_448_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_449
       (.I0(mac_term_i_637_n_0),
        .I1(mac_term_i_638_n_0),
        .O(mac_term_i_449_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hAC)) 
    mac_term_i_45
       (.I0(tap_idx_reg_rep_n_0),
        .I1(tap_idx_reg_rep__0_n_0),
        .I2(sel),
        .O(s1_coeff_return[15]));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_450
       (.I0(\stage1_shift_reg[41]__0 [6]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [6]),
        .O(mac_term_i_450_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_451
       (.I0(\stage1_shift_reg[39]__0 [6]),
        .I1(\stage1_shift_reg[38]__0 [6]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [6]),
        .O(mac_term_i_451_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_452
       (.I0(\stage1_shift_reg[35]__0 [6]),
        .I1(\stage1_shift_reg[34]__0 [6]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [6]),
        .O(mac_term_i_452_n_0));
  MUXF7 mac_term_i_453
       (.I0(mac_term_i_639_n_0),
        .I1(mac_term_i_640_n_0),
        .O(mac_term_i_453_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_454
       (.I0(mac_term_i_641_n_0),
        .I1(mac_term_i_642_n_0),
        .O(mac_term_i_454_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_455
       (.I0(mac_term_i_643_n_0),
        .I1(mac_term_i_644_n_0),
        .O(mac_term_i_455_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_456
       (.I0(mac_term_i_645_n_0),
        .I1(mac_term_i_646_n_0),
        .O(mac_term_i_456_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_457
       (.I0(\stage1_shift_reg[41]__0 [5]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [5]),
        .O(mac_term_i_457_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_458
       (.I0(\stage1_shift_reg[39]__0 [5]),
        .I1(\stage1_shift_reg[38]__0 [5]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [5]),
        .O(mac_term_i_458_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_459
       (.I0(\stage1_shift_reg[35]__0 [5]),
        .I1(\stage1_shift_reg[34]__0 [5]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [5]),
        .O(mac_term_i_459_n_0));
  LUT6 #(
    .INIT(64'h2222EE2E00000000)) 
    mac_term_i_46
       (.I0(mac_term_i_156_n_0),
        .I1(phase),
        .I2(\tap_idx[1]_i_3_n_0 ),
        .I3(mac_term_i_157_n_0),
        .I4(mac_term_i_154_n_0),
        .I5(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_46_n_0));
  MUXF7 mac_term_i_460
       (.I0(mac_term_i_647_n_0),
        .I1(mac_term_i_648_n_0),
        .O(mac_term_i_460_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_461
       (.I0(mac_term_i_649_n_0),
        .I1(mac_term_i_650_n_0),
        .O(mac_term_i_461_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_462
       (.I0(mac_term_i_651_n_0),
        .I1(mac_term_i_652_n_0),
        .O(mac_term_i_462_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_463
       (.I0(mac_term_i_653_n_0),
        .I1(mac_term_i_654_n_0),
        .O(mac_term_i_463_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_464
       (.I0(\stage1_shift_reg[41]__0 [4]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [4]),
        .O(mac_term_i_464_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_465
       (.I0(\stage1_shift_reg[39]__0 [4]),
        .I1(\stage1_shift_reg[38]__0 [4]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [4]),
        .O(mac_term_i_465_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_466
       (.I0(\stage1_shift_reg[35]__0 [4]),
        .I1(\stage1_shift_reg[34]__0 [4]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [4]),
        .O(mac_term_i_466_n_0));
  MUXF7 mac_term_i_467
       (.I0(mac_term_i_655_n_0),
        .I1(mac_term_i_656_n_0),
        .O(mac_term_i_467_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_468
       (.I0(mac_term_i_657_n_0),
        .I1(mac_term_i_658_n_0),
        .O(mac_term_i_468_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_469
       (.I0(mac_term_i_659_n_0),
        .I1(mac_term_i_660_n_0),
        .O(mac_term_i_469_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'h000000002222EE2E)) 
    mac_term_i_47
       (.I0(mac_term_i_156_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(\tap_idx[1]_i_3_n_0 ),
        .I3(mac_term_i_157_n_0),
        .I4(mac_term_i_154_n_0),
        .I5(state[2]),
        .O(mac_term_i_47_n_0));
  MUXF7 mac_term_i_470
       (.I0(mac_term_i_661_n_0),
        .I1(mac_term_i_662_n_0),
        .O(mac_term_i_470_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_471
       (.I0(\stage1_shift_reg[41]__0 [3]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [3]),
        .O(mac_term_i_471_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_472
       (.I0(\stage1_shift_reg[39]__0 [3]),
        .I1(\stage1_shift_reg[38]__0 [3]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [3]),
        .O(mac_term_i_472_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_473
       (.I0(\stage1_shift_reg[35]__0 [3]),
        .I1(\stage1_shift_reg[34]__0 [3]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [3]),
        .O(mac_term_i_473_n_0));
  MUXF7 mac_term_i_474
       (.I0(mac_term_i_663_n_0),
        .I1(mac_term_i_664_n_0),
        .O(mac_term_i_474_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_475
       (.I0(mac_term_i_665_n_0),
        .I1(mac_term_i_666_n_0),
        .O(mac_term_i_475_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_476
       (.I0(mac_term_i_667_n_0),
        .I1(mac_term_i_668_n_0),
        .O(mac_term_i_476_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_477
       (.I0(mac_term_i_669_n_0),
        .I1(mac_term_i_670_n_0),
        .O(mac_term_i_477_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_478
       (.I0(\stage1_shift_reg[41]__0 [2]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [2]),
        .O(mac_term_i_478_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_479
       (.I0(\stage1_shift_reg[39]__0 [2]),
        .I1(\stage1_shift_reg[38]__0 [2]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [2]),
        .O(mac_term_i_479_n_0));
  LUT5 #(
    .INIT(32'hB8B8BB88)) 
    mac_term_i_48
       (.I0(mac_term_i_158_n_0),
        .I1(state[2]),
        .I2(tap_idx_reg_rep_n_1),
        .I3(tap_idx_reg_rep__0_n_1),
        .I4(sel),
        .O(mac_term_i_48_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_480
       (.I0(\stage1_shift_reg[35]__0 [2]),
        .I1(\stage1_shift_reg[34]__0 [2]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [2]),
        .O(mac_term_i_480_n_0));
  MUXF7 mac_term_i_481
       (.I0(mac_term_i_671_n_0),
        .I1(mac_term_i_672_n_0),
        .O(mac_term_i_481_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_482
       (.I0(mac_term_i_673_n_0),
        .I1(mac_term_i_674_n_0),
        .O(mac_term_i_482_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_483
       (.I0(mac_term_i_675_n_0),
        .I1(mac_term_i_676_n_0),
        .O(mac_term_i_483_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_484
       (.I0(mac_term_i_677_n_0),
        .I1(mac_term_i_678_n_0),
        .O(mac_term_i_484_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_485
       (.I0(\stage1_shift_reg[41]__0 [1]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [1]),
        .O(mac_term_i_485_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_486
       (.I0(\stage1_shift_reg[39]__0 [1]),
        .I1(\stage1_shift_reg[38]__0 [1]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [1]),
        .O(mac_term_i_486_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_487
       (.I0(\stage1_shift_reg[35]__0 [1]),
        .I1(\stage1_shift_reg[34]__0 [1]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [1]),
        .O(mac_term_i_487_n_0));
  MUXF7 mac_term_i_488
       (.I0(mac_term_i_679_n_0),
        .I1(mac_term_i_680_n_0),
        .O(mac_term_i_488_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_489
       (.I0(mac_term_i_681_n_0),
        .I1(mac_term_i_682_n_0),
        .O(mac_term_i_489_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'h000000002222E22E)) 
    mac_term_i_49
       (.I0(mac_term_i_156_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_154_n_0),
        .I5(state[2]),
        .O(mac_term_i_49_n_0));
  MUXF7 mac_term_i_490
       (.I0(mac_term_i_683_n_0),
        .I1(mac_term_i_684_n_0),
        .O(mac_term_i_490_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  MUXF7 mac_term_i_491
       (.I0(mac_term_i_685_n_0),
        .I1(mac_term_i_686_n_0),
        .O(mac_term_i_491_n_0),
        .S(\tap_idx_reg_n_0_[2] ));
  LUT3 #(
    .INIT(8'hB8)) 
    mac_term_i_492
       (.I0(\stage1_shift_reg[41]__0 [0]),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\stage1_shift_reg[40]__0 [0]),
        .O(mac_term_i_492_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_493
       (.I0(\stage1_shift_reg[39]__0 [0]),
        .I1(\stage1_shift_reg[38]__0 [0]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[37]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[36]__0 [0]),
        .O(mac_term_i_493_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_494
       (.I0(\stage1_shift_reg[35]__0 [0]),
        .I1(\stage1_shift_reg[34]__0 [0]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[33]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[32]__0 [0]),
        .O(mac_term_i_494_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_495
       (.I0(\stage1_shift_reg[27]__0 [23]),
        .I1(\stage1_shift_reg[26]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [23]),
        .O(mac_term_i_495_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_496
       (.I0(\stage1_shift_reg[31]__0 [23]),
        .I1(\stage1_shift_reg[30]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [23]),
        .O(mac_term_i_496_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_497
       (.I0(\stage1_shift_reg[19]__0 [23]),
        .I1(\stage1_shift_reg[18]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [23]),
        .O(mac_term_i_497_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_498
       (.I0(\stage1_shift_reg[23]__0 [23]),
        .I1(\stage1_shift_reg[22]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [23]),
        .O(mac_term_i_498_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_499
       (.I0(\stage1_shift_reg[11]__0 [23]),
        .I1(\stage1_shift_reg[10]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [23]),
        .O(mac_term_i_499_n_0));
  LUT4 #(
    .INIT(16'hE200)) 
    mac_term_i_5
       (.I0(mac_term_i_52_n_0),
        .I1(state[1]),
        .I2(mac_term_i_47_n_0),
        .I3(state[0]),
        .O(mac_term_i_5_n_0));
  LUT5 #(
    .INIT(32'hB8B8BB88)) 
    mac_term_i_50
       (.I0(mac_term_i_158_n_0),
        .I1(state[2]),
        .I2(tap_idx_reg_rep_n_2),
        .I3(tap_idx_reg_rep__0_n_2),
        .I4(sel),
        .O(mac_term_i_50_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_500
       (.I0(\stage1_shift_reg[15]__0 [23]),
        .I1(\stage1_shift_reg[14]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [23]),
        .O(mac_term_i_500_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_501
       (.I0(\stage1_shift_reg[3]__0 [23]),
        .I1(\stage1_shift_reg[2]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [23]),
        .O(mac_term_i_501_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_502
       (.I0(\stage1_shift_reg[7]__0 [23]),
        .I1(\stage1_shift_reg[6]__0 [23]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [23]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [23]),
        .O(mac_term_i_502_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_503
       (.I0(\stage1_shift_reg[27]__0 [22]),
        .I1(\stage1_shift_reg[26]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [22]),
        .O(mac_term_i_503_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_504
       (.I0(\stage1_shift_reg[31]__0 [22]),
        .I1(\stage1_shift_reg[30]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [22]),
        .O(mac_term_i_504_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_505
       (.I0(\stage1_shift_reg[19]__0 [22]),
        .I1(\stage1_shift_reg[18]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [22]),
        .O(mac_term_i_505_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_506
       (.I0(\stage1_shift_reg[23]__0 [22]),
        .I1(\stage1_shift_reg[22]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [22]),
        .O(mac_term_i_506_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_507
       (.I0(\stage1_shift_reg[11]__0 [22]),
        .I1(\stage1_shift_reg[10]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [22]),
        .O(mac_term_i_507_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_508
       (.I0(\stage1_shift_reg[15]__0 [22]),
        .I1(\stage1_shift_reg[14]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [22]),
        .O(mac_term_i_508_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_509
       (.I0(\stage1_shift_reg[3]__0 [22]),
        .I1(\stage1_shift_reg[2]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [22]),
        .O(mac_term_i_509_n_0));
  LUT6 #(
    .INIT(64'h4001FFFF40010000)) 
    mac_term_i_51
       (.I0(mac_term_i_154_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(s2_sel_reg_n_0),
        .I5(mac_term_i_156_n_0),
        .O(s2_coeff_return[13]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_510
       (.I0(\stage1_shift_reg[7]__0 [22]),
        .I1(\stage1_shift_reg[6]__0 [22]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [22]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [22]),
        .O(mac_term_i_510_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_511
       (.I0(\stage1_shift_reg[27]__0 [21]),
        .I1(\stage1_shift_reg[26]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [21]),
        .O(mac_term_i_511_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_512
       (.I0(\stage1_shift_reg[31]__0 [21]),
        .I1(\stage1_shift_reg[30]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [21]),
        .O(mac_term_i_512_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_513
       (.I0(\stage1_shift_reg[19]__0 [21]),
        .I1(\stage1_shift_reg[18]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [21]),
        .O(mac_term_i_513_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_514
       (.I0(\stage1_shift_reg[23]__0 [21]),
        .I1(\stage1_shift_reg[22]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [21]),
        .O(mac_term_i_514_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_515
       (.I0(\stage1_shift_reg[11]__0 [21]),
        .I1(\stage1_shift_reg[10]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [21]),
        .O(mac_term_i_515_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_516
       (.I0(\stage1_shift_reg[15]__0 [21]),
        .I1(\stage1_shift_reg[14]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [21]),
        .O(mac_term_i_516_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_517
       (.I0(\stage1_shift_reg[3]__0 [21]),
        .I1(\stage1_shift_reg[2]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [21]),
        .O(mac_term_i_517_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_518
       (.I0(\stage1_shift_reg[7]__0 [21]),
        .I1(\stage1_shift_reg[6]__0 [21]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [21]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [21]),
        .O(mac_term_i_518_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_519
       (.I0(\stage1_shift_reg[27]__0 [20]),
        .I1(\stage1_shift_reg[26]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [20]),
        .O(mac_term_i_519_n_0));
  LUT5 #(
    .INIT(32'hB8B8BB88)) 
    mac_term_i_52
       (.I0(mac_term_i_159_n_0),
        .I1(state[2]),
        .I2(tap_idx_reg_rep_n_3),
        .I3(tap_idx_reg_rep__0_n_3),
        .I4(sel),
        .O(mac_term_i_52_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_520
       (.I0(\stage1_shift_reg[31]__0 [20]),
        .I1(\stage1_shift_reg[30]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [20]),
        .O(mac_term_i_520_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_521
       (.I0(\stage1_shift_reg[19]__0 [20]),
        .I1(\stage1_shift_reg[18]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [20]),
        .O(mac_term_i_521_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_522
       (.I0(\stage1_shift_reg[23]__0 [20]),
        .I1(\stage1_shift_reg[22]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [20]),
        .O(mac_term_i_522_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_523
       (.I0(\stage1_shift_reg[11]__0 [20]),
        .I1(\stage1_shift_reg[10]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [20]),
        .O(mac_term_i_523_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_524
       (.I0(\stage1_shift_reg[15]__0 [20]),
        .I1(\stage1_shift_reg[14]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [20]),
        .O(mac_term_i_524_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_525
       (.I0(\stage1_shift_reg[3]__0 [20]),
        .I1(\stage1_shift_reg[2]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [20]),
        .O(mac_term_i_525_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_526
       (.I0(\stage1_shift_reg[7]__0 [20]),
        .I1(\stage1_shift_reg[6]__0 [20]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [20]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [20]),
        .O(mac_term_i_526_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_527
       (.I0(\stage1_shift_reg[27]__0 [19]),
        .I1(\stage1_shift_reg[26]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [19]),
        .O(mac_term_i_527_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_528
       (.I0(\stage1_shift_reg[31]__0 [19]),
        .I1(\stage1_shift_reg[30]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [19]),
        .O(mac_term_i_528_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_529
       (.I0(\stage1_shift_reg[19]__0 [19]),
        .I1(\stage1_shift_reg[18]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [19]),
        .O(mac_term_i_529_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    mac_term_i_53
       (.I0(tap_idx_reg_rep_n_4),
        .I1(tap_idx_reg_rep__0_n_4),
        .I2(sel),
        .O(s1_coeff_return[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_530
       (.I0(\stage1_shift_reg[23]__0 [19]),
        .I1(\stage1_shift_reg[22]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [19]),
        .O(mac_term_i_530_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_531
       (.I0(\stage1_shift_reg[11]__0 [19]),
        .I1(\stage1_shift_reg[10]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [19]),
        .O(mac_term_i_531_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_532
       (.I0(\stage1_shift_reg[15]__0 [19]),
        .I1(\stage1_shift_reg[14]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [19]),
        .O(mac_term_i_532_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_533
       (.I0(\stage1_shift_reg[3]__0 [19]),
        .I1(\stage1_shift_reg[2]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [19]),
        .O(mac_term_i_533_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_534
       (.I0(\stage1_shift_reg[7]__0 [19]),
        .I1(\stage1_shift_reg[6]__0 [19]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [19]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [19]),
        .O(mac_term_i_534_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_535
       (.I0(\stage1_shift_reg[27]__0 [18]),
        .I1(\stage1_shift_reg[26]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [18]),
        .O(mac_term_i_535_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_536
       (.I0(\stage1_shift_reg[31]__0 [18]),
        .I1(\stage1_shift_reg[30]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [18]),
        .O(mac_term_i_536_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_537
       (.I0(\stage1_shift_reg[19]__0 [18]),
        .I1(\stage1_shift_reg[18]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [18]),
        .O(mac_term_i_537_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_538
       (.I0(\stage1_shift_reg[23]__0 [18]),
        .I1(\stage1_shift_reg[22]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [18]),
        .O(mac_term_i_538_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_539
       (.I0(\stage1_shift_reg[11]__0 [18]),
        .I1(\stage1_shift_reg[10]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [18]),
        .O(mac_term_i_539_n_0));
  LUT6 #(
    .INIT(64'h2222E22E00000000)) 
    mac_term_i_54
       (.I0(mac_term_i_160_n_0),
        .I1(phase),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[1] ),
        .I4(mac_term_i_154_n_0),
        .I5(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_54_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_540
       (.I0(\stage1_shift_reg[15]__0 [18]),
        .I1(\stage1_shift_reg[14]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [18]),
        .O(mac_term_i_540_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_541
       (.I0(\stage1_shift_reg[3]__0 [18]),
        .I1(\stage1_shift_reg[2]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [18]),
        .O(mac_term_i_541_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_542
       (.I0(\stage1_shift_reg[7]__0 [18]),
        .I1(\stage1_shift_reg[6]__0 [18]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [18]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [18]),
        .O(mac_term_i_542_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_543
       (.I0(\stage1_shift_reg[27]__0 [17]),
        .I1(\stage1_shift_reg[26]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [17]),
        .O(mac_term_i_543_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_544
       (.I0(\stage1_shift_reg[31]__0 [17]),
        .I1(\stage1_shift_reg[30]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [17]),
        .O(mac_term_i_544_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_545
       (.I0(\stage1_shift_reg[19]__0 [17]),
        .I1(\stage1_shift_reg[18]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [17]),
        .O(mac_term_i_545_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_546
       (.I0(\stage1_shift_reg[23]__0 [17]),
        .I1(\stage1_shift_reg[22]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [17]),
        .O(mac_term_i_546_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_547
       (.I0(\stage1_shift_reg[11]__0 [17]),
        .I1(\stage1_shift_reg[10]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [17]),
        .O(mac_term_i_547_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_548
       (.I0(\stage1_shift_reg[15]__0 [17]),
        .I1(\stage1_shift_reg[14]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [17]),
        .O(mac_term_i_548_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_549
       (.I0(\stage1_shift_reg[3]__0 [17]),
        .I1(\stage1_shift_reg[2]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [17]),
        .O(mac_term_i_549_n_0));
  LUT6 #(
    .INIT(64'h0001FFFF00010000)) 
    mac_term_i_55
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[4] ),
        .I2(p_0_in0),
        .I3(\tap_idx_reg_n_0_[5] ),
        .I4(s2_sel_reg_n_0),
        .I5(mac_term_i_160_n_0),
        .O(s2_coeff_return[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_550
       (.I0(\stage1_shift_reg[7]__0 [17]),
        .I1(\stage1_shift_reg[6]__0 [17]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [17]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [17]),
        .O(mac_term_i_550_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_551
       (.I0(\stage1_shift_reg[27]__0 [16]),
        .I1(\stage1_shift_reg[26]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [16]),
        .O(mac_term_i_551_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_552
       (.I0(\stage1_shift_reg[31]__0 [16]),
        .I1(\stage1_shift_reg[30]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [16]),
        .O(mac_term_i_552_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_553
       (.I0(\stage1_shift_reg[19]__0 [16]),
        .I1(\stage1_shift_reg[18]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [16]),
        .O(mac_term_i_553_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_554
       (.I0(\stage1_shift_reg[23]__0 [16]),
        .I1(\stage1_shift_reg[22]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [16]),
        .O(mac_term_i_554_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_555
       (.I0(\stage1_shift_reg[11]__0 [16]),
        .I1(\stage1_shift_reg[10]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [16]),
        .O(mac_term_i_555_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_556
       (.I0(\stage1_shift_reg[15]__0 [16]),
        .I1(\stage1_shift_reg[14]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [16]),
        .O(mac_term_i_556_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_557
       (.I0(\stage1_shift_reg[3]__0 [16]),
        .I1(\stage1_shift_reg[2]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [16]),
        .O(mac_term_i_557_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_558
       (.I0(\stage1_shift_reg[7]__0 [16]),
        .I1(\stage1_shift_reg[6]__0 [16]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [16]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [16]),
        .O(mac_term_i_558_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_559
       (.I0(\stage1_shift_reg[27]__0 [15]),
        .I1(\stage1_shift_reg[26]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [15]),
        .O(mac_term_i_559_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    mac_term_i_56
       (.I0(tap_idx_reg_rep_n_5),
        .I1(tap_idx_reg_rep__0_n_5),
        .I2(sel),
        .O(s1_coeff_return[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_560
       (.I0(\stage1_shift_reg[31]__0 [15]),
        .I1(\stage1_shift_reg[30]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [15]),
        .O(mac_term_i_560_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_561
       (.I0(\stage1_shift_reg[19]__0 [15]),
        .I1(\stage1_shift_reg[18]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [15]),
        .O(mac_term_i_561_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_562
       (.I0(\stage1_shift_reg[23]__0 [15]),
        .I1(\stage1_shift_reg[22]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [15]),
        .O(mac_term_i_562_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_563
       (.I0(\stage1_shift_reg[11]__0 [15]),
        .I1(\stage1_shift_reg[10]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [15]),
        .O(mac_term_i_563_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_564
       (.I0(\stage1_shift_reg[15]__0 [15]),
        .I1(\stage1_shift_reg[14]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [15]),
        .O(mac_term_i_564_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_565
       (.I0(\stage1_shift_reg[3]__0 [15]),
        .I1(\stage1_shift_reg[2]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [15]),
        .O(mac_term_i_565_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_566
       (.I0(\stage1_shift_reg[7]__0 [15]),
        .I1(\stage1_shift_reg[6]__0 [15]),
        .I2(\tap_idx_reg[1]_rep__0_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [15]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [15]),
        .O(mac_term_i_566_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_567
       (.I0(\stage1_shift_reg[27]__0 [14]),
        .I1(\stage1_shift_reg[26]__0 [14]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [14]),
        .O(mac_term_i_567_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_568
       (.I0(\stage1_shift_reg[31]__0 [14]),
        .I1(\stage1_shift_reg[30]__0 [14]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [14]),
        .O(mac_term_i_568_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_569
       (.I0(\stage1_shift_reg[19]__0 [14]),
        .I1(\stage1_shift_reg[18]__0 [14]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [14]),
        .O(mac_term_i_569_n_0));
  LUT6 #(
    .INIT(64'h2222E22E00000000)) 
    mac_term_i_57
       (.I0(mac_term_i_161_n_0),
        .I1(phase),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_154_n_0),
        .I5(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_57_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_570
       (.I0(\stage1_shift_reg[23]__0 [14]),
        .I1(\stage1_shift_reg[22]__0 [14]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [14]),
        .O(mac_term_i_570_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_571
       (.I0(\stage1_shift_reg[11]__0 [14]),
        .I1(\stage1_shift_reg[10]__0 [14]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [14]),
        .O(mac_term_i_571_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_572
       (.I0(\stage1_shift_reg[15]__0 [14]),
        .I1(\stage1_shift_reg[14]__0 [14]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [14]),
        .O(mac_term_i_572_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_573
       (.I0(\stage1_shift_reg[3]__0 [14]),
        .I1(\stage1_shift_reg[2]__0 [14]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [14]),
        .O(mac_term_i_573_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_574
       (.I0(\stage1_shift_reg[7]__0 [14]),
        .I1(\stage1_shift_reg[6]__0 [14]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [14]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [14]),
        .O(mac_term_i_574_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_575
       (.I0(\stage1_shift_reg[27]__0 [13]),
        .I1(\stage1_shift_reg[26]__0 [13]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [13]),
        .O(mac_term_i_575_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_576
       (.I0(\stage1_shift_reg[31]__0 [13]),
        .I1(\stage1_shift_reg[30]__0 [13]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [13]),
        .O(mac_term_i_576_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_577
       (.I0(\stage1_shift_reg[19]__0 [13]),
        .I1(\stage1_shift_reg[18]__0 [13]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [13]),
        .O(mac_term_i_577_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_578
       (.I0(\stage1_shift_reg[23]__0 [13]),
        .I1(\stage1_shift_reg[22]__0 [13]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [13]),
        .O(mac_term_i_578_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_579
       (.I0(\stage1_shift_reg[11]__0 [13]),
        .I1(\stage1_shift_reg[10]__0 [13]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [13]),
        .O(mac_term_i_579_n_0));
  LUT6 #(
    .INIT(64'h4400004444000047)) 
    mac_term_i_58
       (.I0(mac_term_i_154_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(mac_term_i_162_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\tap_idx_reg_n_0_[1] ),
        .O(s2_coeff_return[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_580
       (.I0(\stage1_shift_reg[15]__0 [13]),
        .I1(\stage1_shift_reg[14]__0 [13]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [13]),
        .O(mac_term_i_580_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_581
       (.I0(\stage1_shift_reg[3]__0 [13]),
        .I1(\stage1_shift_reg[2]__0 [13]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [13]),
        .O(mac_term_i_581_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_582
       (.I0(\stage1_shift_reg[7]__0 [13]),
        .I1(\stage1_shift_reg[6]__0 [13]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [13]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [13]),
        .O(mac_term_i_582_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_583
       (.I0(\stage1_shift_reg[27]__0 [12]),
        .I1(\stage1_shift_reg[26]__0 [12]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [12]),
        .O(mac_term_i_583_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_584
       (.I0(\stage1_shift_reg[31]__0 [12]),
        .I1(\stage1_shift_reg[30]__0 [12]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [12]),
        .O(mac_term_i_584_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_585
       (.I0(\stage1_shift_reg[19]__0 [12]),
        .I1(\stage1_shift_reg[18]__0 [12]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [12]),
        .O(mac_term_i_585_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_586
       (.I0(\stage1_shift_reg[23]__0 [12]),
        .I1(\stage1_shift_reg[22]__0 [12]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [12]),
        .O(mac_term_i_586_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_587
       (.I0(\stage1_shift_reg[11]__0 [12]),
        .I1(\stage1_shift_reg[10]__0 [12]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [12]),
        .O(mac_term_i_587_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_588
       (.I0(\stage1_shift_reg[15]__0 [12]),
        .I1(\stage1_shift_reg[14]__0 [12]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [12]),
        .O(mac_term_i_588_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_589
       (.I0(\stage1_shift_reg[3]__0 [12]),
        .I1(\stage1_shift_reg[2]__0 [12]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [12]),
        .O(mac_term_i_589_n_0));
  LUT6 #(
    .INIT(64'h8F808F808F8F8080)) 
    mac_term_i_59
       (.I0(mac_term_i_163_n_0),
        .I1(\tap_idx[6]_i_13_n_0 ),
        .I2(state[2]),
        .I3(tap_idx_reg_rep_n_6),
        .I4(tap_idx_reg_rep__0_n_6),
        .I5(sel),
        .O(mac_term_i_59_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_590
       (.I0(\stage1_shift_reg[7]__0 [12]),
        .I1(\stage1_shift_reg[6]__0 [12]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [12]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [12]),
        .O(mac_term_i_590_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_591
       (.I0(\stage1_shift_reg[27]__0 [11]),
        .I1(\stage1_shift_reg[26]__0 [11]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [11]),
        .O(mac_term_i_591_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_592
       (.I0(\stage1_shift_reg[31]__0 [11]),
        .I1(\stage1_shift_reg[30]__0 [11]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [11]),
        .O(mac_term_i_592_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_593
       (.I0(\stage1_shift_reg[19]__0 [11]),
        .I1(\stage1_shift_reg[18]__0 [11]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [11]),
        .O(mac_term_i_593_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_594
       (.I0(\stage1_shift_reg[23]__0 [11]),
        .I1(\stage1_shift_reg[22]__0 [11]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [11]),
        .O(mac_term_i_594_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_595
       (.I0(\stage1_shift_reg[11]__0 [11]),
        .I1(\stage1_shift_reg[10]__0 [11]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [11]),
        .O(mac_term_i_595_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_596
       (.I0(\stage1_shift_reg[15]__0 [11]),
        .I1(\stage1_shift_reg[14]__0 [11]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [11]),
        .O(mac_term_i_596_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_597
       (.I0(\stage1_shift_reg[3]__0 [11]),
        .I1(\stage1_shift_reg[2]__0 [11]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [11]),
        .O(mac_term_i_597_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_598
       (.I0(\stage1_shift_reg[7]__0 [11]),
        .I1(\stage1_shift_reg[6]__0 [11]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [11]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [11]),
        .O(mac_term_i_598_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_599
       (.I0(\stage1_shift_reg[27]__0 [10]),
        .I1(\stage1_shift_reg[26]__0 [10]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [10]),
        .O(mac_term_i_599_n_0));
  LUT6 #(
    .INIT(64'h33E200E200000000)) 
    mac_term_i_6
       (.I0(s1_coeff_return[11]),
        .I1(state[2]),
        .I2(mac_term_i_54_n_0),
        .I3(state[1]),
        .I4(s2_coeff_return[11]),
        .I5(state[0]),
        .O(mac_term_i_6_n_0));
  LUT6 #(
    .INIT(64'h000000002222E22E)) 
    mac_term_i_60
       (.I0(mac_term_i_164_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[1] ),
        .I4(mac_term_i_154_n_0),
        .I5(state[2]),
        .O(mac_term_i_60_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_600
       (.I0(\stage1_shift_reg[31]__0 [10]),
        .I1(\stage1_shift_reg[30]__0 [10]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [10]),
        .O(mac_term_i_600_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_601
       (.I0(\stage1_shift_reg[19]__0 [10]),
        .I1(\stage1_shift_reg[18]__0 [10]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [10]),
        .O(mac_term_i_601_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_602
       (.I0(\stage1_shift_reg[23]__0 [10]),
        .I1(\stage1_shift_reg[22]__0 [10]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [10]),
        .O(mac_term_i_602_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_603
       (.I0(\stage1_shift_reg[11]__0 [10]),
        .I1(\stage1_shift_reg[10]__0 [10]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [10]),
        .O(mac_term_i_603_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_604
       (.I0(\stage1_shift_reg[15]__0 [10]),
        .I1(\stage1_shift_reg[14]__0 [10]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [10]),
        .O(mac_term_i_604_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_605
       (.I0(\stage1_shift_reg[3]__0 [10]),
        .I1(\stage1_shift_reg[2]__0 [10]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [10]),
        .O(mac_term_i_605_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_606
       (.I0(\stage1_shift_reg[7]__0 [10]),
        .I1(\stage1_shift_reg[6]__0 [10]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [10]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [10]),
        .O(mac_term_i_606_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_607
       (.I0(\stage1_shift_reg[27]__0 [9]),
        .I1(\stage1_shift_reg[26]__0 [9]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [9]),
        .O(mac_term_i_607_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_608
       (.I0(\stage1_shift_reg[31]__0 [9]),
        .I1(\stage1_shift_reg[30]__0 [9]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [9]),
        .O(mac_term_i_608_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_609
       (.I0(\stage1_shift_reg[19]__0 [9]),
        .I1(\stage1_shift_reg[18]__0 [9]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [9]),
        .O(mac_term_i_609_n_0));
  LUT5 #(
    .INIT(32'hB8B8BB88)) 
    mac_term_i_61
       (.I0(mac_term_i_159_n_0),
        .I1(state[2]),
        .I2(tap_idx_reg_rep_n_7),
        .I3(tap_idx_reg_rep__0_n_7),
        .I4(sel),
        .O(mac_term_i_61_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_610
       (.I0(\stage1_shift_reg[23]__0 [9]),
        .I1(\stage1_shift_reg[22]__0 [9]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [9]),
        .O(mac_term_i_610_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_611
       (.I0(\stage1_shift_reg[11]__0 [9]),
        .I1(\stage1_shift_reg[10]__0 [9]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [9]),
        .O(mac_term_i_611_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_612
       (.I0(\stage1_shift_reg[15]__0 [9]),
        .I1(\stage1_shift_reg[14]__0 [9]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [9]),
        .O(mac_term_i_612_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_613
       (.I0(\stage1_shift_reg[3]__0 [9]),
        .I1(\stage1_shift_reg[2]__0 [9]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [9]),
        .O(mac_term_i_613_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_614
       (.I0(\stage1_shift_reg[7]__0 [9]),
        .I1(\stage1_shift_reg[6]__0 [9]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [9]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [9]),
        .O(mac_term_i_614_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_615
       (.I0(\stage1_shift_reg[27]__0 [8]),
        .I1(\stage1_shift_reg[26]__0 [8]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [8]),
        .O(mac_term_i_615_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_616
       (.I0(\stage1_shift_reg[31]__0 [8]),
        .I1(\stage1_shift_reg[30]__0 [8]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [8]),
        .O(mac_term_i_616_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_617
       (.I0(\stage1_shift_reg[19]__0 [8]),
        .I1(\stage1_shift_reg[18]__0 [8]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [8]),
        .O(mac_term_i_617_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_618
       (.I0(\stage1_shift_reg[23]__0 [8]),
        .I1(\stage1_shift_reg[22]__0 [8]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [8]),
        .O(mac_term_i_618_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_619
       (.I0(\stage1_shift_reg[11]__0 [8]),
        .I1(\stage1_shift_reg[10]__0 [8]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [8]),
        .O(mac_term_i_619_n_0));
  LUT6 #(
    .INIT(64'h00000000222E2E22)) 
    mac_term_i_62
       (.I0(mac_term_i_161_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(mac_term_i_154_n_0),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[2] ),
        .I5(state[2]),
        .O(mac_term_i_62_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_620
       (.I0(\stage1_shift_reg[15]__0 [8]),
        .I1(\stage1_shift_reg[14]__0 [8]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [8]),
        .O(mac_term_i_620_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_621
       (.I0(\stage1_shift_reg[3]__0 [8]),
        .I1(\stage1_shift_reg[2]__0 [8]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [8]),
        .O(mac_term_i_621_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_622
       (.I0(\stage1_shift_reg[7]__0 [8]),
        .I1(\stage1_shift_reg[6]__0 [8]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [8]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [8]),
        .O(mac_term_i_622_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_623
       (.I0(\stage1_shift_reg[27]__0 [7]),
        .I1(\stage1_shift_reg[26]__0 [7]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [7]),
        .O(mac_term_i_623_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_624
       (.I0(\stage1_shift_reg[31]__0 [7]),
        .I1(\stage1_shift_reg[30]__0 [7]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [7]),
        .O(mac_term_i_624_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_625
       (.I0(\stage1_shift_reg[19]__0 [7]),
        .I1(\stage1_shift_reg[18]__0 [7]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [7]),
        .O(mac_term_i_625_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_626
       (.I0(\stage1_shift_reg[23]__0 [7]),
        .I1(\stage1_shift_reg[22]__0 [7]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [7]),
        .O(mac_term_i_626_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_627
       (.I0(\stage1_shift_reg[11]__0 [7]),
        .I1(\stage1_shift_reg[10]__0 [7]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [7]),
        .O(mac_term_i_627_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_628
       (.I0(\stage1_shift_reg[15]__0 [7]),
        .I1(\stage1_shift_reg[14]__0 [7]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [7]),
        .O(mac_term_i_628_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_629
       (.I0(\stage1_shift_reg[3]__0 [7]),
        .I1(\stage1_shift_reg[2]__0 [7]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [7]),
        .O(mac_term_i_629_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    mac_term_i_63
       (.I0(tap_idx_reg_rep_n_8),
        .I1(tap_idx_reg_rep__0_n_8),
        .I2(sel),
        .O(s1_coeff_return[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_630
       (.I0(\stage1_shift_reg[7]__0 [7]),
        .I1(\stage1_shift_reg[6]__0 [7]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [7]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [7]),
        .O(mac_term_i_630_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_631
       (.I0(\stage1_shift_reg[27]__0 [6]),
        .I1(\stage1_shift_reg[26]__0 [6]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [6]),
        .O(mac_term_i_631_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_632
       (.I0(\stage1_shift_reg[31]__0 [6]),
        .I1(\stage1_shift_reg[30]__0 [6]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [6]),
        .O(mac_term_i_632_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_633
       (.I0(\stage1_shift_reg[19]__0 [6]),
        .I1(\stage1_shift_reg[18]__0 [6]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [6]),
        .O(mac_term_i_633_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_634
       (.I0(\stage1_shift_reg[23]__0 [6]),
        .I1(\stage1_shift_reg[22]__0 [6]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [6]),
        .O(mac_term_i_634_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_635
       (.I0(\stage1_shift_reg[11]__0 [6]),
        .I1(\stage1_shift_reg[10]__0 [6]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [6]),
        .O(mac_term_i_635_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_636
       (.I0(\stage1_shift_reg[15]__0 [6]),
        .I1(\stage1_shift_reg[14]__0 [6]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [6]),
        .O(mac_term_i_636_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_637
       (.I0(\stage1_shift_reg[3]__0 [6]),
        .I1(\stage1_shift_reg[2]__0 [6]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [6]),
        .O(mac_term_i_637_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_638
       (.I0(\stage1_shift_reg[7]__0 [6]),
        .I1(\stage1_shift_reg[6]__0 [6]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [6]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [6]),
        .O(mac_term_i_638_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_639
       (.I0(\stage1_shift_reg[27]__0 [5]),
        .I1(\stage1_shift_reg[26]__0 [5]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [5]),
        .O(mac_term_i_639_n_0));
  LUT6 #(
    .INIT(64'h222E2E2200000000)) 
    mac_term_i_64
       (.I0(mac_term_i_153_n_0),
        .I1(phase),
        .I2(mac_term_i_154_n_0),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[2] ),
        .I5(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_64_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_640
       (.I0(\stage1_shift_reg[31]__0 [5]),
        .I1(\stage1_shift_reg[30]__0 [5]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [5]),
        .O(mac_term_i_640_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_641
       (.I0(\stage1_shift_reg[19]__0 [5]),
        .I1(\stage1_shift_reg[18]__0 [5]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [5]),
        .O(mac_term_i_641_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_642
       (.I0(\stage1_shift_reg[23]__0 [5]),
        .I1(\stage1_shift_reg[22]__0 [5]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [5]),
        .O(mac_term_i_642_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_643
       (.I0(\stage1_shift_reg[11]__0 [5]),
        .I1(\stage1_shift_reg[10]__0 [5]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [5]),
        .O(mac_term_i_643_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_644
       (.I0(\stage1_shift_reg[15]__0 [5]),
        .I1(\stage1_shift_reg[14]__0 [5]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [5]),
        .O(mac_term_i_644_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_645
       (.I0(\stage1_shift_reg[3]__0 [5]),
        .I1(\stage1_shift_reg[2]__0 [5]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [5]),
        .O(mac_term_i_645_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_646
       (.I0(\stage1_shift_reg[7]__0 [5]),
        .I1(\stage1_shift_reg[6]__0 [5]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [5]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [5]),
        .O(mac_term_i_646_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_647
       (.I0(\stage1_shift_reg[27]__0 [4]),
        .I1(\stage1_shift_reg[26]__0 [4]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [4]),
        .O(mac_term_i_647_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_648
       (.I0(\stage1_shift_reg[31]__0 [4]),
        .I1(\stage1_shift_reg[30]__0 [4]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [4]),
        .O(mac_term_i_648_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_649
       (.I0(\stage1_shift_reg[19]__0 [4]),
        .I1(\stage1_shift_reg[18]__0 [4]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [4]),
        .O(mac_term_i_649_n_0));
  LUT6 #(
    .INIT(64'h3773377004400440)) 
    mac_term_i_65
       (.I0(mac_term_i_154_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(\tap_idx_reg_n_0_[2] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[1] ),
        .I5(mac_term_i_165_n_0),
        .O(s2_coeff_return[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_650
       (.I0(\stage1_shift_reg[23]__0 [4]),
        .I1(\stage1_shift_reg[22]__0 [4]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [4]),
        .O(mac_term_i_650_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_651
       (.I0(\stage1_shift_reg[11]__0 [4]),
        .I1(\stage1_shift_reg[10]__0 [4]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [4]),
        .O(mac_term_i_651_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_652
       (.I0(\stage1_shift_reg[15]__0 [4]),
        .I1(\stage1_shift_reg[14]__0 [4]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [4]),
        .O(mac_term_i_652_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_653
       (.I0(\stage1_shift_reg[3]__0 [4]),
        .I1(\stage1_shift_reg[2]__0 [4]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [4]),
        .O(mac_term_i_653_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_654
       (.I0(\stage1_shift_reg[7]__0 [4]),
        .I1(\stage1_shift_reg[6]__0 [4]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [4]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [4]),
        .O(mac_term_i_654_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_655
       (.I0(\stage1_shift_reg[27]__0 [3]),
        .I1(\stage1_shift_reg[26]__0 [3]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [3]),
        .O(mac_term_i_655_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_656
       (.I0(\stage1_shift_reg[31]__0 [3]),
        .I1(\stage1_shift_reg[30]__0 [3]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [3]),
        .O(mac_term_i_656_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_657
       (.I0(\stage1_shift_reg[19]__0 [3]),
        .I1(\stage1_shift_reg[18]__0 [3]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [3]),
        .O(mac_term_i_657_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_658
       (.I0(\stage1_shift_reg[23]__0 [3]),
        .I1(\stage1_shift_reg[22]__0 [3]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [3]),
        .O(mac_term_i_658_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_659
       (.I0(\stage1_shift_reg[11]__0 [3]),
        .I1(\stage1_shift_reg[10]__0 [3]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [3]),
        .O(mac_term_i_659_n_0));
  LUT5 #(
    .INIT(32'hB8B8BB88)) 
    mac_term_i_66
       (.I0(mac_term_i_166_n_0),
        .I1(state[2]),
        .I2(tap_idx_reg_rep_n_9),
        .I3(tap_idx_reg_rep__0_n_9),
        .I4(sel),
        .O(mac_term_i_66_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_660
       (.I0(\stage1_shift_reg[15]__0 [3]),
        .I1(\stage1_shift_reg[14]__0 [3]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [3]),
        .O(mac_term_i_660_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_661
       (.I0(\stage1_shift_reg[3]__0 [3]),
        .I1(\stage1_shift_reg[2]__0 [3]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [3]),
        .O(mac_term_i_661_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_662
       (.I0(\stage1_shift_reg[7]__0 [3]),
        .I1(\stage1_shift_reg[6]__0 [3]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [3]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [3]),
        .O(mac_term_i_662_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_663
       (.I0(\stage1_shift_reg[27]__0 [2]),
        .I1(\stage1_shift_reg[26]__0 [2]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [2]),
        .O(mac_term_i_663_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_664
       (.I0(\stage1_shift_reg[31]__0 [2]),
        .I1(\stage1_shift_reg[30]__0 [2]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [2]),
        .O(mac_term_i_664_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_665
       (.I0(\stage1_shift_reg[19]__0 [2]),
        .I1(\stage1_shift_reg[18]__0 [2]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [2]),
        .O(mac_term_i_665_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_666
       (.I0(\stage1_shift_reg[23]__0 [2]),
        .I1(\stage1_shift_reg[22]__0 [2]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [2]),
        .O(mac_term_i_666_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_667
       (.I0(\stage1_shift_reg[11]__0 [2]),
        .I1(\stage1_shift_reg[10]__0 [2]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [2]),
        .O(mac_term_i_667_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_668
       (.I0(\stage1_shift_reg[15]__0 [2]),
        .I1(\stage1_shift_reg[14]__0 [2]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [2]),
        .O(mac_term_i_668_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_669
       (.I0(\stage1_shift_reg[3]__0 [2]),
        .I1(\stage1_shift_reg[2]__0 [2]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [2]),
        .O(mac_term_i_669_n_0));
  LUT6 #(
    .INIT(64'h000000002222E22E)) 
    mac_term_i_67
       (.I0(mac_term_i_167_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[1] ),
        .I4(mac_term_i_154_n_0),
        .I5(state[2]),
        .O(mac_term_i_67_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_670
       (.I0(\stage1_shift_reg[7]__0 [2]),
        .I1(\stage1_shift_reg[6]__0 [2]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [2]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [2]),
        .O(mac_term_i_670_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_671
       (.I0(\stage1_shift_reg[27]__0 [1]),
        .I1(\stage1_shift_reg[26]__0 [1]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [1]),
        .O(mac_term_i_671_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_672
       (.I0(\stage1_shift_reg[31]__0 [1]),
        .I1(\stage1_shift_reg[30]__0 [1]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [1]),
        .O(mac_term_i_672_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_673
       (.I0(\stage1_shift_reg[19]__0 [1]),
        .I1(\stage1_shift_reg[18]__0 [1]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [1]),
        .O(mac_term_i_673_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_674
       (.I0(\stage1_shift_reg[23]__0 [1]),
        .I1(\stage1_shift_reg[22]__0 [1]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [1]),
        .O(mac_term_i_674_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_675
       (.I0(\stage1_shift_reg[11]__0 [1]),
        .I1(\stage1_shift_reg[10]__0 [1]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [1]),
        .O(mac_term_i_675_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_676
       (.I0(\stage1_shift_reg[15]__0 [1]),
        .I1(\stage1_shift_reg[14]__0 [1]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [1]),
        .O(mac_term_i_676_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_677
       (.I0(\stage1_shift_reg[3]__0 [1]),
        .I1(\stage1_shift_reg[2]__0 [1]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [1]),
        .O(mac_term_i_677_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_678
       (.I0(\stage1_shift_reg[7]__0 [1]),
        .I1(\stage1_shift_reg[6]__0 [1]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [1]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [1]),
        .O(mac_term_i_678_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_679
       (.I0(\stage1_shift_reg[27]__0 [0]),
        .I1(\stage1_shift_reg[26]__0 [0]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[25]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[24]__0 [0]),
        .O(mac_term_i_679_n_0));
  LUT5 #(
    .INIT(32'hB8B8BB88)) 
    mac_term_i_68
       (.I0(mac_term_i_168_n_0),
        .I1(state[2]),
        .I2(tap_idx_reg_rep_n_10),
        .I3(tap_idx_reg_rep__0_n_10),
        .I4(sel),
        .O(mac_term_i_68_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_680
       (.I0(\stage1_shift_reg[31]__0 [0]),
        .I1(\stage1_shift_reg[30]__0 [0]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[29]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[28]__0 [0]),
        .O(mac_term_i_680_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_681
       (.I0(\stage1_shift_reg[19]__0 [0]),
        .I1(\stage1_shift_reg[18]__0 [0]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[17]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[16]__0 [0]),
        .O(mac_term_i_681_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_682
       (.I0(\stage1_shift_reg[23]__0 [0]),
        .I1(\stage1_shift_reg[22]__0 [0]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[21]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[20]__0 [0]),
        .O(mac_term_i_682_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_683
       (.I0(\stage1_shift_reg[11]__0 [0]),
        .I1(\stage1_shift_reg[10]__0 [0]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[9]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[8]__0 [0]),
        .O(mac_term_i_683_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_684
       (.I0(\stage1_shift_reg[15]__0 [0]),
        .I1(\stage1_shift_reg[14]__0 [0]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[13]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[12]__0 [0]),
        .O(mac_term_i_684_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_685
       (.I0(\stage1_shift_reg[3]__0 [0]),
        .I1(\stage1_shift_reg[2]__0 [0]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[1]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[0]__0 [0]),
        .O(mac_term_i_685_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    mac_term_i_686
       (.I0(\stage1_shift_reg[7]__0 [0]),
        .I1(\stage1_shift_reg[6]__0 [0]),
        .I2(\tap_idx_reg[1]_rep_n_0 ),
        .I3(\stage1_shift_reg[5]__0 [0]),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\stage1_shift_reg[4]__0 [0]),
        .O(mac_term_i_686_n_0));
  LUT6 #(
    .INIT(64'h7444300000307444)) 
    mac_term_i_69
       (.I0(mac_term_i_154_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(mac_term_i_165_n_0),
        .I3(\tap_idx_reg_n_0_[1] ),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\tap_idx_reg_n_0_[2] ),
        .O(s2_coeff_return[5]));
  LUT6 #(
    .INIT(64'h33E200E200000000)) 
    mac_term_i_7
       (.I0(s1_coeff_return[10]),
        .I1(state[2]),
        .I2(mac_term_i_57_n_0),
        .I3(state[1]),
        .I4(s2_coeff_return[10]),
        .I5(state[0]),
        .O(mac_term_i_7_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    mac_term_i_70
       (.I0(tap_idx_reg_rep_n_11),
        .I1(tap_idx_reg_rep__0_n_11),
        .I2(sel),
        .O(s1_coeff_return[4]));
  LUT4 #(
    .INIT(16'h2E00)) 
    mac_term_i_71
       (.I0(mac_term_i_160_n_0),
        .I1(phase),
        .I2(mac_term_i_154_n_0),
        .I3(\tap_idx[6]_i_13_n_0 ),
        .O(mac_term_i_71_n_0));
  LUT6 #(
    .INIT(64'h4400440000440047)) 
    mac_term_i_72
       (.I0(mac_term_i_154_n_0),
        .I1(s2_sel_reg_n_0),
        .I2(mac_term_i_162_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\tap_idx_reg_n_0_[1] ),
        .O(s2_coeff_return[4]));
  LUT6 #(
    .INIT(64'h8F808F808F8F8080)) 
    mac_term_i_73
       (.I0(mac_term_i_169_n_0),
        .I1(\tap_idx[6]_i_13_n_0 ),
        .I2(state[2]),
        .I3(tap_idx_reg_rep_n_12),
        .I4(tap_idx_reg_rep__0_n_12),
        .I5(sel),
        .O(mac_term_i_73_n_0));
  LUT6 #(
    .INIT(64'h1004FFFF10040000)) 
    mac_term_i_74
       (.I0(mac_term_i_154_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(s2_sel_reg_n_0),
        .I5(mac_term_i_170_n_0),
        .O(s2_coeff_return[3]));
  LUT6 #(
    .INIT(64'h8F808F808F8F8080)) 
    mac_term_i_75
       (.I0(mac_term_i_171_n_0),
        .I1(\tap_idx[6]_i_13_n_0 ),
        .I2(state[2]),
        .I3(tap_idx_reg_rep_n_13),
        .I4(tap_idx_reg_rep__0_n_13),
        .I5(sel),
        .O(mac_term_i_75_n_0));
  LUT6 #(
    .INIT(64'h1554FFFF15540000)) 
    mac_term_i_76
       (.I0(mac_term_i_154_n_0),
        .I1(\tap_idx_reg_n_0_[1] ),
        .I2(\tap_idx_reg_n_0_[2] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(s2_sel_reg_n_0),
        .I5(mac_term_i_164_n_0),
        .O(s2_coeff_return[2]));
  LUT6 #(
    .INIT(64'h8F808F808F8F8080)) 
    mac_term_i_77
       (.I0(mac_term_i_172_n_0),
        .I1(\tap_idx[6]_i_13_n_0 ),
        .I2(state[2]),
        .I3(tap_idx_reg_rep_n_14),
        .I4(tap_idx_reg_rep__0_n_14),
        .I5(sel),
        .O(mac_term_i_77_n_0));
  LUT6 #(
    .INIT(64'h1004FFFF10040000)) 
    mac_term_i_78
       (.I0(mac_term_i_154_n_0),
        .I1(\tap_idx_reg_n_0_[1] ),
        .I2(\tap_idx_reg_n_0_[2] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(s2_sel_reg_n_0),
        .I5(mac_term_i_173_n_0),
        .O(s2_coeff_return[1]));
  LUT6 #(
    .INIT(64'h8F808F808F8F8080)) 
    mac_term_i_79
       (.I0(mac_term_i_174_n_0),
        .I1(\tap_idx[6]_i_13_n_0 ),
        .I2(state[2]),
        .I3(tap_idx_reg_rep_n_15),
        .I4(tap_idx_reg_rep__0_n_15),
        .I5(sel),
        .O(mac_term_i_79_n_0));
  LUT4 #(
    .INIT(16'hE200)) 
    mac_term_i_8
       (.I0(mac_term_i_59_n_0),
        .I1(state[1]),
        .I2(mac_term_i_60_n_0),
        .I3(state[0]),
        .O(mac_term_i_8_n_0));
  LUT6 #(
    .INIT(64'h5415FFFF54150000)) 
    mac_term_i_80
       (.I0(mac_term_i_154_n_0),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(s2_sel_reg_n_0),
        .I5(mac_term_i_175_n_0),
        .O(s2_coeff_return[0]));
  MUXF7 mac_term_i_81
       (.I0(mac_term_i_176_n_0),
        .I1(mac_term_i_177_n_0),
        .O(stage1_shift[23]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_82
       (.I0(\stage3_shift_reg[8]__0 [23]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_178_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_179_n_0),
        .O(stage3_shift[23]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_83
       (.I0(mac_term_i_180_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_181_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [23]),
        .I5(state[2]),
        .O(mac_term_i_83_n_0));
  MUXF7 mac_term_i_84
       (.I0(mac_term_i_182_n_0),
        .I1(mac_term_i_183_n_0),
        .O(stage1_shift[22]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_85
       (.I0(\stage3_shift_reg[8]__0 [22]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_184_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_185_n_0),
        .O(stage3_shift[22]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_86
       (.I0(mac_term_i_186_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_187_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [22]),
        .I5(state[2]),
        .O(mac_term_i_86_n_0));
  MUXF7 mac_term_i_87
       (.I0(mac_term_i_188_n_0),
        .I1(mac_term_i_189_n_0),
        .O(stage1_shift[21]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_88
       (.I0(\stage3_shift_reg[8]__0 [21]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_190_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_191_n_0),
        .O(stage3_shift[21]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_89
       (.I0(mac_term_i_192_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_193_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [21]),
        .I5(state[2]),
        .O(mac_term_i_89_n_0));
  LUT4 #(
    .INIT(16'hE200)) 
    mac_term_i_9
       (.I0(mac_term_i_61_n_0),
        .I1(state[1]),
        .I2(mac_term_i_62_n_0),
        .I3(state[0]),
        .O(mac_term_i_9_n_0));
  MUXF7 mac_term_i_90
       (.I0(mac_term_i_194_n_0),
        .I1(mac_term_i_195_n_0),
        .O(stage1_shift[20]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_91
       (.I0(\stage3_shift_reg[8]__0 [20]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_196_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_197_n_0),
        .O(stage3_shift[20]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_92
       (.I0(mac_term_i_198_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_199_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [20]),
        .I5(state[2]),
        .O(mac_term_i_92_n_0));
  MUXF7 mac_term_i_93
       (.I0(mac_term_i_200_n_0),
        .I1(mac_term_i_201_n_0),
        .O(stage1_shift[19]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_94
       (.I0(\stage3_shift_reg[8]__0 [19]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_202_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_203_n_0),
        .O(stage3_shift[19]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_95
       (.I0(mac_term_i_204_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_205_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [19]),
        .I5(state[2]),
        .O(mac_term_i_95_n_0));
  MUXF7 mac_term_i_96
       (.I0(mac_term_i_206_n_0),
        .I1(mac_term_i_207_n_0),
        .O(stage1_shift[18]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mac_term_i_97
       (.I0(\stage3_shift_reg[8]__0 [18]),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(mac_term_i_208_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(mac_term_i_209_n_0),
        .O(stage3_shift[18]));
  LUT6 #(
    .INIT(64'h00000000FFE200E2)) 
    mac_term_i_98
       (.I0(mac_term_i_210_n_0),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(mac_term_i_211_n_0),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\stage2_shift_reg[8]__0 [18]),
        .I5(state[2]),
        .O(mac_term_i_98_n_0));
  MUXF7 mac_term_i_99
       (.I0(mac_term_i_212_n_0),
        .I1(mac_term_i_213_n_0),
        .O(stage1_shift[17]),
        .S(\tap_idx_reg_n_0_[5] ));
  LUT4 #(
    .INIT(16'h2000)) 
    \pending_output[23]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state0),
        .O(pending_output));
  FDRE \pending_output_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[0]),
        .Q(\pending_output_reg_n_0_[0] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[10]),
        .Q(\pending_output_reg_n_0_[10] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[11]),
        .Q(\pending_output_reg_n_0_[11] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[12]),
        .Q(\pending_output_reg_n_0_[12] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[13]),
        .Q(\pending_output_reg_n_0_[13] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[14]),
        .Q(\pending_output_reg_n_0_[14] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[15]),
        .Q(\pending_output_reg_n_0_[15] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[16]),
        .Q(\pending_output_reg_n_0_[16] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[17]),
        .Q(\pending_output_reg_n_0_[17] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[18] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[18]),
        .Q(\pending_output_reg_n_0_[18] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[19] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[19]),
        .Q(\pending_output_reg_n_0_[19] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[1]),
        .Q(\pending_output_reg_n_0_[1] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[20] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[20]),
        .Q(\pending_output_reg_n_0_[20] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[21] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[21]),
        .Q(\pending_output_reg_n_0_[21] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[22] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[22]),
        .Q(\pending_output_reg_n_0_[22] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[23] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(\pending_stage1_sample[23]_i_2_n_0 ),
        .Q(\pending_output_reg_n_0_[23] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[2]),
        .Q(\pending_output_reg_n_0_[2] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[3]),
        .Q(\pending_output_reg_n_0_[3] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[4]),
        .Q(\pending_output_reg_n_0_[4] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[5]),
        .Q(\pending_output_reg_n_0_[5] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[6]),
        .Q(\pending_output_reg_n_0_[6] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[7]),
        .Q(\pending_output_reg_n_0_[7] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[8]),
        .Q(\pending_output_reg_n_0_[8] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_output_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_output),
        .D(quantize_acc_return[9]),
        .Q(\pending_output_reg_n_0_[9] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[0]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[1]_i_2_n_5 ),
        .O(quantize_acc_return[0]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[10]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[13]_i_2_n_7 ),
        .O(quantize_acc_return[10]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[11]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[13]_i_2_n_6 ),
        .O(quantize_acc_return[11]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[12]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[13]_i_2_n_5 ),
        .O(quantize_acc_return[12]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[13]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[13]_i_2_n_4 ),
        .O(quantize_acc_return[13]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[14]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[17]_i_2_n_7 ),
        .O(quantize_acc_return[14]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[15]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[17]_i_2_n_6 ),
        .O(quantize_acc_return[15]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[16]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[17]_i_2_n_5 ),
        .O(quantize_acc_return[16]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[17]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[17]_i_2_n_4 ),
        .O(quantize_acc_return[17]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[18]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[21]_i_2_n_7 ),
        .O(quantize_acc_return[18]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[19]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[21]_i_2_n_6 ),
        .O(quantize_acc_return[19]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[1]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[1]_i_2_n_4 ),
        .O(quantize_acc_return[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[1]_i_3 
       (.I0(acc_in[16]),
        .O(\pending_stage1_sample[1]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[20]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[21]_i_2_n_5 ),
        .O(quantize_acc_return[20]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[21]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[21]_i_2_n_4 ),
        .O(quantize_acc_return[21]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[22]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[23]_i_4_n_7 ),
        .O(quantize_acc_return[22]));
  LUT4 #(
    .INIT(16'h1000)) 
    \pending_stage1_sample[23]_i_1 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .I3(state03_out),
        .O(pending_stage1_sample));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_11 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_11_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_14 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_14_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_15 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_15_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_17 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_17_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_18 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_18_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_19 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'h0E)) 
    \pending_stage1_sample[23]_i_2 
       (.I0(\pending_stage1_sample_reg[23]_i_4_n_6 ),
        .I1(quantize_acc1),
        .I2(quantize_acc10_in),
        .O(\pending_stage1_sample[23]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_20 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_20_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_23 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_23_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_24 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_24_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_25 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_25_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_26 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_26_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_28 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_28_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_29 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_29_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_30 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \pending_stage1_sample[23]_i_31 
       (.I0(\pending_stage1_sample_reg[23]_i_12_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_12_n_6 ),
        .O(\pending_stage1_sample[23]_i_31_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pending_stage1_sample[23]_i_32 
       (.I0(\pending_stage1_sample_reg[23]_i_12_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_12_n_6 ),
        .O(\pending_stage1_sample[23]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \pending_stage1_sample[23]_i_34 
       (.I0(\pending_stage1_sample_reg[23]_i_12_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_12_n_6 ),
        .O(\pending_stage1_sample[23]_i_34_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_35 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_35_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_36 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_36_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_37 
       (.I0(quantize_acc20),
        .O(\pending_stage1_sample[23]_i_37_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \pending_stage1_sample[23]_i_38 
       (.I0(\pending_stage1_sample_reg[23]_i_12_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_12_n_6 ),
        .O(\pending_stage1_sample[23]_i_38_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \pending_stage1_sample[23]_i_39 
       (.I0(\pending_stage1_sample_reg[23]_i_21_n_5 ),
        .I1(\pending_stage1_sample_reg[23]_i_21_n_4 ),
        .O(\pending_stage1_sample[23]_i_39_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \pending_stage1_sample[23]_i_40 
       (.I0(\pending_stage1_sample_reg[23]_i_21_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_21_n_6 ),
        .O(\pending_stage1_sample[23]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \pending_stage1_sample[23]_i_41 
       (.I0(\pending_stage1_sample_reg[23]_i_4_n_5 ),
        .I1(\pending_stage1_sample_reg[23]_i_4_n_4 ),
        .O(\pending_stage1_sample[23]_i_41_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_42 
       (.I0(\pending_stage1_sample_reg[23]_i_4_n_6 ),
        .O(\pending_stage1_sample[23]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pending_stage1_sample[23]_i_43 
       (.I0(\pending_stage1_sample_reg[23]_i_21_n_5 ),
        .I1(\pending_stage1_sample_reg[23]_i_21_n_4 ),
        .O(\pending_stage1_sample[23]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pending_stage1_sample[23]_i_44 
       (.I0(\pending_stage1_sample_reg[23]_i_21_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_21_n_6 ),
        .O(\pending_stage1_sample[23]_i_44_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pending_stage1_sample[23]_i_45 
       (.I0(\pending_stage1_sample_reg[23]_i_4_n_5 ),
        .I1(\pending_stage1_sample_reg[23]_i_4_n_4 ),
        .O(\pending_stage1_sample[23]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \pending_stage1_sample[23]_i_46 
       (.I0(\pending_stage1_sample_reg[23]_i_4_n_6 ),
        .I1(\pending_stage1_sample_reg[23]_i_4_n_7 ),
        .O(\pending_stage1_sample[23]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \pending_stage1_sample[23]_i_47 
       (.I0(\pending_stage1_sample_reg[23]_i_21_n_5 ),
        .I1(\pending_stage1_sample_reg[23]_i_21_n_4 ),
        .O(\pending_stage1_sample[23]_i_47_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \pending_stage1_sample[23]_i_48 
       (.I0(\pending_stage1_sample_reg[23]_i_21_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_21_n_6 ),
        .O(\pending_stage1_sample[23]_i_48_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \pending_stage1_sample[23]_i_49 
       (.I0(\pending_stage1_sample_reg[23]_i_4_n_5 ),
        .I1(\pending_stage1_sample_reg[23]_i_4_n_4 ),
        .O(\pending_stage1_sample[23]_i_49_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \pending_stage1_sample[23]_i_50 
       (.I0(\pending_stage1_sample_reg[23]_i_21_n_5 ),
        .I1(\pending_stage1_sample_reg[23]_i_21_n_4 ),
        .O(\pending_stage1_sample[23]_i_50_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \pending_stage1_sample[23]_i_51 
       (.I0(\pending_stage1_sample_reg[23]_i_21_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_21_n_6 ),
        .O(\pending_stage1_sample[23]_i_51_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \pending_stage1_sample[23]_i_52 
       (.I0(\pending_stage1_sample_reg[23]_i_4_n_5 ),
        .I1(\pending_stage1_sample_reg[23]_i_4_n_4 ),
        .O(\pending_stage1_sample[23]_i_52_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \pending_stage1_sample[23]_i_53 
       (.I0(\pending_stage1_sample_reg[23]_i_4_n_7 ),
        .I1(\pending_stage1_sample_reg[23]_i_4_n_6 ),
        .O(\pending_stage1_sample[23]_i_53_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pending_stage1_sample[23]_i_7 
       (.I0(p_0_in0),
        .O(\pending_stage1_sample[23]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \pending_stage1_sample[23]_i_8 
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[4] ),
        .I2(\tap_idx_reg_n_0_[5] ),
        .O(\pending_stage1_sample[23]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h0120)) 
    \pending_stage1_sample[23]_i_9 
       (.I0(\tap_idx_reg_n_0_[0] ),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(sel),
        .I3(\tap_idx_reg_n_0_[1] ),
        .O(\pending_stage1_sample[23]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[2]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[5]_i_2_n_7 ),
        .O(quantize_acc_return[2]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[3]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[5]_i_2_n_6 ),
        .O(quantize_acc_return[3]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[4]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[5]_i_2_n_5 ),
        .O(quantize_acc_return[4]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[5]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[5]_i_2_n_4 ),
        .O(quantize_acc_return[5]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[6]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[9]_i_2_n_7 ),
        .O(quantize_acc_return[6]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[7]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[9]_i_2_n_6 ),
        .O(quantize_acc_return[7]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[8]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[9]_i_2_n_5 ),
        .O(quantize_acc_return[8]));
  LUT3 #(
    .INIT(8'hBA)) 
    \pending_stage1_sample[9]_i_1 
       (.I0(quantize_acc10_in),
        .I1(quantize_acc1),
        .I2(\pending_stage1_sample_reg[9]_i_2_n_4 ),
        .O(quantize_acc_return[9]));
  FDRE \pending_stage1_sample_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[0]),
        .Q(\pending_stage1_sample_reg_n_0_[0] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[10]),
        .Q(\pending_stage1_sample_reg_n_0_[10] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[11]),
        .Q(\pending_stage1_sample_reg_n_0_[11] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[12]),
        .Q(\pending_stage1_sample_reg_n_0_[12] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[13]),
        .Q(\pending_stage1_sample_reg_n_0_[13] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \pending_stage1_sample_reg[13]_i_2 
       (.CI(\pending_stage1_sample_reg[9]_i_2_n_0 ),
        .CO({\pending_stage1_sample_reg[13]_i_2_n_0 ,\NLW_pending_stage1_sample_reg[13]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pending_stage1_sample_reg[13]_i_2_n_4 ,\pending_stage1_sample_reg[13]_i_2_n_5 ,\pending_stage1_sample_reg[13]_i_2_n_6 ,\pending_stage1_sample_reg[13]_i_2_n_7 }),
        .S(acc_in[30:27]));
  FDRE \pending_stage1_sample_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[14]),
        .Q(\pending_stage1_sample_reg_n_0_[14] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[15]),
        .Q(\pending_stage1_sample_reg_n_0_[15] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[16]),
        .Q(\pending_stage1_sample_reg_n_0_[16] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[17]),
        .Q(\pending_stage1_sample_reg_n_0_[17] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \pending_stage1_sample_reg[17]_i_2 
       (.CI(\pending_stage1_sample_reg[13]_i_2_n_0 ),
        .CO({\pending_stage1_sample_reg[17]_i_2_n_0 ,\NLW_pending_stage1_sample_reg[17]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pending_stage1_sample_reg[17]_i_2_n_4 ,\pending_stage1_sample_reg[17]_i_2_n_5 ,\pending_stage1_sample_reg[17]_i_2_n_6 ,\pending_stage1_sample_reg[17]_i_2_n_7 }),
        .S(acc_in[34:31]));
  FDRE \pending_stage1_sample_reg[18] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[18]),
        .Q(\pending_stage1_sample_reg_n_0_[18] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[19] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[19]),
        .Q(\pending_stage1_sample_reg_n_0_[19] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[1]),
        .Q(\pending_stage1_sample_reg_n_0_[1] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \pending_stage1_sample_reg[1]_i_2 
       (.CI(1'b0),
        .CO({\pending_stage1_sample_reg[1]_i_2_n_0 ,\NLW_pending_stage1_sample_reg[1]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,acc_in[16],1'b0}),
        .O({\pending_stage1_sample_reg[1]_i_2_n_4 ,\pending_stage1_sample_reg[1]_i_2_n_5 ,\NLW_pending_stage1_sample_reg[1]_i_2_O_UNCONNECTED [1:0]}),
        .S({acc_in[18:17],\pending_stage1_sample[1]_i_3_n_0 ,acc_in[15]}));
  FDRE \pending_stage1_sample_reg[20] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[20]),
        .Q(\pending_stage1_sample_reg_n_0_[20] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[21] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[21]),
        .Q(\pending_stage1_sample_reg_n_0_[21] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \pending_stage1_sample_reg[21]_i_2 
       (.CI(\pending_stage1_sample_reg[17]_i_2_n_0 ),
        .CO({\pending_stage1_sample_reg[21]_i_2_n_0 ,\NLW_pending_stage1_sample_reg[21]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pending_stage1_sample_reg[21]_i_2_n_4 ,\pending_stage1_sample_reg[21]_i_2_n_5 ,\pending_stage1_sample_reg[21]_i_2_n_6 ,\pending_stage1_sample_reg[21]_i_2_n_7 }),
        .S(acc_in[38:35]));
  FDRE \pending_stage1_sample_reg[22] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[22]),
        .Q(\pending_stage1_sample_reg_n_0_[22] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[23] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(\pending_stage1_sample[23]_i_2_n_0 ),
        .Q(\pending_stage1_sample_reg_n_0_[23] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \pending_stage1_sample_reg[23]_i_10 
       (.CI(\pending_stage1_sample_reg[23]_i_16_n_0 ),
        .CO({\pending_stage1_sample_reg[23]_i_10_n_0 ,\NLW_pending_stage1_sample_reg[23]_i_10_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\pending_stage1_sample[23]_i_17_n_0 ,\pending_stage1_sample[23]_i_18_n_0 ,\pending_stage1_sample[23]_i_19_n_0 ,\pending_stage1_sample[23]_i_20_n_0 }),
        .O(\NLW_pending_stage1_sample_reg[23]_i_10_O_UNCONNECTED [3:0]),
        .S({quantize_acc20,quantize_acc20,quantize_acc20,quantize_acc20}));
  CARRY4 \pending_stage1_sample_reg[23]_i_12 
       (.CI(\pending_stage1_sample_reg[23]_i_21_n_0 ),
        .CO(\NLW_pending_stage1_sample_reg[23]_i_12_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_pending_stage1_sample_reg[23]_i_12_O_UNCONNECTED [3],quantize_acc20,\pending_stage1_sample_reg[23]_i_12_n_6 ,\pending_stage1_sample_reg[23]_i_12_n_7 }),
        .S({1'b0,acc_in[49:47]}));
  CARRY4 \pending_stage1_sample_reg[23]_i_13 
       (.CI(\pending_stage1_sample_reg[23]_i_22_n_0 ),
        .CO({\pending_stage1_sample_reg[23]_i_13_n_0 ,\NLW_pending_stage1_sample_reg[23]_i_13_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({quantize_acc20,quantize_acc20,quantize_acc20,quantize_acc20}),
        .O(\NLW_pending_stage1_sample_reg[23]_i_13_O_UNCONNECTED [3:0]),
        .S({\pending_stage1_sample[23]_i_23_n_0 ,\pending_stage1_sample[23]_i_24_n_0 ,\pending_stage1_sample[23]_i_25_n_0 ,\pending_stage1_sample[23]_i_26_n_0 }));
  CARRY4 \pending_stage1_sample_reg[23]_i_16 
       (.CI(\pending_stage1_sample_reg[23]_i_27_n_0 ),
        .CO({\pending_stage1_sample_reg[23]_i_16_n_0 ,\NLW_pending_stage1_sample_reg[23]_i_16_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\pending_stage1_sample[23]_i_28_n_0 ,\pending_stage1_sample[23]_i_29_n_0 ,\pending_stage1_sample[23]_i_30_n_0 ,\pending_stage1_sample[23]_i_31_n_0 }),
        .O(\NLW_pending_stage1_sample_reg[23]_i_16_O_UNCONNECTED [3:0]),
        .S({quantize_acc20,quantize_acc20,quantize_acc20,\pending_stage1_sample[23]_i_32_n_0 }));
  CARRY4 \pending_stage1_sample_reg[23]_i_21 
       (.CI(\pending_stage1_sample_reg[23]_i_4_n_0 ),
        .CO({\pending_stage1_sample_reg[23]_i_21_n_0 ,\NLW_pending_stage1_sample_reg[23]_i_21_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pending_stage1_sample_reg[23]_i_21_n_4 ,\pending_stage1_sample_reg[23]_i_21_n_5 ,\pending_stage1_sample_reg[23]_i_21_n_6 ,\pending_stage1_sample_reg[23]_i_21_n_7 }),
        .S(acc_in[46:43]));
  CARRY4 \pending_stage1_sample_reg[23]_i_22 
       (.CI(\pending_stage1_sample_reg[23]_i_33_n_0 ),
        .CO({\pending_stage1_sample_reg[23]_i_22_n_0 ,\NLW_pending_stage1_sample_reg[23]_i_22_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({quantize_acc20,quantize_acc20,quantize_acc20,\pending_stage1_sample[23]_i_34_n_0 }),
        .O(\NLW_pending_stage1_sample_reg[23]_i_22_O_UNCONNECTED [3:0]),
        .S({\pending_stage1_sample[23]_i_35_n_0 ,\pending_stage1_sample[23]_i_36_n_0 ,\pending_stage1_sample[23]_i_37_n_0 ,\pending_stage1_sample[23]_i_38_n_0 }));
  CARRY4 \pending_stage1_sample_reg[23]_i_27 
       (.CI(1'b0),
        .CO({\pending_stage1_sample_reg[23]_i_27_n_0 ,\NLW_pending_stage1_sample_reg[23]_i_27_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\pending_stage1_sample[23]_i_39_n_0 ,\pending_stage1_sample[23]_i_40_n_0 ,\pending_stage1_sample[23]_i_41_n_0 ,\pending_stage1_sample[23]_i_42_n_0 }),
        .O(\NLW_pending_stage1_sample_reg[23]_i_27_O_UNCONNECTED [3:0]),
        .S({\pending_stage1_sample[23]_i_43_n_0 ,\pending_stage1_sample[23]_i_44_n_0 ,\pending_stage1_sample[23]_i_45_n_0 ,\pending_stage1_sample[23]_i_46_n_0 }));
  CARRY4 \pending_stage1_sample_reg[23]_i_3 
       (.CI(1'b0),
        .CO({\NLW_pending_stage1_sample_reg[23]_i_3_CO_UNCONNECTED [3],state03_out,\NLW_pending_stage1_sample_reg[23]_i_3_CO_UNCONNECTED [1:0]}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_pending_stage1_sample_reg[23]_i_3_O_UNCONNECTED [3:0]),
        .S({1'b0,\pending_stage1_sample[23]_i_7_n_0 ,\pending_stage1_sample[23]_i_8_n_0 ,\pending_stage1_sample[23]_i_9_n_0 }));
  CARRY4 \pending_stage1_sample_reg[23]_i_33 
       (.CI(1'b0),
        .CO({\pending_stage1_sample_reg[23]_i_33_n_0 ,\NLW_pending_stage1_sample_reg[23]_i_33_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({\pending_stage1_sample[23]_i_47_n_0 ,\pending_stage1_sample[23]_i_48_n_0 ,\pending_stage1_sample[23]_i_49_n_0 ,\pending_stage1_sample_reg[23]_i_4_n_6 }),
        .O(\NLW_pending_stage1_sample_reg[23]_i_33_O_UNCONNECTED [3:0]),
        .S({\pending_stage1_sample[23]_i_50_n_0 ,\pending_stage1_sample[23]_i_51_n_0 ,\pending_stage1_sample[23]_i_52_n_0 ,\pending_stage1_sample[23]_i_53_n_0 }));
  CARRY4 \pending_stage1_sample_reg[23]_i_4 
       (.CI(\pending_stage1_sample_reg[21]_i_2_n_0 ),
        .CO({\pending_stage1_sample_reg[23]_i_4_n_0 ,\NLW_pending_stage1_sample_reg[23]_i_4_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pending_stage1_sample_reg[23]_i_4_n_4 ,\pending_stage1_sample_reg[23]_i_4_n_5 ,\pending_stage1_sample_reg[23]_i_4_n_6 ,\pending_stage1_sample_reg[23]_i_4_n_7 }),
        .S(acc_in[42:39]));
  CARRY4 \pending_stage1_sample_reg[23]_i_5 
       (.CI(\pending_stage1_sample_reg[23]_i_10_n_0 ),
        .CO({\NLW_pending_stage1_sample_reg[23]_i_5_CO_UNCONNECTED [3:2],quantize_acc1,\NLW_pending_stage1_sample_reg[23]_i_5_CO_UNCONNECTED [0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\pending_stage1_sample[23]_i_11_n_0 }),
        .O(\NLW_pending_stage1_sample_reg[23]_i_5_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,quantize_acc20,quantize_acc20}));
  CARRY4 \pending_stage1_sample_reg[23]_i_6 
       (.CI(\pending_stage1_sample_reg[23]_i_13_n_0 ),
        .CO({\NLW_pending_stage1_sample_reg[23]_i_6_CO_UNCONNECTED [3:2],quantize_acc10_in,\NLW_pending_stage1_sample_reg[23]_i_6_CO_UNCONNECTED [0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,quantize_acc20}),
        .O(\NLW_pending_stage1_sample_reg[23]_i_6_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,\pending_stage1_sample[23]_i_14_n_0 ,\pending_stage1_sample[23]_i_15_n_0 }));
  FDRE \pending_stage1_sample_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[2]),
        .Q(\pending_stage1_sample_reg_n_0_[2] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[3]),
        .Q(\pending_stage1_sample_reg_n_0_[3] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[4]),
        .Q(\pending_stage1_sample_reg_n_0_[4] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[5]),
        .Q(\pending_stage1_sample_reg_n_0_[5] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \pending_stage1_sample_reg[5]_i_2 
       (.CI(\pending_stage1_sample_reg[1]_i_2_n_0 ),
        .CO({\pending_stage1_sample_reg[5]_i_2_n_0 ,\NLW_pending_stage1_sample_reg[5]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pending_stage1_sample_reg[5]_i_2_n_4 ,\pending_stage1_sample_reg[5]_i_2_n_5 ,\pending_stage1_sample_reg[5]_i_2_n_6 ,\pending_stage1_sample_reg[5]_i_2_n_7 }),
        .S(acc_in[22:19]));
  FDRE \pending_stage1_sample_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[6]),
        .Q(\pending_stage1_sample_reg_n_0_[6] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[7]),
        .Q(\pending_stage1_sample_reg_n_0_[7] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[8]),
        .Q(\pending_stage1_sample_reg_n_0_[8] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage1_sample_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage1_sample),
        .D(quantize_acc_return[9]),
        .Q(\pending_stage1_sample_reg_n_0_[9] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \pending_stage1_sample_reg[9]_i_2 
       (.CI(\pending_stage1_sample_reg[5]_i_2_n_0 ),
        .CO({\pending_stage1_sample_reg[9]_i_2_n_0 ,\NLW_pending_stage1_sample_reg[9]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pending_stage1_sample_reg[9]_i_2_n_4 ,\pending_stage1_sample_reg[9]_i_2_n_5 ,\pending_stage1_sample_reg[9]_i_2_n_6 ,\pending_stage1_sample_reg[9]_i_2_n_7 }),
        .S(acc_in[26:23]));
  LUT4 #(
    .INIT(16'h2000)) 
    \pending_stage2_sample[23]_i_1 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[2]),
        .I2(state[0]),
        .I3(state[1]),
        .O(pending_stage2_sample));
  LUT6 #(
    .INIT(64'h0000000080000002)) 
    \pending_stage2_sample[23]_i_2 
       (.I0(\pending_stage2_sample[23]_i_3_n_0 ),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(s2_sel_reg_n_0),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[1] ),
        .I5(p_0_in0),
        .O(\pending_stage2_sample[23]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0006)) 
    \pending_stage2_sample[23]_i_3 
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(s2_sel_reg_n_0),
        .I2(\tap_idx_reg_n_0_[5] ),
        .I3(\tap_idx_reg_n_0_[4] ),
        .O(\pending_stage2_sample[23]_i_3_n_0 ));
  FDRE \pending_stage2_sample_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[0]),
        .Q(\pending_stage2_sample_reg_n_0_[0] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[10] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[10]),
        .Q(\pending_stage2_sample_reg_n_0_[10] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[11] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[11]),
        .Q(\pending_stage2_sample_reg_n_0_[11] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[12] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[12]),
        .Q(\pending_stage2_sample_reg_n_0_[12] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[13] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[13]),
        .Q(\pending_stage2_sample_reg_n_0_[13] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[14] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[14]),
        .Q(\pending_stage2_sample_reg_n_0_[14] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[15] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[15]),
        .Q(\pending_stage2_sample_reg_n_0_[15] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[16] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[16]),
        .Q(\pending_stage2_sample_reg_n_0_[16] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[17] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[17]),
        .Q(\pending_stage2_sample_reg_n_0_[17] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[18] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[18]),
        .Q(\pending_stage2_sample_reg_n_0_[18] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[19] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[19]),
        .Q(\pending_stage2_sample_reg_n_0_[19] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[1]),
        .Q(\pending_stage2_sample_reg_n_0_[1] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[20] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[20]),
        .Q(\pending_stage2_sample_reg_n_0_[20] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[21] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[21]),
        .Q(\pending_stage2_sample_reg_n_0_[21] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[22] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[22]),
        .Q(\pending_stage2_sample_reg_n_0_[22] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[23] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(\pending_stage1_sample[23]_i_2_n_0 ),
        .Q(\pending_stage2_sample_reg_n_0_[23] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[2]),
        .Q(\pending_stage2_sample_reg_n_0_[2] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[3]),
        .Q(\pending_stage2_sample_reg_n_0_[3] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[4]),
        .Q(\pending_stage2_sample_reg_n_0_[4] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[5]),
        .Q(\pending_stage2_sample_reg_n_0_[5] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[6]),
        .Q(\pending_stage2_sample_reg_n_0_[6] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[7] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[7]),
        .Q(\pending_stage2_sample_reg_n_0_[7] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[8] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[8]),
        .Q(\pending_stage2_sample_reg_n_0_[8] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \pending_stage2_sample_reg[9] 
       (.C(clk_IBUF_BUFG),
        .CE(pending_stage2_sample),
        .D(quantize_acc_return[9]),
        .Q(\pending_stage2_sample_reg_n_0_[9] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_idx[0]_i_1 
       (.I0(state[1]),
        .I1(phase),
        .O(phase_idx[0]));
  LUT3 #(
    .INIT(8'h60)) 
    \phase_idx[1]_i_1 
       (.I0(phase),
        .I1(phase__0[1]),
        .I2(state[1]),
        .O(phase_idx[1]));
  LUT4 #(
    .INIT(16'h7800)) 
    \phase_idx[2]_i_1 
       (.I0(phase),
        .I1(phase__0[1]),
        .I2(phase__0[2]),
        .I3(state[1]),
        .O(phase_idx[2]));
  LUT5 #(
    .INIT(32'h7F800000)) 
    \phase_idx[3]_i_1 
       (.I0(phase__0[1]),
        .I1(phase),
        .I2(phase__0[2]),
        .I3(phase__0[3]),
        .I4(state[1]),
        .O(phase_idx[3]));
  LUT6 #(
    .INIT(64'h7FFF800000000000)) 
    \phase_idx[4]_i_1 
       (.I0(phase__0[3]),
        .I1(phase__0[1]),
        .I2(phase),
        .I3(phase__0[2]),
        .I4(phase__0[4]),
        .I5(state[1]),
        .O(phase_idx[4]));
  LUT3 #(
    .INIT(8'h60)) 
    \phase_idx[5]_i_1 
       (.I0(\phase_idx[6]_i_3_n_0 ),
        .I1(phase__0[5]),
        .I2(state[1]),
        .O(phase_idx[5]));
  LUT5 #(
    .INIT(32'h55101110)) 
    \phase_idx[6]_i_1 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(din_valid_IBUF),
        .I3(state[2]),
        .I4(\tap_idx[6]_i_4_n_0 ),
        .O(\phase_idx[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h7800)) 
    \phase_idx[6]_i_2 
       (.I0(\phase_idx[6]_i_3_n_0 ),
        .I1(phase__0[5]),
        .I2(phase__0[6]),
        .I3(state[1]),
        .O(phase_idx[6]));
  LUT5 #(
    .INIT(32'h80000000)) 
    \phase_idx[6]_i_3 
       (.I0(phase__0[4]),
        .I1(phase__0[2]),
        .I2(phase),
        .I3(phase__0[1]),
        .I4(phase__0[3]),
        .O(\phase_idx[6]_i_3_n_0 ));
  FDRE \phase_idx_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\phase_idx[6]_i_1_n_0 ),
        .D(phase_idx[0]),
        .Q(phase),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \phase_idx_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\phase_idx[6]_i_1_n_0 ),
        .D(phase_idx[1]),
        .Q(phase__0[1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \phase_idx_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\phase_idx[6]_i_1_n_0 ),
        .D(phase_idx[2]),
        .Q(phase__0[2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \phase_idx_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\phase_idx[6]_i_1_n_0 ),
        .D(phase_idx[3]),
        .Q(phase__0[3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \phase_idx_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\phase_idx[6]_i_1_n_0 ),
        .D(phase_idx[4]),
        .Q(phase__0[4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \phase_idx_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\phase_idx[6]_i_1_n_0 ),
        .D(phase_idx[5]),
        .Q(phase__0[5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \phase_idx_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\phase_idx[6]_i_1_n_0 ),
        .D(phase_idx[6]),
        .Q(phase__0[6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  IBUF rst_n_IBUF_inst
       (.I(rst_n),
        .O(rst_n_IBUF));
  LUT5 #(
    .INIT(32'hABA80000)) 
    s1_sel_i_1
       (.I0(sel),
        .I1(s1_sel_i_2_n_0),
        .I2(state[0]),
        .I3(state[2]),
        .I4(rst_n_IBUF),
        .O(s1_sel_i_1_n_0));
  LUT6 #(
    .INIT(64'hEFFFFF00EFFFFFFF)) 
    s1_sel_i_2
       (.I0(\tap_idx[6]_i_4_n_0 ),
        .I1(sel),
        .I2(s2_sel_reg_n_0),
        .I3(state[1]),
        .I4(state[2]),
        .I5(din_valid_IBUF),
        .O(s1_sel_i_2_n_0));
  FDRE s1_sel_reg
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(s1_sel_i_1_n_0),
        .Q(sel),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    s2_sel_i_1
       (.I0(s2_sel_i_2_n_0),
        .I1(rst_n_IBUF),
        .O(s2_sel_i_1_n_0));
  LUT6 #(
    .INIT(64'hFAFA0040FBFB0040)) 
    s2_sel_i_2
       (.I0(state[0]),
        .I1(state[1]),
        .I2(state[2]),
        .I3(\tap_idx[6]_i_4_n_0 ),
        .I4(s2_sel_reg_n_0),
        .I5(din_valid_IBUF),
        .O(s2_sel_i_2_n_0));
  FDRE s2_sel_reg
       (.C(clk_IBUF_BUFG),
        .CE(1'b1),
        .D(s2_sel_i_1_n_0),
        .Q(s2_sel_reg_n_0),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0010)) 
    \stage1_shift[0][23]_i_1 
       (.I0(state[0]),
        .I1(state[2]),
        .I2(din_valid_IBUF),
        .I3(state[1]),
        .O(\stage1_shift[0][23]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[0]),
        .Q(\stage1_shift_reg[0]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[10]),
        .Q(\stage1_shift_reg[0]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[11]),
        .Q(\stage1_shift_reg[0]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[12]),
        .Q(\stage1_shift_reg[0]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[13]),
        .Q(\stage1_shift_reg[0]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[14]),
        .Q(\stage1_shift_reg[0]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[15]),
        .Q(\stage1_shift_reg[0]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[16]),
        .Q(\stage1_shift_reg[0]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[17]),
        .Q(\stage1_shift_reg[0]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[18]),
        .Q(\stage1_shift_reg[0]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[19]),
        .Q(\stage1_shift_reg[0]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[1]),
        .Q(\stage1_shift_reg[0]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[20]),
        .Q(\stage1_shift_reg[0]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[21]),
        .Q(\stage1_shift_reg[0]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[22]),
        .Q(\stage1_shift_reg[0]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[23]),
        .Q(\stage1_shift_reg[0]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[2]),
        .Q(\stage1_shift_reg[0]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[3]),
        .Q(\stage1_shift_reg[0]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[4]),
        .Q(\stage1_shift_reg[0]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[5]),
        .Q(\stage1_shift_reg[0]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[6]),
        .Q(\stage1_shift_reg[0]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[7]),
        .Q(\stage1_shift_reg[0]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[8]),
        .Q(\stage1_shift_reg[0]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[0][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(din_IBUF[9]),
        .Q(\stage1_shift_reg[0]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [0]),
        .Q(\stage1_shift_reg[10]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [10]),
        .Q(\stage1_shift_reg[10]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [11]),
        .Q(\stage1_shift_reg[10]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [12]),
        .Q(\stage1_shift_reg[10]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [13]),
        .Q(\stage1_shift_reg[10]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [14]),
        .Q(\stage1_shift_reg[10]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [15]),
        .Q(\stage1_shift_reg[10]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [16]),
        .Q(\stage1_shift_reg[10]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [17]),
        .Q(\stage1_shift_reg[10]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [18]),
        .Q(\stage1_shift_reg[10]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [19]),
        .Q(\stage1_shift_reg[10]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [1]),
        .Q(\stage1_shift_reg[10]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [20]),
        .Q(\stage1_shift_reg[10]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [21]),
        .Q(\stage1_shift_reg[10]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [22]),
        .Q(\stage1_shift_reg[10]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [23]),
        .Q(\stage1_shift_reg[10]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [2]),
        .Q(\stage1_shift_reg[10]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [3]),
        .Q(\stage1_shift_reg[10]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [4]),
        .Q(\stage1_shift_reg[10]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [5]),
        .Q(\stage1_shift_reg[10]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [6]),
        .Q(\stage1_shift_reg[10]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [7]),
        .Q(\stage1_shift_reg[10]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [8]),
        .Q(\stage1_shift_reg[10]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[10][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[9]__0 [9]),
        .Q(\stage1_shift_reg[10]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [0]),
        .Q(\stage1_shift_reg[11]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [10]),
        .Q(\stage1_shift_reg[11]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [11]),
        .Q(\stage1_shift_reg[11]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [12]),
        .Q(\stage1_shift_reg[11]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [13]),
        .Q(\stage1_shift_reg[11]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [14]),
        .Q(\stage1_shift_reg[11]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [15]),
        .Q(\stage1_shift_reg[11]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [16]),
        .Q(\stage1_shift_reg[11]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [17]),
        .Q(\stage1_shift_reg[11]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [18]),
        .Q(\stage1_shift_reg[11]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [19]),
        .Q(\stage1_shift_reg[11]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [1]),
        .Q(\stage1_shift_reg[11]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [20]),
        .Q(\stage1_shift_reg[11]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [21]),
        .Q(\stage1_shift_reg[11]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [22]),
        .Q(\stage1_shift_reg[11]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [23]),
        .Q(\stage1_shift_reg[11]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [2]),
        .Q(\stage1_shift_reg[11]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [3]),
        .Q(\stage1_shift_reg[11]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [4]),
        .Q(\stage1_shift_reg[11]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [5]),
        .Q(\stage1_shift_reg[11]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [6]),
        .Q(\stage1_shift_reg[11]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [7]),
        .Q(\stage1_shift_reg[11]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [8]),
        .Q(\stage1_shift_reg[11]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[11][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[10]__0 [9]),
        .Q(\stage1_shift_reg[11]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [0]),
        .Q(\stage1_shift_reg[12]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [10]),
        .Q(\stage1_shift_reg[12]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [11]),
        .Q(\stage1_shift_reg[12]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [12]),
        .Q(\stage1_shift_reg[12]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [13]),
        .Q(\stage1_shift_reg[12]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [14]),
        .Q(\stage1_shift_reg[12]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [15]),
        .Q(\stage1_shift_reg[12]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [16]),
        .Q(\stage1_shift_reg[12]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [17]),
        .Q(\stage1_shift_reg[12]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [18]),
        .Q(\stage1_shift_reg[12]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [19]),
        .Q(\stage1_shift_reg[12]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [1]),
        .Q(\stage1_shift_reg[12]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [20]),
        .Q(\stage1_shift_reg[12]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [21]),
        .Q(\stage1_shift_reg[12]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [22]),
        .Q(\stage1_shift_reg[12]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [23]),
        .Q(\stage1_shift_reg[12]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [2]),
        .Q(\stage1_shift_reg[12]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [3]),
        .Q(\stage1_shift_reg[12]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [4]),
        .Q(\stage1_shift_reg[12]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [5]),
        .Q(\stage1_shift_reg[12]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [6]),
        .Q(\stage1_shift_reg[12]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [7]),
        .Q(\stage1_shift_reg[12]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [8]),
        .Q(\stage1_shift_reg[12]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[12][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[11]__0 [9]),
        .Q(\stage1_shift_reg[12]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [0]),
        .Q(\stage1_shift_reg[13]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [10]),
        .Q(\stage1_shift_reg[13]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [11]),
        .Q(\stage1_shift_reg[13]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [12]),
        .Q(\stage1_shift_reg[13]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [13]),
        .Q(\stage1_shift_reg[13]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [14]),
        .Q(\stage1_shift_reg[13]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [15]),
        .Q(\stage1_shift_reg[13]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [16]),
        .Q(\stage1_shift_reg[13]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [17]),
        .Q(\stage1_shift_reg[13]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [18]),
        .Q(\stage1_shift_reg[13]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [19]),
        .Q(\stage1_shift_reg[13]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [1]),
        .Q(\stage1_shift_reg[13]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [20]),
        .Q(\stage1_shift_reg[13]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [21]),
        .Q(\stage1_shift_reg[13]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [22]),
        .Q(\stage1_shift_reg[13]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [23]),
        .Q(\stage1_shift_reg[13]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [2]),
        .Q(\stage1_shift_reg[13]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [3]),
        .Q(\stage1_shift_reg[13]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [4]),
        .Q(\stage1_shift_reg[13]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [5]),
        .Q(\stage1_shift_reg[13]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [6]),
        .Q(\stage1_shift_reg[13]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [7]),
        .Q(\stage1_shift_reg[13]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [8]),
        .Q(\stage1_shift_reg[13]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[13][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[12]__0 [9]),
        .Q(\stage1_shift_reg[13]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [0]),
        .Q(\stage1_shift_reg[14]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [10]),
        .Q(\stage1_shift_reg[14]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [11]),
        .Q(\stage1_shift_reg[14]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [12]),
        .Q(\stage1_shift_reg[14]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [13]),
        .Q(\stage1_shift_reg[14]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [14]),
        .Q(\stage1_shift_reg[14]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [15]),
        .Q(\stage1_shift_reg[14]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [16]),
        .Q(\stage1_shift_reg[14]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [17]),
        .Q(\stage1_shift_reg[14]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [18]),
        .Q(\stage1_shift_reg[14]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [19]),
        .Q(\stage1_shift_reg[14]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [1]),
        .Q(\stage1_shift_reg[14]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [20]),
        .Q(\stage1_shift_reg[14]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [21]),
        .Q(\stage1_shift_reg[14]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [22]),
        .Q(\stage1_shift_reg[14]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [23]),
        .Q(\stage1_shift_reg[14]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [2]),
        .Q(\stage1_shift_reg[14]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [3]),
        .Q(\stage1_shift_reg[14]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [4]),
        .Q(\stage1_shift_reg[14]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [5]),
        .Q(\stage1_shift_reg[14]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [6]),
        .Q(\stage1_shift_reg[14]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [7]),
        .Q(\stage1_shift_reg[14]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [8]),
        .Q(\stage1_shift_reg[14]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[14][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[13]__0 [9]),
        .Q(\stage1_shift_reg[14]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [0]),
        .Q(\stage1_shift_reg[15]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [10]),
        .Q(\stage1_shift_reg[15]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [11]),
        .Q(\stage1_shift_reg[15]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [12]),
        .Q(\stage1_shift_reg[15]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [13]),
        .Q(\stage1_shift_reg[15]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [14]),
        .Q(\stage1_shift_reg[15]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [15]),
        .Q(\stage1_shift_reg[15]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [16]),
        .Q(\stage1_shift_reg[15]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [17]),
        .Q(\stage1_shift_reg[15]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [18]),
        .Q(\stage1_shift_reg[15]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [19]),
        .Q(\stage1_shift_reg[15]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [1]),
        .Q(\stage1_shift_reg[15]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [20]),
        .Q(\stage1_shift_reg[15]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [21]),
        .Q(\stage1_shift_reg[15]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [22]),
        .Q(\stage1_shift_reg[15]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [23]),
        .Q(\stage1_shift_reg[15]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [2]),
        .Q(\stage1_shift_reg[15]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [3]),
        .Q(\stage1_shift_reg[15]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [4]),
        .Q(\stage1_shift_reg[15]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [5]),
        .Q(\stage1_shift_reg[15]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [6]),
        .Q(\stage1_shift_reg[15]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [7]),
        .Q(\stage1_shift_reg[15]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [8]),
        .Q(\stage1_shift_reg[15]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[15][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[14]__0 [9]),
        .Q(\stage1_shift_reg[15]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [0]),
        .Q(\stage1_shift_reg[16]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [10]),
        .Q(\stage1_shift_reg[16]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [11]),
        .Q(\stage1_shift_reg[16]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [12]),
        .Q(\stage1_shift_reg[16]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [13]),
        .Q(\stage1_shift_reg[16]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [14]),
        .Q(\stage1_shift_reg[16]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [15]),
        .Q(\stage1_shift_reg[16]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [16]),
        .Q(\stage1_shift_reg[16]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [17]),
        .Q(\stage1_shift_reg[16]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [18]),
        .Q(\stage1_shift_reg[16]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [19]),
        .Q(\stage1_shift_reg[16]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [1]),
        .Q(\stage1_shift_reg[16]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [20]),
        .Q(\stage1_shift_reg[16]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [21]),
        .Q(\stage1_shift_reg[16]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [22]),
        .Q(\stage1_shift_reg[16]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [23]),
        .Q(\stage1_shift_reg[16]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [2]),
        .Q(\stage1_shift_reg[16]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [3]),
        .Q(\stage1_shift_reg[16]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [4]),
        .Q(\stage1_shift_reg[16]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [5]),
        .Q(\stage1_shift_reg[16]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [6]),
        .Q(\stage1_shift_reg[16]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [7]),
        .Q(\stage1_shift_reg[16]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [8]),
        .Q(\stage1_shift_reg[16]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[16][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[15]__0 [9]),
        .Q(\stage1_shift_reg[16]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [0]),
        .Q(\stage1_shift_reg[17]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [10]),
        .Q(\stage1_shift_reg[17]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [11]),
        .Q(\stage1_shift_reg[17]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [12]),
        .Q(\stage1_shift_reg[17]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [13]),
        .Q(\stage1_shift_reg[17]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [14]),
        .Q(\stage1_shift_reg[17]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [15]),
        .Q(\stage1_shift_reg[17]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [16]),
        .Q(\stage1_shift_reg[17]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [17]),
        .Q(\stage1_shift_reg[17]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [18]),
        .Q(\stage1_shift_reg[17]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [19]),
        .Q(\stage1_shift_reg[17]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [1]),
        .Q(\stage1_shift_reg[17]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [20]),
        .Q(\stage1_shift_reg[17]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [21]),
        .Q(\stage1_shift_reg[17]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [22]),
        .Q(\stage1_shift_reg[17]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [23]),
        .Q(\stage1_shift_reg[17]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [2]),
        .Q(\stage1_shift_reg[17]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [3]),
        .Q(\stage1_shift_reg[17]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [4]),
        .Q(\stage1_shift_reg[17]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [5]),
        .Q(\stage1_shift_reg[17]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [6]),
        .Q(\stage1_shift_reg[17]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [7]),
        .Q(\stage1_shift_reg[17]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [8]),
        .Q(\stage1_shift_reg[17]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[17][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[16]__0 [9]),
        .Q(\stage1_shift_reg[17]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [0]),
        .Q(\stage1_shift_reg[18]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [10]),
        .Q(\stage1_shift_reg[18]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [11]),
        .Q(\stage1_shift_reg[18]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [12]),
        .Q(\stage1_shift_reg[18]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [13]),
        .Q(\stage1_shift_reg[18]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [14]),
        .Q(\stage1_shift_reg[18]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [15]),
        .Q(\stage1_shift_reg[18]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [16]),
        .Q(\stage1_shift_reg[18]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [17]),
        .Q(\stage1_shift_reg[18]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [18]),
        .Q(\stage1_shift_reg[18]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [19]),
        .Q(\stage1_shift_reg[18]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [1]),
        .Q(\stage1_shift_reg[18]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [20]),
        .Q(\stage1_shift_reg[18]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [21]),
        .Q(\stage1_shift_reg[18]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [22]),
        .Q(\stage1_shift_reg[18]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [23]),
        .Q(\stage1_shift_reg[18]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [2]),
        .Q(\stage1_shift_reg[18]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [3]),
        .Q(\stage1_shift_reg[18]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [4]),
        .Q(\stage1_shift_reg[18]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [5]),
        .Q(\stage1_shift_reg[18]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [6]),
        .Q(\stage1_shift_reg[18]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [7]),
        .Q(\stage1_shift_reg[18]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [8]),
        .Q(\stage1_shift_reg[18]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[18][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[17]__0 [9]),
        .Q(\stage1_shift_reg[18]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [0]),
        .Q(\stage1_shift_reg[19]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [10]),
        .Q(\stage1_shift_reg[19]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [11]),
        .Q(\stage1_shift_reg[19]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [12]),
        .Q(\stage1_shift_reg[19]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [13]),
        .Q(\stage1_shift_reg[19]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [14]),
        .Q(\stage1_shift_reg[19]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [15]),
        .Q(\stage1_shift_reg[19]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [16]),
        .Q(\stage1_shift_reg[19]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [17]),
        .Q(\stage1_shift_reg[19]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [18]),
        .Q(\stage1_shift_reg[19]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [19]),
        .Q(\stage1_shift_reg[19]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [1]),
        .Q(\stage1_shift_reg[19]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [20]),
        .Q(\stage1_shift_reg[19]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [21]),
        .Q(\stage1_shift_reg[19]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [22]),
        .Q(\stage1_shift_reg[19]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [23]),
        .Q(\stage1_shift_reg[19]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [2]),
        .Q(\stage1_shift_reg[19]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [3]),
        .Q(\stage1_shift_reg[19]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [4]),
        .Q(\stage1_shift_reg[19]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [5]),
        .Q(\stage1_shift_reg[19]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [6]),
        .Q(\stage1_shift_reg[19]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [7]),
        .Q(\stage1_shift_reg[19]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [8]),
        .Q(\stage1_shift_reg[19]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[19][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[18]__0 [9]),
        .Q(\stage1_shift_reg[19]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [0]),
        .Q(\stage1_shift_reg[1]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [10]),
        .Q(\stage1_shift_reg[1]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [11]),
        .Q(\stage1_shift_reg[1]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [12]),
        .Q(\stage1_shift_reg[1]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [13]),
        .Q(\stage1_shift_reg[1]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [14]),
        .Q(\stage1_shift_reg[1]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [15]),
        .Q(\stage1_shift_reg[1]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [16]),
        .Q(\stage1_shift_reg[1]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [17]),
        .Q(\stage1_shift_reg[1]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [18]),
        .Q(\stage1_shift_reg[1]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [19]),
        .Q(\stage1_shift_reg[1]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [1]),
        .Q(\stage1_shift_reg[1]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [20]),
        .Q(\stage1_shift_reg[1]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [21]),
        .Q(\stage1_shift_reg[1]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [22]),
        .Q(\stage1_shift_reg[1]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [23]),
        .Q(\stage1_shift_reg[1]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [2]),
        .Q(\stage1_shift_reg[1]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [3]),
        .Q(\stage1_shift_reg[1]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [4]),
        .Q(\stage1_shift_reg[1]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [5]),
        .Q(\stage1_shift_reg[1]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [6]),
        .Q(\stage1_shift_reg[1]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [7]),
        .Q(\stage1_shift_reg[1]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [8]),
        .Q(\stage1_shift_reg[1]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[1][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[0]__0 [9]),
        .Q(\stage1_shift_reg[1]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [0]),
        .Q(\stage1_shift_reg[20]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [10]),
        .Q(\stage1_shift_reg[20]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [11]),
        .Q(\stage1_shift_reg[20]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [12]),
        .Q(\stage1_shift_reg[20]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [13]),
        .Q(\stage1_shift_reg[20]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [14]),
        .Q(\stage1_shift_reg[20]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [15]),
        .Q(\stage1_shift_reg[20]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [16]),
        .Q(\stage1_shift_reg[20]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [17]),
        .Q(\stage1_shift_reg[20]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [18]),
        .Q(\stage1_shift_reg[20]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [19]),
        .Q(\stage1_shift_reg[20]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [1]),
        .Q(\stage1_shift_reg[20]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [20]),
        .Q(\stage1_shift_reg[20]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [21]),
        .Q(\stage1_shift_reg[20]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [22]),
        .Q(\stage1_shift_reg[20]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [23]),
        .Q(\stage1_shift_reg[20]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [2]),
        .Q(\stage1_shift_reg[20]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [3]),
        .Q(\stage1_shift_reg[20]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [4]),
        .Q(\stage1_shift_reg[20]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [5]),
        .Q(\stage1_shift_reg[20]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [6]),
        .Q(\stage1_shift_reg[20]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [7]),
        .Q(\stage1_shift_reg[20]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [8]),
        .Q(\stage1_shift_reg[20]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[20][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[19]__0 [9]),
        .Q(\stage1_shift_reg[20]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [0]),
        .Q(\stage1_shift_reg[21]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [10]),
        .Q(\stage1_shift_reg[21]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [11]),
        .Q(\stage1_shift_reg[21]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [12]),
        .Q(\stage1_shift_reg[21]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [13]),
        .Q(\stage1_shift_reg[21]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [14]),
        .Q(\stage1_shift_reg[21]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [15]),
        .Q(\stage1_shift_reg[21]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [16]),
        .Q(\stage1_shift_reg[21]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [17]),
        .Q(\stage1_shift_reg[21]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [18]),
        .Q(\stage1_shift_reg[21]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [19]),
        .Q(\stage1_shift_reg[21]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [1]),
        .Q(\stage1_shift_reg[21]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [20]),
        .Q(\stage1_shift_reg[21]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [21]),
        .Q(\stage1_shift_reg[21]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [22]),
        .Q(\stage1_shift_reg[21]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [23]),
        .Q(\stage1_shift_reg[21]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [2]),
        .Q(\stage1_shift_reg[21]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [3]),
        .Q(\stage1_shift_reg[21]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [4]),
        .Q(\stage1_shift_reg[21]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [5]),
        .Q(\stage1_shift_reg[21]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [6]),
        .Q(\stage1_shift_reg[21]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [7]),
        .Q(\stage1_shift_reg[21]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [8]),
        .Q(\stage1_shift_reg[21]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[21][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[20]__0 [9]),
        .Q(\stage1_shift_reg[21]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [0]),
        .Q(\stage1_shift_reg[22]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [10]),
        .Q(\stage1_shift_reg[22]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [11]),
        .Q(\stage1_shift_reg[22]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [12]),
        .Q(\stage1_shift_reg[22]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [13]),
        .Q(\stage1_shift_reg[22]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [14]),
        .Q(\stage1_shift_reg[22]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [15]),
        .Q(\stage1_shift_reg[22]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [16]),
        .Q(\stage1_shift_reg[22]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [17]),
        .Q(\stage1_shift_reg[22]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [18]),
        .Q(\stage1_shift_reg[22]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [19]),
        .Q(\stage1_shift_reg[22]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [1]),
        .Q(\stage1_shift_reg[22]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [20]),
        .Q(\stage1_shift_reg[22]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [21]),
        .Q(\stage1_shift_reg[22]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [22]),
        .Q(\stage1_shift_reg[22]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [23]),
        .Q(\stage1_shift_reg[22]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [2]),
        .Q(\stage1_shift_reg[22]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [3]),
        .Q(\stage1_shift_reg[22]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [4]),
        .Q(\stage1_shift_reg[22]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [5]),
        .Q(\stage1_shift_reg[22]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [6]),
        .Q(\stage1_shift_reg[22]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [7]),
        .Q(\stage1_shift_reg[22]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [8]),
        .Q(\stage1_shift_reg[22]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[22][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[21]__0 [9]),
        .Q(\stage1_shift_reg[22]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [0]),
        .Q(\stage1_shift_reg[23]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [10]),
        .Q(\stage1_shift_reg[23]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [11]),
        .Q(\stage1_shift_reg[23]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [12]),
        .Q(\stage1_shift_reg[23]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [13]),
        .Q(\stage1_shift_reg[23]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [14]),
        .Q(\stage1_shift_reg[23]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [15]),
        .Q(\stage1_shift_reg[23]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [16]),
        .Q(\stage1_shift_reg[23]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [17]),
        .Q(\stage1_shift_reg[23]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [18]),
        .Q(\stage1_shift_reg[23]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [19]),
        .Q(\stage1_shift_reg[23]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [1]),
        .Q(\stage1_shift_reg[23]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [20]),
        .Q(\stage1_shift_reg[23]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [21]),
        .Q(\stage1_shift_reg[23]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [22]),
        .Q(\stage1_shift_reg[23]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [23]),
        .Q(\stage1_shift_reg[23]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [2]),
        .Q(\stage1_shift_reg[23]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [3]),
        .Q(\stage1_shift_reg[23]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [4]),
        .Q(\stage1_shift_reg[23]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [5]),
        .Q(\stage1_shift_reg[23]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [6]),
        .Q(\stage1_shift_reg[23]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [7]),
        .Q(\stage1_shift_reg[23]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [8]),
        .Q(\stage1_shift_reg[23]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[23][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[22]__0 [9]),
        .Q(\stage1_shift_reg[23]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [0]),
        .Q(\stage1_shift_reg[24]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [10]),
        .Q(\stage1_shift_reg[24]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [11]),
        .Q(\stage1_shift_reg[24]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [12]),
        .Q(\stage1_shift_reg[24]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [13]),
        .Q(\stage1_shift_reg[24]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [14]),
        .Q(\stage1_shift_reg[24]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [15]),
        .Q(\stage1_shift_reg[24]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [16]),
        .Q(\stage1_shift_reg[24]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [17]),
        .Q(\stage1_shift_reg[24]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [18]),
        .Q(\stage1_shift_reg[24]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [19]),
        .Q(\stage1_shift_reg[24]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [1]),
        .Q(\stage1_shift_reg[24]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [20]),
        .Q(\stage1_shift_reg[24]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [21]),
        .Q(\stage1_shift_reg[24]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [22]),
        .Q(\stage1_shift_reg[24]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [23]),
        .Q(\stage1_shift_reg[24]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [2]),
        .Q(\stage1_shift_reg[24]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [3]),
        .Q(\stage1_shift_reg[24]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [4]),
        .Q(\stage1_shift_reg[24]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [5]),
        .Q(\stage1_shift_reg[24]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [6]),
        .Q(\stage1_shift_reg[24]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [7]),
        .Q(\stage1_shift_reg[24]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [8]),
        .Q(\stage1_shift_reg[24]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[24][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[23]__0 [9]),
        .Q(\stage1_shift_reg[24]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [0]),
        .Q(\stage1_shift_reg[25]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [10]),
        .Q(\stage1_shift_reg[25]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [11]),
        .Q(\stage1_shift_reg[25]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [12]),
        .Q(\stage1_shift_reg[25]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [13]),
        .Q(\stage1_shift_reg[25]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [14]),
        .Q(\stage1_shift_reg[25]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [15]),
        .Q(\stage1_shift_reg[25]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [16]),
        .Q(\stage1_shift_reg[25]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [17]),
        .Q(\stage1_shift_reg[25]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [18]),
        .Q(\stage1_shift_reg[25]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [19]),
        .Q(\stage1_shift_reg[25]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [1]),
        .Q(\stage1_shift_reg[25]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [20]),
        .Q(\stage1_shift_reg[25]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [21]),
        .Q(\stage1_shift_reg[25]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [22]),
        .Q(\stage1_shift_reg[25]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [23]),
        .Q(\stage1_shift_reg[25]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [2]),
        .Q(\stage1_shift_reg[25]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [3]),
        .Q(\stage1_shift_reg[25]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [4]),
        .Q(\stage1_shift_reg[25]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [5]),
        .Q(\stage1_shift_reg[25]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [6]),
        .Q(\stage1_shift_reg[25]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [7]),
        .Q(\stage1_shift_reg[25]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [8]),
        .Q(\stage1_shift_reg[25]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[25][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[24]__0 [9]),
        .Q(\stage1_shift_reg[25]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [0]),
        .Q(\stage1_shift_reg[26]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [10]),
        .Q(\stage1_shift_reg[26]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [11]),
        .Q(\stage1_shift_reg[26]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [12]),
        .Q(\stage1_shift_reg[26]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [13]),
        .Q(\stage1_shift_reg[26]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [14]),
        .Q(\stage1_shift_reg[26]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [15]),
        .Q(\stage1_shift_reg[26]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [16]),
        .Q(\stage1_shift_reg[26]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [17]),
        .Q(\stage1_shift_reg[26]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [18]),
        .Q(\stage1_shift_reg[26]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [19]),
        .Q(\stage1_shift_reg[26]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [1]),
        .Q(\stage1_shift_reg[26]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [20]),
        .Q(\stage1_shift_reg[26]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [21]),
        .Q(\stage1_shift_reg[26]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [22]),
        .Q(\stage1_shift_reg[26]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [23]),
        .Q(\stage1_shift_reg[26]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [2]),
        .Q(\stage1_shift_reg[26]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [3]),
        .Q(\stage1_shift_reg[26]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [4]),
        .Q(\stage1_shift_reg[26]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [5]),
        .Q(\stage1_shift_reg[26]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [6]),
        .Q(\stage1_shift_reg[26]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [7]),
        .Q(\stage1_shift_reg[26]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [8]),
        .Q(\stage1_shift_reg[26]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[26][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[25]__0 [9]),
        .Q(\stage1_shift_reg[26]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [0]),
        .Q(\stage1_shift_reg[27]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [10]),
        .Q(\stage1_shift_reg[27]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [11]),
        .Q(\stage1_shift_reg[27]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [12]),
        .Q(\stage1_shift_reg[27]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [13]),
        .Q(\stage1_shift_reg[27]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [14]),
        .Q(\stage1_shift_reg[27]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [15]),
        .Q(\stage1_shift_reg[27]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [16]),
        .Q(\stage1_shift_reg[27]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [17]),
        .Q(\stage1_shift_reg[27]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [18]),
        .Q(\stage1_shift_reg[27]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [19]),
        .Q(\stage1_shift_reg[27]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [1]),
        .Q(\stage1_shift_reg[27]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [20]),
        .Q(\stage1_shift_reg[27]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [21]),
        .Q(\stage1_shift_reg[27]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [22]),
        .Q(\stage1_shift_reg[27]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [23]),
        .Q(\stage1_shift_reg[27]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [2]),
        .Q(\stage1_shift_reg[27]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [3]),
        .Q(\stage1_shift_reg[27]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [4]),
        .Q(\stage1_shift_reg[27]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [5]),
        .Q(\stage1_shift_reg[27]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [6]),
        .Q(\stage1_shift_reg[27]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [7]),
        .Q(\stage1_shift_reg[27]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [8]),
        .Q(\stage1_shift_reg[27]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[27][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[26]__0 [9]),
        .Q(\stage1_shift_reg[27]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [0]),
        .Q(\stage1_shift_reg[28]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [10]),
        .Q(\stage1_shift_reg[28]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [11]),
        .Q(\stage1_shift_reg[28]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [12]),
        .Q(\stage1_shift_reg[28]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [13]),
        .Q(\stage1_shift_reg[28]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [14]),
        .Q(\stage1_shift_reg[28]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [15]),
        .Q(\stage1_shift_reg[28]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [16]),
        .Q(\stage1_shift_reg[28]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [17]),
        .Q(\stage1_shift_reg[28]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [18]),
        .Q(\stage1_shift_reg[28]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [19]),
        .Q(\stage1_shift_reg[28]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [1]),
        .Q(\stage1_shift_reg[28]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [20]),
        .Q(\stage1_shift_reg[28]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [21]),
        .Q(\stage1_shift_reg[28]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [22]),
        .Q(\stage1_shift_reg[28]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [23]),
        .Q(\stage1_shift_reg[28]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [2]),
        .Q(\stage1_shift_reg[28]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [3]),
        .Q(\stage1_shift_reg[28]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [4]),
        .Q(\stage1_shift_reg[28]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [5]),
        .Q(\stage1_shift_reg[28]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [6]),
        .Q(\stage1_shift_reg[28]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [7]),
        .Q(\stage1_shift_reg[28]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [8]),
        .Q(\stage1_shift_reg[28]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[28][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[27]__0 [9]),
        .Q(\stage1_shift_reg[28]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [0]),
        .Q(\stage1_shift_reg[29]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [10]),
        .Q(\stage1_shift_reg[29]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [11]),
        .Q(\stage1_shift_reg[29]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [12]),
        .Q(\stage1_shift_reg[29]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [13]),
        .Q(\stage1_shift_reg[29]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [14]),
        .Q(\stage1_shift_reg[29]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [15]),
        .Q(\stage1_shift_reg[29]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [16]),
        .Q(\stage1_shift_reg[29]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [17]),
        .Q(\stage1_shift_reg[29]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [18]),
        .Q(\stage1_shift_reg[29]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [19]),
        .Q(\stage1_shift_reg[29]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [1]),
        .Q(\stage1_shift_reg[29]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [20]),
        .Q(\stage1_shift_reg[29]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [21]),
        .Q(\stage1_shift_reg[29]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [22]),
        .Q(\stage1_shift_reg[29]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [23]),
        .Q(\stage1_shift_reg[29]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [2]),
        .Q(\stage1_shift_reg[29]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [3]),
        .Q(\stage1_shift_reg[29]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [4]),
        .Q(\stage1_shift_reg[29]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [5]),
        .Q(\stage1_shift_reg[29]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [6]),
        .Q(\stage1_shift_reg[29]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [7]),
        .Q(\stage1_shift_reg[29]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [8]),
        .Q(\stage1_shift_reg[29]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[29][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[28]__0 [9]),
        .Q(\stage1_shift_reg[29]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [0]),
        .Q(\stage1_shift_reg[2]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [10]),
        .Q(\stage1_shift_reg[2]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [11]),
        .Q(\stage1_shift_reg[2]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [12]),
        .Q(\stage1_shift_reg[2]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [13]),
        .Q(\stage1_shift_reg[2]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [14]),
        .Q(\stage1_shift_reg[2]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [15]),
        .Q(\stage1_shift_reg[2]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [16]),
        .Q(\stage1_shift_reg[2]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [17]),
        .Q(\stage1_shift_reg[2]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [18]),
        .Q(\stage1_shift_reg[2]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [19]),
        .Q(\stage1_shift_reg[2]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [1]),
        .Q(\stage1_shift_reg[2]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [20]),
        .Q(\stage1_shift_reg[2]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [21]),
        .Q(\stage1_shift_reg[2]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [22]),
        .Q(\stage1_shift_reg[2]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [23]),
        .Q(\stage1_shift_reg[2]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [2]),
        .Q(\stage1_shift_reg[2]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [3]),
        .Q(\stage1_shift_reg[2]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [4]),
        .Q(\stage1_shift_reg[2]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [5]),
        .Q(\stage1_shift_reg[2]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [6]),
        .Q(\stage1_shift_reg[2]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [7]),
        .Q(\stage1_shift_reg[2]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [8]),
        .Q(\stage1_shift_reg[2]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[2][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[1]__0 [9]),
        .Q(\stage1_shift_reg[2]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [0]),
        .Q(\stage1_shift_reg[30]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [10]),
        .Q(\stage1_shift_reg[30]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [11]),
        .Q(\stage1_shift_reg[30]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [12]),
        .Q(\stage1_shift_reg[30]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [13]),
        .Q(\stage1_shift_reg[30]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [14]),
        .Q(\stage1_shift_reg[30]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [15]),
        .Q(\stage1_shift_reg[30]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [16]),
        .Q(\stage1_shift_reg[30]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [17]),
        .Q(\stage1_shift_reg[30]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [18]),
        .Q(\stage1_shift_reg[30]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [19]),
        .Q(\stage1_shift_reg[30]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [1]),
        .Q(\stage1_shift_reg[30]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [20]),
        .Q(\stage1_shift_reg[30]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [21]),
        .Q(\stage1_shift_reg[30]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [22]),
        .Q(\stage1_shift_reg[30]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [23]),
        .Q(\stage1_shift_reg[30]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [2]),
        .Q(\stage1_shift_reg[30]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [3]),
        .Q(\stage1_shift_reg[30]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [4]),
        .Q(\stage1_shift_reg[30]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [5]),
        .Q(\stage1_shift_reg[30]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [6]),
        .Q(\stage1_shift_reg[30]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [7]),
        .Q(\stage1_shift_reg[30]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [8]),
        .Q(\stage1_shift_reg[30]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[30][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[29]__0 [9]),
        .Q(\stage1_shift_reg[30]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [0]),
        .Q(\stage1_shift_reg[31]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [10]),
        .Q(\stage1_shift_reg[31]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [11]),
        .Q(\stage1_shift_reg[31]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [12]),
        .Q(\stage1_shift_reg[31]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [13]),
        .Q(\stage1_shift_reg[31]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [14]),
        .Q(\stage1_shift_reg[31]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [15]),
        .Q(\stage1_shift_reg[31]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [16]),
        .Q(\stage1_shift_reg[31]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [17]),
        .Q(\stage1_shift_reg[31]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [18]),
        .Q(\stage1_shift_reg[31]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [19]),
        .Q(\stage1_shift_reg[31]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [1]),
        .Q(\stage1_shift_reg[31]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [20]),
        .Q(\stage1_shift_reg[31]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [21]),
        .Q(\stage1_shift_reg[31]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [22]),
        .Q(\stage1_shift_reg[31]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [23]),
        .Q(\stage1_shift_reg[31]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [2]),
        .Q(\stage1_shift_reg[31]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [3]),
        .Q(\stage1_shift_reg[31]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [4]),
        .Q(\stage1_shift_reg[31]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [5]),
        .Q(\stage1_shift_reg[31]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [6]),
        .Q(\stage1_shift_reg[31]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [7]),
        .Q(\stage1_shift_reg[31]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [8]),
        .Q(\stage1_shift_reg[31]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[31][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[30]__0 [9]),
        .Q(\stage1_shift_reg[31]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [0]),
        .Q(\stage1_shift_reg[32]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [10]),
        .Q(\stage1_shift_reg[32]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [11]),
        .Q(\stage1_shift_reg[32]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [12]),
        .Q(\stage1_shift_reg[32]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [13]),
        .Q(\stage1_shift_reg[32]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [14]),
        .Q(\stage1_shift_reg[32]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [15]),
        .Q(\stage1_shift_reg[32]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [16]),
        .Q(\stage1_shift_reg[32]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [17]),
        .Q(\stage1_shift_reg[32]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [18]),
        .Q(\stage1_shift_reg[32]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [19]),
        .Q(\stage1_shift_reg[32]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [1]),
        .Q(\stage1_shift_reg[32]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [20]),
        .Q(\stage1_shift_reg[32]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [21]),
        .Q(\stage1_shift_reg[32]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [22]),
        .Q(\stage1_shift_reg[32]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [23]),
        .Q(\stage1_shift_reg[32]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [2]),
        .Q(\stage1_shift_reg[32]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [3]),
        .Q(\stage1_shift_reg[32]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [4]),
        .Q(\stage1_shift_reg[32]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [5]),
        .Q(\stage1_shift_reg[32]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [6]),
        .Q(\stage1_shift_reg[32]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [7]),
        .Q(\stage1_shift_reg[32]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [8]),
        .Q(\stage1_shift_reg[32]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[32][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[31]__0 [9]),
        .Q(\stage1_shift_reg[32]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [0]),
        .Q(\stage1_shift_reg[33]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [10]),
        .Q(\stage1_shift_reg[33]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [11]),
        .Q(\stage1_shift_reg[33]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [12]),
        .Q(\stage1_shift_reg[33]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [13]),
        .Q(\stage1_shift_reg[33]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [14]),
        .Q(\stage1_shift_reg[33]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [15]),
        .Q(\stage1_shift_reg[33]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [16]),
        .Q(\stage1_shift_reg[33]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [17]),
        .Q(\stage1_shift_reg[33]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [18]),
        .Q(\stage1_shift_reg[33]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [19]),
        .Q(\stage1_shift_reg[33]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [1]),
        .Q(\stage1_shift_reg[33]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [20]),
        .Q(\stage1_shift_reg[33]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [21]),
        .Q(\stage1_shift_reg[33]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [22]),
        .Q(\stage1_shift_reg[33]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [23]),
        .Q(\stage1_shift_reg[33]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [2]),
        .Q(\stage1_shift_reg[33]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [3]),
        .Q(\stage1_shift_reg[33]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [4]),
        .Q(\stage1_shift_reg[33]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [5]),
        .Q(\stage1_shift_reg[33]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [6]),
        .Q(\stage1_shift_reg[33]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [7]),
        .Q(\stage1_shift_reg[33]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [8]),
        .Q(\stage1_shift_reg[33]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[33][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[32]__0 [9]),
        .Q(\stage1_shift_reg[33]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [0]),
        .Q(\stage1_shift_reg[34]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [10]),
        .Q(\stage1_shift_reg[34]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [11]),
        .Q(\stage1_shift_reg[34]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [12]),
        .Q(\stage1_shift_reg[34]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [13]),
        .Q(\stage1_shift_reg[34]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [14]),
        .Q(\stage1_shift_reg[34]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [15]),
        .Q(\stage1_shift_reg[34]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [16]),
        .Q(\stage1_shift_reg[34]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [17]),
        .Q(\stage1_shift_reg[34]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [18]),
        .Q(\stage1_shift_reg[34]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [19]),
        .Q(\stage1_shift_reg[34]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [1]),
        .Q(\stage1_shift_reg[34]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [20]),
        .Q(\stage1_shift_reg[34]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [21]),
        .Q(\stage1_shift_reg[34]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [22]),
        .Q(\stage1_shift_reg[34]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [23]),
        .Q(\stage1_shift_reg[34]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [2]),
        .Q(\stage1_shift_reg[34]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [3]),
        .Q(\stage1_shift_reg[34]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [4]),
        .Q(\stage1_shift_reg[34]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [5]),
        .Q(\stage1_shift_reg[34]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [6]),
        .Q(\stage1_shift_reg[34]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [7]),
        .Q(\stage1_shift_reg[34]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [8]),
        .Q(\stage1_shift_reg[34]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[34][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[33]__0 [9]),
        .Q(\stage1_shift_reg[34]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [0]),
        .Q(\stage1_shift_reg[35]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [10]),
        .Q(\stage1_shift_reg[35]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [11]),
        .Q(\stage1_shift_reg[35]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [12]),
        .Q(\stage1_shift_reg[35]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [13]),
        .Q(\stage1_shift_reg[35]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [14]),
        .Q(\stage1_shift_reg[35]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [15]),
        .Q(\stage1_shift_reg[35]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [16]),
        .Q(\stage1_shift_reg[35]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [17]),
        .Q(\stage1_shift_reg[35]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [18]),
        .Q(\stage1_shift_reg[35]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [19]),
        .Q(\stage1_shift_reg[35]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [1]),
        .Q(\stage1_shift_reg[35]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [20]),
        .Q(\stage1_shift_reg[35]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [21]),
        .Q(\stage1_shift_reg[35]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [22]),
        .Q(\stage1_shift_reg[35]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [23]),
        .Q(\stage1_shift_reg[35]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [2]),
        .Q(\stage1_shift_reg[35]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [3]),
        .Q(\stage1_shift_reg[35]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [4]),
        .Q(\stage1_shift_reg[35]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [5]),
        .Q(\stage1_shift_reg[35]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [6]),
        .Q(\stage1_shift_reg[35]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [7]),
        .Q(\stage1_shift_reg[35]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [8]),
        .Q(\stage1_shift_reg[35]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[35][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[34]__0 [9]),
        .Q(\stage1_shift_reg[35]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [0]),
        .Q(\stage1_shift_reg[36]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [10]),
        .Q(\stage1_shift_reg[36]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [11]),
        .Q(\stage1_shift_reg[36]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [12]),
        .Q(\stage1_shift_reg[36]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [13]),
        .Q(\stage1_shift_reg[36]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [14]),
        .Q(\stage1_shift_reg[36]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [15]),
        .Q(\stage1_shift_reg[36]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [16]),
        .Q(\stage1_shift_reg[36]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [17]),
        .Q(\stage1_shift_reg[36]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [18]),
        .Q(\stage1_shift_reg[36]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [19]),
        .Q(\stage1_shift_reg[36]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [1]),
        .Q(\stage1_shift_reg[36]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [20]),
        .Q(\stage1_shift_reg[36]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [21]),
        .Q(\stage1_shift_reg[36]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [22]),
        .Q(\stage1_shift_reg[36]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [23]),
        .Q(\stage1_shift_reg[36]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [2]),
        .Q(\stage1_shift_reg[36]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [3]),
        .Q(\stage1_shift_reg[36]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [4]),
        .Q(\stage1_shift_reg[36]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [5]),
        .Q(\stage1_shift_reg[36]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [6]),
        .Q(\stage1_shift_reg[36]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [7]),
        .Q(\stage1_shift_reg[36]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [8]),
        .Q(\stage1_shift_reg[36]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[36][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[35]__0 [9]),
        .Q(\stage1_shift_reg[36]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [0]),
        .Q(\stage1_shift_reg[37]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [10]),
        .Q(\stage1_shift_reg[37]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [11]),
        .Q(\stage1_shift_reg[37]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [12]),
        .Q(\stage1_shift_reg[37]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [13]),
        .Q(\stage1_shift_reg[37]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [14]),
        .Q(\stage1_shift_reg[37]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [15]),
        .Q(\stage1_shift_reg[37]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [16]),
        .Q(\stage1_shift_reg[37]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [17]),
        .Q(\stage1_shift_reg[37]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [18]),
        .Q(\stage1_shift_reg[37]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [19]),
        .Q(\stage1_shift_reg[37]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [1]),
        .Q(\stage1_shift_reg[37]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [20]),
        .Q(\stage1_shift_reg[37]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [21]),
        .Q(\stage1_shift_reg[37]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [22]),
        .Q(\stage1_shift_reg[37]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [23]),
        .Q(\stage1_shift_reg[37]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [2]),
        .Q(\stage1_shift_reg[37]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [3]),
        .Q(\stage1_shift_reg[37]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [4]),
        .Q(\stage1_shift_reg[37]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [5]),
        .Q(\stage1_shift_reg[37]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [6]),
        .Q(\stage1_shift_reg[37]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [7]),
        .Q(\stage1_shift_reg[37]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [8]),
        .Q(\stage1_shift_reg[37]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[37][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[36]__0 [9]),
        .Q(\stage1_shift_reg[37]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [0]),
        .Q(\stage1_shift_reg[38]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [10]),
        .Q(\stage1_shift_reg[38]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [11]),
        .Q(\stage1_shift_reg[38]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [12]),
        .Q(\stage1_shift_reg[38]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [13]),
        .Q(\stage1_shift_reg[38]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [14]),
        .Q(\stage1_shift_reg[38]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [15]),
        .Q(\stage1_shift_reg[38]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [16]),
        .Q(\stage1_shift_reg[38]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [17]),
        .Q(\stage1_shift_reg[38]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [18]),
        .Q(\stage1_shift_reg[38]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [19]),
        .Q(\stage1_shift_reg[38]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [1]),
        .Q(\stage1_shift_reg[38]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [20]),
        .Q(\stage1_shift_reg[38]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [21]),
        .Q(\stage1_shift_reg[38]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [22]),
        .Q(\stage1_shift_reg[38]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [23]),
        .Q(\stage1_shift_reg[38]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [2]),
        .Q(\stage1_shift_reg[38]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [3]),
        .Q(\stage1_shift_reg[38]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [4]),
        .Q(\stage1_shift_reg[38]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [5]),
        .Q(\stage1_shift_reg[38]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [6]),
        .Q(\stage1_shift_reg[38]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [7]),
        .Q(\stage1_shift_reg[38]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [8]),
        .Q(\stage1_shift_reg[38]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[38][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[37]__0 [9]),
        .Q(\stage1_shift_reg[38]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [0]),
        .Q(\stage1_shift_reg[39]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [10]),
        .Q(\stage1_shift_reg[39]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [11]),
        .Q(\stage1_shift_reg[39]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [12]),
        .Q(\stage1_shift_reg[39]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [13]),
        .Q(\stage1_shift_reg[39]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [14]),
        .Q(\stage1_shift_reg[39]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [15]),
        .Q(\stage1_shift_reg[39]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [16]),
        .Q(\stage1_shift_reg[39]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [17]),
        .Q(\stage1_shift_reg[39]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [18]),
        .Q(\stage1_shift_reg[39]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [19]),
        .Q(\stage1_shift_reg[39]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [1]),
        .Q(\stage1_shift_reg[39]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [20]),
        .Q(\stage1_shift_reg[39]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [21]),
        .Q(\stage1_shift_reg[39]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [22]),
        .Q(\stage1_shift_reg[39]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [23]),
        .Q(\stage1_shift_reg[39]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [2]),
        .Q(\stage1_shift_reg[39]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [3]),
        .Q(\stage1_shift_reg[39]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [4]),
        .Q(\stage1_shift_reg[39]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [5]),
        .Q(\stage1_shift_reg[39]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [6]),
        .Q(\stage1_shift_reg[39]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [7]),
        .Q(\stage1_shift_reg[39]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [8]),
        .Q(\stage1_shift_reg[39]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[39][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[38]__0 [9]),
        .Q(\stage1_shift_reg[39]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [0]),
        .Q(\stage1_shift_reg[3]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [10]),
        .Q(\stage1_shift_reg[3]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [11]),
        .Q(\stage1_shift_reg[3]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [12]),
        .Q(\stage1_shift_reg[3]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [13]),
        .Q(\stage1_shift_reg[3]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [14]),
        .Q(\stage1_shift_reg[3]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [15]),
        .Q(\stage1_shift_reg[3]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [16]),
        .Q(\stage1_shift_reg[3]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [17]),
        .Q(\stage1_shift_reg[3]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [18]),
        .Q(\stage1_shift_reg[3]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [19]),
        .Q(\stage1_shift_reg[3]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [1]),
        .Q(\stage1_shift_reg[3]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [20]),
        .Q(\stage1_shift_reg[3]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [21]),
        .Q(\stage1_shift_reg[3]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [22]),
        .Q(\stage1_shift_reg[3]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [23]),
        .Q(\stage1_shift_reg[3]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [2]),
        .Q(\stage1_shift_reg[3]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [3]),
        .Q(\stage1_shift_reg[3]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [4]),
        .Q(\stage1_shift_reg[3]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [5]),
        .Q(\stage1_shift_reg[3]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [6]),
        .Q(\stage1_shift_reg[3]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [7]),
        .Q(\stage1_shift_reg[3]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [8]),
        .Q(\stage1_shift_reg[3]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[3][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[2]__0 [9]),
        .Q(\stage1_shift_reg[3]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [0]),
        .Q(\stage1_shift_reg[40]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [10]),
        .Q(\stage1_shift_reg[40]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [11]),
        .Q(\stage1_shift_reg[40]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [12]),
        .Q(\stage1_shift_reg[40]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [13]),
        .Q(\stage1_shift_reg[40]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [14]),
        .Q(\stage1_shift_reg[40]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [15]),
        .Q(\stage1_shift_reg[40]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [16]),
        .Q(\stage1_shift_reg[40]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [17]),
        .Q(\stage1_shift_reg[40]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [18]),
        .Q(\stage1_shift_reg[40]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [19]),
        .Q(\stage1_shift_reg[40]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [1]),
        .Q(\stage1_shift_reg[40]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [20]),
        .Q(\stage1_shift_reg[40]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [21]),
        .Q(\stage1_shift_reg[40]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [22]),
        .Q(\stage1_shift_reg[40]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [23]),
        .Q(\stage1_shift_reg[40]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [2]),
        .Q(\stage1_shift_reg[40]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [3]),
        .Q(\stage1_shift_reg[40]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [4]),
        .Q(\stage1_shift_reg[40]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [5]),
        .Q(\stage1_shift_reg[40]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [6]),
        .Q(\stage1_shift_reg[40]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [7]),
        .Q(\stage1_shift_reg[40]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [8]),
        .Q(\stage1_shift_reg[40]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[40][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[39]__0 [9]),
        .Q(\stage1_shift_reg[40]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [0]),
        .Q(\stage1_shift_reg[41]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [10]),
        .Q(\stage1_shift_reg[41]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [11]),
        .Q(\stage1_shift_reg[41]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [12]),
        .Q(\stage1_shift_reg[41]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [13]),
        .Q(\stage1_shift_reg[41]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [14]),
        .Q(\stage1_shift_reg[41]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [15]),
        .Q(\stage1_shift_reg[41]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [16]),
        .Q(\stage1_shift_reg[41]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [17]),
        .Q(\stage1_shift_reg[41]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [18]),
        .Q(\stage1_shift_reg[41]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [19]),
        .Q(\stage1_shift_reg[41]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [1]),
        .Q(\stage1_shift_reg[41]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [20]),
        .Q(\stage1_shift_reg[41]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [21]),
        .Q(\stage1_shift_reg[41]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [22]),
        .Q(\stage1_shift_reg[41]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [23]),
        .Q(\stage1_shift_reg[41]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [2]),
        .Q(\stage1_shift_reg[41]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [3]),
        .Q(\stage1_shift_reg[41]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [4]),
        .Q(\stage1_shift_reg[41]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [5]),
        .Q(\stage1_shift_reg[41]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [6]),
        .Q(\stage1_shift_reg[41]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [7]),
        .Q(\stage1_shift_reg[41]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [8]),
        .Q(\stage1_shift_reg[41]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[41][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[40]__0 [9]),
        .Q(\stage1_shift_reg[41]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [0]),
        .Q(\stage1_shift_reg[42]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [10]),
        .Q(\stage1_shift_reg[42]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [11]),
        .Q(\stage1_shift_reg[42]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [12]),
        .Q(\stage1_shift_reg[42]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [13]),
        .Q(\stage1_shift_reg[42]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [14]),
        .Q(\stage1_shift_reg[42]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [15]),
        .Q(\stage1_shift_reg[42]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [16]),
        .Q(\stage1_shift_reg[42]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [17]),
        .Q(\stage1_shift_reg[42]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [18]),
        .Q(\stage1_shift_reg[42]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [19]),
        .Q(\stage1_shift_reg[42]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [1]),
        .Q(\stage1_shift_reg[42]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [20]),
        .Q(\stage1_shift_reg[42]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [21]),
        .Q(\stage1_shift_reg[42]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [22]),
        .Q(\stage1_shift_reg[42]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [23]),
        .Q(\stage1_shift_reg[42]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [2]),
        .Q(\stage1_shift_reg[42]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [3]),
        .Q(\stage1_shift_reg[42]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [4]),
        .Q(\stage1_shift_reg[42]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [5]),
        .Q(\stage1_shift_reg[42]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [6]),
        .Q(\stage1_shift_reg[42]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [7]),
        .Q(\stage1_shift_reg[42]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [8]),
        .Q(\stage1_shift_reg[42]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[42][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[41]__0 [9]),
        .Q(\stage1_shift_reg[42]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [0]),
        .Q(\stage1_shift_reg[4]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [10]),
        .Q(\stage1_shift_reg[4]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [11]),
        .Q(\stage1_shift_reg[4]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [12]),
        .Q(\stage1_shift_reg[4]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [13]),
        .Q(\stage1_shift_reg[4]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [14]),
        .Q(\stage1_shift_reg[4]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [15]),
        .Q(\stage1_shift_reg[4]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [16]),
        .Q(\stage1_shift_reg[4]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [17]),
        .Q(\stage1_shift_reg[4]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [18]),
        .Q(\stage1_shift_reg[4]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [19]),
        .Q(\stage1_shift_reg[4]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [1]),
        .Q(\stage1_shift_reg[4]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [20]),
        .Q(\stage1_shift_reg[4]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [21]),
        .Q(\stage1_shift_reg[4]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [22]),
        .Q(\stage1_shift_reg[4]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [23]),
        .Q(\stage1_shift_reg[4]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [2]),
        .Q(\stage1_shift_reg[4]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [3]),
        .Q(\stage1_shift_reg[4]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [4]),
        .Q(\stage1_shift_reg[4]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [5]),
        .Q(\stage1_shift_reg[4]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [6]),
        .Q(\stage1_shift_reg[4]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [7]),
        .Q(\stage1_shift_reg[4]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [8]),
        .Q(\stage1_shift_reg[4]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[4][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[3]__0 [9]),
        .Q(\stage1_shift_reg[4]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [0]),
        .Q(\stage1_shift_reg[5]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [10]),
        .Q(\stage1_shift_reg[5]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [11]),
        .Q(\stage1_shift_reg[5]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [12]),
        .Q(\stage1_shift_reg[5]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [13]),
        .Q(\stage1_shift_reg[5]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [14]),
        .Q(\stage1_shift_reg[5]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [15]),
        .Q(\stage1_shift_reg[5]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [16]),
        .Q(\stage1_shift_reg[5]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [17]),
        .Q(\stage1_shift_reg[5]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [18]),
        .Q(\stage1_shift_reg[5]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [19]),
        .Q(\stage1_shift_reg[5]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [1]),
        .Q(\stage1_shift_reg[5]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [20]),
        .Q(\stage1_shift_reg[5]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [21]),
        .Q(\stage1_shift_reg[5]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [22]),
        .Q(\stage1_shift_reg[5]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [23]),
        .Q(\stage1_shift_reg[5]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [2]),
        .Q(\stage1_shift_reg[5]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [3]),
        .Q(\stage1_shift_reg[5]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [4]),
        .Q(\stage1_shift_reg[5]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [5]),
        .Q(\stage1_shift_reg[5]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [6]),
        .Q(\stage1_shift_reg[5]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [7]),
        .Q(\stage1_shift_reg[5]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [8]),
        .Q(\stage1_shift_reg[5]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[5][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[4]__0 [9]),
        .Q(\stage1_shift_reg[5]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [0]),
        .Q(\stage1_shift_reg[6]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [10]),
        .Q(\stage1_shift_reg[6]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [11]),
        .Q(\stage1_shift_reg[6]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [12]),
        .Q(\stage1_shift_reg[6]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [13]),
        .Q(\stage1_shift_reg[6]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [14]),
        .Q(\stage1_shift_reg[6]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [15]),
        .Q(\stage1_shift_reg[6]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [16]),
        .Q(\stage1_shift_reg[6]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [17]),
        .Q(\stage1_shift_reg[6]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [18]),
        .Q(\stage1_shift_reg[6]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [19]),
        .Q(\stage1_shift_reg[6]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [1]),
        .Q(\stage1_shift_reg[6]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [20]),
        .Q(\stage1_shift_reg[6]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [21]),
        .Q(\stage1_shift_reg[6]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [22]),
        .Q(\stage1_shift_reg[6]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [23]),
        .Q(\stage1_shift_reg[6]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [2]),
        .Q(\stage1_shift_reg[6]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [3]),
        .Q(\stage1_shift_reg[6]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [4]),
        .Q(\stage1_shift_reg[6]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [5]),
        .Q(\stage1_shift_reg[6]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [6]),
        .Q(\stage1_shift_reg[6]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [7]),
        .Q(\stage1_shift_reg[6]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [8]),
        .Q(\stage1_shift_reg[6]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[6][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[5]__0 [9]),
        .Q(\stage1_shift_reg[6]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [0]),
        .Q(\stage1_shift_reg[7]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [10]),
        .Q(\stage1_shift_reg[7]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [11]),
        .Q(\stage1_shift_reg[7]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [12]),
        .Q(\stage1_shift_reg[7]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [13]),
        .Q(\stage1_shift_reg[7]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [14]),
        .Q(\stage1_shift_reg[7]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [15]),
        .Q(\stage1_shift_reg[7]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [16]),
        .Q(\stage1_shift_reg[7]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [17]),
        .Q(\stage1_shift_reg[7]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [18]),
        .Q(\stage1_shift_reg[7]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [19]),
        .Q(\stage1_shift_reg[7]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [1]),
        .Q(\stage1_shift_reg[7]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [20]),
        .Q(\stage1_shift_reg[7]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [21]),
        .Q(\stage1_shift_reg[7]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [22]),
        .Q(\stage1_shift_reg[7]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [23]),
        .Q(\stage1_shift_reg[7]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [2]),
        .Q(\stage1_shift_reg[7]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [3]),
        .Q(\stage1_shift_reg[7]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [4]),
        .Q(\stage1_shift_reg[7]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [5]),
        .Q(\stage1_shift_reg[7]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [6]),
        .Q(\stage1_shift_reg[7]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [7]),
        .Q(\stage1_shift_reg[7]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [8]),
        .Q(\stage1_shift_reg[7]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[7][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[6]__0 [9]),
        .Q(\stage1_shift_reg[7]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [0]),
        .Q(\stage1_shift_reg[8]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [10]),
        .Q(\stage1_shift_reg[8]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [11]),
        .Q(\stage1_shift_reg[8]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [12]),
        .Q(\stage1_shift_reg[8]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [13]),
        .Q(\stage1_shift_reg[8]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [14]),
        .Q(\stage1_shift_reg[8]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [15]),
        .Q(\stage1_shift_reg[8]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [16]),
        .Q(\stage1_shift_reg[8]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [17]),
        .Q(\stage1_shift_reg[8]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [18]),
        .Q(\stage1_shift_reg[8]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [19]),
        .Q(\stage1_shift_reg[8]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [1]),
        .Q(\stage1_shift_reg[8]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [20]),
        .Q(\stage1_shift_reg[8]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [21]),
        .Q(\stage1_shift_reg[8]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [22]),
        .Q(\stage1_shift_reg[8]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [23]),
        .Q(\stage1_shift_reg[8]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [2]),
        .Q(\stage1_shift_reg[8]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [3]),
        .Q(\stage1_shift_reg[8]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [4]),
        .Q(\stage1_shift_reg[8]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [5]),
        .Q(\stage1_shift_reg[8]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [6]),
        .Q(\stage1_shift_reg[8]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [7]),
        .Q(\stage1_shift_reg[8]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [8]),
        .Q(\stage1_shift_reg[8]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[8][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[7]__0 [9]),
        .Q(\stage1_shift_reg[8]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [0]),
        .Q(\stage1_shift_reg[9]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [10]),
        .Q(\stage1_shift_reg[9]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [11]),
        .Q(\stage1_shift_reg[9]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [12]),
        .Q(\stage1_shift_reg[9]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [13]),
        .Q(\stage1_shift_reg[9]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [14]),
        .Q(\stage1_shift_reg[9]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [15]),
        .Q(\stage1_shift_reg[9]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [16]),
        .Q(\stage1_shift_reg[9]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [17]),
        .Q(\stage1_shift_reg[9]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [18]),
        .Q(\stage1_shift_reg[9]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [19]),
        .Q(\stage1_shift_reg[9]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [1]),
        .Q(\stage1_shift_reg[9]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [20]),
        .Q(\stage1_shift_reg[9]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [21]),
        .Q(\stage1_shift_reg[9]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [22]),
        .Q(\stage1_shift_reg[9]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [23]),
        .Q(\stage1_shift_reg[9]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [2]),
        .Q(\stage1_shift_reg[9]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [3]),
        .Q(\stage1_shift_reg[9]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [4]),
        .Q(\stage1_shift_reg[9]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [5]),
        .Q(\stage1_shift_reg[9]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [6]),
        .Q(\stage1_shift_reg[9]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [7]),
        .Q(\stage1_shift_reg[9]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [8]),
        .Q(\stage1_shift_reg[9]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage1_shift_reg[9][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage1_shift[0][23]_i_1_n_0 ),
        .D(\stage1_shift_reg[8]__0 [9]),
        .Q(\stage1_shift_reg[9]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \stage2_shift[0][23]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .O(\stage2_shift[0][23]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[0] ),
        .Q(\stage2_shift_reg[0]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[10] ),
        .Q(\stage2_shift_reg[0]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[11] ),
        .Q(\stage2_shift_reg[0]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[12] ),
        .Q(\stage2_shift_reg[0]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[13] ),
        .Q(\stage2_shift_reg[0]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[14] ),
        .Q(\stage2_shift_reg[0]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[15] ),
        .Q(\stage2_shift_reg[0]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[16] ),
        .Q(\stage2_shift_reg[0]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[17] ),
        .Q(\stage2_shift_reg[0]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[18] ),
        .Q(\stage2_shift_reg[0]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[19] ),
        .Q(\stage2_shift_reg[0]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[1] ),
        .Q(\stage2_shift_reg[0]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[20] ),
        .Q(\stage2_shift_reg[0]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[21] ),
        .Q(\stage2_shift_reg[0]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[22] ),
        .Q(\stage2_shift_reg[0]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[23] ),
        .Q(\stage2_shift_reg[0]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[2] ),
        .Q(\stage2_shift_reg[0]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[3] ),
        .Q(\stage2_shift_reg[0]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[4] ),
        .Q(\stage2_shift_reg[0]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[5] ),
        .Q(\stage2_shift_reg[0]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[6] ),
        .Q(\stage2_shift_reg[0]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[7] ),
        .Q(\stage2_shift_reg[0]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[8] ),
        .Q(\stage2_shift_reg[0]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[0][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage1_sample_reg_n_0_[9] ),
        .Q(\stage2_shift_reg[0]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [0]),
        .Q(\stage2_shift_reg[1]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [10]),
        .Q(\stage2_shift_reg[1]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [11]),
        .Q(\stage2_shift_reg[1]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [12]),
        .Q(\stage2_shift_reg[1]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [13]),
        .Q(\stage2_shift_reg[1]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [14]),
        .Q(\stage2_shift_reg[1]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [15]),
        .Q(\stage2_shift_reg[1]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [16]),
        .Q(\stage2_shift_reg[1]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [17]),
        .Q(\stage2_shift_reg[1]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [18]),
        .Q(\stage2_shift_reg[1]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [19]),
        .Q(\stage2_shift_reg[1]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [1]),
        .Q(\stage2_shift_reg[1]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [20]),
        .Q(\stage2_shift_reg[1]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [21]),
        .Q(\stage2_shift_reg[1]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [22]),
        .Q(\stage2_shift_reg[1]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [23]),
        .Q(\stage2_shift_reg[1]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [2]),
        .Q(\stage2_shift_reg[1]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [3]),
        .Q(\stage2_shift_reg[1]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [4]),
        .Q(\stage2_shift_reg[1]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [5]),
        .Q(\stage2_shift_reg[1]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [6]),
        .Q(\stage2_shift_reg[1]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [7]),
        .Q(\stage2_shift_reg[1]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [8]),
        .Q(\stage2_shift_reg[1]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[1][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[0]__0 [9]),
        .Q(\stage2_shift_reg[1]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [0]),
        .Q(\stage2_shift_reg[2]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [10]),
        .Q(\stage2_shift_reg[2]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [11]),
        .Q(\stage2_shift_reg[2]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [12]),
        .Q(\stage2_shift_reg[2]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [13]),
        .Q(\stage2_shift_reg[2]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [14]),
        .Q(\stage2_shift_reg[2]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [15]),
        .Q(\stage2_shift_reg[2]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [16]),
        .Q(\stage2_shift_reg[2]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [17]),
        .Q(\stage2_shift_reg[2]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [18]),
        .Q(\stage2_shift_reg[2]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [19]),
        .Q(\stage2_shift_reg[2]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [1]),
        .Q(\stage2_shift_reg[2]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [20]),
        .Q(\stage2_shift_reg[2]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [21]),
        .Q(\stage2_shift_reg[2]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [22]),
        .Q(\stage2_shift_reg[2]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [23]),
        .Q(\stage2_shift_reg[2]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [2]),
        .Q(\stage2_shift_reg[2]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [3]),
        .Q(\stage2_shift_reg[2]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [4]),
        .Q(\stage2_shift_reg[2]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [5]),
        .Q(\stage2_shift_reg[2]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [6]),
        .Q(\stage2_shift_reg[2]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [7]),
        .Q(\stage2_shift_reg[2]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [8]),
        .Q(\stage2_shift_reg[2]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[2][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[1]__0 [9]),
        .Q(\stage2_shift_reg[2]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [0]),
        .Q(\stage2_shift_reg[3]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [10]),
        .Q(\stage2_shift_reg[3]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [11]),
        .Q(\stage2_shift_reg[3]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [12]),
        .Q(\stage2_shift_reg[3]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [13]),
        .Q(\stage2_shift_reg[3]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [14]),
        .Q(\stage2_shift_reg[3]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [15]),
        .Q(\stage2_shift_reg[3]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [16]),
        .Q(\stage2_shift_reg[3]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [17]),
        .Q(\stage2_shift_reg[3]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [18]),
        .Q(\stage2_shift_reg[3]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [19]),
        .Q(\stage2_shift_reg[3]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [1]),
        .Q(\stage2_shift_reg[3]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [20]),
        .Q(\stage2_shift_reg[3]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [21]),
        .Q(\stage2_shift_reg[3]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [22]),
        .Q(\stage2_shift_reg[3]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [23]),
        .Q(\stage2_shift_reg[3]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [2]),
        .Q(\stage2_shift_reg[3]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [3]),
        .Q(\stage2_shift_reg[3]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [4]),
        .Q(\stage2_shift_reg[3]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [5]),
        .Q(\stage2_shift_reg[3]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [6]),
        .Q(\stage2_shift_reg[3]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [7]),
        .Q(\stage2_shift_reg[3]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [8]),
        .Q(\stage2_shift_reg[3]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[3][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[2]__0 [9]),
        .Q(\stage2_shift_reg[3]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [0]),
        .Q(\stage2_shift_reg[4]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [10]),
        .Q(\stage2_shift_reg[4]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [11]),
        .Q(\stage2_shift_reg[4]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [12]),
        .Q(\stage2_shift_reg[4]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [13]),
        .Q(\stage2_shift_reg[4]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [14]),
        .Q(\stage2_shift_reg[4]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [15]),
        .Q(\stage2_shift_reg[4]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [16]),
        .Q(\stage2_shift_reg[4]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [17]),
        .Q(\stage2_shift_reg[4]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [18]),
        .Q(\stage2_shift_reg[4]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [19]),
        .Q(\stage2_shift_reg[4]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [1]),
        .Q(\stage2_shift_reg[4]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [20]),
        .Q(\stage2_shift_reg[4]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [21]),
        .Q(\stage2_shift_reg[4]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [22]),
        .Q(\stage2_shift_reg[4]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [23]),
        .Q(\stage2_shift_reg[4]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [2]),
        .Q(\stage2_shift_reg[4]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [3]),
        .Q(\stage2_shift_reg[4]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [4]),
        .Q(\stage2_shift_reg[4]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [5]),
        .Q(\stage2_shift_reg[4]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [6]),
        .Q(\stage2_shift_reg[4]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [7]),
        .Q(\stage2_shift_reg[4]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [8]),
        .Q(\stage2_shift_reg[4]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[4][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[3]__0 [9]),
        .Q(\stage2_shift_reg[4]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [0]),
        .Q(\stage2_shift_reg[5]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [10]),
        .Q(\stage2_shift_reg[5]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [11]),
        .Q(\stage2_shift_reg[5]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [12]),
        .Q(\stage2_shift_reg[5]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [13]),
        .Q(\stage2_shift_reg[5]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [14]),
        .Q(\stage2_shift_reg[5]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [15]),
        .Q(\stage2_shift_reg[5]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [16]),
        .Q(\stage2_shift_reg[5]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [17]),
        .Q(\stage2_shift_reg[5]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [18]),
        .Q(\stage2_shift_reg[5]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [19]),
        .Q(\stage2_shift_reg[5]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [1]),
        .Q(\stage2_shift_reg[5]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [20]),
        .Q(\stage2_shift_reg[5]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [21]),
        .Q(\stage2_shift_reg[5]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [22]),
        .Q(\stage2_shift_reg[5]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [23]),
        .Q(\stage2_shift_reg[5]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [2]),
        .Q(\stage2_shift_reg[5]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [3]),
        .Q(\stage2_shift_reg[5]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [4]),
        .Q(\stage2_shift_reg[5]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [5]),
        .Q(\stage2_shift_reg[5]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [6]),
        .Q(\stage2_shift_reg[5]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [7]),
        .Q(\stage2_shift_reg[5]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [8]),
        .Q(\stage2_shift_reg[5]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[5][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[4]__0 [9]),
        .Q(\stage2_shift_reg[5]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [0]),
        .Q(\stage2_shift_reg[6]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [10]),
        .Q(\stage2_shift_reg[6]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [11]),
        .Q(\stage2_shift_reg[6]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [12]),
        .Q(\stage2_shift_reg[6]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [13]),
        .Q(\stage2_shift_reg[6]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [14]),
        .Q(\stage2_shift_reg[6]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [15]),
        .Q(\stage2_shift_reg[6]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [16]),
        .Q(\stage2_shift_reg[6]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [17]),
        .Q(\stage2_shift_reg[6]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [18]),
        .Q(\stage2_shift_reg[6]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [19]),
        .Q(\stage2_shift_reg[6]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [1]),
        .Q(\stage2_shift_reg[6]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [20]),
        .Q(\stage2_shift_reg[6]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [21]),
        .Q(\stage2_shift_reg[6]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [22]),
        .Q(\stage2_shift_reg[6]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [23]),
        .Q(\stage2_shift_reg[6]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [2]),
        .Q(\stage2_shift_reg[6]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [3]),
        .Q(\stage2_shift_reg[6]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [4]),
        .Q(\stage2_shift_reg[6]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [5]),
        .Q(\stage2_shift_reg[6]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [6]),
        .Q(\stage2_shift_reg[6]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [7]),
        .Q(\stage2_shift_reg[6]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [8]),
        .Q(\stage2_shift_reg[6]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[6][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[5]__0 [9]),
        .Q(\stage2_shift_reg[6]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [0]),
        .Q(\stage2_shift_reg[7]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [10]),
        .Q(\stage2_shift_reg[7]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [11]),
        .Q(\stage2_shift_reg[7]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [12]),
        .Q(\stage2_shift_reg[7]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [13]),
        .Q(\stage2_shift_reg[7]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [14]),
        .Q(\stage2_shift_reg[7]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [15]),
        .Q(\stage2_shift_reg[7]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [16]),
        .Q(\stage2_shift_reg[7]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [17]),
        .Q(\stage2_shift_reg[7]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [18]),
        .Q(\stage2_shift_reg[7]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [19]),
        .Q(\stage2_shift_reg[7]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [1]),
        .Q(\stage2_shift_reg[7]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [20]),
        .Q(\stage2_shift_reg[7]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [21]),
        .Q(\stage2_shift_reg[7]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [22]),
        .Q(\stage2_shift_reg[7]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [23]),
        .Q(\stage2_shift_reg[7]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [2]),
        .Q(\stage2_shift_reg[7]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [3]),
        .Q(\stage2_shift_reg[7]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [4]),
        .Q(\stage2_shift_reg[7]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [5]),
        .Q(\stage2_shift_reg[7]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [6]),
        .Q(\stage2_shift_reg[7]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [7]),
        .Q(\stage2_shift_reg[7]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [8]),
        .Q(\stage2_shift_reg[7]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[7][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[6]__0 [9]),
        .Q(\stage2_shift_reg[7]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [0]),
        .Q(\stage2_shift_reg[8]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [10]),
        .Q(\stage2_shift_reg[8]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [11]),
        .Q(\stage2_shift_reg[8]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [12]),
        .Q(\stage2_shift_reg[8]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [13]),
        .Q(\stage2_shift_reg[8]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [14]),
        .Q(\stage2_shift_reg[8]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [15]),
        .Q(\stage2_shift_reg[8]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [16]),
        .Q(\stage2_shift_reg[8]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [17]),
        .Q(\stage2_shift_reg[8]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [18]),
        .Q(\stage2_shift_reg[8]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [19]),
        .Q(\stage2_shift_reg[8]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [1]),
        .Q(\stage2_shift_reg[8]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [20]),
        .Q(\stage2_shift_reg[8]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [21]),
        .Q(\stage2_shift_reg[8]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [22]),
        .Q(\stage2_shift_reg[8]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [23]),
        .Q(\stage2_shift_reg[8]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [2]),
        .Q(\stage2_shift_reg[8]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [3]),
        .Q(\stage2_shift_reg[8]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [4]),
        .Q(\stage2_shift_reg[8]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [5]),
        .Q(\stage2_shift_reg[8]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [6]),
        .Q(\stage2_shift_reg[8]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [7]),
        .Q(\stage2_shift_reg[8]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [8]),
        .Q(\stage2_shift_reg[8]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage2_shift_reg[8][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage2_shift[0][23]_i_1_n_0 ),
        .D(\stage2_shift_reg[7]__0 [9]),
        .Q(\stage2_shift_reg[8]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \stage3_shift[0][23]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .O(\stage3_shift[0][23]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[0] ),
        .Q(\stage3_shift_reg[0]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[10] ),
        .Q(\stage3_shift_reg[0]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[11] ),
        .Q(\stage3_shift_reg[0]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[12] ),
        .Q(\stage3_shift_reg[0]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[13] ),
        .Q(\stage3_shift_reg[0]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[14] ),
        .Q(\stage3_shift_reg[0]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[15] ),
        .Q(\stage3_shift_reg[0]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[16] ),
        .Q(\stage3_shift_reg[0]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[17] ),
        .Q(\stage3_shift_reg[0]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[18] ),
        .Q(\stage3_shift_reg[0]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[19] ),
        .Q(\stage3_shift_reg[0]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[1] ),
        .Q(\stage3_shift_reg[0]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[20] ),
        .Q(\stage3_shift_reg[0]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[21] ),
        .Q(\stage3_shift_reg[0]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[22] ),
        .Q(\stage3_shift_reg[0]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[23] ),
        .Q(\stage3_shift_reg[0]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[2] ),
        .Q(\stage3_shift_reg[0]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[3] ),
        .Q(\stage3_shift_reg[0]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[4] ),
        .Q(\stage3_shift_reg[0]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[5] ),
        .Q(\stage3_shift_reg[0]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[6] ),
        .Q(\stage3_shift_reg[0]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[7] ),
        .Q(\stage3_shift_reg[0]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[8] ),
        .Q(\stage3_shift_reg[0]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[0][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\pending_stage2_sample_reg_n_0_[9] ),
        .Q(\stage3_shift_reg[0]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [0]),
        .Q(\stage3_shift_reg[1]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [10]),
        .Q(\stage3_shift_reg[1]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [11]),
        .Q(\stage3_shift_reg[1]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [12]),
        .Q(\stage3_shift_reg[1]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [13]),
        .Q(\stage3_shift_reg[1]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [14]),
        .Q(\stage3_shift_reg[1]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [15]),
        .Q(\stage3_shift_reg[1]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [16]),
        .Q(\stage3_shift_reg[1]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [17]),
        .Q(\stage3_shift_reg[1]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [18]),
        .Q(\stage3_shift_reg[1]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [19]),
        .Q(\stage3_shift_reg[1]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [1]),
        .Q(\stage3_shift_reg[1]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [20]),
        .Q(\stage3_shift_reg[1]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [21]),
        .Q(\stage3_shift_reg[1]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [22]),
        .Q(\stage3_shift_reg[1]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [23]),
        .Q(\stage3_shift_reg[1]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [2]),
        .Q(\stage3_shift_reg[1]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [3]),
        .Q(\stage3_shift_reg[1]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [4]),
        .Q(\stage3_shift_reg[1]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [5]),
        .Q(\stage3_shift_reg[1]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [6]),
        .Q(\stage3_shift_reg[1]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [7]),
        .Q(\stage3_shift_reg[1]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [8]),
        .Q(\stage3_shift_reg[1]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[1][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[0]__0 [9]),
        .Q(\stage3_shift_reg[1]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [0]),
        .Q(\stage3_shift_reg[2]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [10]),
        .Q(\stage3_shift_reg[2]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [11]),
        .Q(\stage3_shift_reg[2]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [12]),
        .Q(\stage3_shift_reg[2]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [13]),
        .Q(\stage3_shift_reg[2]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [14]),
        .Q(\stage3_shift_reg[2]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [15]),
        .Q(\stage3_shift_reg[2]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [16]),
        .Q(\stage3_shift_reg[2]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [17]),
        .Q(\stage3_shift_reg[2]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [18]),
        .Q(\stage3_shift_reg[2]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [19]),
        .Q(\stage3_shift_reg[2]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [1]),
        .Q(\stage3_shift_reg[2]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [20]),
        .Q(\stage3_shift_reg[2]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [21]),
        .Q(\stage3_shift_reg[2]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [22]),
        .Q(\stage3_shift_reg[2]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [23]),
        .Q(\stage3_shift_reg[2]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [2]),
        .Q(\stage3_shift_reg[2]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [3]),
        .Q(\stage3_shift_reg[2]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [4]),
        .Q(\stage3_shift_reg[2]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [5]),
        .Q(\stage3_shift_reg[2]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [6]),
        .Q(\stage3_shift_reg[2]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [7]),
        .Q(\stage3_shift_reg[2]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [8]),
        .Q(\stage3_shift_reg[2]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[2][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[1]__0 [9]),
        .Q(\stage3_shift_reg[2]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [0]),
        .Q(\stage3_shift_reg[3]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [10]),
        .Q(\stage3_shift_reg[3]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [11]),
        .Q(\stage3_shift_reg[3]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [12]),
        .Q(\stage3_shift_reg[3]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [13]),
        .Q(\stage3_shift_reg[3]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [14]),
        .Q(\stage3_shift_reg[3]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [15]),
        .Q(\stage3_shift_reg[3]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [16]),
        .Q(\stage3_shift_reg[3]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [17]),
        .Q(\stage3_shift_reg[3]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [18]),
        .Q(\stage3_shift_reg[3]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [19]),
        .Q(\stage3_shift_reg[3]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [1]),
        .Q(\stage3_shift_reg[3]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [20]),
        .Q(\stage3_shift_reg[3]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [21]),
        .Q(\stage3_shift_reg[3]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [22]),
        .Q(\stage3_shift_reg[3]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [23]),
        .Q(\stage3_shift_reg[3]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [2]),
        .Q(\stage3_shift_reg[3]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [3]),
        .Q(\stage3_shift_reg[3]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [4]),
        .Q(\stage3_shift_reg[3]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [5]),
        .Q(\stage3_shift_reg[3]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [6]),
        .Q(\stage3_shift_reg[3]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [7]),
        .Q(\stage3_shift_reg[3]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [8]),
        .Q(\stage3_shift_reg[3]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[3][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[2]__0 [9]),
        .Q(\stage3_shift_reg[3]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [0]),
        .Q(\stage3_shift_reg[4]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [10]),
        .Q(\stage3_shift_reg[4]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [11]),
        .Q(\stage3_shift_reg[4]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [12]),
        .Q(\stage3_shift_reg[4]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [13]),
        .Q(\stage3_shift_reg[4]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [14]),
        .Q(\stage3_shift_reg[4]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [15]),
        .Q(\stage3_shift_reg[4]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [16]),
        .Q(\stage3_shift_reg[4]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [17]),
        .Q(\stage3_shift_reg[4]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [18]),
        .Q(\stage3_shift_reg[4]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [19]),
        .Q(\stage3_shift_reg[4]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [1]),
        .Q(\stage3_shift_reg[4]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [20]),
        .Q(\stage3_shift_reg[4]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [21]),
        .Q(\stage3_shift_reg[4]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [22]),
        .Q(\stage3_shift_reg[4]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [23]),
        .Q(\stage3_shift_reg[4]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [2]),
        .Q(\stage3_shift_reg[4]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [3]),
        .Q(\stage3_shift_reg[4]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [4]),
        .Q(\stage3_shift_reg[4]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [5]),
        .Q(\stage3_shift_reg[4]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [6]),
        .Q(\stage3_shift_reg[4]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [7]),
        .Q(\stage3_shift_reg[4]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [8]),
        .Q(\stage3_shift_reg[4]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[4][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[3]__0 [9]),
        .Q(\stage3_shift_reg[4]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [0]),
        .Q(\stage3_shift_reg[5]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [10]),
        .Q(\stage3_shift_reg[5]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [11]),
        .Q(\stage3_shift_reg[5]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [12]),
        .Q(\stage3_shift_reg[5]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [13]),
        .Q(\stage3_shift_reg[5]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [14]),
        .Q(\stage3_shift_reg[5]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [15]),
        .Q(\stage3_shift_reg[5]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [16]),
        .Q(\stage3_shift_reg[5]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [17]),
        .Q(\stage3_shift_reg[5]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [18]),
        .Q(\stage3_shift_reg[5]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [19]),
        .Q(\stage3_shift_reg[5]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [1]),
        .Q(\stage3_shift_reg[5]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [20]),
        .Q(\stage3_shift_reg[5]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [21]),
        .Q(\stage3_shift_reg[5]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [22]),
        .Q(\stage3_shift_reg[5]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [23]),
        .Q(\stage3_shift_reg[5]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [2]),
        .Q(\stage3_shift_reg[5]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [3]),
        .Q(\stage3_shift_reg[5]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [4]),
        .Q(\stage3_shift_reg[5]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [5]),
        .Q(\stage3_shift_reg[5]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [6]),
        .Q(\stage3_shift_reg[5]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [7]),
        .Q(\stage3_shift_reg[5]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [8]),
        .Q(\stage3_shift_reg[5]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[5][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[4]__0 [9]),
        .Q(\stage3_shift_reg[5]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [0]),
        .Q(\stage3_shift_reg[6]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [10]),
        .Q(\stage3_shift_reg[6]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [11]),
        .Q(\stage3_shift_reg[6]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [12]),
        .Q(\stage3_shift_reg[6]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [13]),
        .Q(\stage3_shift_reg[6]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [14]),
        .Q(\stage3_shift_reg[6]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [15]),
        .Q(\stage3_shift_reg[6]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [16]),
        .Q(\stage3_shift_reg[6]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [17]),
        .Q(\stage3_shift_reg[6]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [18]),
        .Q(\stage3_shift_reg[6]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [19]),
        .Q(\stage3_shift_reg[6]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [1]),
        .Q(\stage3_shift_reg[6]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [20]),
        .Q(\stage3_shift_reg[6]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [21]),
        .Q(\stage3_shift_reg[6]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [22]),
        .Q(\stage3_shift_reg[6]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [23]),
        .Q(\stage3_shift_reg[6]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [2]),
        .Q(\stage3_shift_reg[6]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [3]),
        .Q(\stage3_shift_reg[6]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [4]),
        .Q(\stage3_shift_reg[6]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [5]),
        .Q(\stage3_shift_reg[6]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [6]),
        .Q(\stage3_shift_reg[6]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [7]),
        .Q(\stage3_shift_reg[6]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [8]),
        .Q(\stage3_shift_reg[6]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[6][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[5]__0 [9]),
        .Q(\stage3_shift_reg[6]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [0]),
        .Q(\stage3_shift_reg[7]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [10]),
        .Q(\stage3_shift_reg[7]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [11]),
        .Q(\stage3_shift_reg[7]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [12]),
        .Q(\stage3_shift_reg[7]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [13]),
        .Q(\stage3_shift_reg[7]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [14]),
        .Q(\stage3_shift_reg[7]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [15]),
        .Q(\stage3_shift_reg[7]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [16]),
        .Q(\stage3_shift_reg[7]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [17]),
        .Q(\stage3_shift_reg[7]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [18]),
        .Q(\stage3_shift_reg[7]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [19]),
        .Q(\stage3_shift_reg[7]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [1]),
        .Q(\stage3_shift_reg[7]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [20]),
        .Q(\stage3_shift_reg[7]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [21]),
        .Q(\stage3_shift_reg[7]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [22]),
        .Q(\stage3_shift_reg[7]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [23]),
        .Q(\stage3_shift_reg[7]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [2]),
        .Q(\stage3_shift_reg[7]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [3]),
        .Q(\stage3_shift_reg[7]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [4]),
        .Q(\stage3_shift_reg[7]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [5]),
        .Q(\stage3_shift_reg[7]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [6]),
        .Q(\stage3_shift_reg[7]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [7]),
        .Q(\stage3_shift_reg[7]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [8]),
        .Q(\stage3_shift_reg[7]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[7][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[6]__0 [9]),
        .Q(\stage3_shift_reg[7]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][0] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [0]),
        .Q(\stage3_shift_reg[8]__0 [0]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][10] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [10]),
        .Q(\stage3_shift_reg[8]__0 [10]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][11] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [11]),
        .Q(\stage3_shift_reg[8]__0 [11]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][12] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [12]),
        .Q(\stage3_shift_reg[8]__0 [12]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][13] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [13]),
        .Q(\stage3_shift_reg[8]__0 [13]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][14] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [14]),
        .Q(\stage3_shift_reg[8]__0 [14]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][15] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [15]),
        .Q(\stage3_shift_reg[8]__0 [15]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][16] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [16]),
        .Q(\stage3_shift_reg[8]__0 [16]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][17] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [17]),
        .Q(\stage3_shift_reg[8]__0 [17]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][18] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [18]),
        .Q(\stage3_shift_reg[8]__0 [18]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][19] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [19]),
        .Q(\stage3_shift_reg[8]__0 [19]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][1] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [1]),
        .Q(\stage3_shift_reg[8]__0 [1]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][20] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [20]),
        .Q(\stage3_shift_reg[8]__0 [20]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][21] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [21]),
        .Q(\stage3_shift_reg[8]__0 [21]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][22] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [22]),
        .Q(\stage3_shift_reg[8]__0 [22]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][23] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [23]),
        .Q(\stage3_shift_reg[8]__0 [23]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][2] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [2]),
        .Q(\stage3_shift_reg[8]__0 [2]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][3] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [3]),
        .Q(\stage3_shift_reg[8]__0 [3]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][4] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [4]),
        .Q(\stage3_shift_reg[8]__0 [4]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][5] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [5]),
        .Q(\stage3_shift_reg[8]__0 [5]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][6] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [6]),
        .Q(\stage3_shift_reg[8]__0 [6]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][7] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [7]),
        .Q(\stage3_shift_reg[8]__0 [7]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][8] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [8]),
        .Q(\stage3_shift_reg[8]__0 [8]),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \stage3_shift_reg[8][9] 
       (.C(clk_IBUF_BUFG),
        .CE(\stage3_shift[0][23]_i_1_n_0 ),
        .D(\stage3_shift_reg[7]__0 [9]),
        .Q(\stage3_shift_reg[8]__0 [9]),
        .R(\tap_idx[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0A0C0A0C0AFC0)) 
    \tap_idx[0]_i_1 
       (.I0(\tap_idx[0]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx_reg_n_0_[0] ),
        .O(tap_idx[0]));
  LUT6 #(
    .INIT(64'h0000000004003700)) 
    \tap_idx[0]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(\tap_idx_reg_n_0_[0] ),
        .O(\tap_idx[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \tap_idx[1]_i_1 
       (.I0(\tap_idx[1]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx[1]_i_3_n_0 ),
        .O(tap_idx[1]));
  LUT6 #(
    .INIT(64'h0000407040700000)) 
    \tap_idx[1]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state_reg[1]),
        .I2(state_reg[0]),
        .I3(state03_out),
        .I4(\tap_idx_reg_n_0_[0] ),
        .I5(\tap_idx_reg_n_0_[1] ),
        .O(\tap_idx[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tap_idx[1]_i_3 
       (.I0(\tap_idx_reg_n_0_[0] ),
        .I1(\tap_idx_reg_n_0_[1] ),
        .O(\tap_idx[1]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h2A)) 
    \tap_idx[1]_i_4 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .O(state_reg[1]));
  LUT3 #(
    .INIT(8'h2A)) 
    \tap_idx[1]_i_5 
       (.I0(state[0]),
        .I1(state[2]),
        .I2(state[1]),
        .O(state_reg[0]));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \tap_idx[1]_rep__0_i_1 
       (.I0(\tap_idx[1]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx[1]_i_3_n_0 ),
        .O(\tap_idx[1]_rep__0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \tap_idx[1]_rep_i_1 
       (.I0(\tap_idx[1]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx[1]_i_3_n_0 ),
        .O(\tap_idx[1]_rep_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \tap_idx[2]_i_1 
       (.I0(\tap_idx[2]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx[2]_i_3_n_0 ),
        .O(tap_idx[2]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \tap_idx[2]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(\tap_idx[2]_i_3_n_0 ),
        .O(\tap_idx[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \tap_idx[2]_i_3 
       (.I0(\tap_idx_reg_n_0_[0] ),
        .I1(\tap_idx_reg_n_0_[1] ),
        .I2(\tap_idx_reg_n_0_[2] ),
        .O(\tap_idx[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \tap_idx[3]_i_1 
       (.I0(\tap_idx[3]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx[3]_i_3_n_0 ),
        .O(tap_idx[3]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \tap_idx[3]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(\tap_idx[3]_i_3_n_0 ),
        .O(\tap_idx[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h7F80)) 
    \tap_idx[3]_i_3 
       (.I0(\tap_idx_reg_n_0_[1] ),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\tap_idx_reg_n_0_[2] ),
        .I3(\tap_idx_reg_n_0_[3] ),
        .O(\tap_idx[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \tap_idx[4]_i_1 
       (.I0(\tap_idx[4]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx[4]_i_3_n_0 ),
        .O(tap_idx[4]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \tap_idx[4]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(\tap_idx[4]_i_3_n_0 ),
        .O(\tap_idx[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \tap_idx[4]_i_3 
       (.I0(\tap_idx_reg_n_0_[2] ),
        .I1(\tap_idx_reg_n_0_[0] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[3] ),
        .I4(\tap_idx_reg_n_0_[4] ),
        .O(\tap_idx[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \tap_idx[5]_i_1 
       (.I0(\tap_idx[5]_i_2_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx[5]_i_3_n_0 ),
        .O(tap_idx[5]));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \tap_idx[5]_i_2 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(\tap_idx[5]_i_3_n_0 ),
        .O(\tap_idx[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \tap_idx[5]_i_3 
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[1] ),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[4] ),
        .I5(\tap_idx_reg_n_0_[5] ),
        .O(\tap_idx[5]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \tap_idx[6]_i_1 
       (.I0(rst_n_IBUF),
        .O(\tap_idx[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \tap_idx[6]_i_10 
       (.I0(\tap_idx[6]_i_16_n_0 ),
        .I1(\tap_idx_reg_n_0_[5] ),
        .I2(p_0_in0),
        .O(\tap_idx[6]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \tap_idx[6]_i_11 
       (.I0(phase__0[1]),
        .I1(phase),
        .I2(phase__0[3]),
        .I3(phase__0[2]),
        .O(\tap_idx[6]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \tap_idx[6]_i_16 
       (.I0(\tap_idx_reg_n_0_[4] ),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[1] ),
        .I4(\tap_idx_reg_n_0_[3] ),
        .O(\tap_idx[6]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h5555FFFFFFF5EEEE)) 
    \tap_idx[6]_i_2 
       (.I0(state[2]),
        .I1(din_valid_IBUF),
        .I2(\tap_idx[6]_i_4_n_0 ),
        .I3(\tap_idx[6]_i_5_n_0 ),
        .I4(state[1]),
        .I5(state[0]),
        .O(\tap_idx[6]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h4)) 
    \tap_idx[6]_i_23 
       (.I0(p_0_in0),
        .I1(\tap_idx[6]_i_13_n_0 ),
        .O(\tap_idx[6]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h22000048)) 
    \tap_idx[6]_i_24 
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx[6]_i_13_n_0 ),
        .I2(phase),
        .I3(\tap_idx_reg_n_0_[5] ),
        .I4(\tap_idx_reg_n_0_[4] ),
        .O(\tap_idx[6]_i_24_n_0 ));
  LUT5 #(
    .INIT(32'h8A000010)) 
    \tap_idx[6]_i_25 
       (.I0(\tap_idx_reg_n_0_[0] ),
        .I1(phase),
        .I2(\tap_idx[6]_i_13_n_0 ),
        .I3(\tap_idx_reg_n_0_[2] ),
        .I4(\tap_idx_reg_n_0_[1] ),
        .O(\tap_idx[6]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hA0C0AFC0A0C0A0C0)) 
    \tap_idx[6]_i_3 
       (.I0(\tap_idx[6]_i_6_n_0 ),
        .I1(\tap_idx[6]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(state0),
        .I5(\tap_idx[6]_i_10_n_0 ),
        .O(tap_idx[6]));
  LUT4 #(
    .INIT(16'h0001)) 
    \tap_idx[6]_i_4 
       (.I0(phase__0[5]),
        .I1(phase__0[4]),
        .I2(phase__0[6]),
        .I3(\tap_idx[6]_i_11_n_0 ),
        .O(\tap_idx[6]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \tap_idx[6]_i_5 
       (.I0(s2_sel_reg_n_0),
        .I1(sel),
        .O(\tap_idx[6]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0400370000000000)) 
    \tap_idx[6]_i_6 
       (.I0(\pending_stage2_sample[23]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state03_out),
        .I5(\tap_idx[6]_i_10_n_0 ),
        .O(\tap_idx[6]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    \tap_idx[6]_i_7 
       (.I0(s2_sel_reg_n_0),
        .I1(sel),
        .I2(\tap_idx[6]_i_4_n_0 ),
        .O(\tap_idx[6]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \tap_idx[6]_i_8 
       (.I0(state[0]),
        .I1(state[2]),
        .O(\tap_idx[6]_i_8_n_0 ));
  FDRE \tap_idx_reg[0] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(tap_idx[0]),
        .Q(\tap_idx_reg_n_0_[0] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  (* ORIG_CELL_NAME = "tap_idx_reg[1]" *) 
  FDRE \tap_idx_reg[1] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(tap_idx[1]),
        .Q(\tap_idx_reg_n_0_[1] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  (* ORIG_CELL_NAME = "tap_idx_reg[1]" *) 
  FDRE \tap_idx_reg[1]_rep 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(\tap_idx[1]_rep_i_1_n_0 ),
        .Q(\tap_idx_reg[1]_rep_n_0 ),
        .R(\tap_idx[6]_i_1_n_0 ));
  (* ORIG_CELL_NAME = "tap_idx_reg[1]" *) 
  FDRE \tap_idx_reg[1]_rep__0 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(\tap_idx[1]_rep__0_i_1_n_0 ),
        .Q(\tap_idx_reg[1]_rep__0_n_0 ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \tap_idx_reg[2] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(tap_idx[2]),
        .Q(\tap_idx_reg_n_0_[2] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \tap_idx_reg[3] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(tap_idx[3]),
        .Q(\tap_idx_reg_n_0_[3] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \tap_idx_reg[4] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(tap_idx[4]),
        .Q(\tap_idx_reg_n_0_[4] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \tap_idx_reg[5] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(tap_idx[5]),
        .Q(\tap_idx_reg_n_0_[5] ),
        .R(\tap_idx[6]_i_1_n_0 ));
  FDRE \tap_idx_reg[6] 
       (.C(clk_IBUF_BUFG),
        .CE(\tap_idx[6]_i_2_n_0 ),
        .D(tap_idx[6]),
        .Q(p_0_in0),
        .R(\tap_idx[6]_i_1_n_0 ));
  CARRY4 \tap_idx_reg[6]_i_12 
       (.CI(\tap_idx_reg[6]_i_17_n_0 ),
        .CO({\tap_idx_reg[6]_i_12_n_0 ,\NLW_tap_idx_reg[6]_i_12_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_tap_idx_reg[6]_i_12_O_UNCONNECTED [3:0]),
        .S({\tap_idx[6]_i_13_n_0 ,\tap_idx[6]_i_13_n_0 ,\tap_idx[6]_i_13_n_0 ,\tap_idx[6]_i_13_n_0 }));
  CARRY4 \tap_idx_reg[6]_i_17 
       (.CI(1'b0),
        .CO({\tap_idx_reg[6]_i_17_n_0 ,\NLW_tap_idx_reg[6]_i_17_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_tap_idx_reg[6]_i_17_O_UNCONNECTED [3:0]),
        .S({\tap_idx[6]_i_13_n_0 ,\tap_idx[6]_i_23_n_0 ,\tap_idx[6]_i_24_n_0 ,\tap_idx[6]_i_25_n_0 }));
  CARRY4 \tap_idx_reg[6]_i_9 
       (.CI(\tap_idx_reg[6]_i_12_n_0 ),
        .CO({\NLW_tap_idx_reg[6]_i_9_CO_UNCONNECTED [3],state0,\NLW_tap_idx_reg[6]_i_9_CO_UNCONNECTED [1:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_tap_idx_reg[6]_i_9_O_UNCONNECTED [3:0]),
        .S({1'b0,\tap_idx[6]_i_13_n_0 ,\tap_idx[6]_i_13_n_0 ,\tap_idx[6]_i_13_n_0 }));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p1_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "2176" *) 
  (* RTL_RAM_NAME = "tap_idx" *) 
  (* bram_addr_begin = "0" *) 
  (* bram_addr_end = "1023" *) 
  (* bram_slice_begin = "0" *) 
  (* bram_slice_end = "16" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000511111111104444444445),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'hF3CF0988F87B05F3FB4D03B0FD230232FE580139FF1E009DFF960040FFC9FFFB),
    .INIT_01(256'h03B0FB4D05F3F87B0988F3CF0FE7EA781F53CA72A2B7A2B7CA721F53EA780FE7),
    .INIT_02(256'h000000000000000000000000FFFBFFC90040FF96009DFF1E0139FE580232FD23),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    tap_idx_reg_rep
       (.ADDRARDADDR({1'b0,1'b0,1'b0,tap_idx_reg_rep_i_2_n_0,tap_idx_reg_rep_i_3_n_0,tap_idx_reg_rep_i_4_n_0,tap_idx_reg_rep_i_5_n_0,tap_idx_reg_rep_i_6_n_0,tap_idx_reg_rep_i_7_n_0,tap_idx_reg_rep_i_8_n_0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(clk_IBUF_BUFG),
        .CLKBWRCLK(1'b0),
        .DIADI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b1}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO({tap_idx_reg_rep_n_0,tap_idx_reg_rep_n_1,tap_idx_reg_rep_n_2,tap_idx_reg_rep_n_3,tap_idx_reg_rep_n_4,tap_idx_reg_rep_n_5,tap_idx_reg_rep_n_6,tap_idx_reg_rep_n_7,tap_idx_reg_rep_n_8,tap_idx_reg_rep_n_9,tap_idx_reg_rep_n_10,tap_idx_reg_rep_n_11,tap_idx_reg_rep_n_12,tap_idx_reg_rep_n_13,tap_idx_reg_rep_n_14,tap_idx_reg_rep_n_15}),
        .DOBDO(NLW_tap_idx_reg_rep_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP({NLW_tap_idx_reg_rep_DOPADOP_UNCONNECTED[1],tap_idx_reg_rep_n_33}),
        .DOPBDOP(NLW_tap_idx_reg_rep_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(tap_idx_reg_rep_i_1_n_0),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p1_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "2176" *) 
  (* RTL_RAM_NAME = "tap_idx" *) 
  (* bram_addr_begin = "0" *) 
  (* bram_addr_end = "1023" *) 
  (* bram_slice_begin = "0" *) 
  (* bram_slice_end = "16" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000444444444404444444444),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'hFE0A01D3FE530185FEA40133FEF500E4FF40009EFF810063FFB30031FFBF0013),
    .INIT_01(256'hFEA40185FE5301D3FE0A0216FDCF0246FDAA0260FD9D0260FDAA0246FDCF0216),
    .INIT_02(256'h000000000000000000000013FFBF0031FFB30063FF81009EFF4000E4FEF50133),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    tap_idx_reg_rep__0
       (.ADDRARDADDR({1'b0,1'b0,1'b0,tap_idx_reg_rep_i_2_n_0,tap_idx_reg_rep_i_3_n_0,tap_idx_reg_rep_i_4_n_0,tap_idx_reg_rep_i_5_n_0,tap_idx_reg_rep_i_6_n_0,tap_idx_reg_rep_i_7_n_0,tap_idx_reg_rep_i_8_n_0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(clk_IBUF_BUFG),
        .CLKBWRCLK(1'b0),
        .DIADI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b1}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO({tap_idx_reg_rep__0_n_0,tap_idx_reg_rep__0_n_1,tap_idx_reg_rep__0_n_2,tap_idx_reg_rep__0_n_3,tap_idx_reg_rep__0_n_4,tap_idx_reg_rep__0_n_5,tap_idx_reg_rep__0_n_6,tap_idx_reg_rep__0_n_7,tap_idx_reg_rep__0_n_8,tap_idx_reg_rep__0_n_9,tap_idx_reg_rep__0_n_10,tap_idx_reg_rep__0_n_11,tap_idx_reg_rep__0_n_12,tap_idx_reg_rep__0_n_13,tap_idx_reg_rep__0_n_14,tap_idx_reg_rep__0_n_15}),
        .DOBDO(NLW_tap_idx_reg_rep__0_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP({NLW_tap_idx_reg_rep__0_DOPADOP_UNCONNECTED[1],tap_idx_reg_rep__0_n_33}),
        .DOPBDOP(NLW_tap_idx_reg_rep__0_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(tap_idx_reg_rep_i_1_n_0),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  LUT2 #(
    .INIT(4'hB)) 
    tap_idx_reg_rep_i_1
       (.I0(\tap_idx[6]_i_2_n_0 ),
        .I1(rst_n_IBUF),
        .O(tap_idx_reg_rep_i_1_n_0));
  LUT4 #(
    .INIT(16'h0D00)) 
    tap_idx_reg_rep_i_10
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state0),
        .I3(\tap_idx[5]_i_3_n_0 ),
        .O(tap_idx_reg_rep_i_10_n_0));
  LUT6 #(
    .INIT(64'h000000006AAAAAAA)) 
    tap_idx_reg_rep_i_11
       (.I0(\tap_idx_reg_n_0_[4] ),
        .I1(\tap_idx_reg_n_0_[3] ),
        .I2(\tap_idx_reg_n_0_[1] ),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[2] ),
        .I5(state0),
        .O(tap_idx_reg_rep_i_11_n_0));
  LUT5 #(
    .INIT(32'h00006AAA)) 
    tap_idx_reg_rep_i_12
       (.I0(\tap_idx_reg_n_0_[3] ),
        .I1(\tap_idx_reg_n_0_[2] ),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(\tap_idx_reg_n_0_[1] ),
        .I4(state0),
        .O(tap_idx_reg_rep_i_12_n_0));
  LUT4 #(
    .INIT(16'h006A)) 
    tap_idx_reg_rep_i_13
       (.I0(\tap_idx_reg_n_0_[2] ),
        .I1(\tap_idx_reg_n_0_[1] ),
        .I2(\tap_idx_reg_n_0_[0] ),
        .I3(state0),
        .O(tap_idx_reg_rep_i_13_n_0));
  LUT5 #(
    .INIT(32'h000D0D00)) 
    tap_idx_reg_rep_i_14
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state0),
        .I3(\tap_idx_reg_n_0_[0] ),
        .I4(\tap_idx_reg_n_0_[1] ),
        .O(tap_idx_reg_rep_i_14_n_0));
  LUT4 #(
    .INIT(16'h000D)) 
    tap_idx_reg_rep_i_15
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state0),
        .I3(\tap_idx_reg_n_0_[0] ),
        .O(tap_idx_reg_rep_i_15_n_0));
  LUT6 #(
    .INIT(64'hEEE222E200000000)) 
    tap_idx_reg_rep_i_2
       (.I0(tap_idx_reg_rep_i_9_n_0),
        .I1(\FSM_sequential_state[2]_i_3_n_0 ),
        .I2(\tap_idx[6]_i_7_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(\tap_idx[6]_i_6_n_0 ),
        .I5(rst_n_IBUF),
        .O(tap_idx_reg_rep_i_2_n_0));
  LUT6 #(
    .INIT(64'hEEE222E200000000)) 
    tap_idx_reg_rep_i_3
       (.I0(tap_idx_reg_rep_i_10_n_0),
        .I1(\FSM_sequential_state[2]_i_3_n_0 ),
        .I2(\tap_idx[6]_i_7_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(\tap_idx[5]_i_2_n_0 ),
        .I5(rst_n_IBUF),
        .O(tap_idx_reg_rep_i_3_n_0));
  LUT6 #(
    .INIT(64'hF8C8380800000000)) 
    tap_idx_reg_rep_i_4
       (.I0(tap_idx_reg_rep_i_11_n_0),
        .I1(\tap_idx[6]_i_8_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_7_n_0 ),
        .I4(\tap_idx[4]_i_2_n_0 ),
        .I5(rst_n_IBUF),
        .O(tap_idx_reg_rep_i_4_n_0));
  LUT6 #(
    .INIT(64'hF8C8380800000000)) 
    tap_idx_reg_rep_i_5
       (.I0(tap_idx_reg_rep_i_12_n_0),
        .I1(\tap_idx[6]_i_8_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_7_n_0 ),
        .I4(\tap_idx[3]_i_2_n_0 ),
        .I5(rst_n_IBUF),
        .O(tap_idx_reg_rep_i_5_n_0));
  LUT6 #(
    .INIT(64'hF8C8380800000000)) 
    tap_idx_reg_rep_i_6
       (.I0(tap_idx_reg_rep_i_13_n_0),
        .I1(\tap_idx[6]_i_8_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\tap_idx[6]_i_7_n_0 ),
        .I4(\tap_idx[2]_i_2_n_0 ),
        .I5(rst_n_IBUF),
        .O(tap_idx_reg_rep_i_6_n_0));
  LUT6 #(
    .INIT(64'hEEE222E200000000)) 
    tap_idx_reg_rep_i_7
       (.I0(tap_idx_reg_rep_i_14_n_0),
        .I1(\FSM_sequential_state[2]_i_3_n_0 ),
        .I2(\tap_idx[6]_i_7_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(\tap_idx[1]_i_2_n_0 ),
        .I5(rst_n_IBUF),
        .O(tap_idx_reg_rep_i_7_n_0));
  LUT6 #(
    .INIT(64'hEEE222E200000000)) 
    tap_idx_reg_rep_i_8
       (.I0(tap_idx_reg_rep_i_15_n_0),
        .I1(\FSM_sequential_state[2]_i_3_n_0 ),
        .I2(\tap_idx[6]_i_7_n_0 ),
        .I3(\tap_idx[6]_i_8_n_0 ),
        .I4(\tap_idx[0]_i_2_n_0 ),
        .I5(rst_n_IBUF),
        .O(tap_idx_reg_rep_i_8_n_0));
  LUT4 #(
    .INIT(16'h0D00)) 
    tap_idx_reg_rep_i_9
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state0),
        .I3(\tap_idx[6]_i_10_n_0 ),
        .O(tap_idx_reg_rep_i_9_n_0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
