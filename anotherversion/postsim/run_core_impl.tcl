set_param general.maxThreads 1

set FS_TAG ""
set MODE ""
for {set i 0} {$i < [llength $argv]} {incr i} {
    set arg [lindex $argv $i]
    if {[string match "FS_TAG=*" $arg]} {
        set FS_TAG [string range $arg 7 end]
    } elseif {$arg eq "FS_TAG" && $i + 1 < [llength $argv]} {
        incr i
        set FS_TAG [lindex $argv $i]
    } elseif {[string match "MODE=*" $arg]} {
        set MODE [string range $arg 5 end]
    } elseif {$arg eq "MODE" && $i + 1 < [llength $argv]} {
        incr i
        set MODE [lindex $argv $i]
    }
}

if {[lsearch -exact {44k1 48k} $FS_TAG] < 0} {
    error "FS_TAG must be 44k1 or 48k"
}
if {[lsearch -exact {4 8 128} $MODE] < 0} {
    error "MODE must be 4, 8, or 128"
}

set origin_dir [file normalize [file dirname [info script]]]
set root_dir [file normalize [file join $origin_dir .. ..]]
set top "interp_${FS_TAG}_${MODE}x_fir"
set rtl_file [file join $root_dir anotherversion rtl "${top}.v"]

read_verilog $rtl_file
synth_design -top $top -part xc7a35tfgg484-2
create_clock -period 40.000 -name clk [get_ports clk]
opt_design
place_design
route_design

write_verilog -force -mode timesim [file join $origin_dir "${top}_timesim.v"]
write_sdf -force [file join $origin_dir "${top}_timesim.sdf"]
report_utilization -file [file join $origin_dir "utilization_${FS_TAG}_${MODE}x_impl.rpt"]
report_timing_summary -file [file join $origin_dir "timing_${FS_TAG}_${MODE}x_impl.rpt"]
quit
