source $::env(PROJECT_DIR)/backend/synthesis/scripts/common/load_design.tcl
source ${SCRIPT_DIR}/common/sdc.tcl
file mkdir ${RPT_DIR}/sweep
set out [open ${RPT_DIR}/p1_sweep_freq.rpt w]
puts $out [format "%-12s %-12s %-12s %s" period_ns freq_MHz slack_ps status]
set best ""
foreach t {100 50 25 15 13 12.7 12.6 12.5 12.4 12 10} {
apply_sdc $t 0.05
report_timing > ${RPT_DIR}/sweep/p_${t}ns.rpt
lassign [slack_of ${RPT_DIR}/sweep/p_${t}ns.rpt] st sl
puts $out [format "%-12s %-12.2f %-12s %s" $t [expr {1000.0/$t}] $sl $st]
if {$st eq "MET"} {set best $t}
}
puts $out "Fmax: periodo minimo sem violacao = $best ns ([format %.2f [expr {1000.0/$best}]] MHz)"
close $out
set fh [open ${RPT_DIR}/fmax_period.txt w]
puts $fh $best
close $fh
exit
