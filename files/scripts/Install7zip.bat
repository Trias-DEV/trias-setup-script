@echo off

echo Installing 7zip...
"%~dp07z2301-x64.exe" /S

:: Check the exit code of the installer
if %ERRORLEVEL% neq 0 (
    echo 7zip installation failed with error code %ERRORLEVEL%.
    pause
    exit
)

echo OK. & echo.