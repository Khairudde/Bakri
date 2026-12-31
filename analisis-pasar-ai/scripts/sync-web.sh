#!/usr/bin/env bash
# Salin aset web yang bisa diedit ke project Android sebelum build.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WEB="$ROOT/web"
ASSETS="$ROOT/android/assets"

mkdir -p "$ASSETS/public/assets"
cp "$ROOT/capacitor.config.json" "$ASSETS/capacitor.config.json"
cp "$ROOT/capacitor.plugins.json" "$ASSETS/capacitor.plugins.json"
cp "$WEB/native-bridge.js" "$ASSETS/native-bridge.js"
cp "$WEB/index.html" "$ASSETS/public/index.html"
cp "$WEB/favicon.svg" "$ASSETS/public/favicon.svg"
cp "$WEB/cordova.js" "$ASSETS/public/cordova.js"
cp "$WEB/cordova_plugins.js" "$ASSETS/public/cordova_plugins.js"
cp "$WEB/assets/"*.js "$ASSETS/public/assets/"
cp "$WEB/assets/"*.css "$ASSETS/public/assets/"
echo "Aset web disalin ke $ASSETS"
