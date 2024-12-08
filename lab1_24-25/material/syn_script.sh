#!/bin/sh
root_dir=${PWD}

# renew folders
rm -r ${root_dir}/syn/work ${root_dir}/netlist
mkdir ${root_dir}/syn/work ${root_dir}/netlist

cd ${root_dir}/syn

source /eda/scripts/init_design_vision
clear
dc_shell-xg-t -f ${root_dir}/syn/synfile.tcl