set_param general.maxThreads 1

set WRITE_BITSTREAM 0
set FREQUENCY_SWEEP 0
foreach arg $argv {
    if {$arg eq "WRITE_BITSTREAM=1" || $arg eq "WRITE_BITSTREAM"} {
        set WRITE_BITSTREAM 1
    }
    if {$arg eq "FREQUENCY_SWEEP=1" || $arg eq "FREQUENCY_SWEEP"} {
        set FREQUENCY_SWEEP 1
    }
}

set origin_dir [file normalize [file dirname [info script]]]
set root_dir [file normalize [file join $origin_dir .. ..]]

read_verilog [file join $root_dir anotherversion rtl interp_44k1_4x_fir.v]
read_verilog [file join $root_dir anotherversion rtl interp_44k1_8x_fir.v]
read_verilog [file join $root_dir anotherversion rtl interp_44k1_128x_fir.v]
read_verilog [file join $root_dir anotherversion rtl interp_48k_4x_fir.v]
read_verilog [file join $root_dir anotherversion rtl interp_48k_8x_fir.v]
read_verilog [file join $root_dir anotherversion rtl interp_48k_128x_fir.v]
read_verilog [file join $root_dir anotherversion fpga top_module_tft.v]
read_xdc [file join $root_dir anotherversion fpga board_tft.xdc]

if {$FREQUENCY_SWEEP} {
    set report_prefix "tft_frequency_sweep"
    set bit_name "interpolation_filter_tft_frequency_sweep.bit"
    synth_design -top interpolation_filter_tft_top -part xc7a35tfgg484-2 \
        -generic FREQUENCY_SWEEP_ENABLE=1
} else {
    set report_prefix "tft"
    set bit_name "interpolation_filter_tft_top.bit"
    synth_design -top interpolation_filter_tft_top -part xc7a35tfgg484-2
}

# The TFT driver keeps pixel_x/pixel_y stable for four clocks before latching
# pixel_rgb, so the rich renderer is a real multi-cycle display path.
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

report_utilization -file [file join $origin_dir ${report_prefix}_utilization.rpt]
report_timing_summary -file [file join $origin_dir ${report_prefix}_timing.rpt]
report_power -file [file join $origin_dir ${report_prefix}_power.rpt]
report_route_status -file [file join $origin_dir ${report_prefix}_route_status.rpt]
report_drc -file [file join $origin_dir ${report_prefix}_drc.rpt]

if {$WRITE_BITSTREAM} {
    set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
    set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
    write_bitstream -force [file join $origin_dir $bit_name]
}
quit
