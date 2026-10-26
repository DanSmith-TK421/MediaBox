@echo off
setlocal enabledelayedexpansion

set "SCAD_FILE=%~dp0elitebook_645_g9_htpc.scad"

rem Check known OpenSCAD paths in order of preference:
set "CANDIDATES[0]=%LOCALAPPDATA%\Programs\openscad-2021.01\openscad.exe"
set "CANDIDATES[1]=%USERPROFILE%\.gemini\antigravity\brain\5d751864-3c3b-4e87-9930-6476d1b26c83\scratch\OpenSCAD\openscad-2021.01\openscad.exe"
set "CANDIDATES[2]=%ProgramFiles%\OpenSCAD\openscad.exe"
set "CANDIDATES[3]=%ProgramFiles(x86)%\OpenSCAD\openscad.exe"
set "CANDIDATES[4]=%LOCALAPPDATA%\Programs\OpenSCAD\openscad.exe"

for /L %%i in (0,1,4) do (
    set "CANDIDATE=!CANDIDATES[%%i]!"
    if exist "!CANDIDATE!" (
        set "OPENSCAD=!CANDIDATE!"
        goto :launch
    )
)

where openscad.exe >nul 2>&1
if %ERRORLEVEL% equ 0 (
    set "OPENSCAD=openscad.exe"
    goto :launch
)

echo OpenSCAD executable was not found on your system.
echo Downloading portable OpenSCAD (no installation required)...
set "TARGET_DIR=%LOCALAPPDATA%\Programs\openscad-2021.01"
if not exist "%LOCALAPPDATA%\Programs" mkdir "%LOCALAPPDATA%\Programs"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$zip = Join-Path $env:TEMP 'openscad.zip'; Invoke-WebRequest -Uri 'https://files.openscad.org/OpenSCAD-2021.01-x86-64.zip' -OutFile $zip; Expand-Archive -Path $zip -DestinationPath (Join-Path $env:LOCALAPPDATA 'Programs') -Force; Remove-Item $zip"

if exist "%TARGET_DIR%\openscad.exe" (
    set "OPENSCAD=%TARGET_DIR%\openscad.exe"
    goto :launch
)

echo.
echo Unable to locate or automatically download OpenSCAD.
echo Please download OpenSCAD manually from https://openscad.org/downloads.html
pause
exit /b 1

:launch
echo Found OpenSCAD at: "%OPENSCAD%"
start "" "%OPENSCAD%" "%SCAD_FILE%"
