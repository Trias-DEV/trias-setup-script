@echo off
SETLOCAL EnableDelayedExpansion

echo Checking if script was run with admin privilages...

net session >nul 2>&1
if %errorLevel% == 0 (
    echo OK. & echo.
) else (
    echo ERROR. Run the script in admin mode!
    pause
    exit
)

:: CONFIG READING
:: Read variable values from the external configFile
set configFilePath=%~dp0files\setupConfig.txt
echo Reading config...
echo Config file path: %configFilePath%

for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "backupRegistry"') do set backupRegistry=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "setPowershellScriptPolicy"') do set setPowershellScriptPolicy=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "install7z"') do set install7z=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "installSshServer"') do set installSshServer=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "installTightVnc"') do set installTightVnc=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "installTeamViewer"') do set installTeamViewer=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "enableRemoteDesktop"') do set enableRemoteDesktop=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "configurePowerplan"') do set configurePowerplan=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "configureAutologin"') do set configureAutologin=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableUsbSelectiveSuspend"') do set disableUsbSelectiveSuspend=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableNotificationsSounds"') do set disableNotificationsSounds=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "setSoundLevel"') do set setSoundLevel=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "changePcName"') do set changePcName=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableNotificationsAndGestures"') do set disableNotificationsAndGestures=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableWiFi"') do set disableWiFi=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableBluetooth"') do set disableBluetooth=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "changeWallpaper"') do set changeWallpaper=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableWindowsUpdate"') do set disableWindowsUpdate=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableWindowsAppsRegistry"') do set disableWindowsAppsRegistry=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "uninstallUnnecessaryApps"') do set uninstallUnnecessaryApps=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "hideTaskbar"') do set hideTaskbar=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "addFirewallRules"') do set addFirewallRules=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableTouchIndicators"') do set disableTouchIndicators=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "scheduleExplorerKiller"') do set scheduleExplorerKiller=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "autoCloseBlockingAppsOnShutdown"') do set autoCloseBlockingAppsOnShutdown=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "enableDarkMode"') do set enableDarkMode=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disableLockScreen"') do set disableLockScreen=%%b
for /f "tokens=1,* delims==" %%a in ('type %configFilePath% ^| findstr /i "disablePowerManagmentInConnectedStandbyMode"') do set disablePowerManagmentInConnectedStandbyMode=%%b

echo OK. & echo.

:: REGISTRY BACKUP
if not "!backupRegistry!"=="true" (
    echo ****************************************************************************************
    echo DANGER! Skipping registry backup.
    echo Are you sure you want to continue without registry backup? If not close this window now!
    echo Script execution will proceed in 15s...
    echo ****************************************************************************************
    timeout /t 15 /nobreak >nul

    goto skipRegistryBackup
)

call %~dp0files/scripts/BackupRegistry.bat
:skipRegistryBackup

:: POWERSHELL SCRIPT POLICY
if not "!setPowershellScriptPolicy!"=="true" (
    echo Skipping setting powershell script policy & echo.
    goto skipPowershellScriptPolicy
)

echo Setting powershell script execution policy to "RemoteSigned" for LocalMachine...
powershell -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope LocalMachine" -Force
echo OK & echo.
:skipPowershellScriptPolicy

:: 7zip
if not "!install7z!"=="true" (
    echo Skipping 7zip install & echo.
    goto skip7zipInstall
)

call %~dp0files/scripts/Install7zip.bat
:skip7zipInstall

:: SSH SERVER
if not "!installSshServer!"=="true" (
    echo Skipping ssh server install & echo.
    goto skipSSHInstall
)

call %~dp0files/scripts/InstalOpenSSHServer.bat
:skipSSHInstall

:: TIGHT VNC
if not "!installTightVnc!"=="true" (
    echo Skipping Tight VNC install & echo.
    goto skipTightVNCInstall
)

call %~dp0files/scripts/InstalTightVNC.bat
:skipTightVNCInstall

:: TEAMVIEWER
if not "!installTeamViewer!"=="true" (
    echo Skipping TeamViewer install & echo.
    goto skipTeamViewer
)

call %~dp0files/scripts/InstallTeamviewer.bat
:skipTeamViewer

:: REMOTE DESKTOP

if not "!enableRemoteDesktop!"=="true" (
    echo Skipping remote desktop setup & echo.
    goto skipRemoteDesktop
)

call %~dp0files/scripts/EnableRemoteDeskopt.bat
:skipRemoteDesktop

:: CONFIGURE POWERPLAN (and screensaver)
if not "!configurePowerplan!"=="true" (
    echo Skipping sleep, hibernate and screensaver config & echo.
    goto skipSleepHibernateScreensaver
)

call %~dp0files/scripts/ConfigurePowerplan.bat
:skipSleepHibernateScreensaver

:: AUTOLOGIN
if not "!configureAutologin!"=="true" (
    echo Skipping autologin configuration & echo.
    goto skipAutologinConfiguration
)

call %~dp0files/scripts/ConfigureAutologin.bat
:skipAutologinConfiguration

:: DISABLE USB SELECTIVE SUSPEND
if not "!disableUsbSelectiveSuspend!"=="true" (
    echo Skipping usb selective suspend & echo.
    goto skipDisableUsbSelectiveSuspend
)

call %~dp0files/scripts/DisableUsbSelectiveSuspend.bat
:skipDisableUsbSelectiveSuspend

:: DISABLE SYSTEM SOUNDS
if not "!disableNotificationsSounds!"=="true" (
    echo Skipping system sound disable & echo.
    goto skipSystemSoundDisable
)

call %~dp0files/scripts/DisableSystemSound.bat
:skipSystemSoundDisable

:: SET SOUND LEVEL
if not "!setSoundLevel!"=="true" (
    echo Skipping setting sound level & echo.
    goto skipSoundLevelSet
)

call %~dp0files/scripts/SetSoundLevel.bat
:skipSoundLevelSet

:: Change PC name
if not "!changePcName!"=="true" (
    echo Skipping PC name change & echo.
    goto skipChangePcName
)

call %~dp0files/scripts/ChangePcName.bat
:skipChangePcName

:: Notifications & gestures

if not "!disableNotificationsAndGestures!"=="true" (
    echo Skipping notifications and gestures disable & echo.
    goto skipNotificationsAndGesturesDisable
)

call %~dp0files/scripts/DisableNotificationsAndGestures.bat
:skipNotificationsAndGesturesDisable

:: WiFi
if not "!disableWiFi!"=="true" (
    echo Skipping disabling WiFi & echo.
    goto skipWiFiDisable
)

echo Disabling WiFi...
netsh interface set interface "Wi-Fi" admin=disable
echo OK. & echo.

:skipWiFiDisable

:: BLUETOOTH
if not "!disableBluetooth!"=="true" (
    echo Skipping disabling Bluetooth & echo.
    goto skipBluetoothDisable
)

echo Disabling Bluetooth...
PowerShell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files/scripts/DisableBleutooth.ps1" > NUL 2>&1
echo OK. & echo.

:skipBluetoothDisable

:: WALLPAPER CHANGE
if not "!changeWallpaper!"=="true" (
    echo Skipping wallpaper change & echo.
    goto skipWallpaperChange
)

echo Changing wallpaper...
PowerShell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files/scripts/WallpaperChange/ChangeWallpaper.ps1" > NUL 2>&1
echo OK. & echo.

:skipWallpaperChange

:: DISABLE WINDOWS UPDATE
if not "!disableWindowsUpdate!"=="true" (
    echo Skipping windows update disable & echo.
    goto skipWindowsUpdateDisable
)

call %~dp0files/scripts/DisableWindowsUpdate.bat
:skipWindowsUpdateDisable

:: DISABLE UNNECESSARY WINDOWS APPS (registry)

if not "!disableWindowsAppsRegistry!"=="true" (
    echo Skipping unneeded registry windows apps and features & echo.
    goto skipUnneededWindowsAppsRegistryDisable
)

call %~dp0files/scripts/DisableUnnecessaryAppsRegistry.bat
:skipUnneededWindowsAppsRegistryDisable

:: UNINSTALL UNNECESSARY APPS
if not "!uninstallUnnecessaryApps!"=="true" (
    echo Skipping unnecessary apps uninstall & echo.
    goto skipUnnecessaryAppsUninstall
)

echo Uninstalling unnecessary apps...
call %~dp0files/scripts/DisableApps.bat
echo OK. & echo.

:skipUnnecessaryAppsUninstall

:: TASKBAR
if not "!hideTaskbar!"=="true" (
    echo Skipping hiding the taskbar & echo.
    goto skipTaskbarHide
)

call %~dp0files/scripts/SetTaskbarAutoHide.bat
:skipTaskbarHide

:: FIREWALL RULES
if not "!addFirewallRules!"=="true" (
    echo Skipping Firewall rules & echo.
    goto skipFirewallRules
)

call %~dp0files/scripts/ConfigureFirewallRules.bat
:skipFirewallRules

:: TOUCH INDICATORS
if not "!disableTouchIndicators!"=="true" (
    echo Skipping touch indicators & echo.
    goto skipTouchIndicators
)

call %~dp0files/scripts/DisableTouchIndicators.bat
:skipTouchIndicators

:: WINDOWS EXPLORER KILLER
if not "!scheduleExplorerKiller!"=="true" (
    echo Skipping touch adding explorer killer to schedule & echo.
    goto skipExplorerKiller
)

schtasks /create /tn "KillExplorer" /tr "%~dp0files/scripts/KillExplorer.bat" /sc ONLOGON
:skipExplorerKiller

:: DISABLE APPS BLOCKING SHUTDOWN NOTIFICATION
if not "!autoCloseBlockingAppsOnShutdown!"=="true" (
    echo Skipping shutdown blocking apps notification disable & echo.
    goto skipShutdownBlockingAppsNotificationDisable
)

call %~dp0files/scripts/DisableShutdownBlockingAppsNotification.bat
:skipShutdownBlockingAppsNotificationDisable

:: ENABLE DARK MODE
if not "!enableDarkMode!"=="true" (
    echo Skipping dark mode & echo.
    goto skipDarkMode
)

call %~dp0files/scripts/EnableDarkMode.bat
:skipDarkMode

:: DISABLE LOCK SCREEN
if not "!disableLockScreen!"=="true" (
    echo Skipping lock screen disable & echo.
    goto skipLockscreen
)

reg add "HKLM\Software\Policies\Microsoft\Windows\Personalization" /v "NoLockScreen" /t REG_DWORD /d 1 /f >nul 2>&1
:skipLockscreen

:: DISABLE LOCK SCREEN
if not "!disablePowerManagmentInConnectedStandbyMode!"=="true" (
    echo Skipping power managment in connected standby mode disable & echo.
    goto skipPowerManagmentStandbyMode
)

reg add "HKLM\Software\Policies\Microsoft\Windows\WcmSvc\GroupPolicy" /v "fDisablePowerManagement" /t REG_DWORD /d 1 /f >nul 2>&1
:skipPowerManagmentStandbyMode


:: Will accept y/Y or n/N
choice /C YN /M "PC should be restarted to finish the configuration. Do you want to force a restart of the PC? (Y/N)"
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