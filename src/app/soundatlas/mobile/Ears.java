package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import android.os.SystemClock;
import app.soundatlas.kit.Pen;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/** 把引擎放出来的声音变成画面：谁在响、多响、声圈走到哪了。看得见的先发生，听得见的晚一点。 */
final class Ears {
  private static final int RATE = 24000, WIN = 480;

  private static final class Call {
    Mark m;
    Engine.Clip clip;
    double t, dur, str, rate, from, x, y, born;
    boolean bed, fired, near;
    float[] env;
  }

  static final class Ring {
    double x, y, t, str, r, d;
    int col;
    boolean hit;
  }

  final Show s;
  final List<Ring> rings = new ArrayList<>();
  /** 这会儿总共有多热闹，窗口被敲了几下 */
  double lo, beat;
  private final List<Call> calls = new ArrayList<>();
  private final Map<Engine.Clip, float[]> envs = new IdentityHashMap<>();
  private Engine known;

  Ears(Show s) { this.s = s; }

  static double clock() { return SystemClock.elapsedRealtime() / 1e3; }

  void clear() {
    calls.clear();
    while (Waves.next() != null) ;
  }

  /** 这个声源改过或者搬走了，引擎会掐掉它正在放的 */
  void cut(Mark m) { calls.removeIf(c -> c.m == m); }

  /** 每 20 毫秒一格的响度，最响的地方是 1 */
  private float[] env(Engine.Clip c) {
    float[] e = envs.get(c);
    if (e != null) return e;
    e = new float[Math.max(1, c.frames / WIN)];
    float top = 1;
    for (int i = 0; i < e.length; i++) {
      double sum = 0;
      for (int k = i * WIN; k < (i + 1) * WIN && k < c.frames; k += 8) { double v = c.data.getShort(k * 2); sum += v * v; }
      top = Math.max(top, e[i] = (float) Math.sqrt(sum / (WIN / 8)));
    }
    for (int i = 0; i < e.length; i++) e[i] = (float) Math.pow(e[i] / top, .8);
    envs.put(c, e);
    return e;
  }

  private void take(Waves.Note q, Engine e) {
    Mark m = s.plan.byTag(q.tag);
    int bank = -1;
    for (int i = 0; e != null && i < e.banks.size() && bank < 0; i++) if (e.banks.get(i).contains(q.clip)) bank = i;
    if (m == null || bank < 0) return;
    double born = q.born / 1e3, d = Math.hypot(q.x, q.y);
    boolean bed = bank == Engine.RAIN || bank == Engine.WIND || bank == Engine.WAVES || bank >= Engine.LEAVES && bank <= Engine.INSECTS || bank == Engine.TRAFFIC;
    // 回声跟原声是同一条录音，紧跟在后面，画面上只算一次
    if (!bed) for (Call c : calls) if (c.m == m && c.clip == q.clip && born - c.born < 10) return;
    Call c = new Call();
    c.m = m;
    c.clip = q.clip;
    c.born = born;
    c.bed = bed;
    c.x = q.x;
    c.y = q.y;
    c.rate = q.rate;
    c.from = q.from;
    c.near = !bed && q.at - q.now < d / 340 - .3; // 点了「听一声」，不走路，马上响
    c.t = born + q.at - q.now + .1 - (bed || c.near ? 0 : d / 340);
    c.dur = (q.clip.frames / (double) RATE - q.from) / q.rate;
    c.str = bed ? .8 : bank == Engine.LEAD ? .7 : bank == Engine.REPLY || bank == Engine.PACK ? .6 : bank == Engine.FLOOR || bank == Engine.DRIFT ? 0 : .55 + m.vol * .5;
    c.env = env(q.clip);
    calls.add(c);
  }

  private void fire(Call c) {
    c.fired = true;
    if (c.bed || c.str == 0) return;
    Mark m = c.m;
    double d = Math.hypot(c.x, c.y);
    if (m.kind != 11) ring(c.x, c.y, Things.COL[m.kind], c.str, m.kind != 0 ? Math.max(m.radius * 1.15, d * 1.1) : 2100, d);
    if (!m.event()) return;
    if (m.kind == 2) m.flash = 1;
    if (m.kind == 11) m.run = 0;
    m.note = m.kind != 11 && d > 510 && !c.near ? Math.round(d / 340) + " 秒后听到" : "";
    m.noteT = s.T;
  }

  void ring(double x, double y, int col, double str, double r, double d) {
    Ring q = new Ring();
    q.x = x;
    q.y = y;
    q.col = col;
    q.str = str;
    q.r = r;
    q.d = d;
    rings.add(q);
  }

  /** 从窗口听过去还剩多响 */
  private static double reach(Mark m) {
    double d = m.far(), r = m.kind == 0 ? 4200 : m.radius;
    return 1 / (1 + Math.pow(d / (r * .55), 1.7)) * smooth(r * 1.7, r * .8, d);
  }

  void step(double dt) {
    Engine e = Player.engine;
    if (e != known) { known = e; envs.clear(); }
    for (Waves.Note q; (q = Waves.next()) != null; ) if (s.live) take(q, e);
    double now = clock(), sum = 0;
    for (Iterator<Call> i = calls.iterator(); i.hasNext(); ) {
      Call c = i.next();
      if (now > c.t + c.dur + 1 && now - c.born > 10) i.remove();
      else if (!c.fired && now >= c.t) fire(c);
    }
    for (Mark m : s.plan.all()) {
      boolean on = s.live && s.heard(m);
      double lv = 0;
      boolean any = false;
      if (on) for (Call c : calls) {
        double p = now - c.t;
        if (c.m != m || p < 0 || p > c.dur) continue;
        any = true;
        lv = Math.max(lv, c.env[(int) clamp((c.from + p * c.rate) * RATE / WIN, 0, c.env.length - 1)] * c.str);
      }
      if (on && !any && m.kind != 0 && !m.event()) lv = .45 + .25 * Math.sin(s.T * .9 + m.id);
      m.lv = lerp(m.lv, lv, Math.min(1, dt * (lv > m.lv ? 14 : 4)));
      sum += m.lv * (m.kind == 0 ? .4 : m.vol) * reach(m);
      m.flash = Math.max(0, m.flash - dt * 1.5);
      if (m.run >= 0) {
        if ((m.run += dt / 9) > 1) m.run = -1;
        else if (s.T > m.ringAt) {
          m.ringAt = s.T + 1.1;
          double[] q = Land.along(Land.TRAM, m.near + (smooth(0, 1, m.run) - .5) * 1700);
          ring(q[0], q[1], Things.COL[11], .5, 1500, Math.hypot(q[0], q[1]));
        }
      }
    }
    lo = lerp(lo, s.live ? clamp(.12 + sum * .9) * (e == null ? 1 : e.focus) : 0, Math.min(1, dt * 1.6));
  }

  /** 声圈：从声源出发，按 340 米每秒走到窗口 */
  void draw(Pen c, Camera cam, double dt) {
    c.dash();
    for (int i = rings.size() - 1; i >= 0; i--) {
      Ring q = rings.get(i);
      q.t += dt;
      double r = q.t * 340 + 20, life = r / q.r;
      if (!q.hit && r > q.d) { q.hit = true; beat = Math.min(1.2, beat + q.str * .9); }
      if (life > 1) { rings.remove(i); continue; }
      double X = cam.px(q.x), Y = cam.py(q.y), R = r * cam.s.v, a = Math.pow(1 - life, 1.6) * q.str;
      c.ring(X, Y, R, rgba(q.col, a * .8), 1.4);
      if (R > 14) c.ring(X, Y, R - 5, rgba(q.col, a * .2), 6);
    }
    beat = Math.max(0, beat - dt * 1.1);
  }
}
