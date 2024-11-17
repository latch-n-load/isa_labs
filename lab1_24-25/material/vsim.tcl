add wave -position insertpoint \
sim:/tb_fir/CLK_i\
sim:/tb_fir/RST_n_i\
sim:/tb_fir/RST_n_i\
sim:/tb_fir/VIN_i\
sim:/tb_fir/DIN_i\
sim:/tb_fir/UUT/CURRENT_STATE\
sim:/tb_fir/UUT/EN_SHIFT sim:/tb_fir/UUT/EN_REG_1 sim:/tb_fir/UUT/EN_IN_REG_SG\
sim:/tb_fir/UUT/SHIFT_DATA_SG(0) sim:/tb_fir/B0_i sim:/tb_fir/UUT/PROD0_SG sim:/tb_fir/UUT/PROD0_SHIFT_SG\
sim:/tb_fir/UUT/SHIFT_DATA_SG(1) sim:/tb_fir/B1_i sim:/tb_fir/UUT/PROD1_SG sim:/tb_fir/UUT/PROD1_SHIFT_SG\
sim:/tb_fir/UUT/SUM0_SG\
sim:/tb_fir/VOUT_i\
sim:/tb_fir/DOUT_i
# sim:/tb_fir/UUT/PROD1_SG\
# sim:/tb_fir/B1_i\
# sim:/tb_fir/UUT/PROD2_SG\
# sim:/tb_fir/B2_i\
# sim:/tb_fir/UUT/PROD3_SG\
# sim:/tb_fir/UUT/PROD4_SG\
# sim:/tb_fir/UUT/PROD5_SG\
# sim:/tb_fir/UUT/PROD6_SG\
# sim:/tb_fir/UUT/PROD7_SG\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(0)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(1)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(2)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(3)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(4)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(5)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(6)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(7)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(8)\
# sim:/tb_fir/UUT/SHIFT_DATA_SG(8)\


run 42 ms
