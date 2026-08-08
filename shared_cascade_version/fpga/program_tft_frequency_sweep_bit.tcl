set script_file [string map {\ /} [info script]]
# Compatibility entry point: sweep is now selected at runtime in the unified
# TFT image, so this script programs the same bitstream as program_tft_bit.tcl.
set bit_file [file normalize [file join [file dirname $script_file] shared_cascade_tft_top.bit]]
if {![file exists $bit_file]} {
    error "Missing bitstream: $bit_file"
}

open_hw
connect_hw_server
open_hw_target

set devices [get_hw_devices]
if {[llength $devices] == 0} {
    error "No JTAG devices found."
}
set dev [lindex [get_hw_devices xc7a35t*] 0]
if {$dev eq ""} {
    set dev [lindex $devices 0]
}

current_hw_device $dev
refresh_hw_device $dev
set_property PROGRAM.FILE $bit_file $dev
program_hw_devices $dev
refresh_hw_device $dev
puts "PROGRAMMED_DEVICE=$dev"
puts "PROGRAMMED_BIT=$bit_file"
quit
