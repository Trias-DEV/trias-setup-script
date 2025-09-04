@echo off
SETLOCAL



:: RESTORE SYSTEM SOUND
call %~dp0files/scripts/Recovery/EnableSystemSounds.bat

:: AUTOLOGIN
reg delete "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Winlogon" /v AutoAdminLogon /f >NUL 2>&1
reg delete "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Winlogon" /v DefaultUserName /f >NUL 2>&1
reg delete "HKLM\Software\Microsoft\Windows NT\CurrentVersion\Winlogon" /v DefaultPassword /f >NUL 2>&1

:: PC NAME
@REM powershell -Command "Rename-Computer -NewName 'PCNAME' -Force"

:: POWERPLAN (SLEEP, HIBERNATE, ETC.)

powercfg -setactive 381b4222-f694-41f0-9685-ff5bb260df2e >NUL 2>&1

:: USB SELECTIVE SUSPEND
reg add "HKLM\SYSTEM\CurrentControlSet\Services\USB" /v DisableSelectiveSuspend /t REG_DWORD /d 0 /f >NUL 2>&1

:: Disable USB selective suspend setting for the active power plan
powercfg /setdcvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 1 >NUL 2>&1
powercfg /setacvalueindex SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 1 >NUL 2>&1

:: NOTIFICATIONS & GESTURES
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /t REG_DWORD /d 0 /f >NUL 2>&1
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\ImmersiveShell" /v "UseActionCenterExperience" /t REG_DWORD /d 1 /f >nul 2>&1

reg add "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v "ToastEnabled" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "EnableBalloonTips" /t REG_DWORD /d 1 /f >NUL 2>&1

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PrecisionTouchPad" /v "EnableEdgy" /t REG_DWORD /d 1 /f >NUL 2>&1
reg add "HKCU\Software\Policies\Microsoft\Windows\EdgeUI" /v "AllowEdgeSwipe" /t REG_DWORD /d 1 /f >NUL 2>&1
reg add "HKLM\SOFTWARE\Microsoft\PolicyManager\default\LockDown" /v "AllowEdgeSwipe" /t REG_DWORD /d 1 /f >nul 2>&1

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PrecisionTouchPad" /v "TwoFingerTapEnabled" /t REG_DWORD /d 1 /f >NUL 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PrecisionTouchPad" /v "ThreeFingerTapEnabled" /t REG_DWORD /d 1 /f >NUL 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PrecisionTouchPad" /v "FourFingerTapEnabled" /t REG_DWORD /d 1 /f >NUL 2>&1

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PrecisionTouchPad" /v "ThreeFingerSlideEnabled" /t REG_DWORD /d 1 /f >NUL 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PrecisionTouchPad" /v "FourFingerSlideEnabled" /t REG_DWORD /d 1 /f >NUL 2>&1

:: WiFi
netsh interface set interface "Wi-Fi" admin=enable

:: BLUETOOTH
PowerShell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files/scripts/Recovery/EnableBluetooth.ps1" > NUL 2>&1

:: WINDOWS UPDATE
reg add "HKLM\Software\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /t REG_DWORD /f /d 0 >NUL 2>&1

sc config wuauserv start= auto >NUL 2>&1
sc config bits start= auto >NUL 2>&1
sc config dosvc start= auto >NUL 2>&1
net start wuauserv >NUL 2>&1
net start bits >NUL 2>&1
net start dosvc >NUL 2>&1

:: TASKBAR
call %~dp0files/scripts/Recovery/RestoreTaskBarAutoHide.bat

:: BLUETOOTH
PowerShell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files/scripts/Recovery/EnableBluetooth.ps1" > NUL 2>&1

:: UNECESSARY APPS (REGISTRY)
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v HideSCAHealth /t REG_DWORD /d 0 /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v DisableSettingSync /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync" /v DisableSettingSyncUserOverride /t REG_DWORD /d 0 /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" /v DisabledByGroupPolicy /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 1 /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\EnhancedStorageDevices" /v TCGSecurityActivationDisabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v DisableFileSyncNGSC /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\safer\codeidentifiers" /v authenticodeenabled /t REG_DWORD /d 1 /f

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v DontSendAdditionalData /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v DisableWebSearch /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v ConnectedSearchUseWeb /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowIndexingEncryptedStoresOrItems /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowSearchToUseLocation /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AlwaysUseAutoLangDetection /t REG_DWORD /d 1 /f


:: TOUCH INDICATORS
reg add "HKEY_CURRENT_USER\Software\Microsoft\Wisp\Touch" /v TouchMode_hold /t REG_DWORD /d 1 /f >NUL 2>&1
reg add "HKEY_CURRENT_USER\Software\Microsoft\Wisp\Touch" /v TouchMode_visualization /t REG_DWORD /d 1 /f >NUL 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Cursors" /v ContactVisualization /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Cursors" /v GestureVisualization /t REG_DWORD /d 1 /f >nul 2>&1

:: WINDOWS EXPLORER KILLER
schtasks /delete /tn "KillExplorer" /f >NUL 2>&1
call %~dp0files/scripts/Recovery/RestoreExplorer.bat >NUL 2>&1

choice /C YN /M "PC should be restarted to finish the recovery. Do you want to force a restart of the PC? (Y/N)"
if errorlevel 2 goto no
if errorlevel 1 goto yes

:no
echo You chose not to restart the PC. Make sure to do so later to finished the PC setup process.
pause
exit

:yes
echo Restarting.
shutdown /r /f /t 0
exit