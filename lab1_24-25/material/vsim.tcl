add wave -position insertpoint \
sim:/tb_fir/CLK_i\
sim:/tb_fir/RST_n_i\
sim:/tb_fir/VIN_i\
sim:/tb_fir/DIN_i\
sim:/tb_fir/B0_i\
sim:/tb_fir/B1_i\
sim:/tb_fir/B2_i\
sim:/tb_fir/B3_i\
sim:/tb_fir/B4_i\
sim:/tb_fir/B5_i\
sim:/tb_fir/B6_i\
sim:/tb_fir/B7_i\
sim:/tb_fir/B8_i\
sim:/tb_fir/DOUT_i\
sim:/tb_fir/VOUT_i
# debug
# sim:/tb_fir/UUT/CURRENT_STATE\
# sim:/tb_fir/UUT/EN_SHIFT_SG sim:/tb_fir/UUT/EN_IN_REG_SG\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(0) sim:/tb_fir/B0_i sim:/tb_fir/UUT/PROD0_SG sim:/tb_fir/UUT/PROD0_SHIFT_SG\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(1) sim:/tb_fir/B1_i sim:/tb_fir/UUT/PROD1_SG sim:/tb_fir/UUT/PROD1_SHIFT_SG\
# sim:/tb_fir/UUT/SUM0_SG\
# sim:/tb_fir/UUT/VOUT_HOLD\
# sim:/tb_fir/VOUT_i\
# sim:/tb_fir/END_SIM_i\
# sim:/tb_fir/DOUT_i
# debug
run 1500 ns
