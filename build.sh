#!/bin/bash
# 需要 JDK 11+、Android SDK（ANDROID_JAR 指到 android-36/android.jar，aapt2、d8、zipalign、apksigner 在 PATH 里）和 smali 3（SMALI 指到 fat jar）
set -eu
rm -rf build
mkdir -p build/classes build/dex
printf 'app.soundatlas.motion:drawable/logo = 0x7f010000\n' > build/ids.txt # 引擎里写死了通知图标的编号
aapt2 compile --dir res -o build/res.zip
aapt2 link -I "$ANDROID_JAR" --manifest AndroidManifest.xml -A assets -0 pcm -0 dpc -0 ttf -0 bin --stable-ids build/ids.txt -o build/base.apk build/res.zip
javac --release 11 -encoding UTF-8 -cp "$ANDROID_JAR" -d build/classes $(find src kit engine/stub -name '*.java')
rm -f build/classes/app/soundatlas/mobile/{Engine,Scene,Player}.class build/classes/app/soundatlas/mobile/Engine\$Clip.class build/classes/app/soundatlas/mobile/Scene\$Src.class
d8 --release --lib "$ANDROID_JAR" --min-api 29 --output build/dex $(find build/classes -name '*.class')
java -jar "$SMALI" assemble --api 29 -o build/dex/classes2.dex engine/smali
cd build/dex
zip -q ../base.apk classes.dex classes2.dex
cd ../../engine
zip -q -0 ../build/base.apk lib/arm64-v8a/libsoundatlas.so
cd ../build
zipalign -P 16 -f 4 base.apk aligned.apk
apksigner sign --ks "$KEYSTORE" --ks-pass env:STOREPASS --out SoundAtlas-Normal.apk aligned.apk
apksigner verify --verbose SoundAtlas-Normal.apk
