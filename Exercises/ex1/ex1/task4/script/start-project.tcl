# create project + add files
create_project prj_ex1_task4 ./prj_ex1_task4 -part xc7z010clg400-1
add_files -norecurse [glob ../task2/src/half_adder.vhd ../task3/src/full_adder.vhd ./src/ripple_carry_adder.vhd]
add_files -fileset sim_1 -norecurse ./src/ripple_carry_adder_tb.vhd ../task2/src/half_adder_tb.vhd ../task3/src/full_adder_tb.vhd
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
