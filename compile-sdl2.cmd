@echo off
rem compile-sdl2.cmd -- Build Angband 4.2.6 SDL2 (graphical) for ArcaOS
rem Run from the Angband-4.2.6\ directory (where lib\ lives).
rem
rem Requires: SDL2, SDL2_ttf, SDL2_image, SDL2_mixer ports
rem           installed under %UNIXROOT%\usr\
rem
rem Usage:
rem   compile-sdl2.cmd          -- full build
rem   compile-sdl2.cmd clean    -- remove objects and exe

setlocal

set EMXOMFLD_TYPE=WLINK
set EMXOMFLD_LINKER=wl.exe
set EMXOMFLD_PRELINK=0

md bin-sdl2 2>NUL

cd src
del main.o 2>NUL
del buildid.o 2>NUL
del init.o 2>NUL
del snd-sdl.o 2>NUL
del sound-core.o 2>NUL
make -f Makefile.sdl2 %1 %2 2>&1 | tee ..\compile-sdl2.log
cd ..

endlocal
