
@echo off
title Registry Key Removal

echo =====================================
echo       Registry Key Removal
echo =====================================
echo.
echo Target:
echo HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Intel
echo.

choice /M "Are you sure you want to delete this registry key"
if errorlevel 2 exit /b

:: Request administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Please run this BAT file as Administrator.
    pause
    exit /b 1
)

:: Export a backup first
reg export "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Intel" "%~dp0Intel-backup.reg" /y

:: Delete the complete registry key
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Intel" /f

if %errorlevel% equ 0 (
    echo.
    echo Registry key successfully deleted.
) else (
    echo.
    echo Registry key deletion failed or key does not exist.
)

pause
