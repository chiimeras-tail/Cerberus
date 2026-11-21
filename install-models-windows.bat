@echo off
title CERBERUS - install models
set "ROOT=%~dp0"
copy /y "%ROOT%bin\cerberus-win.exe" "%TEMP%\cerberus-run.exe" >nul
cd /d "%TEMP%"
REM Downloads every model listed in data\models.json. Add --prune to be offered removal of unlisted models.
"%TEMP%\cerberus-run.exe" -root "%ROOT%." --pull %* & pause
