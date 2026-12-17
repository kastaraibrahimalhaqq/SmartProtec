@echo off
setlocal

title Smart Protect Installer

echo ==================================
echo SMART PROTEC INSTALLER
echo ==================================
echo.
echo Installing...

set "APPDIR=%LOCALAPPDATA%\SmartProtec"

if not exist "%APPDIR%" mkdir "%APPDIR%"

copy /Y "%~dp0SmartProtec.jar" "%APPDIR%\SmartProtec.jar"

if error level 1 (
    echo.
    echo INSTALLATION FAILED.
    pause
    exit /b 1
)

echo.
echo Smart Protect installed successfully.
echo Location:
echo %APPDIR%
echo.

echo Running Smart Protect...
start "" javaw -jar "%APPDIR%\SmartProtec.jar"

exit /b 0