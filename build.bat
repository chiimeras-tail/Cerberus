@echo off
REM Builds the Cerberus helper for every supported OS into bin\ (needs Go 1.22+).
cd /d "%~dp0src"
if not exist ..\bin mkdir ..\bin
set CGO_ENABLED=0
set GOOS=windows& set GOARCH=amd64& go build -ldflags="-s -w" -o ..\bin\cerberus-win.exe .
set GOOS=darwin& set GOARCH=arm64& go build -ldflags="-s -w" -o ..\bin\cerberus-mac-arm64 .
set GOOS=darwin& set GOARCH=amd64& go build -ldflags="-s -w" -o ..\bin\cerberus-mac-amd64 .
set GOOS=linux& set GOARCH=amd64& go build -ldflags="-s -w" -o ..\bin\cerberus-linux-amd64 .
set GOOS=linux& set GOARCH=arm64& go build -ldflags="-s -w" -o ..\bin\cerberus-linux-arm64 .
echo Done.
