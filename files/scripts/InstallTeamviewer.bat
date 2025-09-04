echo off

echo Installing TeamViewer...

set configFilePath=%~dp0..\setupConfig.txt
echo Reading config...
echo Config file path: %configFilePath%

for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "teamviewerAssignmentId"') do set teamviewerAssignmentId=%%b

set msiPath=%~dp0TeamViewer_Host.msi
set customConfigId=6vv6hzt
set apiToken=22126180-qBYNh6OQDqRXzMkG3Ljl
echo MSI_PATH = %msiPath%

msiexec /i "%msiPath%" /qn CUSTOMCONFIGID="%customConfigId%" APITOKEN="%apiToken%"

@REM Make sure that TeamViewer is running
"C:\Program Files (x86)\TeamViewer\TeamViewer.exe"
timeout /t 10 /nobreak

"C:\Program Files (x86)\TeamViewer\TeamViewer.exe" assignment --id %teamviewerAssignmentId%

echo OK. & echo.