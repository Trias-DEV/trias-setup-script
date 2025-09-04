SET "POWERSHELL_BYPASS=-ExecutionPolicy Bypass -NoLogo -NonInteractive -NoProfile -Command"

:: Lines which are commented-out regard packages/apps which are not removable (at least in this way)

@REM powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Windows.ParentalControls | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Windows.ContactSupport | Remove-AppxPackage" || REM
@REM powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Xbox* | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage microsoft.windowscommunicationsapps | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.SkypeApp | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Zune* | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.WindowsPhone | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.WindowsMaps | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Appconnector | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.WindowsFeedback* | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Windows.FeatureOnDemand.InsiderHub | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Windows.Cortana | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.People | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Bing* | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Getstarted | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.MicrosoftOfficeHub | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.MicrosoftSolitaireCollection | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Messaging | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.CommsPhone | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Advertising.Xaml | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Windows.SecondaryTileExperience | Remove-AppxPackage" || REM
@REM powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Windows.ContentDeliveryManager | Remove-AppxPackage" || REM
@REM powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.BioEnrollment | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.OneConnect | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage *Twitter* | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage king.com.CandyCrushSodaSaga | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage flaregamesGmbH.RoyalRevolt2 | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Facebook.Facebook | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.MinecraftUWP | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage *MarchofEmpires | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.Office.OneNote | Remove-AppxPackage" || REM
powershell %POWERSHELL_BYPASS% "Get-AppxPackage Microsoft.3DBuilder | Remove-AppxPackage" || REM