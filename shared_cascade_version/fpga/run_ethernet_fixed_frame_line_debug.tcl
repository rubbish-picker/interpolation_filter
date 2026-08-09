set_param general.maxThreads 4

set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set version_dir [file normalize [file join $origin_dir ..]]
set report_dir [file join $version_dir reports ethernet_fixed_frame_line_debug]
file mkdir $report_dir

read_verilog [list [file join $version_dir rtl rgmii_tx.v]]
read_verilog [list [file join $origin_dir ethernet_loopback_debug_top.v]]
read_xdc [list [file join $origin_dir ethernet_loopback_debug.xdc]]

synth_design \
    -top ethernet_loopback_debug_top \
    -part xc7a35tfgg484-2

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

set bit_file [file join $origin_dir ethernet_fixed_frame_line_debug.bit]
write_bitstream -force $bit_file
puts "FIXED_FRAME_LINE_DEBUG_BIT=$bit_file"
quit
