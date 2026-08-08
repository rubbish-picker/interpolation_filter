set_param general.maxThreads 1

set FREQUENCY_SWEEP 0
foreach arg $argv {
    if {$arg eq "FREQUENCY_SWEEP=1" || $arg eq "FREQUENCY_SWEEP"} {
        set FREQUENCY_SWEEP 1
    }
}

set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set version_dir [file normalize [file join $origin_dir ..]]

read_verilog [list [file join $version_dir rtl shared_cascade_coeff_rom.v]]
read_verilog [list [file join $version_dir rtl shared_cascade_interp_fir.v]]
read_verilog [list [file join $version_dir rtl frequency_sweep_rom.v]]
read_verilog [list [file join $version_dir rtl ifir_dual_udp_packetizer.v]]
read_verilog [list [file join $version_dir rtl rgmii_tx.v]]
read_verilog [list [file join $origin_dir top_module_tft.v]]
read_xdc [list [file join $origin_dir board_tft.xdc]]

if {$FREQUENCY_SWEEP} {
    set report_name "tft_frequency_sweep"
    set checkpoint_name "shared_cascade_tft_frequency_sweep_routed.dcp"
    set bit_name "shared_cascade_tft_frequency_sweep.bit"
    synth_design -top interpolation_filter_tft_top -part xc7a35tfgg484-2 \
        -generic FREQUENCY_SWEEP_ENABLE=1
} else {
    set report_name "tft_top"
    set checkpoint_name "interpolation_filter_tft_top_routed.dcp"
    set bit_name "shared_cascade_tft_top.bit"
    synth_design -top interpolation_filter_tft_top -part xc7a35tfgg484-2
}

# The packetizer treats the 50 MHz capture side and 125 MHz GMII side as
# asynchronous domains. Data banks remain stable until a synchronized toggle
# handshake acknowledges the complete packet.
set_clock_groups -asynchronous \
    -group [get_clocks mmcm_clk50_raw] \
    -group [get_clocks {mmcm_clk125_raw mmcm_clk125_shifted_raw}]

set report_dir [file join $version_dir reports $report_name]
file mkdir $report_dir

# The unchanged TFT scan driver holds coordinates for four clocks before RGB
# capture, so its renderer remains a four-cycle path as in the prior version.
set render_rgb_regs [get_cells -hierarchical -regexp {.*u_tft/pixel_rgb_latched_reg\[.*\]}]
if {[llength $render_rgb_regs] > 0} {
    set_multicycle_path -setup 4 -to $render_rgb_regs
    set_multicycle_path -hold 3 -to $render_rgb_regs
}

opt_design -directive Explore
place_design -directive ExtraNetDelay_high
phys_opt_design -directive AggressiveExplore
route_design -directive Explore

report_utilization -file [file join $report_dir utilization.rpt]
report_utilization -hierarchical -file [file join $report_dir utilization_hier.rpt]
report_timing_summary -file [file join $report_dir timing.rpt]
report_power -file [file join $report_dir power.rpt]
report_route_status -file [file join $report_dir route_status.rpt]
report_drc -file [file join $report_dir drc.rpt]
write_checkpoint -force [file join $report_dir $checkpoint_name]

set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
write_bitstream -force [file join $origin_dir $bit_name]
puts "SHARED_CASCADE_TFT_BIT=[file join $origin_dir $bit_name]"
quit
