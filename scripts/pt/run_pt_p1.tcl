set link_path "./../ref/lib/stdcell_rvt/saed32rvt_ss0p7vn40c.db" 

read_verilog "./../ICCII/results/full_adder.routed.v"
link_design
current_design full_adder 


read_sdc ./../CONSTRAINTS/full_adder.sdc
remove_input_delay [get_ports Clock] 

read_parasitics "./../ICCII/results/full_adder_func::nom.spef.p1_125.spef"

update_timing -full

report_timing
set report_default_significant_digits 6 
report_timing
report_timing -delay_type min

report_design

read_sdc -echo ./../CONSTRAINTS/full_adder.sdc

check_timing -verbose > ./reports/check_timing/check_timing.p1_report
report_global_timing > ./reports/timing/report_global_timing.p1_report
report_global_timing
report_clock -skew -attribute > ./reports/clock/report_clock.p1_report
report_analysis_coverage > ./reports/analysis_coverage/report_analysis_coverage.p1_report
report_timing -slack_lesser_than 0.0 -delay min_max -nosplit -input -net  > ./reports/timing/report_timing.p1_report

### to get the alternatice cells. For ex. to find alternative cell for cell U9
get_alternative_lib_cells U9

### to replace the current cell by alternative cell
size_cell U9 saed32rvt_ss0p7vn40c/FADDX2_RVT



