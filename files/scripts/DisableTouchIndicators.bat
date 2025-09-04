@echo off

echo Disabling touch indicators...
reg add "HKEY_CURRENT_USER\Software\Microsoft\Wisp\Touch" /v TouchMode_hold /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKEY_CURRENT_USER\Software\Microsoft\Wisp\Touch" /v TouchMode_visualization /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Cursors" /v ContactVisualization /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Cursors" /v GestureVisualization /t REG_DWORD /d 0 /f >nul 2>&1
echo OK. & echo.