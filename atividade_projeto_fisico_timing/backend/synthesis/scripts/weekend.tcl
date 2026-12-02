

# Last update: 2024/05/08

#-----------------------------------------------------------------------------
# General Comments
#-----------------------------------------------------------------------------
puts "  "
puts "  "
puts "  "
puts "  "

#-----------------------------------------------------------------------------
# Main Custom Variables Design Dependent (set local)
#-----------------------------------------------------------------------------
set PROJECT_DIR $env(PROJECT_DIR)
set TECH_DIR $env(TECH_DIR)
set DESIGNS $env(DESIGNS)
set HDL_NAME $env(HDL_NAME)
set INTERCONNECT_MODE ple


#-----------------------------------------------------------------------------
# MAIN Custom Variables to be used in SDC (constraints file)
#-----------------------------------------------------------------------------
set MAIN_CLOCK_NAME clk
set MAIN_RST_NAME rst_n
set BEST_LIB_OPERATING_CONDITION PVT_1P32V_0C
set WORST_LIB_OPERATING_CONDITION PVT_0P9V_125C
set period_clk 100.0  ;#clk = 10.00 MHz = 100 s (period)
set clk_uncertainty 0.25 ;# ns (“a guess”)
set clk_latency 0.35 ;# ns (“a guess”)
set in_delay 1 ;# ns
set out_delay 2.958 ;#ns 
set out_load 0.045 ;#pF 
set slew "146 164 264 252" ;#minimum rise, minimum fall, maximum rise and maximum fall 
set slew_min_rise 0.146 ;# ns
set slew_min_fall 0.164 ;# ns
set slew_max_rise 0.264 ;# ns
set slew_max_fall 0.252 ;# ns
#
set WORST_LIST {slow_vdd1v0_basicCells.lib} 
set BEST_LIST {fast_vdd1v2_basicCells.lib} 
set LEF_LIST {gsclib045_tech.lef gsclib045_macro.lef}
set WORST_CAP_LIST ${TECH_DIR}/gpdk045_v_6_0/soce/gpdk045.basic.CapTbl
set QRC_LIST ${TECH_DIR}/gpdk045_v_6_0/qrc/rcworst/qrcTechFile



#-----------------------------------------------------------------------------
# Load Path File
#-----------------------------------------------------------------------------
source ${PROJECT_DIR}/backend/synthesis/scripts/common/path.tcl

#-----------------------------------------------------------------------------
# Load Tech File
#-----------------------------------------------------------------------------
source ${SCRIPT_DIR}/common/tech.tcl
set_db init_hdl_search_path "${DEV_DIR} ${FRONTEND_DIR}"
read_hdl -language vhdl ${DESIGNS}.vhd
elaborate ${HDL_NAME}
set_db auto_ungroup none
syn_generic ${HDL_NAME}
syn_map ${HDL_NAME}
dc::create_clock -name clk -period 10 [dc::get_ports clk]
dc::set_input_delay -clock [dc::get_clocks clk] 1 [dc::remove_from_collection [dc::all_inputs] [dc::get_ports clk]]
report_timing > ${RPT_DIR}/${HDL_NAME}_0_base_timing.rpt
dc::set_output_delay -clock [dc::get_clocks clk] 1.5 [dc::all_outputs]
report_timing > ${RPT_DIR}/${HDL_NAME}_a_output_delay_timing.rpt
dc::set_clock_uncertainty 0.5 [dc::get_clocks clk]
report_timing > ${RPT_DIR}/${HDL_NAME}_b_uncertainty_timing.rpt
dc::set_clock_latency 1.25 [dc::get_clocks clk]
report_timing > ${RPT_DIR}/${HDL_NAME}_c_latency_timing.rpt
foreach {tag v} {50fF 0.05 300fF 0.3 500fF 0.5} {
  dc::set_load -pin_load $v [dc::get_ports [dc::all_outputs]]
  report_timing > ${RPT_DIR}/${HDL_NAME}_d_carga_${tag}_timing.rpt
  report_design_rules > ${RPT_DIR}/${HDL_NAME}_d_carga_${tag}_drc.rpt
}
dc::set_load -pin_load 0.05 [dc::get_ports [dc::all_outputs]]
syn_opt
report_timing > ${RPT_DIR}/${HDL_NAME}_e_syn_opt_timing.rpt
report_area > ${RPT_DIR}/${HDL_NAME}_e_syn_opt_area.rpt
report_gates > ${RPT_DIR}/${HDL_NAME}_e_syn_opt_gates.rpt
report_qor > ${RPT_DIR}/${HDL_NAME}_e_syn_opt_qor.rpt
report_design_rules > ${RPT_DIR}/${HDL_NAME}_e_syn_opt_drc.rpt
write_sdf -edge check_edge -setuphold merge_always -nonegchecks -recrem split -version 3.0 -design ${HDL_NAME} > ${DEV_DIR}/${HDL_NAME}_worst.sdf
write_hdl ${HDL_NAME} > ${DEV_DIR}/${HDL_NAME}.v
exit
