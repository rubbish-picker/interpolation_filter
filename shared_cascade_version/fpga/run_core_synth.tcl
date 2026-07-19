set_param general.maxThreads 1

set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set version_dir [file normalize [file join $origin_dir ..]]
set report_dir [file join $version_dir reports shared_cascade_core]
file mkdir $report_dir

read_verilog [list [file join $version_dir rtl shared_cascade_coeff_rom.v]]
read_verilog [list [file join $version_dir rtl shared_cascade_interp_fir.v]]
synth_design -top shared_cascade_interp_fir -part xc7a35tfgg484-2
create_clock -period 20.000 -name clk [get_ports clk]

report_utilization -file [file join $report_dir post_synth_utilization.rpt]
report_utilization -hierarchical -file [file join $report_dir post_synth_utilization_hier.rpt]
report_timing_summary -file [file join $report_dir post_synth_timing.rpt]
report_drc -file [file join $report_dir post_synth_drc.rpt]
write_checkpoint -force [file join $report_dir shared_cascade_interp_fir_synth.dcp]
quit
