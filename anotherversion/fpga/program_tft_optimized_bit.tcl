set bit_file [file normalize [file join [file dirname [info script]] interpolation_filter_tft_top_optimized.bit]]

if {![file exists $bit_file]} {
    error "Optimized bitstream not found: $bit_file"
}

open_hw
connect_hw_server
open_hw_target

set devices [get_hw_devices]
if {[llength $devices] == 0} {
    error "No JTAG devices found. Check USB cable, board power, and JTAG orientation."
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
