#!/usr/bin/env bash
# Bangun APK AI Pendamping Pasar dari source Java + aset web.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="${OUT_DIR:-$ROOT/build}"
APK_NAME="${APK_NAME:-ai-pendamping-pasar-v1.0.4.apk}"
KEYSTORE="${KEYSTORE:-}"
KEY_ALIAS="${KEY_ALIAS:-pendamping}"
KEYSTORE_PASS="${KEYSTORE_PASS:-}"
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/android-sdk}}"
BUILD_TOOLS="${BUILD_TOOLS:-$SDK/build-tools/35.0.0}"
ANDROID_JAR="${ANDROID_JAR:-$SDK/platforms/android-34/android.jar}"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Alat tidak ditemukan: $1" >&2
    exit 1
  }
}

need java
need javac
need python3
[[ -x "$BUILD_TOOLS/aapt2" ]] || { echo "aapt2 tidak ada di $BUILD_TOOLS" >&2; exit 1; }
[[ -f "$ANDROID_JAR" ]] || { echo "android.jar tidak ada: $ANDROID_JAR" >&2; exit 1; }
if [[ -z "$KEYSTORE" || ! -f "$KEYSTORE" ]]; then
  echo "Set KEYSTORE ke berkas keystore di luar repo." >&2
  exit 1
fi
if [[ -z "$KEYSTORE_PASS" ]]; then
  echo "Set KEYSTORE_PASS." >&2
  exit 1
fi

python3 "$ROOT/scripts/buat-ikon.py"

WORKDIR="$OUT_DIR/tmp"
rm -rf "$WORKDIR"
mkdir -p "$WORKDIR/compiled" "$WORKDIR/gen" "$WORKDIR/classes" "$WORKDIR/dex" "$OUT_DIR"

"$BUILD_TOOLS/aapt2" compile --dir "$ROOT/android/res" -o "$WORKDIR/compiled"
"$BUILD_TOOLS/aapt2" link \
  -o "$WORKDIR/unsigned.apk" \
  -I "$ANDROID_JAR" \
  --manifest "$ROOT/android/AndroidManifest.xml" \
  --java "$WORKDIR/gen" \
  --min-sdk-version 26 \
  --target-sdk-version 34 \
  --version-code 5 \
  --version-name 1.0.4 \
  -A "$ROOT/android/assets" \
  "$WORKDIR/compiled"/*.flat

find "$ROOT/android/src" "$WORKDIR/gen" -name '*.java' > "$WORKDIR/sources.list"
javac -encoding UTF-8 --release 17 -classpath "$ANDROID_JAR" -d "$WORKDIR/classes" @"$WORKDIR/sources.list"
"$BUILD_TOOLS/d8" --min-api 26 --lib "$ANDROID_JAR" --output "$WORKDIR/dex" $(find "$WORKDIR/classes" -name '*.class')

cp "$WORKDIR/unsigned.apk" "$WORKDIR/withdex.apk"
(
  cd "$WORKDIR/dex"
  zip -q -u "$WORKDIR/withdex.apk" classes.dex
)

"$BUILD_TOOLS/zipalign" -f 4 "$WORKDIR/withdex.apk" "$WORKDIR/aligned.apk"
"$BUILD_TOOLS/apksigner" sign \
  --ks "$KEYSTORE" \
  --ks-key-alias "$KEY_ALIAS" \
  --ks-pass "pass:$KEYSTORE_PASS" \
  --key-pass "pass:$KEYSTORE_PASS" \
  --out "$OUT_DIR/$APK_NAME" \
  "$WORKDIR/aligned.apk"

"$BUILD_TOOLS/apksigner" verify --verbose "$OUT_DIR/$APK_NAME"
"$BUILD_TOOLS/zipalign" -c 4 "$OUT_DIR/$APK_NAME"
"$BUILD_TOOLS/aapt" dump badging "$OUT_DIR/$APK_NAME" | sed -n '1,8p'
echo "APK: $OUT_DIR/$APK_NAME"
