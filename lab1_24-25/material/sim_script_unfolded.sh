#!/bin/sh
source /eda/scripts/init_questa_core_prime

root_dir=${PWD}
echo "folder = ${root_dir}"

# renew sim folder
rm -r ${root_dir}/sim
mkdir ${root_dir}/sim

# Copy necessary files and switch to sim
cp ./samples.txt ${root_dir}/sim
cp ./results_c.txt ${root_dir}/sim
cd  ${root_dir}/sim

vlib work

# Compile files
vcom -work work  ${root_dir}/src/mytypes.vhd\
  ${root_dir}/src/nb_register.vhd\
  ${root_dir}/src/clk_gen.vhd\
  ${root_dir}/src/data_maker_new_unfolded.vhd\
  ${root_dir}/src/myfir_unfolded_sb.vhd\
  ${root_dir}/src/data_sink_unfolded.vhd  
vlog -work work ${root_dir}/tb/tb_filter_unfolded.v

# start simulation
vsim work.tb_filter -t ns -voptargs=+acc -do ${root_dir}/vsim_unfolded.tcl
