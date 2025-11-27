set_property top ripple_carry_adder_tb [get_filesets sim_1]
update_compile_order -fileset sim_1
reset_run synth_1
set_property -name {xsim.simulate.runtime} -value {10000ns} -objects [get_filesets sim_1]
launch_simulation
