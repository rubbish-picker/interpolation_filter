set_param general.maxThreads 1

set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set version_dir [file normalize [file join $origin_dir ..]]

read_verilog [list [file join $version_dir rtl shared_cascade_coeff_rom.v]]
read_verilog [list [file join $version_dir rtl shared_cascade_interp_fir.v]]
read_verilog [list [file join $version_dir rtl frequency_sweep_rom.v]]
read_verilog [list [file join $version_dir rtl ifir_dual_udp_packetizer.v]]
read_verilog [list [file join $version_dir rtl rgmii_tx.v]]
read_verilog [list [file join $version_dir rtl rtl8211e_mdio_init.v]]
read_verilog [list [file join $origin_dir top_module_tft.v]]
read_xdc [list [file join $origin_dir board_tft.xdc]]

synth_design -top interpolation_filter_tft_top -part xc7a35tfgg484-2

set_clock_groups -asynchronous \
    -group [get_clocks mmcm_clk50_raw] \
    -group [get_clocks mmcm_clk25_raw]

set debug_status_nets [get_nets -hierarchical -filter {MARK_DEBUG == 1}]
if {[llength $debug_status_nets] != 16} {
    error "Expected 16 Ethernet debug status nets, found [llength $debug_status_nets]"
}

create_debug_core u_mdio_ila ila
set_property C_DATA_DEPTH 1024 [get_debug_cores u_mdio_ila]
set_property C_TRIGIN_EN false [get_debug_cores u_mdio_ila]
set_property C_TRIGOUT_EN false [get_debug_cores u_mdio_ila]
set_property port_width 16 [get_debug_ports u_mdio_ila/probe0]
connect_debug_port u_mdio_ila/clk [get_nets clk50]
connect_debug_port u_mdio_ila/probe0 $debug_status_nets

opt_design -directive Explore
place_design -directive ExtraNetDelay_high
phys_opt_design -directive AggressiveExplore
route_design -directive Explore

set debug_dir [file join $version_dir reports mdio_vio_debug]
file mkdir $debug_dir
report_utilization -file [file join $debug_dir utilization.rpt]
report_timing_summary -file [file join $debug_dir timing.rpt]
report_route_status -file [file join $debug_dir route_status.rpt]
report_drc -file [file join $debug_dir drc.rpt]

set debug_bit [file join $origin_dir shared_cascade_tft_mdio_debug.bit]
set debug_probes [file join $origin_dir shared_cascade_tft_mdio_debug.ltx]
write_debug_probes -force $debug_probes
write_bitstream -force $debug_bit
puts "MDIO_DEBUG_BIT=$debug_bit"
puts "MDIO_DEBUG_PROBES=$debug_probes"
quit
