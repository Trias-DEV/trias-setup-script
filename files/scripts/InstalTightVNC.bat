REM @echo off

echo Installing and configuring TightVNC...

set configFilePath=%~dp0..\setupConfig.txt
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "vncMainPassword"') do set vncMainPassword=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "vncViewOnlyPassword"') do set vncViewOnlyPassword=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "vncControlPassword"') do set vncControlPassword=%%b
echo VNC_MainPass = %vncMainPassword%
echo VNC_viewonlyPass = %vncViewOnlyPassword%
echo VNC_controlPass = %vncControlPassword%

:: Password/viewonly password grant full/restricted rights to connecting user. ControlPassword is required to change configuration of an already running VNC server.
@REM msiexec /i %~dp0..\tightvnc-2.8.81-gpl-setup-64bit.msi /norestart /quiet ^
msiexec /i %~dp0tightvnc-2.8.81-gpl-setup-64bit.msi /norestart /quiet ^
SET_USEVNCAUTHENTICATION=1 ^
VALUE_OF_USEVNCAUTHENTICATION=1 ^
SET_PASSWORD=1 ^
VALUE_OF_PASSWORD=%vncMainPassword% ^
SET_VIEWONLYPASSWORD=1 ^
VALUE_OF_VIEWONLYPASSWORD=%vncViewOnlyPassword% ^
SET_USECONTROLAUTHENTICATION=1 ^
VALUE_OF_USECONTROLAUTHENTICATION=1 ^
SET_CONTROLPASSWORD=1 ^
VALUE_OF_CONTROLPASSWORD=%vncControlPassword%
echo OK. TightVNC was installed, the server should be running & echo.
    