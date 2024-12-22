#!/bin/sh
root_dir=$(dirname "${PWD}")
echo $root_dir

# renew folders
rm -r ${root_dir}/syn
mkdir ${root_dir}/syn ${root_dir}/syn/work

cp ${root_dir}/scripts/.synopsys_dc.setup ${root_dir}/syn
cd ${root_dir}/syn

source /eda/scripts/init_design_vision
clear

dc_shell-xg-t -f ${root_dir}/scripts/dcsyn.tcl