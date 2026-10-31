@echo off
chcp 65001 >nul
title Installation - Minecraft 26.3 Beau et Fluide
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
echo.
pause
