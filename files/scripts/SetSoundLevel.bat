@echo off

echo Setting sound volume...

set configFilePath=%~dp0..\setupConfig.txt
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "soundLevel"') do set soundLevel=%%b

:: Parse soundLevel to int
set /a soundLevelInt=%soundLevel%

:: Map volume (0, 100) to ushort range (0, 65535)
:: Formula: NewValue = ((MaxNewRange - MinNewRange) * (Var - MinOldRange)) / (MaxOldRange - MinOldRange) + MinNewRange
:: In this case, MaxNewRange=65535, MinNewRange=0, MaxOldRange=100, MinOldRange=0
set /a volumeValue=(65535 * %soundLevelInt%) / 100

"%~dp0nircmd-x64/nircmd.exe" setsysvolume %volumeValue% >NUL 2>&1

echo OK. & echo.