# create project + add files
create_project prj_ex4 ./prj_ex4 -part xc7z010clg400-1
add_files -norecurse [glob ./src/d_ff.vhd ./src/johnson_cnt.vhd ./src/gray_cnt.vhd ./src/shift_reg.vhd ./src/universal_shift_reg.vhd]
add_files -fileset sim_1 -norecurse ./src/d_ff_tb.vhd ./src/johnson_cnt_tb.vhd ./src/gray_cnt_tb.vhd ./src/shift_reg_tb.vhd ./src/universal_shift_reg_tb.vhd ./sim/usr_8_in.txt ./sim/usr_8_out.txt
set_property file_type {VHDL 2008} [get_files src/universal_shift_reg_tb.vhd]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
