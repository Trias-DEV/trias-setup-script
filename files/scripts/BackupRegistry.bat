@echo off

echo Backing up registry...

REM Get the current date and time
for /f "tokens=1-2 delims=: " %%a in ("%time%") do (
    set hours=%%a
    set minutes=%%b
)
set backupFilePath=%~dp0../backups/registry/RegistryBackup_%date%_%hours%:%minutes%.reg
reg export HKLM %backupFilePath% /y

echo OK. Registry backup created at %backupFilePath% & echo.