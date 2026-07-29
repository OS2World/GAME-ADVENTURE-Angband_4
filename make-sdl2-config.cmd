@echo off
rem make-sdl2-config.cmd -- Install sdl2init.txt with Gervais 32x32 tiles
rem Run from D:\SWtest\Angband-4.2.6\ on ArcaOS AFTER compile-sdl2.cmd

set CONFIG_DIR=C:\HOME\MARTIN\.config\Angband

echo Creating %CONFIG_DIR% ...
md %CONFIG_DIR% 2>NUL

echo Copying config ...
copy sdl2init-gervais.txt %CONFIG_DIR%\sdl2init.txt

echo Done. Config written to %CONFIG_DIR%\sdl2init.txt
