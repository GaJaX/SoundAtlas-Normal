# 编译声境 2.0.2

## 要准备的

- JDK 17 以上
- Android SDK Platform 36、Build Tools 36（aapt2、d8、zipalign、apksigner）
- [smali](https://github.com/google/smali) 3 的 fat jar，用来汇编引擎
- bash、zip

```bash
export PATH="$ANDROID_HOME/build-tools/36.0.0:$PATH"
export ANDROID_JAR="$ANDROID_HOME/platforms/android-36/android.jar"
export SMALI=/path/to/smali-fat.jar
export KEYSTORE=/path/to/my.p12
read -rs -p 'Keystore password ' STOREPASS; export STOREPASS
bash build.sh
```

产物是 `build/SoundAtlas-Normal.apk`。仓库里没有签名密钥；自己签的包装不进已经装了发布版的手机，得先卸载，卸载前先导出配方。

## 发布版的签名

2.0.0 起，声境和不正常声境共用一把新钥匙，跟更早的发布版不是同一把。证书指纹（SHA-256）：

```
a25af85839e2f6c118382b041d7e455e9feaf78f3d551dcec9066530831ef567
```

用 `apksigner verify --print-certs` 看下载来的包，指纹对得上才是这里发布的。

## 怎么拼起来的

- `engine/smali`：`Engine`、`Scene`、`Player` 三个类，从 1.1.0 安装包还原，管什么时候、从哪儿叫。改过两处：`note` 整个交给 `Ear.note`，`cut` 和 `reset` 也先过 `Ear`。编成 `classes2.dex`。
- `Ear`：每一声怎么进两只耳朵。点声源左右差一点时间、响度和亮度；风雨浪虫左右各放一条不同的录音；船笛和总音量也在这里调。然后告诉界面，再交给混音库。
- `engine/stub`：这三个类的空壳，只给 javac 看签名，不进安装包。
- `engine/lib`：arm64 混音库，沿用 1.1.0 的成品，按 16 KB 对齐。
- `src`、`kit`：界面，编成 `classes.dex`。
- `build/ids.txt`：引擎里写死了通知图标的资源编号 `0x7f010000`，打包时要钉住。
- `assets/land.bin`：三个地方的地形轮廓、海岸线、溪流和河道，由程序生成。

## 界面的几个类

| 类 | 管什么 |
| --- | --- |
| `Main` | 开和停，存和取，导入导出 |
| `Show` | 整个屏幕：手势、声源、名字、换地方 |
| `Drawer` | 所有抽屉 |
| `Land` `Ground` `Camera` | 地形，画底图，镜头 |
| `Things` `Sea` `Lamps` | 十二种声源、水光、灯 |
| `Ear` | 左右耳、音量、船笛 |
| `Ears` `Waves` | 引擎出了哪些声，换成光和动作 |
| `Plan` `Mark` | 配方和里面的每个声源 |

`kit/` 跟[不正常声境](https://github.com/GaJaX/SoundAtlas-UnNormal)里那份一模一样，改一边要同步另一边。

## 查过和没查过的

在电脑上查过：编译和签名；引擎和界面互相引用都对得上；九份配方存出去再读回来一样；能不能放的规则和引擎逐点对过；拖放、缩放、抽屉、定时、熄灯；360×800、390×844、412×915 三种屏幕上名字不叠、不出屏；小到 320×640，停止键不被压，抽屉都打得开、滑得到底；拖地图每一帧走多少；声音离线渲染出来量过响度、左右和频谱。

真机只在一台手机上试过。没查过：耗电、发热、锁屏后定时到点、读屏。
