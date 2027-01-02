#!/usr/bin/env bash
# Kompilasi LiveStaticPlan.java ke smali Android.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/android-sdk}}"
ANDROID_JAR="${ANDROID_JAR:-$SDK/platforms/android-34/android.jar}"
D8="${D8:-$SDK/build-tools/34.0.0/d8}"
BAKSMALI_JAR="${BAKSMALI_JAR:-/tmp/tools/baksmali-2.5.2.jar}"
STUBS="$ROOT/scripts/compile-stubs-live"
SRC="$ROOT/native-java/id/analisispasar/ai/LiveStaticPlan.java"
MCP_SRC="$ROOT/native-java/id/analisispasar/ai/McpCoinAssist.java"
MCP_SERVER_SRC="$ROOT/native-java/id/analisispasar/ai/McpLocalServer.java"
GATE_SRC="$ROOT/native-java/id/analisispasar/ai/AiPlanGate.java"
PENDAMPING_SRC="$ROOT/native-java/id/analisispasar/ai/PendampingRencana.java"
TITIP_SRC="$ROOT/native-java/id/analisispasar/ai/TitipMcpJarak.java"
OUT="$ROOT/build/live-static-plan-compile"
SMALI_DIR="$ROOT/android/smali/id/analisispasar/ai"

if [[ ! -f "$ANDROID_JAR" ]]; then
  echo "android.jar tidak ditemukan: $ANDROID_JAR" >&2
  exit 1
fi
if [[ ! -x "$D8" ]]; then
  echo "d8 tidak ditemukan: $D8" >&2
  exit 1
fi
if [[ ! -f "$BAKSMALI_JAR" ]]; then
  echo "baksmali.jar tidak ditemukan: $BAKSMALI_JAR" >&2
  exit 1
fi

rm -rf "$OUT"
mkdir -p "$OUT/classes" "$OUT/dex" "$OUT/smali"

find "$STUBS" -name '*.java' ! -name 'AiPlanGate.java' > "$OUT/sources.txt"
echo "$SRC" >> "$OUT/sources.txt"
echo "$MCP_SRC" >> "$OUT/sources.txt"
echo "$MCP_SERVER_SRC" >> "$OUT/sources.txt"
echo "$GATE_SRC" >> "$OUT/sources.txt"
echo "$PENDAMPING_SRC" >> "$OUT/sources.txt"
echo "$TITIP_SRC" >> "$OUT/sources.txt"

javac --release 8 -encoding UTF-8 -cp "$ANDROID_JAR" -d "$OUT/classes" @"$OUT/sources.txt"

"$D8" --min-api 24 --output "$OUT/dex" "$OUT/classes/id/analisispasar/ai/LiveStaticPlan.class" "$OUT/classes/id/analisispasar/ai/McpCoinAssist.class" "$OUT/classes/id/analisispasar/ai/McpCoinAssist\$Session.class" "$OUT/classes/id/analisispasar/ai/McpLocalServer.class" "$OUT/classes/id/analisispasar/ai/McpLocalServer\$1.class" "$OUT/classes/id/analisispasar/ai/AiPlanGate.class" "$OUT/classes/id/analisispasar/ai/PendampingRencana.class" "$OUT/classes/id/analisispasar/ai/TitipMcpJarak.class"

java -jar "$BAKSMALI_JAR" d "$OUT/dex/classes.dex" -o "$OUT/smali"

cp "$OUT/smali/id/analisispasar/ai/"LiveStaticPlan*.smali "$SMALI_DIR/"
cp "$OUT/smali/id/analisispasar/ai/"McpCoinAssist*.smali "$SMALI_DIR/"
cp "$OUT/smali/id/analisispasar/ai/"McpLocalServer*.smali "$SMALI_DIR/"
cp "$OUT/smali/id/analisispasar/ai/"AiPlanGate*.smali "$SMALI_DIR/"
cp "$OUT/smali/id/analisispasar/ai/"PendampingRencana*.smali "$SMALI_DIR/"
cp "$OUT/smali/id/analisispasar/ai/"TitipMcpJarak*.smali "$SMALI_DIR/"
echo "Smali LiveStaticPlan, McpCoinAssist, McpLocalServer, AiPlanGate, PendampingRencana, dan TitipMcpJarak disalin ke $SMALI_DIR"
