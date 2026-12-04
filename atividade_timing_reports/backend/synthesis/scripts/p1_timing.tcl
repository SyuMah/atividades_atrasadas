source $::env(PROJECT_DIR)/backend/synthesis/scripts/common/load_design.tcl
source ${SCRIPT_DIR}/common/sdc.tcl
source ${SCRIPT_DIR}/common/arcs.tcl
apply_sdc 100 0.05
report_timing -path_type full_clock -nets -fields {cell fanout load transition delay arrival} > ${RPT_DIR}/p1_10MHz_timing_fields.rpt
report_timing -path_type full_clock -nets > ${RPT_DIR}/p1_10MHz_timing_pins.rpt
catch {report_clocks > ${RPT_DIR}/p1_clocks.rpt}
report_arcs ${RPT_DIR}/p1_10MHz_timing_pins.rpt ${RPT_DIR}/p1_net_cap.rpt ${RPT_DIR}/p1_slew.rpt
exit
