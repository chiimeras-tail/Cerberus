#!/usr/bin/env bash
# Builds the Cerberus helper for every supported OS into ./bin (needs Go 1.22+).
set -euo pipefail
cd "$(dirname "$0")/src"
mkdir -p ../bin
build() { GOOS=$1 GOARCH=$2 CGO_ENABLED=0 go build -ldflags="-s -w" -o "../bin/$3" . && echo "built bin/$3"; }
build windows amd64 cerberus-win.exe
build darwin  arm64 cerberus-mac-arm64
build darwin  amd64 cerberus-mac-amd64
build linux   amd64 cerberus-linux-amd64
build linux   arm64 cerberus-linux-arm64
