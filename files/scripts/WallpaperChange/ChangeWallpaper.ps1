# PowerShell script to set the desktop wallpaper
Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;

public class Wallpaper {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
}
"@

# Define SPI constants
$SPI_SETDESKWALLPAPER = 0x0014
$SPIF_UPDATEINIFILE = 0x01
$SPIF_SENDWININICHANGE = 0x02

# Get the current script's directory
$ScriptPath = Split-Path -Path $MyInvocation.MyCommand.Definition -Parent

# Combine with the relative image path
$RelativeImagePath = ".\DesktopImg.jpg"
$AbsoluteImagePath = Resolve-Path -Path (Join-Path -Path $ScriptPath -ChildPath $RelativeImagePath)

# Set the wallpaper
[Wallpaper]::SystemParametersInfo($SPI_SETDESKWALLPAPER, 0, $AbsoluteImagePath, $SPIF_UPDATEINIFILE -bor $SPIF_SENDWININICHANGE)

# Update the registry with new wallpaper path
$registryPath = "HKCU:\Control Panel\Desktop"
$registryValue = "Wallpaper"
Set-ItemProperty -Path $registryPath -Name $registryValue -Value $AbsoluteImagePath