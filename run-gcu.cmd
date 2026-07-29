@echo off
rem run-gcu.cmd -- Launch Angband 4.2.6 in GCU (ncurses) mode
rem Run from the Angband-4.2.6\ directory (where lib\ lives).

set TERM=ansi
set TERMINFO=%UNIXROOT%\usr\share\terminfo
bin-gcu\angband.exe -mgcu %1 %2 %3
