@echo off

echo Changing PC name...

set configFilePath=%~dp0..\setupConfig.txt
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "pcName"') do set pcName=%%b

powershell -Command "Rename-Computer -NewName '%pcName%' -Force"

echo OK. New name = %pcName% & echo.