package app.soundatlas.mobile;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.IdentityHashMap;
import java.util.Map;
import java.util.Random;

/**
 * 每一声怎么进两只耳朵。引擎只管什么时候、从哪儿叫，到这里才分左右。
 * 点声源：离得近的耳朵先听到、响一点、亮一点，另一只晚不到一毫秒、小一点、闷一点。
 * 风、雨、浪、虫这些一大片的：左右各放一条不同的录音，把人围住，不缩成一个点。
 * 引擎按类名和方法名来找，note、cut、reset 不能改名。
 */
final class Ear {
  /** 总音量。旧版默认音量只有 -43 LUFS 左右，几乎听不见 */
  static final double GAIN = 8;
  /** 按录音的种类补多少倍、放亮多少倍。顺序跟引擎的 KEYS 一样，从 lead 到 tram */
  static final double[]
      LOUD = {1, 1, 1, 1, 1, 1.1, 1.4, .8, 1.15, 1, 1.2, 1.1, .85, 1.4, 2.9, 3},
      TONE = {1.35, 1.35, 1.35, 1.2, 1.2, 1.9, 1.5, 1.5, 2, 1, 1.6, 1.6, 1.4, 1.4, 1.9, 1.7};
  private static final int RATE = 24000;
  /** 两只耳朵最多差多少秒。再大，一千赫兹上下的鸥叫用外放听会左右抵消 */
  private static final double GAP = .00032;

  static final Random random = new Random();
  private static final Map<Engine.Clip, Integer> banks = new IdentityHashMap<>();
  private static Engine engine;
  /** 右边那条铺到什么时候 */
  private static final double[] until = new double[18];
  private static final Engine.Clip[] last = new Engine.Clip[18];
  /** 每个声源上次放的是哪种，和当时在哪个地方 */
  private static final int[] kind = new int[18];
  private static int world = -1;

  private static volatile int soon = -1;
  private static double soonAt, skip;

  private Ear() {}

  static void reset(int rate) {
    Engine.reset(rate);
    engine = null;
    banks.clear();
    Arrays.fill(until, 0);
    Arrays.fill(kind, -1);
    soon = -1;
    world = -1;
  }

  /** 「听一声」：不等它从远处慢慢传过来，马上就响 */
  static void soon(int tag) {
    soonAt = -1;
    soon = tag;
  }

  /** 引擎想掐掉一个声源。船笛、雷、电车这种一声一声的，叫出去就收不回来，改音量不该把路上的那声弄没 */
  static void cut(int tag) {
    int i = tag - 100;
    if (i >= 0 && i < 18) {
      if (tag != soon && flying(tag, i)) return;
      until[i] = 0;
    }
    Engine.cut(tag);
  }

  private static boolean flying(int tag, int i) {
    if (engine == null || !(kind[i] == Engine.HORN || kind[i] == Engine.THUNDER || kind[i] == Engine.OWL || kind[i] == Engine.TRAM)) return false;
    Scene n = engine.newScene;
    if (n == null || n.world != world) return false;
    for (Scene.Src s : n.layers) if (s.tag == tag) return s.on && s.vol > 0 && (s.k == 5) == (kind[i] == Engine.HORN) && (s.k == 2) == (kind[i] == Engine.THUNDER);
    return false;
  }

  private static int bank(Engine e, Engine.Clip c) {
    if (engine != e) {
      engine = e;
      banks.clear();
      for (int i = 0; i < e.banks.size(); i++) for (Engine.Clip q : e.banks.get(i)) banks.put(q, i);
    }
    Integer b = banks.get(c);
    return b == null ? 0 : b;
  }

  private static boolean bed(int b) { return b == Engine.RAIN || b == Engine.WIND || b == Engine.WAVES || b == Engine.LEAVES || b == Engine.BROOK || b == Engine.INSECTS || b == Engine.TRAFFIC; }

  /** at 到耳边的时刻，x y 在窗户的东边、北边多少米，cut 低通到多少赫兹，in out 渐强渐弱几秒，from 从录音第几秒放起 */
  static void note(Engine e, Engine.Clip clip, int tag, double at, double rate, double x, double y, double gain, double cut, double wet, double in, double out, double from) {
    if (clip == null || gain < 1e-4) return;
    int b = bank(e, clip), i = tag - 100;
    Scene s = e.newScene;
    if (i >= 0 && i < 18) { kind[i] = b; world = s.world; }
    if (tag == soon) {
      if (soonAt < 0) { soonAt = e.seconds; skip = Math.max(0, at - e.seconds - .12); }
      if (soonAt == e.seconds) at -= skip;
      else soon = -1;
    }
    Waves.note(clip, tag, at, rate, x, y, gain, cut, wet, in, out, from);
    double d = Math.max(1, Math.hypot(x, y)), side = (Math.cos(s.heading) * x - Math.sin(s.heading) * y) / d, front = (Math.sin(s.heading) * x + Math.cos(s.heading) * y) / d;
    if (b == Engine.HORN) { // 船笛低沉，隔几公里也听得清，不该闷成一团；一拉就响，不是慢慢冒出来的
      double glass = s.win.equals("open") ? 1 : s.win.equals("tilt") ? .75 : .55;
      cut = Math.max(cut, 4400 * glass / (1 + d / 2600));
      gain *= 1.7;
      in = Math.min(in, .1);
      out = Math.min(out, .3);
    }
    gain *= GAIN * LOUD[b];
    cut = Math.min(12000, cut * TONE[b]);
    if (front < 0) cut *= 1 + .18 * front;
    if (bed(b) && i >= 0 && i < 18) { wide(e, clip, b, i, tag, at, rate, side, d, gain, cut, wet, in, out, from); return; }
    if (in > .1 && b != Engine.HORN && b != Engine.THUNDER && b != Engine.TRAM && b != Engine.OWL && b != Engine.PACK && b != Engine.FLOOR && b != Engine.DRIFT || d < 60) { // 墙上弹回来的那几声，不用分得那么细
      put(e, clip, tag, at, rate, left(side * .8) * gain, right(side * .8) * gain, cut, wet * gain, in, out, from);
      return;
    }
    double lag = GAP * (Math.asin(Math.max(-1, Math.min(1, side))) + side) / 2.5708, p = side * .72;
    put(e, clip, tag, at + Math.max(0, lag), rate, left(p) * gain, 0, cut * (1 - .4 * Math.max(0, side)), wet * gain * .5, in, out, from);
    put(e, clip, tag, at + Math.max(0, -lag), rate, 0, right(p) * gain, cut * (1 - .4 * Math.max(0, -side)), wet * gain * .5, in, out, from);
  }

  private static double left(double p) { return Math.sqrt((1 - p) / 2); }

  private static double right(double p) { return Math.sqrt((1 + p) / 2); }

  /** 一大片的声音：引擎排好的这条偏左，再自己接一条偏右的，从头铺到尾 */
  private static void wide(Engine e, Engine.Clip clip, int b, int i, int tag, double at, double rate, double side, double d, double gain, double cut, double wet, double in, double out, double from) {
    double open = Math.max(.5, Math.min(.86, 1 - d / 5000)), lean = side * .38, a = Math.max(-.92, lean - open), z = Math.min(.92, lean + open), end = at + (clip.frames / (double) RATE - from) / rate;
    gain *= .8;
    put(e, clip, tag, at, rate, left(a) * gain, right(a) * gain, cut, wet * gain, in, out, from);
    boolean first = until[i] < at - .5;
    double t = first ? at : until[i] - 2;
    last[i] = clip;
    for (int n = 0; n < 8 && t < end - 2; n++) {
      ArrayList<Engine.Clip> l = e.banks.get(b);
      Engine.Clip q = l.get(random.nextInt(l.size()));
      for (int k = 0; k < 4 && q == last[i]; k++) q = l.get(random.nextInt(l.size()));
      double r = .96 + random.nextDouble() * .07, len = q.frames / (double) RATE, o = first ? len * (.15 + .4 * random.nextDouble()) : q == clip ? len * .35 : 0, dur = (len - o) / r, f = Math.min(2, dur * .25);
      put(e, q, tag, t, r, left(z) * gain, right(z) * gain, cut, wet * gain, f, f, o);
      last[i] = q;
      first = false;
      until[i] = t + dur;
      t = until[i] - 2;
    }
  }

  private static void put(Engine e, Engine.Clip c, int tag, double at, double rate, double l, double r, double cut, double wet, double in, double out, double from) {
    if (Engine.voice(c.data, c.frames, tag, at, (float) rate, (float) l, (float) r, (float) (1 - Math.exp(-2 * Math.PI * cut / 48000)), (float) wet, (float) in, (float) out, (float) from) == 0) e.voicesDropped++;
  }
}
