@echo off
title VTF Explorer viewerer - Installer

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

cd /d "%~dp0"

echo ==========================================
echo    Installing VTF Explorer viewerer...
echo ==========================================
echo.

if not exist "VTFPreviewererHandler.dll" (
    echo [ERROR] VTFPreviewererHandler.dll not found in this folder!
    pause
    exit /b
)

C:\Windows\Microsoft.NET\Framework64\v4.0.30319\RegAsm.exe "%~dp0VTFPreviewererHandler.dll" /codebase

if %errorLevel% equ 0 (
    echo.
    echo Restarting Windows Explorer to apply changes...
    taskkill /f /im explorer.exe >nul 2>&1
    start explorer.exe
    echo.
    echo [SUCCESS] VTF Explorer viewerer has been installed!
) else (
    echo.
    echo [FAILED] Installation failed. Please check the error above.
)

echo.
pause
