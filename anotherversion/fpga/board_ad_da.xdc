## Contest board constraints for XC7A35T-2FGG484C
## External interface: AD9280 / AD9708 parallel AD/DA board

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

set_property PACKAGE_PIN Y18 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 20.000 -name clk [get_ports clk]

## Reset key on FPGA core board, active low.
set_property PACKAGE_PIN U22 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

## AD9280 input, offset-binary data.
set_property PACKAGE_PIN G22 [get_ports {ad_data[0]}]
set_property PACKAGE_PIN W4  [get_ports {ad_data[1]}]
set_property PACKAGE_PIN G20 [get_ports {ad_data[2]}]
set_property PACKAGE_PIN F20 [get_ports {ad_data[3]}]
set_property PACKAGE_PIN K21 [get_ports {ad_data[4]}]
set_property PACKAGE_PIN D21 [get_ports {ad_data[5]}]
set_property PACKAGE_PIN E21 [get_ports {ad_data[6]}]
set_property PACKAGE_PIN D20 [get_ports {ad_data[7]}]
set_property PACKAGE_PIN D14 [get_ports ad_clk]
set_property PACKAGE_PIN F16 [get_ports ad_otr]
set_property IOSTANDARD LVCMOS33 [get_ports {ad_data[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports ad_clk]
set_property IOSTANDARD LVCMOS33 [get_ports ad_otr]

## AD9708 output, offset-binary data.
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

## User LED on function board.
set_property PACKAGE_PIN U18 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]

## 4x4 matrix keypad. Keys 0..5 select the six FIR modes.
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
