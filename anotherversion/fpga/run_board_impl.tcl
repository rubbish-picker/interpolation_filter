set_param general.maxThreads 1

set WRITE_BITSTREAM 0
foreach arg $argv {
    if {$arg eq "WRITE_BITSTREAM=1" || $arg eq "WRITE_BITSTREAM"} {
        set WRITE_BITSTREAM 1
    }
}

read_verilog {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/rtl/interp_44k1_4x_fir.v}
read_verilog {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/rtl/interp_44k1_8x_fir.v}
read_verilog {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/rtl/interp_44k1_128x_fir.v}
read_verilog {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/rtl/interp_48k_4x_fir.v}
read_verilog {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/rtl/interp_48k_8x_fir.v}
read_verilog {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/rtl/interp_48k_128x_fir.v}
read_verilog {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/fpga/top_module.v}
read_xdc {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/fpga/board_ad_da.xdc}
synth_design -top interpolation_filter_top -part xc7a35tfgg484-2
opt_design -directive Explore
place_design -directive ExtraNetDelay_high
phys_opt_design -directive AggressiveExplore
route_design -directive Explore
report_utilization -file {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/fpga/board_utilization.rpt}
report_timing_summary -file {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/fpga/board_timing.rpt}
report_route_status -file {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/fpga/board_route_status.rpt}
report_drc -file {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/fpga/board_drc.rpt}
if {$WRITE_BITSTREAM} {
    write_bitstream -force {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/fpga/interpolation_filter_top.bit}
}
quit
