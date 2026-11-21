@echo off
title CERBERUS
set "ROOT=%~dp0"
copy /y "%ROOT%bin\cerberus-win.exe" "%TEMP%\cerberus-run.exe" >nul
mode con: cols=110 lines=46 2>nul
cd /d "%TEMP%"
"%TEMP%\cerberus-run.exe" -root "%ROOT%." %* & pause
