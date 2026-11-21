@echo off
title CERBERUS (web)
set "ROOT=%~dp0"
copy /y "%ROOT%bin\cerberus-win.exe" "%TEMP%\cerberus-run.exe" >nul
cd /d "%TEMP%"
"%TEMP%\cerberus-run.exe" -root "%ROOT%." --web %* & pause
