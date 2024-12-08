analyze -library work -format vhdl {../src/mytypes.vhd ../src/nb_register.vhd ../src/myfir_unfolded.vhd}
set power_preserve_rtl_hier_names true
elaborate fir_filter_advanced  -arch arch_fir_filter_advanced -lib work
create_clock -name "MY_CLK" -period 2.8 CLK
set_dont_touch_network MY_CLK
set_clock_uncertainty 0.07 [get_clocks MY_CLK]
set_input_delay 0.5 -max -clock MY_CLK [remove_from_collection [all_inputs] CLK]
set_output_delay 0.5 -max -clock MY_CLK [all_outputs]
set OLOAD [load_of NangateOpenCellLibrary/BUF_X4/A]
set_load $OLOAD [all_outputs]

compile -gate_clock

report_timing > fir_unfolded_timing.rpt
report_area > fir_unfolded_area.rpt
report_power > fir_unfolded_power.rpt

ungroup -all -flatten

change_names -hierarchy -rules verilog
write_sdf ../netlist/myfir_unfolded.sdf
write -f verilog -hierarchy -output ../netlist/myfir_unfolded.v
write_sdc ../netlist/myfir_unfolded.sdc

quit
