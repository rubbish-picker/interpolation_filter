set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set bit_file [file join $origin_dir ethernet_loopback_debug.bit]
set ltx_file [file join $origin_dir ethernet_loopback_debug.ltx]
set capture_file [file normalize [file join \
    $origin_dir .. reports ethernet_loopback_debug loopback_capture.csv]]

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
set_property PROBES.FILE $ltx_file $dev
program_hw_devices $dev
refresh_hw_device $dev

set ila [lindex [get_hw_ilas -of_objects $dev] 0]
if {$ila eq ""} {
    error "Ethernet debug ILA was not found."
}
after 20000
run_hw_ila -trigger_now $ila
wait_on_hw_ila $ila
upload_hw_ila_data $ila
write_hw_ila_data -force -csv_file $capture_file \
    [get_hw_ila_data -of_objects $ila]

puts "PROGRAMMED_BIT=$bit_file"
puts "CAPTURE_FILE=$capture_file"
quit
