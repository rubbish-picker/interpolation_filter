set_param general.maxThreads 1

set origin_dir [file normalize [file dirname [info script]]]
set root_dir [file normalize [file join $origin_dir .. ..]]

read_verilog [file join $root_dir anotherversion fpga dac_square_test_top.v]
read_xdc [file join $root_dir anotherversion fpga dac_square_test.xdc]

synth_design -top dac_square_test_top -part xc7a35tfgg484-2
opt_design -directive Explore
place_design -directive ExtraNetDelay_high
phys_opt_design -directive AggressiveExplore
route_design -directive Explore

report_utilization -file [file join $origin_dir dac_square_test_utilization.rpt]
report_timing_summary -file [file join $origin_dir dac_square_test_timing.rpt]
report_route_status -file [file join $origin_dir dac_square_test_route_status.rpt]
report_drc -file [file join $origin_dir dac_square_test_drc.rpt]

write_bitstream -force [file join $origin_dir dac_square_test_top.bit]
quit
