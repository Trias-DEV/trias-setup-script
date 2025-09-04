@echo off

echo Creating and configuring (sleep, hibernate, etc.) TriasHighPerformance powerplan...
PowerShell -NoProfile -ExecutionPolicy Bypass -File "%~dp0ConfigurePowerplan.ps1" > NUL 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Desktop" /v ScreenSaveActive /t REG_SZ /d 0 /f 
echo OK & echo.