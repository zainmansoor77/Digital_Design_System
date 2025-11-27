set_property top full_adder_tb [get_filesets sim_1]
update_compile_order -fileset sim_1
reset_run synth_1
set_property -name {xsim.simulate.runtime} -value {1000ns} -objects [get_filesets sim_1]
launch_simulation
