# create project + add files
create_project prj_ex1_task1 ./prj_ex1_task1 -part xc7z010clg400-1
add_files -norecurse [glob ./src/and_gate.vhd]
add_files -fileset sim_1 -norecurse ./src/and_gate_tb.vhd
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1
