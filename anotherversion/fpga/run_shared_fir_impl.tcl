set_param general.maxThreads 1

set origin_dir [file normalize [file dirname [info script]]]
set root_dir [file normalize [file join $origin_dir .. ..]]
set rtl_dir [file join $root_dir anotherversion rtl]

read_verilog [file join $rtl_dir interp_shared_fir.v]
synth_design -top interp_shared_fir -part xc7a35tfgg484-2
create_clock -period 20.000 -name clk [get_ports clk]

opt_design -directive Explore
place_design -directive ExtraNetDelay_high
phys_opt_design -directive AggressiveExplore
route_design -directive Explore

report_utilization -file [file join $origin_dir shared_fir_utilization.rpt]
report_timing_summary -file [file join $origin_dir shared_fir_timing.rpt]
report_power -file [file join $origin_dir shared_fir_power.rpt]
report_route_status -file [file join $origin_dir shared_fir_route_status.rpt]
report_drc -file [file join $origin_dir shared_fir_drc.rpt]
quit
