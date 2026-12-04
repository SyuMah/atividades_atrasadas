proc path_elems {rpt} {
set f [open $rpt r]
set lines [split [read $f] "\n"]
close $f
set cnt 0
set on 0
set seen 0
set pins {}
set nets {}
foreach l $lines {
if {[string match "*Timing Point*" $l]} {
incr cnt
set on [expr {$cnt == 2}]
set seen 0
continue
}
if {!$on} continue
if {[string index $l 0] eq "#" || [string trim $l] eq ""} {
if {$seen} {set on 0}
continue
}
set seen 1
if {[regexp {^\s+(\S+)\s.*\(net\)} $l -> n]} {
lappend nets $n
} elseif {[regexp {^\s+(\S+/\S+)\s} $l -> p]} {
lappend pins $p
}
}
return [list $pins $nets]
}
proc hdr {f txt} {
set fh [open $f a]
puts $fh $txt
close $fh
}
proc report_arcs {rpt capf slewf} {
lassign [path_elems $rpt] pins nets
file delete -force $capf $slewf
foreach n $nets {
foreach e {rise fall} {
hdr $capf "### net $n ($e)"
catch {report_net_cap_calculation -$e $n >> $capf}
}
}
foreach p $pins {
if {![regexp {/(Q|QN|CO|S|Y|Z)$} $p]} continue
foreach e {rise fall} {
hdr $slewf "### driver pin $p ($e)"
catch {report_slew_calculation -$e $p >> $slewf}
}
}
puts "ARCS: [llength $pins] pins, [llength $nets] nets"
}
