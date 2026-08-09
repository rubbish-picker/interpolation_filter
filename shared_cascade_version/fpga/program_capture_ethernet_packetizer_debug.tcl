set script_file [string map {\\ /} [info script]]
set origin_dir [file normalize [file dirname $script_file]]
set bit_file [file join $origin_dir ethernet_packetizer_debug.bit]
set ltx_file [file join $origin_dir ethernet_packetizer_debug.ltx]
set capture_file [file normalize [file join \
    $origin_dir .. reports ethernet_packetizer_debug packetizer_capture.csv]]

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
    error "Ethernet packetizer debug ILA was not found."
}

set_property CONTROL.TRIGGER_POSITION 512 $ila
set probes [get_hw_probes -of_objects $ila]
foreach probe $probes {
    set width [get_property PROBE_PORT_BIT_COUNT $probe]
    set dont_care [string repeat X $width]
    set_property TRIGGER_COMPARE_VALUE \
        "eq${width}'b${dont_care}" $probe
}
set tx_enable_probe [lindex \
    [get_hw_probes -of_objects $ila -filter {NAME =~ *gmii_tx_en*}] 0]
if {$tx_enable_probe eq ""} {
    error "gmii_tx_en trigger probe was not found."
}
set_property TRIGGER_COMPARE_VALUE eq1'b1 $tx_enable_probe
after 5000
run_hw_ila $ila
wait_on_hw_ila $ila
upload_hw_ila_data $ila
write_hw_ila_data -force -csv_file $capture_file \
    [get_hw_ila_data -of_objects $ila]

puts "PROGRAMMED_BIT=$bit_file"
puts "CAPTURE_FILE=$capture_file"
quit
