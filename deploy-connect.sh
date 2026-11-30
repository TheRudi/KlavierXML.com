#!/bin/bash
# Run on Mac2017 (the Apache host for klavierxml.com).
set -euo pipefail
SRC="${1:-$HOME/Dropbox/DVLP/HTML/KlavierXML.com}"
DEST="/Library/WebServer/Documents/Klavier"
test -f "$SRC/manual.html"
test -d "$SRC/images/connect"
sudo mkdir -p "$DEST/images/connect"
sudo rsync -av \
  "$SRC/manual.html" \
  "$SRC/index.html" \
  "$SRC/styles.css" \
  "$DEST/"
sudo rsync -av "$SRC/images/connect/" "$DEST/images/connect/"
echo "Deployed. Check https://klavierxml.com/manual.html"
