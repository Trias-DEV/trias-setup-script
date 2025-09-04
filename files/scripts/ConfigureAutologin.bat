@echo off

echo Configuring autologin...

set configFilePath=%~dp0..\setupConfig.txt
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "autologinUsername"') do set autologinUsername=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "autologinPassword"') do set autologinPassword=%%b

:: check if account with provided username exists
net user | findstr /B /C:"%autologinUsername%" >nul
:: errorlevel - system var which holds the exit code of last trun command. findstr -> errorlevel = 1 => string not found
if errorlevel 1 (
    echo FATAL. User %autologinUsername% doesn't exist. Ensure that you've provided correct username and password in config file. Script will exit on next keypress.
    pause
    exit
)

reg add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Winlogon" /v AutoAdminLogon /t REG_SZ /f /d 1 > NUL 2>&1
reg add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Winlogon" /v DefaultUserName /t REG_SZ /f /d %autologinUsername% > NUL 2>&1
reg add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Winlogon" /v DefaultPassword /t REG_SZ /f /d %autologinPassword% > NUL 2>&1

echo OK. & echo.