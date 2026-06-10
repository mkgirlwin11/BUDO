@echo off
title BUDO Uninstaller
setlocal enabledelayedexpansion

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] This uninstaller must be run as Administrator.
    echo        Right-click uninstall.cmd and select "Run as administrator".
    pause
    exit /b 1
)

set "BUDO_DIR=%~dp0"
set "BUDO_DIR=%BUDO_DIR:~0,-1%"

echo ============================================
echo  BUDO Uninstaller
echo ============================================
echo.

:: Remove from startup
echo Removing from startup...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "BUDO" /f >nul 2>&1
echo [OK] Removed from startup.

:: Remove from system PATH
echo Removing from system PATH...
set "PATH_OLD="
for /f "tokens=2* delims= " %%A in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path 2^>nul') do set "PATH_OLD=%%B"
if defined PATH_OLD (
    set "PATH_NEW=!PATH_OLD:;%BUDO_DIR%=!"
    set "PATH_NEW=!PATH_NEW:%BUDO_DIR%;=!"
    set "PATH_NEW=!PATH_NEW:%BUDO_DIR%=!"
    reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path /t REG_EXPAND_SZ /d "!PATH_NEW!" /f >nul 2>&1
    echo [OK] Removed from system PATH.
) else (
    echo [WARN] Could not read system PATH.
)

:: Clean up any leftover scheduled tasks
echo Cleaning up scheduled tasks...
schtasks /query /fo table /nh 2>nul | find "BUDO_" >nul
if !errorlevel! equ 0 (
    for /f "delims=" %%T in ('schtasks /query /fo csv /nh 2^>nul ^| find "BUDO_"') do (
        for /f "tokens=1 delims=," %%N in ("%%T") do (
            schtasks /delete /tn "%%~N" /f >nul 2>&1
        )
    )
    echo [OK] Cleaned up scheduled tasks.
)

echo.
echo ============================================
echo  Uninstallation complete!
echo ============================================
pause
exit /b 0
