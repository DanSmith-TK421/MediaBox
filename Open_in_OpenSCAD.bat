@echo off
rem Opens the enclosure model in OpenSCAD. Uses the portable zip (no admin rights needed),
rem extracted from https://files.openscad.org/OpenSCAD-2021.01-x86-64.zip into %LOCALAPPDATA%\Programs,
rem then falls back to an installed copy or one on PATH.
set "OPENSCAD=%LOCALAPPDATA%\Programs\openscad-2021.01\openscad.exe"
if not exist "%OPENSCAD%" set "OPENSCAD=%ProgramFiles%\OpenSCAD\openscad.exe"
if not exist "%OPENSCAD%" set "OPENSCAD=openscad.exe"
start "" "%OPENSCAD%" "%~dp0elitebook_645_g9_htpc.scad"
