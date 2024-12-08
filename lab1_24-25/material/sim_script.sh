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
  ${root_dir}/src/data_maker_new.vhd\
  ${root_dir}/src/clk_gen.vhd\
  ${root_dir}/src/data_sink.vhd\
  ${root_dir}/src/myfir.vhd

# If needed - Compile post syth netlist
#vlog -work work ${root_dir}/netlist/myfir.v

# Compile tb
vlog -work work ${root_dir}/tb/tb_fir.v

# start simulation
#vsim -t 1 ns -voptargs=+acc work.tb_fir -do ${root_dir}/vsim.tcl
vsim work.tb_fir -t ps -voptargs=+acc -do ${root_dir}/vsim.tcl
