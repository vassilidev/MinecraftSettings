@echo off
chcp 65001 >nul
title Installation - Minecraft Settings 26.3
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
echo.
pause
