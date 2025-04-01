#!/bin/sh
source /eda/scripts/init_questa_core_prime

root_dir=${PWD}
echo "folder = ${root_dir}"

# # renew sim folder
rm -r ${root_dir}/sim
mkdir ${root_dir}/sim
cd ${root_dir}/sim

# # Copy necessary files and switch to sim
vlib work

# # Compile files
vlog -work work  ${root_dir}/fetch_align.sv\
  ${root_dir}/tb_align.sv\

# # start simulation
# #vsim -t 1 ns -voptargs=+acc work.tb_fir -do ${root_dir}/vsim.tcl
vsim work.align_tb -voptargs=+acc -do ${root_dir}/vsim.tcl
