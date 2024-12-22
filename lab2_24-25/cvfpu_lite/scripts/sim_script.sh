#!/bin/sh
source /eda/scripts/init_questa_core_prime

root_dir=$(dirname "${PWD}")
echo $root_dir

# renew sim folder
rm -r ${root_dir}/sim
mkdir ${root_dir}/sim

cd  ${root_dir}/sim

vlib work

clear

# Compile files
vlog -work work  ${root_dir}/src/cf_math_pkg.sv\
    ${root_dir}/src/lzc.sv\
    ${root_dir}/src/rr_arb_tree.sv\
    ${root_dir}/src/fpnew_pkg.sv\
    ${root_dir}/src/fpnew_classifier.sv\
    ${root_dir}/src/fpnew_rounding.sv\
    ${root_dir}/src/fpnew_fma.sv\
    ${root_dir}/src/fpnew_opgroup_fmt_slice.sv\
    ${root_dir}/src/fpnew_opgroup_block.sv\
    ${root_dir}/src/fpnew_top.sv

vcom -work work ${root_dir}/tb/clk_gen.vhd ${root_dir}/tb/data_gen16.vhd

# start RTL simulation
vlog -work work ${root_dir}/tb/tb_fpnew_top_rtl.sv
vsim work.tb_fpnew_top -t 10ps -voptargs=+acc -do ${root_dir}/scripts/vsim.tcl