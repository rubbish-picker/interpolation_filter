set origin_dir [file normalize [file dirname [info script]]]
set bit_file [file normalize [file join $origin_dir interpolation_filter_tft_top.bit]]
set mcs_file [file normalize [file join $origin_dir interpolation_filter_tft_top.mcs]]
set cfgmem_part_name mt25ql128-spi-x1_x2_x4

write_cfgmem -force -format mcs -size 16 -interface SPIx4 -loadbit "up 0x0 $bit_file" $mcs_file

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

set cfgmem_part [lindex [get_cfgmem_parts $cfgmem_part_name] 0]
if {$cfgmem_part eq ""} {
    error "Config memory part not found: $cfgmem_part_name"
}

create_hw_cfgmem -hw_device $dev $cfgmem_part
set cfgmem [current_hw_cfgmem]

set_property PROGRAM.FILE $mcs_file $cfgmem
set_property PROGRAM.ADDRESS_RANGE {use_file} $cfgmem
set_property PROGRAM.BLANK_CHECK 0 $cfgmem
set_property PROGRAM.ERASE 1 $cfgmem
set_property PROGRAM.CFG_PROGRAM 1 $cfgmem
set_property PROGRAM.VERIFY 1 $cfgmem

program_hw_cfgmem -hw_cfgmem $cfgmem
boot_hw_device $dev

puts "PROGRAMMED_FLASH=$cfgmem"
puts "PROGRAMMED_MCS=$mcs_file"

quit
