@echo off
title BUDO Installer
setlocal enabledelayedexpansion

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] This installer must be run as Administrator.
    echo        Right-click install.cmd and select "Run as administrator".
    pause
    exit /b 1
)

set "BUDO_DIR=%~dp0"
set "BUDO_DIR=%BUDO_DIR:~0,-1%"

echo ============================================
echo  BUDO Installer
echo  Version 1.0
echo ============================================
echo.
echo Installing BUDO to system PATH...

:: Add to system PATH (avoid duplicates)
set "PATH_OLD="
for /f "tokens=2* delims= " %%A in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path 2^>nul') do set "PATH_OLD=%%B"
if defined PATH_OLD (
    echo !PATH_OLD! | find /i "!BUDO_DIR!" >nul
    if !errorlevel! equ 0 (
        echo BUDO directory already in PATH. Skipping.
    ) else (
        setx PATH "!PATH_OLD!;!BUDO_DIR!" /M >nul
        if !errorlevel! equ 0 (
            echo [OK] Added to system PATH.
        ) else (
            echo [ERROR] Failed to update PATH.
        )
    )
) else (
    setx PATH "!BUDO_DIR!" /M >nul
)

:: Add to startup (HKCU Run)
echo Adding BUDO to startup...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "BUDO" /t REG_SZ /d "!BUDO_DIR!\BUDO.cmd" /f >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Added to startup (HKCU\Run).
) else (
    echo [ERROR] Failed to add to startup.
)

echo.
echo ============================================
echo  Installation complete!
echo.
echo  You can now use: BUDO ^<command^>
echo  Example: BUDO ipconfig
echo.
echo  NOTE: Restart your command prompt to use PATH changes.
echo ============================================
pause
exit /b 0
