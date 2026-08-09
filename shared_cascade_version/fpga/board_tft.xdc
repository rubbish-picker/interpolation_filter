## Contest board constraints for XC7A35T-2FGG484C
## Internal-source interpolation filter demo with 16-bit parallel TFT output.

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

set_property PACKAGE_PIN Y18 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
## The fitted oscillator is 20 MHz. The top-level MMCM generates the 50 MHz
## system clock used by the shared FIR and TFT core.
create_clock -period 50.000 -name clk [get_ports clk]

## Reset key on FPGA core board, active low.
set_property PACKAGE_PIN U22 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

## AD9708 output, offset-binary data for oscilloscope verification.
set_property PACKAGE_PIN G16 [get_ports da_clk]
set_property PACKAGE_PIN H19 [get_ports {da_data[0]}]
set_property PACKAGE_PIN E19 [get_ports {da_data[1]}]
set_property PACKAGE_PIN H18 [get_ports {da_data[2]}]
set_property PACKAGE_PIN G18 [get_ports {da_data[3]}]
set_property PACKAGE_PIN F18 [get_ports {da_data[4]}]
set_property PACKAGE_PIN G17 [get_ports {da_data[5]}]
set_property PACKAGE_PIN E17 [get_ports {da_data[6]}]
set_property PACKAGE_PIN C17 [get_ports {da_data[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports da_clk]
set_property IOSTANDARD LVCMOS33 [get_ports {da_data[*]}]

## RTL8211EG 100 Mbit/s RGMII telemetry and computer-control interface.
## The platform IO table identifies each MAC signal by the Artix-7 pin
## function. The package pins below are the direct Vivado device-database
## mapping for those functions.
set_property PACKAGE_PIN D14 [get_ports phy_reset_n]
set_property PACKAGE_PIN E14 [get_ports phy_mdc]
set_property PACKAGE_PIN E16 [get_ports phy_mdio]
set_property PACKAGE_PIN C18 [get_ports rgmii_txc]
set_property PACKAGE_PIN H15 [get_ports rgmii_tx_ctl]
set_property PACKAGE_PIN G15 [get_ports {rgmii_txd[0]}]
set_property PACKAGE_PIN C15 [get_ports {rgmii_txd[1]}]
set_property PACKAGE_PIN D15 [get_ports {rgmii_txd[2]}]
set_property PACKAGE_PIN C14 [get_ports {rgmii_txd[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports phy_reset_n]
set_property IOSTANDARD LVCMOS33 [get_ports phy_mdc]
set_property IOSTANDARD LVCMOS33 [get_ports phy_mdio]
set_property IOSTANDARD LVCMOS33 [get_ports rgmii_txc]
set_property IOSTANDARD LVCMOS33 [get_ports rgmii_tx_ctl]
set_property IOSTANDARD LVCMOS33 [get_ports {rgmii_txd[*]}]
set_property SLEW FAST [get_ports rgmii_txc]
set_property SLEW FAST [get_ports rgmii_tx_ctl]
set_property SLEW FAST [get_ports {rgmii_txd[*]}]
set_property SLEW SLOW [get_ports phy_mdc]
set_property DRIVE 8 [get_ports phy_reset_n]
set_property DRIVE 8 [get_ports phy_mdc]
set_property DRIVE 8 [get_ports rgmii_txc]
set_property DRIVE 8 [get_ports rgmii_tx_ctl]
set_property DRIVE 8 [get_ports {rgmii_txd[*]}]

set_property PACKAGE_PIN D17 [get_ports rgmii_rxc]
set_property PACKAGE_PIN C13 [get_ports rgmii_rx_ctl]
set_property PACKAGE_PIN F13 [get_ports {rgmii_rxd[0]}]
set_property PACKAGE_PIN G13 [get_ports {rgmii_rxd[1]}]
set_property PACKAGE_PIN H13 [get_ports {rgmii_rxd[2]}]
set_property PACKAGE_PIN H14 [get_ports {rgmii_rxd[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports rgmii_rxc]
set_property IOSTANDARD LVCMOS33 [get_ports rgmii_rx_ctl]
set_property IOSTANDARD LVCMOS33 [get_ports {rgmii_rxd[*]}]
create_clock -period 40.000 -name rgmii_rx_clk [get_ports rgmii_rxc]

## User LED on function board.
set_property PACKAGE_PIN U18 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]

## Buzzer on function board. Keep it disabled during the TFT demo.
set_property PACKAGE_PIN U17 [get_ports beep]
set_property IOSTANDARD LVCMOS33 [get_ports beep]
set_property DRIVE 16 [get_ports beep]
set_property PULLUP true [get_ports beep]

## 4x4 matrix keypad on the smart speaker area.
## Source: reference/硬件资料/ABC平台IO引脚分配表-V1.10.xlsx, sheet FPGA rows KR/KC.
set_property PACKAGE_PIN W21 [get_ports {key_row[0]}]
set_property PACKAGE_PIN R19 [get_ports {key_row[1]}]
set_property PACKAGE_PIN T20 [get_ports {key_row[2]}]
set_property PACKAGE_PIN P19 [get_ports {key_row[3]}]
set_property PACKAGE_PIN T21 [get_ports {key_col[0]}]
set_property PACKAGE_PIN U21 [get_ports {key_col[1]}]
set_property PACKAGE_PIN V22 [get_ports {key_col[2]}]
set_property PACKAGE_PIN W22 [get_ports {key_col[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {key_row[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {key_col[*]}]
set_property PULLUP true [get_ports {key_row[*]}]

## TFT 16-bit 8080-style parallel bus.
## Source: reference/硬件资料/ABC平台IO引脚分配表-V1.10.xlsx, sheet FPGA.
set_property PACKAGE_PIN P16 [get_ports {tft_data[0]}]
set_property PACKAGE_PIN R16 [get_ports {tft_data[1]}]
set_property PACKAGE_PIN P15 [get_ports {tft_data[2]}]
set_property PACKAGE_PIN R14 [get_ports {tft_data[3]}]
set_property PACKAGE_PIN P14 [get_ports {tft_data[4]}]
set_property PACKAGE_PIN V7  [get_ports {tft_data[5]}]
set_property PACKAGE_PIN W7  [get_ports {tft_data[6]}]
set_property PACKAGE_PIN Y8  [get_ports {tft_data[7]}]
set_property PACKAGE_PIN V8  [get_ports {tft_data[8]}]
set_property PACKAGE_PIN T5  [get_ports {tft_data[9]}]
set_property PACKAGE_PIN U7  [get_ports {tft_data[10]}]
set_property PACKAGE_PIN Y7  [get_ports {tft_data[11]}]
set_property PACKAGE_PIN U6  [get_ports {tft_data[12]}]
set_property PACKAGE_PIN Y6  [get_ports {tft_data[13]}]
## The IO table repeats IO_L18P_T2_34 for TFT_D13/TFT_D14.  The N-side mate is
## used for D14 here, matching the Artix-7 package pair.
set_property PACKAGE_PIN AA6 [get_ports {tft_data[14]}]
set_property PACKAGE_PIN W5  [get_ports {tft_data[15]}]
set_property IOSTANDARD LVCMOS33 [get_ports {tft_data[*]}]

set_property PACKAGE_PIN R17 [get_ports tft_rd]
set_property PACKAGE_PIN Y19 [get_ports tft_wr]
set_property PACKAGE_PIN R18 [get_ports tft_rs]
set_property PACKAGE_PIN W20 [get_ports tft_cs]
set_property PACKAGE_PIN P17 [get_ports tft_rst]
set_property IOSTANDARD LVCMOS33 [get_ports tft_rd]
set_property IOSTANDARD LVCMOS33 [get_ports tft_wr]
set_property IOSTANDARD LVCMOS33 [get_ports tft_rs]
set_property IOSTANDARD LVCMOS33 [get_ports tft_cs]
set_property IOSTANDARD LVCMOS33 [get_ports tft_rst]

## Capacitive-touch pins are kept idle in the first TFT display build.
set_property PACKAGE_PIN Y21 [get_ports tft_ct_scl]
set_property PACKAGE_PIN T18 [get_ports tft_ct_sda]
set_property PACKAGE_PIN U20 [get_ports tft_ct_int]
set_property PACKAGE_PIN V20 [get_ports tft_ct_rst]
set_property IOSTANDARD LVCMOS33 [get_ports tft_ct_scl]
set_property IOSTANDARD LVCMOS33 [get_ports tft_ct_sda]
set_property IOSTANDARD LVCMOS33 [get_ports tft_ct_int]
set_property IOSTANDARD LVCMOS33 [get_ports tft_ct_rst]
set_property PULLUP true [get_ports tft_ct_sda]
set_property PULLUP true [get_ports tft_ct_int]
