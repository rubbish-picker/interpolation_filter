## Minimal DAC-only constraints for XC7A35T-2FGG484C.

set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

set_property PACKAGE_PIN Y18 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 20.000 -name clk [get_ports clk]

set_property PACKAGE_PIN U22 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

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

set_property PACKAGE_PIN U18 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]

set_property PACKAGE_PIN U17 [get_ports beep]
set_property IOSTANDARD LVCMOS33 [get_ports beep]
set_property DRIVE 16 [get_ports beep]
set_property PULLUP true [get_ports beep]
