set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set bit_file [file join $origin_dir ethernet_fixed_frame_line_debug.bit]

if {![file exists $bit_file]} {
    error "Missing bitstream: $bit_file"
}

open_hw
connect_hw_server
open_hw_target

set dev [lindex [get_hw_devices xc7a35t*] 0]
if {$dev eq ""} {
    error "Target xc7a35t FPGA was not found."
}

current_hw_device $dev
refresh_hw_device $dev
set_property PROGRAM.FILE $bit_file $dev
set_property PROBES.FILE {} $dev
program_hw_devices $dev
refresh_hw_device $dev

puts "PROGRAMMED_BIT=$bit_file"
quit
