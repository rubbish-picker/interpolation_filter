set_param general.maxThreads 1

set origin_dir [file normalize [file dirname [info script]]]
set root_dir [file normalize [file join $origin_dir .. ..]]
set part_name xc7a35tfgg484-2

proc ensure_dir {path} {
    if {![file exists $path]} {
        file mkdir $path
    }
}

proc write_common_reports {out_dir prefix} {
    report_utilization -file [file join $out_dir "${prefix}_utilization.rpt"]
    report_utilization -hierarchical -file [file join $out_dir "${prefix}_utilization_hier.rpt"]
    report_timing_summary -file [file join $out_dir "${prefix}_timing.rpt"]
    report_power -file [file join $out_dir "${prefix}_power.rpt"]
    report_route_status -file [file join $out_dir "${prefix}_route_status.rpt"]
    report_drc -file [file join $out_dir "${prefix}_drc.rpt"]
}

proc run_fir_core {module_name root_dir origin_dir part_name} {
    set out_dir [file join $origin_dir fir_cores $module_name]
    ensure_dir $out_dir

    puts "===== Running FIR resource implementation: $module_name ====="
    read_verilog [list [file join $root_dir anotherversion rtl "${module_name}.v"]]
    synth_design -top $module_name -part $part_name
    create_clock -period 40.000 -name clk [get_ports clk]

    opt_design -directive Explore
    place_design -directive ExtraNetDelay_high
    phys_opt_design -directive AggressiveExplore
    route_design -directive Explore

    write_checkpoint -force [file join $out_dir "${module_name}_routed.dcp"]
    write_verilog -force -mode timesim [file join $out_dir "${module_name}_timesim.v"]
    write_sdf -force [file join $out_dir "${module_name}_timesim.sdf"]
    write_common_reports $out_dir $module_name

    close_design
}

set fir_modules {
    interp_44k1_4x_fir
    interp_44k1_8x_fir
    interp_44k1_128x_fir
    interp_48k_4x_fir
    interp_48k_8x_fir
    interp_48k_128x_fir
}

foreach module_name $fir_modules {
    run_fir_core $module_name $root_dir $origin_dir $part_name
}

puts "===== Running final TFT showcase top resource implementation ====="
set top_out_dir [file join $origin_dir tft_top]
ensure_dir $top_out_dir

read_verilog [list [file join $root_dir anotherversion rtl interp_44k1_4x_fir.v]]
read_verilog [list [file join $root_dir anotherversion rtl interp_44k1_8x_fir.v]]
read_verilog [list [file join $root_dir anotherversion rtl interp_44k1_128x_fir.v]]
read_verilog [list [file join $root_dir anotherversion rtl interp_48k_4x_fir.v]]
read_verilog [list [file join $root_dir anotherversion rtl interp_48k_8x_fir.v]]
read_verilog [list [file join $root_dir anotherversion rtl interp_48k_128x_fir.v]]
read_verilog [list [file join $root_dir anotherversion fpga top_module_tft.v]]
read_xdc [list [file join $root_dir anotherversion fpga board_tft.xdc]]

synth_design -top interpolation_filter_tft_top -part $part_name

set render_rgb_regs [get_cells -hierarchical -regexp {.*u_tft/pixel_rgb_latched_reg\[.*\]}]
puts "TFT render RGB multicycle endpoints: [llength $render_rgb_regs]"
if {[llength $render_rgb_regs] > 0} {
    set_multicycle_path -setup 4 -to $render_rgb_regs
    set_multicycle_path -hold 3 -to $render_rgb_regs
}

opt_design -directive Explore
place_design -directive ExtraNetDelay_high
phys_opt_design -directive AggressiveExplore
route_design -directive Explore

write_checkpoint -force [file join $top_out_dir interpolation_filter_tft_top_routed.dcp]
write_common_reports $top_out_dir interpolation_filter_tft_top

quit
