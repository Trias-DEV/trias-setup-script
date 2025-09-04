@echo off

echo Configuring remote desktop...
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 0 /f > NUL 2>&1
netsh advfirewall firewall set rule group="remote desktop" new enable=Yes > NUL 2>&1
echo OK. Remote desktop enabled. PC name: & hostname & echo.