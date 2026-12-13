# command: PKGRUN.TCL a "b c"
# A script in C:\, run by the installed package's TCL.EXE by its full
# name: it needs no Tcl library, no start-up file and no environment
# variable, and its directory is not on PATH.
set tclvars {}
foreach name [lsort [array names env]] {
    if [string match TCL* [string toupper $name]] {lappend tclvars $name}
}
puts "Tcl variables: [llength $tclvars] $tclvars"
puts "library: [catch {info library}]"
set path {}
catch {set path [string toupper $env(PATH)]}
puts "TCL16 on PATH: [expr {[string first TCL16 $path] >= 0}]"
proc fact {n} {
    if {$n <= 1} {return 1}
    return [expr {$n * [fact [expr {$n - 1}]]}]
}
puts "fact 7: [fact 7]"
puts "args: $argc $argv"
