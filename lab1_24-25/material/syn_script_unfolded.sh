#!/bin/sh
root_dir=${PWD}

# renew folders
rm -r ${root_dir}/syn/work 
mkdir ${root_dir}/syn/work

cd ${root_dir}/syn

source /eda/scripts/init_design_vision

dc_shell-xg-t -f ${root_dir}/syn/synfile_unfolded.tcl
