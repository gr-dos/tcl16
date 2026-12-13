Tcl16 @VERSION@
==========

Tcl16 is a Tcl interpreter for real-mode DOS: Tiny Tcl 6.8.1, the Tcl
6.7 language, with a DOS command line, DOS text and paths, exec and the
dos command. It runs on an 8086 or 8088 PC or better, needs no DOS
extender and no 8087, and has been tested on MS-DOS 4.00, GR-DOS and
DOSBox-X.

  https://github.com/gr-dos/tcl16


Installing
----------

TCL.EXE is the whole interpreter. It reads no library or start-up files
and needs nothing set in the environment, so the TCL16 directory can go
anywhere, on any drive. On GR-DOS it goes in C:\LANG:

    C:\LANG\TCL16\TCL.EXE       the interpreter
    C:\LANG\TCL16\LICENSE.TXT   its license notices
    C:\LANG\TCL16\TCL16.LIC     Tcl16's own license
    C:\LANG\TCL16\README.TXT    this file

Run it by its full name, C:\LANG\TCL16\TCL.EXE, from any directory, or
put C:\LANG\TCL16 on PATH and run TCL. It needs about 175 KB of free
conventional memory, and FILES=20 in CONFIG.SYS to run other programs
with exec.


Using it
--------

    TCL                     interactive: "% " prompt; end with EXIT or Ctrl-Z
    TCL SCRIPT.TCL A B      run a script; argv0, argv and argc are set
    TCL -e "puts [pwd]"     run the commands given
    TCL /?                  says which Tcl16 this is, and its usage

The dialect is Tcl 6.7: expr takes one argument, so brace it
(expr {$x * 2}), and there is no switch (use case). Scripts may have
DOS (CR LF) line ends. The project's docs/COMPATIBILITY.md has the
details.


Files
-----

    TCL.EXE      the interpreter
    LICENSE.TXT  the notices of everything in TCL.EXE: Tcl16's and Tiny
                 Tcl's (the Tcl license), and libc16's and libkitchen16's
                 (MIT)
    TCL16.LIC    Tcl16's own license, the Tcl license, alone
    README.TXT   this file
