#!/bin/bash
# Paketoi laajennoksen Chromelle ja Firefoxille: dist/geotab-chrome.zip ja dist/geotab-firefox.zip
set -euo pipefail

cd "$(dirname "$0")"

FILES=(geotab.html geotab.js background.png css icons LICENSE README.md)
DIST=dist

rm -rf "$DIST"
mkdir -p "$DIST/chrome" "$DIST/firefox"

for target in chrome firefox; do
  cp -R "${FILES[@]}" "$DIST/$target/"
done

cp manifest.json "$DIST/chrome/manifest.json"
cp manifest.firefox.json "$DIST/firefox/manifest.json"

for target in chrome firefox; do
  (cd "$DIST/$target" && zip -qr -X "../geotab-$target.zip" . -x '*.DS_Store' -x '__MACOSX/*')
done

echo "Valmis:"
ls -lh "$DIST"/*.zip
