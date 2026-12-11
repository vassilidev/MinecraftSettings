@echo off
chcp 65001 >nul
title Installation - Minecraft Settings 26.3 (PC modeste)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" -Low %*
echo.
pause
