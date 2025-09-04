@echo off

echo Adding firewall rules...

set firewallRulesFilePath=%~dp0..\firewallRules.txt
echo Path to file with firewall rules: %firewallRulesFilePath%

::force UTF-8 since firewall rules may contain polish chars
chcp 65001 > nul
set /a "rulesCount=0"
:: Loop through all lines in the .txt file. Disregard any lines starting with // - they are comments
for /F "usebackq delims=" %%A in ("%firewallRulesFilePath%") do (
    set "line=%%A"
    set "firstTwoChars=!line:~0,2!"
    
    if not "!firstTwoChars!"=="//" if not "!line!"=="" (
        :: Not a comment or empty, execute it as a PowerShell command
        echo Now processing line: !line!
        powershell -Command "!line!"
        if !errorlevel! equ 0 (
            set /a "rulesCount+=1"
        ) else (
            echo Error occurred in executing the above command
        )
    )
)

echo OK. Added/Modified %rulesCount% rules. & echo.