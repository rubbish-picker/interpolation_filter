set script_file [string map {\\ /} [info script]]
set version_dir [file normalize [file join [file dirname $script_file] ..]]
set checkpoint [file join \
    $version_dir reports tft_top interpolation_filter_tft_top_routed.dcp]

open_checkpoint $checkpoint
puts "MDIO_DEBUG_NETS_BEGIN"
foreach net [get_nets -hierarchical -filter {NAME =~ *u_phy_init*}] {
    puts $net
}
puts "MDIO_DEBUG_NETS_END"
quit
