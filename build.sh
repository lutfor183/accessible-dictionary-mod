#!/usr/bin/env bash
set -euo pipefail

APKTOOL_JAR="${APKTOOL_JAR:-apktool.jar}"
ORIG_APK="${ORIG_APK:?set ORIG_APK to the original APK path}"
OUT="${OUT:-dist/AccessibleDictionary-9.0-mod.apk}"
WORK="${WORK:-build}"
KEYSTORE="${KEYSTORE:?set KEYSTORE}"
KS_PASS="${KS_PASS:?set KS_PASS}"
KEY_PASS="${KEY_PASS:-$KS_PASS}"
KEY_ALIAS="${KEY_ALIAS:?set KEY_ALIAS}"

mkdir -p "$(dirname "$OUT")"
rm -rf "$WORK"

echo ">> decode"
java -jar "$APKTOOL_JAR" d -f -o "$WORK" "$ORIG_APK"

echo ">> apply sources"
cp -a src/. "$WORK/"

echo ">> build"
java -jar "$APKTOOL_JAR" b -f "$WORK" -o "$WORK.unsigned.apk"

echo ">> align + sign"
zipalign -f 4 "$WORK.unsigned.apk" "$WORK.aligned.apk"
apksigner sign --ks "$KEYSTORE" --ks-pass "pass:$KS_PASS" \
  --key-pass "pass:$KEY_PASS" --ks-key-alias "$KEY_ALIAS" \
  --out "$OUT" "$WORK.aligned.apk"

apksigner verify --print-certs "$OUT" | head -3
echo ">> done: $OUT"
