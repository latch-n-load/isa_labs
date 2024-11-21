add wave -position insertpoint \
sim:/tb_filter/CLK_i\
sim:/tb_filter/RST_n_i\
sim:/tb_filter/VIN_i\
sim:/tb_filter/DIN3k_i\
sim:/tb_filter/DIN3k1_i\
sim:/tb_filter/DIN3k2_i\
sim:/tb_filter/UUT/CURRENT_STATE\
sim:/tb_filter/UUT/EN_SHIFT sim:/tb_filter/UUT/EN_IN_REG sim:/tb_filter/UUT/EN_PIPELINE_REG
# sim:/tb_filter/UUT/SHIFT_DATA_SG(0) sim:/tb_filter/B0_i sim:/tb_filter/UUT/PROD0_SG sim:/tb_filter/UUT/PROD0_SHIFT_SG\
# sim:/tb_filter/UUT/SHIFT_DATA_SG(1) sim:/tb_filter/B1_i sim:/tb_filter/UUT/PROD1_SG sim:/tb_filter/UUT/PROD1_SHIFT_SG\
# sim:/tb_filter/UUT/SUM0_SG
add wave -position insertpoint \
sim:/tb_filter/VOUT_i\
sim:/tb_filter/END_SIM_i\
sim:/tb_filter/DOUT3k_i\
sim:/tb_filter/DOUT3k1_i\
sim:/tb_filter/DOUT3k2_i\

run 21 ms
