set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set bit_file [file join $origin_dir shared_cascade_tft_mdio_debug.bit]
set probes_file [file join $origin_dir shared_cascade_tft_mdio_debug.ltx]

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
set_property PROBES.FILE $probes_file $dev
set_property FULL_PROBES.FILE $probes_file $dev
program_hw_devices $dev
refresh_hw_device $dev

set ilas [get_hw_ilas -of_objects $dev]
if {[llength $ilas] != 1} {
    error "Expected one ILA core, found [llength $ilas]"
}

set ila [lindex $ilas 0]
set_property CONTROL.TRIGGER_POSITION 0 $ila
set probes [get_hw_probes -of_objects $ila]
foreach probe $probes {
    set width [get_property PROBE_PORT_BIT_COUNT $probe]
    set dont_care [string repeat X $width]
    set_property TRIGGER_COMPARE_VALUE \
        "eq${width}'b${dont_care}" $probe
}
run_hw_ila $ila
wait_on_hw_ila $ila
set capture [upload_hw_ila_data $ila]

set capture_file [file normalize [file join \
    $origin_dir .. reports mdio mdio_ila_capture.csv]]
write_hw_ila_data -force -csv_file $capture_file $capture
puts "MDIO_ILA_PROBE_COUNT=[llength $probes]"
puts "MDIO_ILA_CAPTURE=$capture_file"
quit
