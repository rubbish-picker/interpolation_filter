set_param general.maxThreads 1

set origin_dir [file normalize [file dirname [info script]]]
set root_dir [file normalize [file join $origin_dir .. ..]]
set proj_dir [file join $origin_dir board_vivado_project]
set bit_path [file join $origin_dir interpolation_filter_top.bit]

create_project -force board_vivado_project $proj_dir -part xc7a35tfgg484-2
set_property target_language Verilog [current_project]

add_files -fileset sources_1 [file join $root_dir anotherversion rtl interp_44k1_4x_fir.v]
add_files -fileset sources_1 [file join $root_dir anotherversion rtl interp_44k1_8x_fir.v]
add_files -fileset sources_1 [file join $root_dir anotherversion rtl interp_44k1_128x_fir.v]
add_files -fileset sources_1 [file join $root_dir anotherversion rtl interp_48k_4x_fir.v]
add_files -fileset sources_1 [file join $root_dir anotherversion rtl interp_48k_8x_fir.v]
add_files -fileset sources_1 [file join $root_dir anotherversion rtl interp_48k_128x_fir.v]
add_files -fileset sources_1 [file join $root_dir anotherversion fpga top_module.v]
add_files -fileset constrs_1 [file join $root_dir anotherversion fpga board_ad_da.xdc]
set_property top interpolation_filter_top [current_fileset]
update_compile_order -fileset sources_1

launch_runs synth_1
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {
    error "synth_1 did not complete"
}

launch_runs impl_1 -to_step write_bitstream
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {
    error "impl_1 did not complete"
}

open_run impl_1
report_utilization -file [file join $origin_dir board_utilization.rpt]
report_timing_summary -file [file join $origin_dir board_timing.rpt]
report_route_status -file [file join $origin_dir board_route_status.rpt]
report_drc -file [file join $origin_dir board_drc.rpt]

set generated_bit [file join $proj_dir board_vivado_project.runs impl_1 interpolation_filter_top.bit]
if {![file exists $generated_bit]} {
    error "bitstream was not generated"
}
file copy -force $generated_bit $bit_path
puts "BITSTREAM_OK $bit_path"
quit
