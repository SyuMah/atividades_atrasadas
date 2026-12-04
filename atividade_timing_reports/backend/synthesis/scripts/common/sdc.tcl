proc apply_sdc {period load} {
dc::create_clock -name clk -period $period [dc::get_ports clk]
dc::set_input_delay -clock [dc::get_clocks clk] 1 [dc::remove_from_collection [dc::all_inputs] [dc::get_ports clk]]
dc::set_output_delay -clock [dc::get_clocks clk] 1 [dc::all_outputs]
dc::set_load -pin_load $load [dc::get_ports [dc::all_outputs]]
}
proc slack_of {rpt} {
set f [open $rpt r]
set t [read $f]
close $f
if {[regexp {Path 1: (MET|VIOLATED) \((-?[0-9]+) ps\)} $t -> st sl]} {return [list $st $sl]}
return [list ERR 0]
}
