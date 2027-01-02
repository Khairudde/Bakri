#!/usr/bin/env bash
# Bangun APK dari source analisis-pasar-ai (web + apktool/smali).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="${OUT_DIR:-$ROOT/build}"
VERSION_NAME="${VERSION_NAME:-2.12.39}"
APK_NAME="${APK_NAME:-analisis-pasar-ai-v${VERSION_NAME}.apk}"
KEYSTORE="${KEYSTORE:-}"
KEY_ALIAS="${KEY_ALIAS:-analisispasar}"
KEYSTORE_PASS="${KEYSTORE_PASS:-}"
APKTOOL_JAR="${APKTOOL_JAR:-}"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Alat tidak ditemukan: $1" >&2
    exit 1
  }
}

find_apktool() {
  if [[ -n "$APKTOOL_JAR" && -f "$APKTOOL_JAR" ]]; then
    echo "$APKTOOL_JAR"
    return
  fi
  if command -v apktool >/dev/null 2>&1; then
    echo "apktool"
    return
  fi
  for c in /tmp/tools/apktool.jar "$ROOT/tools/apktool.jar" "$HOME/apktool.jar"; do
    if [[ -f "$c" ]]; then
      echo "$c"
      return
    fi
  done
  echo "apktool tidak ditemukan. Set APKTOOL_JAR ke apktool_2.12.1.jar" >&2
  exit 1
}

find_build_tool() {
  local name="$1"
  if command -v "$name" >/dev/null 2>&1; then
    command -v "$name"
    return
  fi
  local sdk="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/android-sdk}}"
  local hit
  hit="$(ls -1 "$sdk"/build-tools/*/"$name" 2>/dev/null | tail -n 1 || true)"
  if [[ -n "$hit" ]]; then
    echo "$hit"
    return
  fi
  echo "Alat tidak ditemukan: $name (pasang Android build-tools)" >&2
  exit 1
}

need java
need node
ZIPALIGN="$(find_build_tool zipalign)"
APKSIGNER="$(find_build_tool apksigner)"
AAPT="$(find_build_tool aapt)"
APKTOOL="$(find_apktool)"

if [[ -z "$KEYSTORE" || ! -f "$KEYSTORE" ]]; then
  echo "Set KEYSTORE ke berkas keystore tanda tangan." >&2
  exit 1
fi
if [[ -z "$KEYSTORE_PASS" ]]; then
  echo "Set KEYSTORE_PASS." >&2
  exit 1
fi

bash "$ROOT/scripts/compile-app-update.sh"
bash "$ROOT/scripts/compile-live-static-plan.sh"
bash "$ROOT/scripts/compile-mcp-server.sh"
node "$ROOT/scripts/check-web.mjs"
bash "$ROOT/scripts/sync-web.sh"

mkdir -p "$OUT_DIR"
UNSIGNED="$OUT_DIR/unsigned.apk"
ALIGNED="$OUT_DIR/aligned.apk"
SIGNED="$OUT_DIR/$APK_NAME"

if [[ "$APKTOOL" == "apktool" ]]; then
  apktool b -o "$UNSIGNED" "$ROOT/android"
else
  java -jar "$APKTOOL" b -o "$UNSIGNED" "$ROOT/android"
fi

"$ZIPALIGN" -f 4 "$UNSIGNED" "$ALIGNED"
"$APKSIGNER" sign \
  --ks "$KEYSTORE" \
  --ks-key-alias "$KEY_ALIAS" \
  --ks-pass "pass:$KEYSTORE_PASS" \
  --key-pass "pass:$KEYSTORE_PASS" \
  --out "$SIGNED" \
  "$ALIGNED"

"$APKSIGNER" verify --verbose "$SIGNED"
"$ZIPALIGN" -c 4 "$SIGNED"

echo "=== badging ==="
"$AAPT" dump badging "$SIGNED" | sed -n '1,5p'
echo "=== FGS ==="
"$AAPT" dump xmltree "$SIGNED" AndroidManifest.xml | grep -E "foregroundServiceType|SystemForegroundService|MarketMonitorService|WorkManagerInitializer" || true

python3 - <<PY
import zipfile
p = "$SIGNED"
z = zipfile.ZipFile(p)
bad = z.testzip()
if bad:
    raise SystemExit(f"ZIP rusak: {bad}")
js = z.read("assets/public/assets/index-CCey3naB.js").decode("utf-8", "replace")
assert "let l = at(i)" in js or "let l=at(i)" in js, "binding React let l=at(i) hilang"
print("zip OK", p, "entries", len(z.namelist()))
PY

echo "APK: $SIGNED"
