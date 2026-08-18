open_hw
connect_hw_server
open_hw_target
set devices [get_hw_devices]
if {[llength $devices] == 0} {
    error "No JTAG devices found."
}
puts "JTAG_DEVICES=$devices"
foreach device $devices {
    puts "JTAG_DEVICE=[get_property PART $device] $device"
}
close_hw_target
disconnect_hw_server
quit
