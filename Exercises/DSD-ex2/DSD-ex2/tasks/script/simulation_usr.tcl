#close_sim
reset_run synth_1
set_property top universal_shift_reg_tb.vhd [get_filesets sim_1]
set_property top_lib xil_defaultlib [get_filesets sim_1]
update_compile_order -fileset sim_1
set_property -name {xsim.simulate.runtime} -value {100us} -objects [get_filesets sim_1]
launch_simulation
