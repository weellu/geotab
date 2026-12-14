#!/bin/bash
# Paketoi laajennoksen Chromelle, Firefoxille ja Operalle:
# dist/geotab-chrome.zip, dist/geotab-firefox.zip ja dist/geotab-opera.zip
set -euo pipefail

cd "$(dirname "$0")"

FILES=(geotab.html geotab.js background.png css icons LICENSE README.md)
TARGETS=(chrome firefox opera)
DIST=dist

rm -rf "$DIST"

for target in "${TARGETS[@]}"; do
  mkdir -p "$DIST/$target"
  cp -R "${FILES[@]}" "$DIST/$target/"
done

cp manifest.json "$DIST/chrome/manifest.json"
cp manifest.firefox.json "$DIST/firefox/manifest.json"
cp manifest.opera.json "$DIST/opera/manifest.json"
cp opera-background.js "$DIST/opera/"

for target in "${TARGETS[@]}"; do
  (cd "$DIST/$target" && zip -qr -X "../geotab-$target.zip" . -x '*.DS_Store' -x '__MACOSX/*')
done

echo "Valmis:"
ls -lh "$DIST"/*.zip
