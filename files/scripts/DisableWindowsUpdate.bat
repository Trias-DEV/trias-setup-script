@echo off

reg add "HKLM\Software\Policies\Microsoft\Windows" /v WindowsUpdate /t REG_SZ /f /d "" >NUL 2>&1
reg add "HKLM\Software\Policies\Microsoft\Windows\WindowsUpdate" /v AU /t REG_SZ /f /d "" >NUL 2>&1
reg add "HKLM\Software\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /t REG_DWORD /f /d 1 >NUL 2>&1

echo Disabling windows update...
sc config wuauserv start= disabled
sc config bits start= disabled
sc config bits dosvc= disabled
net stop wuauserv
net stop bits
net stop dosvc
echo OK. & echo.