package app.soundatlas.mobile;

import java.util.ArrayList;
import java.util.concurrent.ConcurrentLinkedQueue;

/** 只给 javac 看的签名。真正的实现是 engine/smali 里那份，这个文件不进安装包。 */
final class Engine {
  static final int LEAD = 0, REPLY = 1, PACK = 2, FLOOR = 3, DRIFT = 4, RAIN = 5, THUNDER = 6, WIND = 7, WAVES = 8, HORN = 9, LEAVES = 10, BROOK = 11, INSECTS = 12, OWL = 13, TRAFFIC = 14, TRAM = 15;
  ArrayList<ArrayList<Clip>> banks;
  ConcurrentLinkedQueue<int[]> previews;
  volatile Scene newScene;
  volatile boolean running;
  volatile double seconds, flockX, flockY;
  volatile float focus;
  volatile int flockTag;
  double stopAt;
  volatile int voicesDropped;

  static native void reset(int rate);

  static native void cut(int tag);

  static native int voice(java.nio.ByteBuffer data, int frames, int tag, double at, float rate, float left, float right, float tone, float wet, float in, float out, float from);

  static final class Clip {
    java.nio.ByteBuffer data;
    int frames;
  }
}
