vlib work
vlog -f src_files.list
vsim -voptargs=+acc work.top -classdebug -uvmcontrol=all
add wave sim:/top/alsuif_/*
add wave sim:/top/shift_reg/*
add wave /top/DUT/sva_instance/ADDp_
add wave /top/DUT/sva_instance/OR_p_
add wave /top/DUT/sva_instance/XOR_p_ /top/DUT/sva_instance/leds_invalid_ /top/DUT/sva_instance/leds_valid_
add wave /top/DUT/sva_instance/SHIFTp_direction1_
run -all
