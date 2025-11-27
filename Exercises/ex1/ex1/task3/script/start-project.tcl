# tcl script
create_project prj_ex1_task3 ./prj_ex1_task3 -part xc7z010clg400-1
add_files -norecurse [glob ../task2/src/half_adder.vhd ./src/full_adder.vhd]
add_files -fileset sim_1 -norecurse ../task2/src/half_adder_tb.vhd ./src/full_adder_tb.vhd
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
