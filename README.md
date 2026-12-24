<div align="center">
  <img src="docs/cover.webp" alt="声境：海港小镇、月下密林、城市中心" width="100%">
</div>

# 声境 · SoundAtlas Normal

一扇窗，外面是一张夜里的地图。把海鸥、雨、远船放到你想要的地方，它们就从那个方向、隔着那么远传过来。睡前听，或者干活的时候开着。

An Android app for falling asleep to. Place gulls, rain or a far-off ship on a night map and hear each one from where you put it. Offline, no account.

| 海港小镇 | 月下密林 | 城市中心 | 混音 |
| :--: | :--: | :--: | :--: |
| <img src="docs/harbor.webp" width="200" alt="海港小镇，正在播放"> | <img src="docs/forest.webp" width="200" alt="月下密林，正在播放"> | <img src="docs/city.webp" width="200" alt="城市中心，正在播放"> | <img src="docs/mix.webp" width="200" alt="混音抽屉"> |

界面图由应用自己的绘制代码在电脑上跑出来，不是真机截图。地图是虚构的。

## 能做什么

- **去哪儿听**：三个地方，九份现成的配方，点标题下面那行就能换。
- **放声音**：点一下选，再点地图；或者直接从抽屉里拖出来。船只能放海上，溪流得挨着水，放不了的地方会暗下去。
- **看得见的声音**：哪里响，哪里就亮、就动。远处的雷先看见闪，过几秒才听见。
- **窗户**：开着、留条缝、关上，听起来都不一样；还能换个朝向。
- **定时和熄灯**：到点慢慢收声。熄灯以后屏幕几乎全黑，点一下再亮。
- 关了屏幕继续播。不联网，不要账号。配方能存成文件，也能再读回来。

声音是随机编排的，不是一段录音来回放。距离、窗户和回声按物理规律近似，不是现场测量，也没有医疗用途。

## 安装

Android 10 以上，arm64。安装包在 [Releases](https://github.com/GaJaX/SoundAtlas-Normal/releases)。

目前放出来的是 1.1.0，还是旧界面。这里的源码是 2.0.0，还没在真机上完整试过，也还没发布。

从 1.x 换到 2.0 要先卸载旧版：2.0 起换了新的签名，手机不让直接盖着装。卸载会清掉存着的配方，先在旧版里导出（三个地方各导一份），装好新版再从「去哪儿听 → 导入配方」读回来。

## 源码

```
src/       界面，原生 Java，没有 WebView
kit/       跟「不正常声境」共用的一套控件
engine/    声音引擎：smali 和 arm64 混音库，沿用 1.1.0
assets/    录音、地形、字体
res/       图标
build.sh   编译、打包、签名
```

1.1.0 的原始工程没留下来，引擎是从安装包里还原的，所以是 smali。怎么编见 [docs/BUILD.md](docs/BUILD.md)。

同一个声境，另一个脾气：[不正常声境](https://github.com/GaJaX/SoundAtlas-UnNormal)。

## 录音

69 段录音，CC0 或 CC BY 4.0，作者和许可逐条写在 [docs/AUDIO-CREDITS.txt](docs/AUDIO-CREDITS.txt)，应用里「混音 → 关于和录音署名」也能看到。数字和英文用 Geist 字体（SIL OFL 1.1，[许可](assets/OFL-Geist.txt)）。这些许可只管录音和字体，应用代码没有另外授权。
