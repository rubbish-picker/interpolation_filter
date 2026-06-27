open_hw
connect_hw_server
open_hw_target

set devices [get_hw_devices]
puts "JTAG_DEVICE_COUNT=[llength $devices]"
foreach dev $devices {
    current_hw_device $dev
    refresh_hw_device $dev
    puts "JTAG_DEVICE=$dev PART=[get_property PART $dev]"
}

quit
