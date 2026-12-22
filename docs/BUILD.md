# Rebuild the latest public package

This is the v1.1.0 Android package-level reconstruction, not the original development repository. Smali is the authoritative build input. The Java background reference is included for readability; it is not compiled separately. The native mixer is supplied as an ARM64 prebuilt.

## Requirements

- Java 17+; Apktool 2.12.1
- Android SDK Build Tools 36 (zipalign and apksigner)
- Bash; no project secrets or release signing keys are included

Set `APKTOOL_JAR` to the absolute path to Apktool and `ANDROID_BUILD_TOOLS` to the SDK Build Tools directory. Run `./build.sh` to assemble and align the unsigned package. Sign it with a key you control. The published APKs are independently signed.

```sh
APKTOOL_JAR=/path/to/apktool.jar ANDROID_BUILD_TOOLS=/path/to/sdk/build-tools/36.0.0 ./build.sh
apksigner sign --ks my-release-key.p12 --out SoundAtlas-Normal.apk build/SoundAtlas-Normal-unsigned.apk
apksigner verify --verbose SoundAtlas-Normal.apk
```

The manifest targets API 36 and requires API 29; runtime audio support is native ARM64. The app does not request internet access. The sound bank is described in `android/assets/bank.json`; applicable credits are in `android/assets/credits.txt`. All sample files referenced by the index are included. Public builds omit recordings whose redistribution terms could not be independently established.
