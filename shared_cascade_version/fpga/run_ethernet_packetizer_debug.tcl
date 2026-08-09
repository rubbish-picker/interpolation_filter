set_param general.maxThreads 4

set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set version_dir [file normalize [file join $origin_dir ..]]
set report_dir [file join $version_dir reports ethernet_packetizer_debug]
file mkdir $report_dir

read_verilog [list [file join $version_dir rtl ifir_dual_udp_packetizer.v]]
read_verilog [list [file join $version_dir rtl rgmii_tx.v]]
read_verilog [list [file join $version_dir rtl rtl8211e_mdio_init.v]]
read_verilog [list [file join $origin_dir ethernet_packetizer_debug_top.v]]
read_xdc [list [file join $origin_dir ethernet_packetizer_debug.xdc]]

synth_design \
    -top ethernet_packetizer_debug_top \
    -part xc7a35tfgg484-2

set debug_nets [get_nets -hier -filter {MARK_DEBUG == 1}]
create_debug_core ethernet_packetizer_ila ila
set_property C_DATA_DEPTH 4096 [get_debug_cores ethernet_packetizer_ila]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores ethernet_packetizer_ila]
set_property port_width [llength $debug_nets] \
    [get_debug_ports ethernet_packetizer_ila/probe0]
connect_debug_port ethernet_packetizer_ila/clk [get_nets clk25]
connect_debug_port ethernet_packetizer_ila/probe0 $debug_nets

set_clock_groups -asynchronous \
    -group [get_clocks mmcm_clk50_raw] \
    -group [get_clocks mmcm_clk25_raw]

opt_design
place_design
route_design

report_utilization -file [file join $report_dir utilization.rpt]
report_timing_summary -file [file join $report_dir timing.rpt]
report_route_status -file [file join $report_dir route_status.rpt]
report_drc -file [file join $report_dir drc.rpt]

set bit_file [file join $origin_dir ethernet_packetizer_debug.bit]
set ltx_file [file join $origin_dir ethernet_packetizer_debug.ltx]
write_debug_probes -force $ltx_file
write_bitstream -force $bit_file
puts "PACKETIZER_DEBUG_BIT=$bit_file"
quit
