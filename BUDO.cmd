@echo off
title BUDO
setlocal enabledelayedexpansion

if "%*"=="" (
    echo BUDO: Run commands as administrator in Windows.
    echo.
    echo Usage: BUDO ^<command^>
    echo.
    echo Examples:
    echo   BUDO ipconfig /all
    echo   BUDO net start wuauserv
    echo   BUDO powershell -Command "Get-Service"
    echo.
    exit /b 1
)

set "TASK_NAME=BUDO_%RANDOM%"
schtasks /create /tn "%TASK_NAME%" /tr "cmd /c %*" /sc once /st 00:00 /RL HIGHEST /F >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] BUDO: Failed to create scheduled task.
    echo        Make sure install.cmd was run as Administrator.
    exit /b 1
)

schtasks /run /tn "%TASK_NAME%" >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] BUDO: Failed to run the command.
    schtasks /delete /tn "%TASK_NAME%" /f >nul 2>&1
    exit /b 1
)

schtasks /delete /tn "%TASK_NAME%" /f >nul 2>&1

exit /b 0
