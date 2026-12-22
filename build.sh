#!/usr/bin/env bash
set -euo pipefail
: "${APKTOOL_JAR:?Set path to Apktool 2.12.1 jar}"
: "${ANDROID_BUILD_TOOLS:?Set Android SDK Build Tools path}"
ROOT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$ROOT/build/framework"
java -jar "$APKTOOL_JAR" b -p "$ROOT/build/framework" "$ROOT/android" -o "$ROOT/build/raw.apk"
"$ANDROID_BUILD_TOOLS/zipalign" -P 16 -f 4 "$ROOT/build/raw.apk" "$ROOT/build/SoundAtlas-Normal-unsigned.apk"
printf '%s\n' "Unsigned, aligned APK: build/SoundAtlas-Normal-unsigned.apk"
