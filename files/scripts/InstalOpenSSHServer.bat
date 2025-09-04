@echo off

echo Installing OpenSSH Server...
"C:\Program Files\7-Zip\7z" e "%~dp0OpenSSH-Win64.zip" -o"C:\Program Files\OpenSSH" -aoa >NUL 2>&1
powershell -ExecutionPolicy Bypass -Command "& 'C:\Program Files\OpenSSH\install-sshd.ps1'"
powershell -Command "New-NetFirewallRule -Name sshd -DisplayName 'OpenSSH SSH Server' -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 22" >$null
sc config sshd start= auto >NUL 2>&1
echo OK. & echo.

:: THIS ONLY WORKS WHEN CONNECTED TO THE INTERNET
@REM echo Checking if SSH Server is already installed...
@REM for /f "delims=" %%a in ('powershell -Command "(Get-WindowsCapability -Online | Where-Object Name -like 'OpenSSH.Server*').State"') do set sshInstalled=%%a

@REM if %sshInstalled%=="Installed" (
@REM     echo Installing SSH Server. This can take several minutes and the progress bar may appear unresponsive...

@REM     powershell -Command "Add-WindowsCapability -Online -Name 'OpenSSH.Server~~~~0.0.1.0'"
@REM     powershell -Command "Start-Service sshd"
@REM     powershell -Command "Set-Service -Name sshd -StartupType 'Automatic'"

@REM     echo OK & echo.
@REM ) else (
@REM     echo OK. SSH Server already installed. & echo.
@REM )