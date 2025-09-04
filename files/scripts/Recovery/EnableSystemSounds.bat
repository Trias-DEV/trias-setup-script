reg add "HKCU\AppEvents\Schemes" /ve /t REG_SZ /d "" /f >nul 2>&1

for /f "delims=" %%i in ('reg query "HKCU\AppEvents\Schemes\Apps" /s /f ".Current" /k') do (
    :: Check if line contains an actual key location. Do nothing for all other lines
    echo %%i | findstr /r "HKEY_CURRENT_USER" >nul && (
        reg add "%%i" /ve /t REG_SZ /d "" /f >nul 2>&1
    )
)