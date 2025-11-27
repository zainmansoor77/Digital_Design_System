# tcl script
create_project prj_ex1_task2 ./prj_ex1_task2 -part xc7z010clg400-1 
add_files -norecurse [glob ./src/half_adder.vhd]
add_files -fileset sim_1 -norecurse ./src/half_adder_tb.vhd
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
