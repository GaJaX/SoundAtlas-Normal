package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.Picture;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import app.soundatlas.kit.Look;
import app.soundatlas.kit.Pen;
import app.soundatlas.kit.Round;
import app.soundatlas.kit.Shell;
import app.soundatlas.kit.Spring;
import java.util.ArrayList;
import java.util.List;

/** 声境的整个画面：一张地图铺满，所有东西都在地图上点。 */
@android.annotation.SuppressLint("ViewConstructor")
final class Show extends Shell {
  /** 放音、存取和系统的事归 Main 管 */
  interface Host {
    /** 每帧问一次引擎还在不在 */
    void tick();

    void start();

    void stop();

    /** 告诉引擎，keep 时顺便存下来 */
    void push(boolean keep);

    void taste(Mark m);

    void importFile();

    void exportFile();

    void dark(boolean on);

    int motion();

    void motion(int m);
  }

  private static final Mark YOU = new Mark();
  final Host host;
  final Camera cam = new Camera(this);
  final Ears ears = new Ears(this);
  final Drawer drawer = new Drawer(this);
  private final Sea sea = new Sea();
  private final Zone zone = new Zone(this);
  private final Lamps lamps = new Lamps(this);
  final Round zoom;
  private final View veil;

  Plan plan, backup;
  private Plan wanted;
  Mark sel;
  int put = -1;
  Mark putMove;
  boolean live, dim;
  private boolean anchored;

  // 熄灯，亮灯，灯亮到哪一圈，选中的圈
  private final Spring lamp = new Spring(0, 1.1, 1), lit = new Spring(0, 1.7, 1), halo = new Spring(0, 2.4, 1), moon = new Spring(0, 5, .7);
  private double wave, fx, water, phase, hint;

  Show(Context x, Host host) {
    super(x, Look.NORMAL);
    this.host = host;
    line.x0 = 100;
    line.bind("音量", .34, v -> {
      plan.vol = Math.round(v * 100);
      host.push(false);
    });
    line.end = () -> host.push(true);
    play.setOnClickListener(v -> { if (live) host.stop(); else host.start(); });
    q1.set("定时", "timer", "timer", () -> drawer.flip("timer"));
    q2.set("放声音", "put", "add", () -> drawer.flip("add"));
    q3.set("混音", "mix", "mix", () -> drawer.flip("mix"));
    corner.set("moon", "熄灯");
    corner.setOnClickListener(v -> dark(true));
    head.setOnClickListener(v -> drawer.flip("place"));
    addView(zoom = new Round(this, "far"), indexOfChild(corner));
    zoom.setOnClickListener(v -> {
      int i = near() == 2 ? 1 : 2;
      plan.zoom = i;
      from = null;
      cam.home(i, false);
      zoomed();
      host.push(true);
    });
    addView(veil = new View(x));
    veil.setContentDescription("亮灯");
    veil.setOnClickListener(v -> dark(false));
    veil.setVisibility(GONE);
    speak();
  }

  /** 地图是画出来的，读屏软件看不见；把窗边和每个声源挂成它的动作 */
  private void speak() {
    map.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_YES);
    map.setAccessibilityDelegate(new AccessibilityDelegate() {
      static final int BASE = 0x7e000000;

      @Override
      public void onInitializeAccessibilityNodeInfo(View v, AccessibilityNodeInfo n) {
        super.onInitializeAccessibilityNodeInfo(v, n);
        if (plan == null) return;
        List<Mark> l = plan.all();
        n.setContentDescription("地图，" + l.size() + " 个声源");
        n.addAction(new AccessibilityNodeInfo.AccessibilityAction(BASE, "窗边"));
        for (int i = 0; i < l.size(); i++) n.addAction(new AccessibilityNodeInfo.AccessibilityAction(BASE + 1 + i, nameOf(l.get(i))));
      }

      @Override
      public boolean performAccessibilityAction(View v, int act, android.os.Bundle b) {
        int i = act - BASE;
        if (plan == null || i < 0 || i > plan.all().size()) return super.performAccessibilityAction(v, act, b);
        if (i == 0) drawer.flip("you");
        else drawer.source(plan.all().get(i - 1));
        return true;
      }
    });
  }

  @Override
  protected void more() {
    put(zoom, W - 68, 92, 48, 48);
    veil.layout(0, 0, getWidth(), getHeight());
  }

  @Override
  protected void sized() {
    if (plan == null) return;
    from = null;
    cam.home(plan.zoom, true);
    zoomed();
  }

  // ---------- 声源 ----------
  static String far(double d) { return d < 1000 ? Math.round(d) + " m" : String.format(java.util.Locale.ROOT, "%.1f km", d / 1000); }

  String nameOf(Mark m) {
    if (m.kind == 0) return m.name.isEmpty() ? "鸥群" : m.name;
    int n = 0, at = 0;
    for (Mark q : plan.layers) if (q.kind == m.kind) { n++; if (q == m) at = n; }
    return Scene.N[m.kind] + (n > 1 ? " " + at : "");
  }

  boolean heard(Mark m) { return m.on && (m.kind != 0 || plan.gulls && m.far() >= plan.safe); }

  /** 动过就算自己的了 */
  void dirty() {
    if (!plan.preset.startsWith("我的")) plan.preset = "我的 · " + plan.preset;
    head.sub(plan.preset);
  }

  /** 这儿能不能放；能放就是空串。规则跟引擎的一样，只是话说得短些 */
  String refuse(int k, double x, double y) {
    int w = plan.world;
    double d = Math.hypot(x, y);
    if (Land.cell(x, y) < 0) return "超出地图了";
    if (!Scene.allowed(w, k)) return "这里没有这种声音";
    if (k == 0 && d < plan.safe) return "离你太近，这一圈要留给安静";
    if (k == 5) {
      if (d < 1500) return "船笛至少要离你 1.5 km";
      if (!Land.water(w, x, y)) return "船只能放在海上";
    }
    if (k != 4 && k != 7 || Land.water(w, x, y)) return "";
    for (int r = 120; r <= 360; r += 120) for (int i = 0; i < 16; i++) if (Land.water(w, x + r * Math.sin(i * Math.PI / 8), y + r * Math.cos(i * Math.PI / 8))) return "";
    return k == 4 ? "浪要放在岸边或水上" : "溪流要放在水边";
  }

  // ---------- 换一份配方 ----------
  /** keep 时音量和定时照旧 */
  void apply(Plan p, boolean keep) {
    if (keep) { p.vol = plan.vol; p.timer = plan.timer; }
    backup = plan;
    enter(p);
  }

  void enter(Plan p) {
    if (plan != null && p.world == plan.world || plan == null) { wanted = null; turn(p); }
    else { wanted = p; cam.ready(p.world, cam.home(p.world, p.span(), p.zoom)); }
  }

  /** 先把那边的底图画着，点下去就能走 */
  void peek(int w) {
    if (w == plan.world || wanted != null) return;
    Plan p = Plan.preset(w, 0);
    cam.ready(w, cam.home(w, p.span(), p.zoom));
  }

  private void turn(Plan p) {
    boolean first = plan == null, moved = first || p.world != plan.world;
    if (moved && !first && !calm && getWidth() > 0) {
      Picture q = new Picture();
      Canvas c = q.beginRecording(getWidth(), getHeight());
      c.scale(dp, dp);
      c.translate(0, (float) top);
      scene(new Pen().on(c), 0);
      q.endRecording();
      page = q;
      pageT = 0;
      pageDir = p.world > plan.world ? 1 : -1;
      cam.frozen = true;
    }
    hurry();
    if (moved) head.set(Scene.WORLD[p.world]);
    plan = p;
    sel = null;
    from = null;
    drag = null;
    holding(-1, null);
    ears.rings.clear();
    ears.clear();
    anchored = false;
    anchor();
    cam.world = p.world;
    cam.fit = p.span();
    cam.home(p.zoom, moved);
    if (moved) wave = live ? 300 : 0;
    line.set(p.vol / 100, false);
    if (first) line.k.set(line.v);
    head.sub(p.preset);
    zoomed();
    host.push(true);
  }

  private void anchor() {
    if (anchored || !Land.ready) return;
    for (Mark m : plan.all()) m.anchor();
    anchored = true;
  }

  // ---------- 放音 ----------
  void playing(boolean on) {
    if (on == live) return;
    live = on;
    lit.to = on ? 1 : 0;
    ears.clear();
    if (on) wave = 260;
    clock();
  }

  static String clock(double s) {
    int n = (int) Math.max(0, Math.ceil(s)), h = n / 3600, m = n % 3600 / 60, q = n % 60;
    return (h > 0 ? h + ":" : "") + (m < 10 ? "0" : "") + m + (q < 10 ? ":0" : ":") + q;
  }

  /** 定时还剩多少秒；不限是 -1。锁屏后也准，因为走的是引擎的钟 */
  double left() {
    Engine e = Player.engine;
    if (!live || plan.timer == 0) return -1;
    return e == null || Double.isInfinite(e.stopAt) ? plan.timer * 60 : Math.max(0, e.stopAt - e.seconds);
  }

  private void clock() {
    Engine e = Player.engine;
    double q = left();
    play.set(live, live ? "停 " + clock(q >= 0 ? q : e == null ? 0 : Math.floor(e.seconds)) : "开始听", live ? "停止" : "开始听");
  }

  // ---------- 看远看近 ----------
  /** 现在离哪一档最近 */
  int near() {
    double[] q = cam.stops();
    int b = 0;
    for (int i = 1; i < 3; i++) if (Math.abs(Math.log(q[i] / cam.s.to)) < Math.abs(Math.log(q[b] / cam.s.to))) b = i;
    return b;
  }

  void zoomed() {
    boolean out = near() < 2;
    zoom.set(out ? "far" : "near", out ? "看远一点" : "看近一点");
  }

  private double[] from;

  /** 记住现在看的地方，抽屉关了好回来 */
  void leave() { if (from == null) from = a(cam.x.to, cam.y.to, cam.s.to); }

  void comeBack(String next) {
    if (!next.isEmpty() || from == null) return;
    cam.go(from[0], from[1], from[2], false);
    from = null;
    zoomed();
  }

  /** 把这个点挪到抽屉上面露出来的那一块正中 */
  void focus(double x, double y, boolean hard) {
    double want = clamp((118 + H - 152 - sheet.h) / 2, hard ? 130 : 0, H * .5), z = cam.s.to, to = y - (H * Camera.AY - want) / z;
    if (hard) { cam.x.to = clamp(x, -Land.EX, Land.EX) * .9; cam.y.to = to; } else cam.go(x, to, z, false);
  }

  // ---------- 拿着、放下 ----------
  private static String where(int k, boolean move) { return k == 5 ? "点发亮的海面，放下船" : k == 4 ? "点发亮的岸边，放下浪" : k == 7 ? "点发亮的河边，放下溪流" : move ? "点一下新位置" : "点地图，放下" + Scene.N[k]; }

  private void holding(int k, Mark move) {
    put = k;
    putMove = move;
    float a = k >= 0 ? .25f : 1;
    for (View v : new View[] {q1, q2, q3, line}) {
      v.setAlpha(a);
      v.setEnabled(k < 0);
    }
  }

  void carry(int k, Mark move) {
    sheet.close();
    from = null;
    holding(k, move);
    cam.home(k == 5 ? 1 : near(), false);
    zoomed();
    ask();
  }

  private void ask() { msg.hold(where(put, putMove != null), "算了", this::drop); }

  void drop() {
    holding(-1, null);
    msg.hush();
  }

  private static final int[] REACH = {0, 2200, 1500, 2600, 3000, 7000, 1400, 1800, 1200, 2200, 2500, 3000};

  /** 放到 (x, y)。放不下就说一声，返回空 */
  Mark place(int k, double x, double y, Mark move) {
    String bad = refuse(k, x, y);
    if (!bad.isEmpty()) {
      say(bad);
      if (put >= 0) postDelayed(() -> { if (put >= 0) ask(); }, 1700);
      return null;
    }
    Mark m = move;
    if (m == null) {
      List<Mark> l = k == 0 ? plan.groups : plan.layers;
      if (l.size() >= (k == 0 ? Plan.GROUPS : Plan.LAYERS)) { say("放满了，先删一个"); return null; }
      m = new Mark();
      m.kind = k;
      if (k == 0) m.name = "新来的鸥群";
      else m.radius = REACH[k];
      if (k == 5) m.variant = "cargo";
      l.add(m);
    } else ears.cut(m);
    m.x = x;
    m.y = y;
    m.raw.remove("legacy");
    m.anchor();
    drop();
    m.k.v = move != null ? Math.max(m.k.v, 1.16) : 1.3;
    m.k.d = -3;
    ears.ring(x, y, Things.COL[k], .9, 1400, 1e9);
    dirty();
    host.push(true);
    return m;
  }

  // ---------- 熄灯 ----------
  private final Runnable still = () -> nap = 300;

  void dark(boolean on) {
    if (dim == on) return;
    dim = on;
    lamp.to = on ? 1 : 0;
    sheet.close();
    drop();
    removeCallbacks(still);
    nap = 0;
    hint = on ? 3.2 : 0;
    veil.setVisibility(on ? VISIBLE : GONE);
    for (View v : new View[] {head, corner, zoom, line, play, q1, q2, q3}) {
      v.animate().cancel();
      v.setVisibility(VISIBLE);
      v.animate().alpha(on ? 0 : 1).setDuration(420).withEndAction(on ? () -> v.setVisibility(INVISIBLE) : null);
    }
    if (on) postDelayed(still, 6000); // 黑下来以后几乎不用动，歇着点省电
    host.dark(on);
  }

  /** 黑着回来的时候，再提一句怎么亮灯 */
  void remind() { if (dim) hint = 3.2; }

  @Override
  public boolean back() {
    if (dim) { dark(false); return true; }
    if (put >= 0) { drop(); return true; }
    return super.back();
  }

  /** 退回键现在该由画面自己接 */
  boolean busy() { return dim || put >= 0 || sheet.open; }

  /** busy 变了就叫一声 */
  Runnable onBusy;
  private boolean told;

  // ---------- 一帧 ----------
  @Override
  protected void step(double dt) {
    if (plan == null) return;
    host.tick();
    if (onBusy != null && told != busy()) { told = !told; onBusy.run(); }
    anchor();
    if (calm) for (Spring q : new Spring[] {lamp, lit, halo}) q.set(q.to);
    cam.step(dt);
    lamp.step(dt);
    lit.step(dt);
    halo.step(dt);
    if (wanted != null && page == null && cam.ready(wanted.world, cam.home(wanted.world, wanted.span(), wanted.zoom))) {
      Plan p = wanted;
      wanted = null;
      turn(p);
    }
    if (live) wave += dt * (1300 + wave * 2.6);
    if (anchored) ears.step(dt);
    clock();
    drawer.step();
    boolean hide = sheet.open && sheetTop() < 152;
    if (!dim && hide != tucked) {
      tucked = hide;
      zoom.animate().alpha(hide ? 0 : 1).setDuration(420);
      zoom.setEnabled(!hide);
      zoom.setClickable(!hide);
    }
  }

  private boolean tucked;
  private Picture page;
  private double pageT, pageDir;

  @Override
  protected void paint(Pen c, double dt) {
    if (plan == null) return;
    boolean ok;
    if (page != null) { // 换地方：镜头往后退一点，横着移过去，再推近
      pageT += dt / .74;
      double e = 1 - Math.pow(1 - Math.pow(clamp(pageT), 1.4), 3), k = 1 - .13 * Math.sin(Math.PI * e), wide = W + 22;
      if (pageT >= 1 || calm) { page = null; cam.frozen = false; }
      else {
        c.ink(0xff0b0b0d);
        c.fillRect(0, -top, W, H + top + shift);
        pane(c, -pageDir * e * wide * k, k, e, () -> {
          c.translate(0, -top);
          c.scale(1 / dp, 1 / dp);
          c.c.drawPicture(page);
        });
        pane(c, pageDir * (1 - e) * wide * k, k, e, () -> scene(c, dt));
        scrim(c);
        return;
      }
    }
    ok = scene(c, dt);
    scrim(c);
    if (!ok) return;
    names(c, dt);
    if (drag != null && drag.on) {
      String bad = refuse(drag.m.kind, drag.x, drag.y);
      c.label(bad.isEmpty() ? far(Math.hypot(drag.x, drag.y)) : bad, clamp(drag.gx.v, 100, W - 100), Math.max(20, drag.gy.v - 58), 15, 600, bad.isEmpty() ? Look.INK : Look.WARN, 1);
    }
  }

  private void pane(Pen c, double x, double k, double e, Runnable art) {
    c.save();
    c.translate(W / 2 + x, H * .46);
    c.scale(k, k);
    c.translate(-W / 2, -H * .46);
    Path p = new Path();
    float r = (float) (34 * Math.sin(Math.PI * e));
    p.addRoundRect(0, (float) -top, (float) W, (float) (H + shift), r, r, Path.Direction.CW);
    c.clip(p);
    art.run();
    c.restore();
  }

  /** 靠近标题和右上角的东西淡一点，让字先看清 */
  private double shy(double x, double y) { return smooth(104, 146, y) * (1 - (1 - smooth(196, 214, y)) * smooth(W - 92, W - 70, x)); }

  private void all(Pen c, double col) {
    c.ink(col);
    c.fillRect(0, -top, W, H + top + shift);
  }

  private boolean scene(Pen c, double dt) {
    double slow = calm || host.motion() == 2 ? 0 : host.motion() == 1 ? .6 : 1, lit = clamp(this.lit.v), dark = clamp(lamp.v);
    fx += dt * slow;
    water += dt * slow * lerp(.75, 1.05, lit);
    if (!cam.draw(c, dt) || !anchored) return false;
    if (plan.world == 0) {
      sea.draw(c, this, cam, water + 20, slow == 0 ? 0 : dt, line.x(line.k.v), line.v, lit, Math.min(cam.py(-300), cam.py(-1500)) - 10);
      cam.shore(c);
    } else cam.shore(c);
    if (lit < .99) all(c, rgb(8, 9, 13, .26 * (1 - lit)));
    double left = left(), k = left < 0 ? 1 : clamp(left / Math.max(60, plan.timer * 60));
    cam.warm(c, lit * smooth(0, 1500, wave) * (left < 0 ? 1 : .35 + .65 * k));
    double flash = 0;
    for (Mark m : plan.layers) flash = Math.max(flash, m.flash);
    if (flash > 0) all(c, rgb(214, 208, 255, flash * flash * .17));
    lamps.draw(c, lit, wave, k, fx);
    boolean hand = drag != null && drag.on;
    int kk = put >= 0 ? put : hand ? drag.m.kind : -1;
    zone.draw(c, kk, dt);
    if (dark > .001) all(c, rgb(4, 4, 5, dark * .93));
    double base = 1 - dark * .8;
    c.alpha = base;
    ears.draw(c, cam, slow == 0 && !calm ? 0 : dt);
    listener(c, lit, dark, kk);
    marks(c, dt, base, hand);
    c.alpha = 1;
    return true;
  }

  /** 听的人 */
  private void listener(Pen c, double lit, double dark, int kk) {
    double X = cam.px(0), Y = cam.py(0), a = plan.heading * RAD - Math.PI / 2, base = c.alpha, shy = shy(X, Y);
    if (dark < .5) c.beam(X, Y, 96, a - .5, a + .5, 0xfff3c77d, (.12 + .24 * lit) * shy);
    if (plan.world == 0 && (sheet.kind.equals("you") || sheet.kind.equals("gulls") || kk == 0)) {
      c.dash(3, 5);
      c.ring(X, Y, plan.safe * cam.s.v, rgb(239, 223, 206, .6), 1.4);
      c.dash();
    }
    if (sel != null && sel.kind != 0) {
      double x = cam.px(sel.x), y = cam.py(sel.y), r = sel.radius * cam.s.v * clamp(halo.v, 0, 1.2);
      c.disc(x, y, r, rgba(Things.COL[sel.kind], .045));
      c.dash(2, 6);
      c.cap(true);
      c.ring(x, y, r, rgba(Things.COL[sel.kind], .6), 1.6);
      c.dash();
    }
    c.alpha = base * shy;
    Things.window(c, X, Y, plan.window, .2 + lit * .8, 1.36 * (1 + ears.beat * .06), ears.beat + clamp(1 - Math.abs(wave - 500) / 600) * lit * .8);
    c.alpha = base;
  }

  private Things.Now now(Mark m) {
    Things.Now o = m.now;
    o.t = fx + m.id * 3.1;
    o.lv = m.lv;
    o.live = live && heard(m);
    o.n = m.n;
    o.q = m.intensity;
    o.R = m.radius * cam.s.v;
    o.cam = cam;
    o.m = m;
    o.seed = m.id % 17;
    o.v = m.variant;
    o.flash = m.flash;
    o.run = m.run;
    o.hole = m.la > .5 ? m.lr : null;
    return o;
  }

  private void thing(Pen c, Mark m, double x, double y, Things.Now o) {
    double k = m.k.v;
    if (Math.abs(k - 1) < .003) { Things.draw(c, m.kind, x, y, o); return; }
    c.save();
    c.translate(x, y);
    c.scale(k, k);
    c.translate(-x, -y);
    Things.draw(c, m.kind, x, y, o);
    c.restore();
  }

  private final List<Mark> list = new ArrayList<>();

  private void marks(Pen c, double dt, double base, boolean hand) {
    list.clear();
    list.addAll(plan.all());
    list.sort((p, q) -> Double.compare(q.y, p.y));
    Engine e = Player.engine;
    for (Mark m : list) {
      if (calm) { m.ox.set(0); m.oy.set(0); m.k.set(1); }
      m.k.to = hand && drag.m == m ? 1.22 : 1;
      m.away = false;
      if (hand && drag.m == m) { m.k.step(dt); continue; }
      double wx = m.x, wy = m.y;
      if (m.kind == 0 && e != null && live && e.flockTag == plan.tag(m) && !Double.isNaN(e.flockX)) { wx = e.flockX; wy = e.flockY; } // 这群正在挪窝
      if (Math.hypot(wx - m.atX, wy - m.atY) > 60 && m.sx != 0 && m.kind == 0) { m.ox.v += (m.atX - wx) * cam.s.v; m.oy.v -= (m.atY - wy) * cam.s.v; }
      m.atX = wx;
      m.atY = wy;
      m.ox.step(dt);
      m.oy.step(dt);
      m.k.step(dt);
      double x = m.sx = cam.px(wx) + m.ox.v, y = m.sy = cam.py(wy) + m.oy.v;
      if (x < -190 || y < -190 || x > W + 190 || y > H + 190) { m.away = true; continue; }
      c.alpha = (heard(m) ? 1 : .36) * shy(x, y) * base;
      if (sel == m) c.glow(x, y, 56, Things.COL[m.kind], .2);
      thing(c, m, x, y, now(m));
    }
    c.alpha = 1;
    if (!hand) return;
    Mark m = drag.m;
    boolean bad = !refuse(m.kind, drag.x, drag.y).isEmpty();
    drag.gx.to = cam.px(drag.x);
    drag.gy.to = cam.py(drag.y);
    if (calm) { drag.gx.set(drag.gx.to); drag.gy.set(drag.gy.to); }
    double x = drag.gx.step(dt), y = drag.gy.step(dt), ox = m.x, oy = m.y;
    c.beginPath();
    c.ellipse(drag.gx.to, drag.gy.to + 30, 24, 7, 0, 0, TAU);
    c.fill(rgb(0, 0, 0, .34));
    c.glow(x, y, 66, bad ? Look.WARN : Things.COL[m.kind], .26);
    m.x = cam.wx(x);
    m.y = cam.wy(y);
    m.anchor();
    Things.Now o = now(m);
    o.live = true;
    o.lv = .5;
    o.hole = null;
    thing(c, m, x, y, o);
    m.x = ox;
    m.y = oy;
    m.anchor();
  }

  /** 上下压暗，字才读得清 */
  private void scrim(Pen c) {
    double k = 1 - clamp(lamp.v);
    if (k < .01) return;
    int d = 0xff0c0c0f;
    c.wash(0, -top, W, 176 + top, a(0, .5, 1), a(rgba(d, .86 * k), rgba(d, .56 * k), rgba(d, 0)));
    c.wash(0, H - 200, W, 200, a(0, .3, .62, 1), a(rgba(d, 0), rgba(d, .52 * k), rgba(d, .93 * k), rgba(d, k)));
    c.ink(rgba(d, k));
    c.fillRect(0, H, W, shift + 1);
  }

  // ---------- 名字 ----------
  // 正在响的先挑位置。候选是下、上、右、左；压到别的名字、别的东西、窗口或屏幕边就换下一个，都不行先不写。
  // 换位置时先淡掉再从新位置出来，不会在图上滑来滑去
  private static final class Tag {
    Mark m;
    String s;
    boolean hot;
    double rank, w;
  }

  final List<double[]> used = new ArrayList<>(), solid = new ArrayList<>();
  private final List<Tag> tags = new ArrayList<>();

  private void names(Pen c, double dt) {
    double show = 1 - clamp(lamp.v), X = cam.px(0), Y = cam.py(0), bottom = Math.min(H - 158, sheet.open ? sheetTop() - 6 : 1e9);
    used.clear();
    solid.clear();
    tags.clear();
    solid.add(a(X - 21, Y - 24, X + 21, Y + 26, -1));
    if (plan.world == 0) {
      double x = cam.px(Land.LIGHTHOUSE[0]), y = cam.py(Land.LIGHTHOUSE[1]);
      solid.add(a(x - 9, y - 20, x + 9, y + 10, -1));
    }
    c.font(600, 13);
    for (Mark m : list) {
      if (m.away || drag != null && drag.m == m) { m.la = 0; continue; }
      double[] b = Things.body(m);
      if (b[0] > 0) solid.add(a(m.sx - b[0], m.sy - b[1], m.sx + b[0], m.sy + b[2], m.id));
      boolean on = heard(m), loud = on && m.lv > .3, single = m.event() || m.kind == 0;
      String note = on && !m.note.isEmpty() && T - m.noteT < m.far() / 340 + 1 ? m.note : "";
      Tag t = new Tag();
      t.m = m;
      t.s = nameOf(m) + (note.isEmpty() ? "" : " · " + note);
      t.w = c.measure(t.s) / 2 + 3;
      t.hot = sel == m || loud && single;
      t.rank = (sel == m ? 9 : 0) + (note.isEmpty() ? 0 : 5) + (loud ? 2 : 0) + (m.event() ? 1 : 0) + (m.la > .5 ? .5 : 0);
      tags.add(t);
    }
    tags.sort((p, q) -> Double.compare(q.rank, p.rank));
    for (Tag t : tags) {
      Mark m = t.m;
      double[] b = Things.body(m);
      double x = m.sx, y = m.sy, w = t.w, h = b[0], u = b[1], d = b[2];
      double[][] at = h > 0 ? new double[][] {{x, y + d + 11}, {x, y - u - 9}, {x + h + w + 2, y}, {x - h - w - 2, y}, {x + h * .6 + w, y + d + 4}, {x - h * .6 - w, y + d + 4}} : new double[][] {{x, y}, {x, y + 26}, {x, y - 26}, {x + w + 16, y + 14}, {x - w - 16, y + 14}, {x, y + 46}, {x, y - 46}, {x + w * 2 + 14, y}, {x - w * 2 - 14, y}};
      if (m.slot >= at.length) m.slot = 0;
      double[] r = spot(at, m.slot, w, h > 0);
      boolean ok = free(r, m.id, bottom);
      if (!ok && m.la < .06) for (int i = 0; i < at.length && !ok; i++) {
        double[] q = spot(at, i, w, h > 0);
        if (free(q, m.id, bottom)) { m.slot = i; r = q; ok = true; }
      }
      if (x < -20 || x > W + 20) ok = false;
      m.la = calm ? ok ? 1 : 0 : clamp(m.la + (ok ? dt * 5 : -dt * 9));
      if (ok) used.add(r);
      if (r == null || m.la < .03) continue;
      m.lr = a(r[0] - 4, r[1] - 2, r[2] + 4, r[3] + 2);
      c.label(t.s, (r[0] + r[2]) / 2, (r[1] + r[3]) / 2, 13, t.hot ? 650 : 550, t.hot ? Things.COL[m.kind] : heard(m) ? Look.INK : 0xffbdb5b6, show * m.la);
    }
  }

  private double[] spot(double[][] at, int i, double w, boolean solid) {
    double x = clamp(at[i][0], w + 10, W - w - 10), y = at[i][1];
    return Math.abs(x - at[i][0]) > (i < 2 || !solid ? 26 : 0) ? null : a(x - w, y - 9, x + w, y + 9);
  }

  private boolean free(double[] r, int id, double bottom) {
    if (r == null || r[1] < 140 || r[3] > bottom || r[2] > W - 76 && r[1] < 204) return false;
    for (double[] q : used) if (q[0] < r[2] + 7 && q[2] > r[0] - 7 && q[1] < r[3] + 3 && q[3] > r[1] - 3) return false;
    for (double[] q : solid) if (q[4] != id && q[0] < r[2] && q[2] > r[0] && q[1] < r[3] && q[3] > r[1]) return false;
    return true;
  }

  // ---------- 海平面和月亮 ----------
  @Override
  protected void cover(Pen c, double dt) {
    if (plan == null) return;
    line.k.to = line.v;
    if (calm) line.k.set(line.v);
    line.k.step(dt);
    hint = Math.max(0, hint - dt);
    double a = 1 - clamp(lamp.v), lo = ears.lo;
    phase += dt * (1.1 + lo * 1.6);
    moon.to = line.press;
    moon.step(dt);
    if (dim) {
      c.alpha = clamp(Math.min(hint / 1.2, (3.2 - hint) / 1.2));
      c.font(400, 16);
      c.ink(0xff8d8589);
      c.fillText("点一下亮灯", W / 2, H - 76);
    }
    if (a < .02) return;
    c.alpha = a * (put >= 0 ? .25 : 1);
    double y = line.y(), x = line.x(line.k.v), amp = 1 + lo * 6 * (.4 + line.v) + clamp(Math.abs(line.k.d) * 3, 0, 5), r = 11 + moon.v * 3;
    swell(c, x, W - 20, x, y, amp, rgb(255, 255, 255, .3), 2);
    swell(c, line.x0, x, x, y, amp, look.accent, 2.6);
    c.glow(x, y, 32 + lo * 18 + line.v * 14, look.accent, .2 + lo * .2);
    c.disc(x, y, r, 0xfff6e4e2);
    c.disc(x - .35 * r, y - .2 * r, .24 * r, 0xffdcc3c6);
    c.disc(x + .3 * r, y + .3 * r, .3 * r, 0xffdcc3c6);
    c.disc(x + .2 * r, y - .45 * r, .14 * r, 0xffdcc3c6);
  }

  private void swell(Pen c, double from, double to, double x, double y, double amp, double col, double w) {
    c.beginPath();
    for (double u = from; u <= to; u += 3) {
      double v = y + (Math.sin(u * .045 + phase) + Math.sin(u * .021 - phase * .7) * .8) * amp * smooth(0, 26, Math.abs(u - x)) * smooth(line.x0 - 2, line.x0 + 20, u);
      if (u == from) c.moveTo(u, v);
      else c.lineTo(u, v);
    }
    c.pen(col);
    c.width(w);
    c.cap(true);
    c.stroke();
  }

  // ---------- 手势 ----------
  /** 手里正拖着的那个 */
  static final class Drag {
    final Mark m;
    boolean on = true;
    double x, y;
    final Spring gx, gy;

    Drag(Mark m, double px, double py) {
      this.m = m;
      gx = new Spring(px, 7.5, .8);
      gy = new Spring(py, 7.5, .8);
    }
  }

  Drag drag;
  private Mark under;
  private boolean pan, moved, pinch, twice;
  private double x0, y0, cx, cy, pd, ps, pwx, pwy, tapX, tapY;
  private long tapT;

  private Mark hit(double x, double y) {
    Mark b = null;
    double bd = 34;
    for (Mark m : plan.all()) {
      if (m.away) continue;
      double[] q = Things.body(m);
      double d = Math.hypot(Math.max(0, Math.abs(x - m.sx) - q[0] * .6), y - m.sy - (q[2] - q[1]) / 2) * (q[0] > 0 ? 1 : .9);
      if (d < bd) { bd = d; b = m; }
    }
    double yd = Math.hypot(x - cam.px(0), y - cam.py(0));
    return yd < 28 && (yd < 20 || yd < bd) ? YOU : b;
  }

  @Override
  protected boolean touches(MotionEvent e) {
    if (plan == null || !anchored || page != null) return true;
    double x = e.getX() / dp, y = e.getY() / dp - top;
    switch (e.getActionMasked()) {
      case MotionEvent.ACTION_DOWN: steps = 0; trace(x, y, e.getEventTime()); down(x, y, e.getEventTime()); break;
      case MotionEvent.ACTION_POINTER_DOWN:
        if (e.getPointerCount() != 2) break;
        double[] q = two(e);
        pd = q[2];
        ps = cam.s.v;
        pwx = cam.wx(q[0]);
        pwy = cam.wy(q[1]);
        pinch = cam.held = true;
        pan = false;
        drag = null;
        from = null;
        break;
      case MotionEvent.ACTION_MOVE:
        if (pinch && e.getPointerCount() > 1) spread(two(e));
        else if (pan) { trace(x, y, e.getEventTime()); move(x, y); }
        break;
      case MotionEvent.ACTION_POINTER_UP:
        if (!pinch || e.getPointerCount() > 2) break;
        pinch = cam.held = false;
        plan.zoom = near();
        host.push(true);
        break;
      default:
        pinch = cam.held = false;
        if (pan) up(x, y, e.getActionMasked() == MotionEvent.ACTION_UP, e.getEventTime());
        pan = false;
    }
    return true;
  }

  /** 手指最近十六步：在哪，几点 */
  private final double[] trail = new double[48];
  private int steps;

  private void trace(double x, double y, long t) {
    int i = steps++ % 16 * 3;
    trail[i] = x;
    trail[i + 1] = y;
    trail[i + 2] = t;
  }

  /** 松手前这几十毫秒手有多快，每秒多少 dp。停住了再松手就是 0 */
  private double[] speed(long t) {
    int z = steps - 1, b = z;
    while (b > 0 && steps - b < 16 && t - trail[(b - 1) % 16 * 3 + 2] <= 80) b--;
    int i = z % 16 * 3, j = b % 16 * 3;
    double dt = trail[i + 2] - trail[j + 2];
    return dt < 8 || t - trail[i + 2] > 50 ? a(0, 0) : a((trail[i] - trail[j]) / dt * 1e3, (trail[i + 1] - trail[j + 1]) / dt * 1e3);
  }

  /** 两根手指：中点和间距 */
  private double[] two(MotionEvent e) {
    double a = e.getX(0) / dp, b = e.getY(0) / dp - top, c = e.getX(1) / dp, d = e.getY(1) / dp - top;
    return a((a + c) / 2, (b + d) / 2, Math.max(20, Math.hypot(a - c, b - d)));
  }

  private void spread(double[] q) {
    double[] st = cam.stops();
    double z = clamp(ps * q[2] / pd, st[2] * .96, st[0] * 1.9);
    cam.set(pwx - (q[0] - W / 2) / z, pwy + (q[1] - H * Camera.AY) / z, z);
    zoomed();
  }

  private void down(double x, double y, long t) {
    msg.hush();
    under = hit(x, y);
    pan = true;
    moved = false;
    twice = t - tapT < 300 && Math.hypot(x - tapX, y - tapY) < 30;
    x0 = x;
    y0 = y;
    if (put >= 0) ask();
  }

  private void move(double x, double y) {
    double dx = x - x0, dy = y - y0;
    if (!moved && Math.hypot(dx, dy) < 8) return;
    if (!moved) {
      moved = true;
      if (under != null && under != YOU && put < 0) {
        if (!sheet.kind.equals("src") || sel != under) sheet.close();
        drag = new Drag(under, under.sx, under.sy);
      } else { // 从这一刻的手和镜头算起，不然地图会先跳一下
        cam.held = true;
        from = null;
        x0 = x;
        y0 = y;
        dx = dy = 0;
        cx = cam.x.v;
        cy = cam.y.v;
      }
    }
    if (drag != null) { drag.x = cam.wx(x); drag.y = cam.wy(y - 10); return; }
    cam.set(cx - dx / cam.s.v, cy + dy / cam.s.v, cam.s.v);
  }

  private void up(double x, double y, boolean real, long t) {
    if (drag != null) {
      Drag d = drag;
      drag = null;
      if (real) settle(d);
      return;
    }
    if (moved) { double[] v = real ? speed(t) : a(0, 0); cam.fling(v[0], v[1]); return; }
    if (!real) return;
    if (put >= 0) {
      Mark m = place(put, cam.wx(x), cam.wy(y), putMove);
      if (m != null) drawer.source(m);
    } else if (under == YOU) drawer.flip("you");
    else if (under != null) { if (sel == under) sheet.close(); else drawer.source(under); }
    else if (sheet.open) sheet.close();
    else if (twice) {
      tapT = 0;
      double[] st = cam.stops();
      int i = near() > 0 ? near() - 1 : 1;
      if (i == 1) cam.home(1, false);
      else cam.go(cam.wx(x) - (x - W / 2) / st[i], cam.wy(y) + (y - H * Camera.AY) / st[i], st[i], false);
      plan.zoom = i;
      zoomed();
      host.push(true);
    } else { tapT = t; tapX = x; tapY = y; }
  }

  /** 松手：能放就落下，不能放就滑回去 */
  private void settle(Drag d) {
    Mark m = d.m;
    String bad = refuse(m.kind, d.x, d.y);
    boolean ok = bad.isEmpty();
    if (!calm) {
      m.ox.v = d.gx.v - cam.px(ok ? d.x : m.x);
      m.oy.v = d.gy.v - cam.py(ok ? d.y : m.y);
      m.ox.d = d.gx.d;
      m.oy.d = d.gy.d;
      m.k.v = 1.22;
    }
    if (!ok) { say(bad); return; }
    place(m.kind, d.x, d.y, m);
    m.atX = m.x;
    m.atY = m.y;
    if (sel == m) drawer.moved(m);
  }

  // ---------- 从抽屉里直接拖出来 ----------
  void pull(int k, double x, double y) {
    if (drag == null) {
      Mark m = new Mark();
      m.kind = k;
      if (k == 5) m.variant = "cargo";
      m.radius = Math.max(1200, REACH[k]);
      drag = new Drag(m, x, y - 46);
    }
    drag.x = cam.wx(x);
    drag.y = cam.wy(y - 46);
  }

  void letGo(boolean real, double y) {
    Drag d = drag;
    drag = null;
    if (d == null || !real || y > H - 150) return;
    Mark m = place(d.m.kind, d.x, d.y, null);
    if (m != null) drawer.source(m);
  }

  /** 选中一个，圈慢慢张开 */
  void pick(Mark m) {
    sel = m;
    halo.v = 0;
    halo.d = 0;
    halo.to = 1;
  }
}
