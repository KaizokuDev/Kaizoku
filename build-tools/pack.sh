#!/bin/bash
# usage: ./pack.sh <srcdir> <out.apk>
# builds the smali tree with apktool, then v1 (jarsigner) + zipalign + v2 signs it.
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$1"; OUT="$2"
[ -n "$SRC" ] && [ -n "$OUT" ] || { echo "usage: ./pack.sh <srcdir> <out.apk>"; exit 2; }
cd "$HERE"
rm -f /tmp/_u.apk /tmp/_v1.apk /tmp/_al.apk "$OUT"
LOG=$(java -jar apktool.jar b "$SRC" -o /tmp/_u.apk 2>&1) || { echo "$LOG" | tail -15; echo BUILD FAILED; exit 1; }
if echo "$LOG" | grep -q "^W: error\|rror:"; then echo "$LOG" | tail -15; echo BUILD FAILED; exit 1; fi
[ -f /tmp/_u.apk ] || { echo "no apk produced"; exit 1; }
cp /tmp/_u.apk /tmp/_v1.apk
jarsigner -keystore kaizoku.keystore -storepass kaizoku123 -keypass kaizoku123 \
  -sigalg SHA256withRSA -digestalg SHA-256 /tmp/_v1.apk kaizoku >/dev/null 2>&1
python3 zipalign.py /tmp/_v1.apk /tmp/_al.apk >/dev/null
python3 apkv2sign.py /tmp/_al.apk "$OUT" kaizoku_key.pem kaizoku_cert.der >/dev/null
echo "built $OUT"
