<div align="center">
  <img src="docs/cover.svg" alt="SoundAtlas Normal — offline spatial ASMR" width="100%">
  <br>
  <a href="https://github.com/GaJaX/SoundAtlas-Normal/releases"><img alt="Download Android APK" src="https://img.shields.io/badge/Download-Android%20APK-7dcad1?style=for-the-badge&logo=android&logoColor=white"></a>
  <img alt="Android API 29+" src="https://img.shields.io/badge/Android-API%2029%2B-233646?style=for-the-badge">
  <img alt="ARM64" src="https://img.shields.io/badge/ABI-arm64--v8a-233646?style=for-the-badge">
  <img alt="Offline" src="https://img.shields.io/badge/Audio-offline-233646?style=for-the-badge">
</div>

# SoundAtlas Normal · 声境

**A normal, standalone ASMR app.** Build a soundscape, not a playlist.

声境是一个正常版的自然环境 ASMR 应用：不需要账号，不需要联网，也不是播放一段不断循环的录音。选择一个环境，将声源放进地图，再慢慢听它变化。

## Three places to unwind

| 海港小镇 · Harbor town | 月夜森林 · Moonlit forest | 城市中心 · City center |
| :--: | :--: | :--: |
| <img src="docs/harbor.webp" width="260" alt="Harbor map"> | <img src="docs/forest.webp" width="260" alt="Forest map"> | <img src="docs/city.webp" width="260" alt="City map"> |
| 海鸥、海风、浪声、远处船笛 | 树叶、溪流、虫鸣、猫头鹰 | 雨声、远处车流、有轨电车 |

*Above: actual bundled fictional map assets, not screenshots of live geographic data.*

## Make the scene your own

- **聆听 / Listen** — 9 presets across the three environments; a quick start for winding down.
- **地图 / Map** — place, move or remove sound sources, with distance and position affecting stereo playback.
- **混音 / Mix** — set independent levels for environmental layers; combine rain, thunder, wind and local sounds.
- **流光 / Flow** — in v1.1.0, a gentle audio-reactive background, with reactive, steady or still motion.
- **离线 / Offline** — real field recording excerpts, locally rendered stereo audio and background playback.

This soundscape model uses randomized natural events, attenuation, filtering and approximate reflections. It is a creative ambient experience, not an acoustic measurement or a medical product.

## Releases

| Version | Description |
| --- | --- |
| **[v1.1.0](https://github.com/GaJaX/SoundAtlas-Normal/releases/tag/v1.1.0)** | Recommended: audio-reactive flowing background |
| [v1.0.0 APK](https://github.com/GaJaX/SoundAtlas-Normal/releases/tag/v1.1.0) | Baseline: native map, presets and mixer |

Android 10+ (API 29), target SDK 36, ARM64 only. Download the APK matching your device. These are public-distribution builds with an audited recording bank and a separate signing identity. Earlier personal builds signed by other keys may require uninstalling before installing the corresponding public build; export your scene first.

## Project

The initial Git commit contains **only the latest public edition (v1.1.0)**. The first GitHub Release includes the v1.0.0 baseline APK as a historical installer alongside v1.1.0; no historical source is committed.

```
android/   Android package reconstruction: Dalvik assembly, resources, assets
visuals/   Java implementation reference for the flowing background
docs/      Actual map previews, architecture and recording credits
build.sh   Rebuild and align an unsigned APK locally
```

The release snapshot is a rebuildable APK-level project rather than the original Gradle/Java/C++ development tree. The native ARM64 mixer is supplied as a prebuilt library. See [build notes](docs/BUILD.md) for tool requirements. APK signature and package metadata have been checked; on-device functional and performance testing is still recommended.

## Audio credits

SoundAtlas uses field recordings licensed under CC0 or CC BY 4.0. See [recording contributors and licenses](docs/AUDIO-CREDITS.txt). The public bank uses 69 samples selected for redistributability. All maps are fictional. The individual recording licenses apply to the recordings; this showcase does not grant a separate license to the application code.

<div align="center"><sub>SoundAtlas Normal · A small place to listen.</sub></div>
