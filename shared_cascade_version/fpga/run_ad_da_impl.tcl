set_param general.maxThreads 1

set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set version_dir [file normalize [file join $origin_dir ..]]
set report_dir [file join $version_dir reports ad_da_top]
file mkdir $report_dir

read_verilog [list [file join $version_dir rtl shared_cascade_coeff_rom.v]]
read_verilog [list [file join $version_dir rtl shared_cascade_interp_fir.v]]
read_verilog [list [file join $origin_dir top_module.v]]
read_xdc [list [file join $origin_dir board_ad_da.xdc]]

synth_design -top interpolation_filter_top -part xc7a35tfgg484-2
opt_design -directive Explore
place_design -directive ExtraNetDelay_high
phys_opt_design -directive AggressiveExplore
route_design -directive Explore

report_utilization -file [file join $report_dir utilization.rpt]
report_utilization -hierarchical -file [file join $report_dir utilization_hier.rpt]
report_timing_summary -file [file join $report_dir timing.rpt]
report_route_status -file [file join $report_dir route_status.rpt]
report_drc -file [file join $report_dir drc.rpt]
write_checkpoint -force [file join $report_dir interpolation_filter_top_routed.dcp]
write_bitstream -force [file join $origin_dir shared_cascade_ad_da_top.bit]
puts "SHARED_CASCADE_AD_DA_BIT=[file join $origin_dir shared_cascade_ad_da_top.bit]"
quit
