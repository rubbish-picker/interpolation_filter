read_verilog {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/rtl/interp_44k1_4x_fir.v}
synth_design -top interp_44k1_4x_fir -part xc7a35tfgg484-2
# Resource-priority flow: relax clock target, since contest emphasis is not max Fclk.
create_clock -period 40.000 -name clk [get_ports clk]
opt_design
place_design
route_design
write_verilog -force -mode timesim {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/postsim/interp_44k1_4x_fir_timesim.v}
write_sdf -force {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/postsim/interp_44k1_4x_fir_timesim.sdf}
report_utilization -file {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/postsim/utilization_44k1_4x_impl.rpt}
report_timing_summary -file {c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/postsim/timing_44k1_4x_impl.rpt}
quit
