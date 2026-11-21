#!/usr/bin/env bash
# Downloads every model listed in data/models.json. Add --prune to be offered removal of unlisted models.
ROOT="$(cd "$(dirname "$0")" && pwd)"
case "$(uname -s)-$(uname -m)" in
  Darwin-arm64) B=cerberus-mac-arm64;; Darwin-*) B=cerberus-mac-amd64;;
  Linux-aarch64|Linux-arm64) B=cerberus-linux-arm64;; *) B=cerberus-linux-amd64;;
esac
cp "$ROOT/bin/$B" /tmp/$B 2>/dev/null && chmod +x /tmp/$B && exec /tmp/$B -root "$ROOT" --pull "$@"
chmod +x "$ROOT/bin/$B"; exec "$ROOT/bin/$B" -root "$ROOT" --pull "$@"
