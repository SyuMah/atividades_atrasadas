source $::env(PROJECT_DIR)/backend/synthesis/scripts/common/load_design.tcl
source ${SCRIPT_DIR}/common/sdc.tcl
set P 12.6
catch {set fh [open ${RPT_DIR}/fmax_period.txt r]; set P [string trim [read $fh]]; close $fh}
apply_sdc $P 0.05
dc::set_load -pin_load 0.05 [dc::get_ports {mem_wdata[1]}]
dc::set_load -pin_load 0.2 [dc::get_ports {mem_wdata[0]}]
proc rep {pfx} {
global RPT_DIR
report_timing -path_type full_clock -nets > ${RPT_DIR}/${pfx}_timing_worst.rpt
report_timing -path_type full_clock -nets -to [dc::get_ports {mem_wdata[0]}] > ${RPT_DIR}/${pfx}_timing_mem_wdata0_200fF.rpt
report_timing -path_type full_clock -nets -to [dc::get_ports {mem_wdata[1]}] > ${RPT_DIR}/${pfx}_timing_mem_wdata1_50fF.rpt
foreach b {0 1} {
foreach e {rise fall} {
catch {report_net_cap_calculation -$e mem_wdata\[$b\] >> ${RPT_DIR}/${pfx}_net_cap.rpt}
}
}
report_design_rules > ${RPT_DIR}/${pfx}_design_rules.rpt
report_gates > ${RPT_DIR}/${pfx}_gates.rpt
report_qor > ${RPT_DIR}/${pfx}_qor.rpt
}
file delete -force ${RPT_DIR}/p2_noopt_net_cap.rpt ${RPT_DIR}/p2_opt_net_cap.rpt
rep p2_noopt
syn_opt
rep p2_opt
exit
