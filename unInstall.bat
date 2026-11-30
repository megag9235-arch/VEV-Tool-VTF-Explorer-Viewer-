@echo off
title VTF Explorer View - Uninstaller

:: التحقق من صلاحيات المسؤول وطلبها تلقائياً
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

cd /d "%~dp0"

echo ==========================================
echo    Uninstalling VTF Explorer View...
echo ==========================================
echo.

if not exist "VTFPreviewHandler.dll" (
    echo [ERROR] VTFPreviewHandler.dll not found in this folder!
    pause
    exit /b
)

C:\Windows\Microsoft.NET\Framework64\v4.0.30319\RegAsm.exe /u "%~dp0VTFPreviewHandler.dll"

if %errorLevel% equ 0 (
    echo.
    echo Restarting Windows Explorer...
    taskkill /f /im explorer.exe >nul 2>&1
    start explorer.exe
    echo.
    echo [SUCCESS] VTF Explorer View has been uninstalled!
) else (
    echo.
    echo [FAILED] Uninstallation failed.
)

echo.
pause
