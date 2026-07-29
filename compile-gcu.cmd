@echo off
rem compile-gcu.cmd -- Build Angband 4.2.6 GCU (ncurses) for ArcaOS
rem Run from the Angband-4.2.6\ directory (where lib\ lives).
rem
rem Requires: ncurses port installed under %UNIXROOT%\usr\
rem
rem Usage:
rem   compile-gcu.cmd          -- full build
rem   compile-gcu.cmd clean    -- remove objects and exe

setlocal

set EMXOMFLD_TYPE=WLINK
set EMXOMFLD_LINKER=wl.exe
set EMXOMFLD_PRELINK=0

md bin-gcu 2>NUL

cd src
del main.o 2>NUL
del buildid.o 2>NUL
del init.o 2>NUL
make -f Makefile.os2 %1 %2 2>&1 | tee ..\compile-gcu.log
cd ..

endlocal
