@echo off
REM Free-Verb-Plate Installer
REM Copies the VST3 bundle to the system Common Files\VST3 folder.

set VST3_DIR=%COMMONPROGRAMFILES%\VST3
set SOURCE_DIR=%~dp0\Free-Verb-Plate.vst3

echo Installing Free-Verb-Plate from %SOURCE_DIR% to %VST3_DIR%...

if not exist "%VST3_DIR%" mkdir "%VST3_DIR%"

xcopy "%SOURCE_DIR%" "%VST3_DIR%\Free-Verb-Plate.vst3" /E /I /H /Y

if %errorlevel% neq 0 (
    echo Installation failed! Please run as Administrator.
    pause
    exit /b %errorlevel%
)

echo Installation successful!
pause
