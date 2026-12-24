package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.LinearLayout;
import app.soundatlas.kit.Ico;
import app.soundatlas.kit.Level;
import app.soundatlas.kit.Look;
import app.soundatlas.kit.Pen;
import app.soundatlas.kit.Spring;
import app.soundatlas.kit.Ui;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** 所有抽屉：去哪儿听、放声音、混音、定时、窗边，还有点开的那个声源。 */
final class Drawer {
  static final int[] TIMES = {0, 15, 30, 45, 60, 90, 120, 180, 240, 360, 480};
  private static final String[] WIN = {"open", "tilt", "closed"}, VAR = {"cargo", "ferry", "tug"}, SURF = {"any", "land", "sea"}, MOTION = {"跟着声音动", "慢慢动", "静止"};
  final Show s;
  /** 会动的小图和拨盘，每帧叫一声 */
  private final List<View> alive = new ArrayList<>();

  Drawer(Show s) { this.s = s; }

  void step() {
    if (alive.isEmpty()) return;
    if (s.sheet.getVisibility() != View.VISIBLE) { alive.clear(); return; }
    alive.removeIf(this::gone);
    for (View v : alive) v.invalidate();
  }

  /** 抽屉换了内容，这个小图已经不在里面了 */
  private boolean gone(View v) {
    for (ViewParent p = v.getParent(); p != null; p = p.getParent()) if (p == s.sheet) return false;
    return true;
  }

  private <V extends View> V live(V v) {
    alive.add(v);
    return v;
  }

  private void save() { s.host.push(true); }

  void flip(String k) {
    if (s.plan == null) return;
    if (s.sheet.kind.equals(k)) { s.sheet.close(); return; }
    switch (k) {
      case "timer": timer(); break;
      case "add": adding(); break;
      case "mix": mixing(); break;
      case "place": places(); break;
      case "you": you(); break;
      default:
    }
  }

  // ---------- 去哪儿听 ----------
  private void places() {
    int here = s.plan.world;
    Ui.Grid g = new Ui.Grid(s, 120, 3);
    Ui.Card[] b = new Ui.Card[3];
    Ui.Group l = new Ui.Group(s, 8);
    for (int i = 0; i < 3; i++) {
      int w = i;
      Ui.Card[] c = new Ui.Card[1];
      c[0] = b[i] = new Ui.Card(s, Scene.WORLD[i], 84, i == here, p -> { if (Land.ready) Ground.thumb(p, w, c[0].wide(), 84); });
      b[i].setOnClickListener(v -> {
        for (int k = 0; k < 3; k++) b[k].on(k == w);
        presets(l, w);
        s.peek(w);
      });
      g.addView(b[i]);
    }
    presets(l, here);
    s.sheet.show("place", "去哪儿听", "", null, g, l, Ui.acts(s, s.backup == null ? null : Ui.btn(s, "回到上一个", 0, () -> {
      Plan p = s.backup;
      s.backup = s.plan;
      s.sheet.close();
      s.enter(p);
      s.say("换回 " + p.preset);
    }), Ui.btn(s, "导入配方", 0, s.host::importFile)));
  }

  private void presets(Ui.Group l, int w) {
    l.removeAllViews();
    for (int i = 0; i < 3; i++) {
      int n = i;
      boolean on = s.plan.world == w && s.plan.preset.equals(Scene.PRESETS[w][i]);
      l.addView(Ui.item(s, Scene.PRESETS[w][i], Scene.SUB[w][i], null, on, () -> {
        s.sheet.close();
        s.apply(Plan.preset(w, n), true);
      }));
    }
  }

  // ---------- 点一个声源 ----------
  private String about(Mark m) {
    double d = m.far();
    return Show.far(d) + (s.plan.world == 0 ? Land.water(0, m.x, m.y) ? " · 海上" : " · 陆地" : "") + (d > 500 ? " · 声音要走 " + Math.round(d / 340) + " 秒" : "");
  }

  void moved(Mark m) { s.sheet.sub(about(m)); }

  /** 改完一项：标成自己的，告诉引擎，存下来 */
  private void changed(Mark m) {
    if (m != null && !m.event()) s.ears.cut(m); // 船笛、雷、电车叫出去就收不回来，引擎也不掐
    s.dirty();
    save();
  }

  void source(Mark m) {
    int k = m.kind, col = Things.COL[k];
    List<View> b = new ArrayList<>();
    if (k == 0) b.add(Ui.level(s, "只数", m.n, 1, 24, 1, v -> (int) v + " 只", v -> { m.n = (int) v; s.dirty(); }).color(col).end(v -> save()));
    else {
      b.add(Ui.level(s, "音量", m.vol * 100, v -> { m.vol = v / 100; s.dirty(); }).color(col).end(v -> changed(m)));
      b.add(Ui.level(s, "传多远", m.radius, 150, 12000, 50, Show::far, v -> { m.radius = v; s.dirty(); }).color(col).end(v -> changed(m)));
      if (m.event()) b.add(Ui.level(s, "每小时", Math.round(m.freq), 1, 8, 1, v -> "约 " + (int) v + " 次", v -> { m.freq = v; s.dirty(); }).color(col).end(v -> changed(m)));
      if (k == 5) b.add(Ui.seg(s, "船", new String[] {"货船", "渡轮", "小船"}, Math.max(0, Arrays.asList(VAR).indexOf(m.variant)), i -> { m.variant = VAR[i]; changed(m); }));
      else {
        if (k == 2) b.add(Ui.seg(s, "雷落在", new String[] {"都行", "陆地", "海上"}, Math.max(0, Arrays.asList(SURF).indexOf(m.surface)), i -> { m.surface = SURF[i]; changed(m); }));
        b.add(Ui.seg(s, "强度", new String[] {"轻", "中", "强"}, m.intensity - 1, i -> { m.intensity = i + 1; changed(m); }));
      }
    }
    b.add(Ui.acts(s, Ui.btn(s, "听一声", 1, () -> taste(m)), Ui.btn(s, "换位置", 0, () -> s.carry(m.kind, m)), Ui.btn(s, "删掉", 2, () -> drop(m))));
    s.sheet.show("src", s.nameOf(m), about(m), next -> {
      s.sel = null;
      s.comeBack(next);
    }, b.toArray(new View[0]));
    s.pick(m);
    s.leave();
    s.focus(m.x, m.y, true);
  }

  private void taste(Mark m) {
    if (!s.heard(m)) { s.say(!m.on ? "这条是关着的" : s.plan.gulls ? "它在安静圈里，不会叫" : "鸥群的叫声关着"); return; }
    if (m.kind == 5 && m.far() > m.radius) { s.say("传不到你这儿，把「传多远」调大些"); return; }
    s.host.taste(m);
    if (!m.event() && m.kind != 0) s.ears.ring(m.x, m.y, Things.COL[m.kind], 1, m.radius, m.far());
  }

  private void drop(Mark m) {
    Plan p = s.plan;
    List<Mark> l = m.kind == 0 ? p.groups : p.layers;
    int i = l.indexOf(m);
    String n = s.nameOf(m);
    if (i < 0) return;
    l.remove(i);
    s.sheet.close();
    s.ears.cut(m);
    s.dirty();
    save();
    s.msg.say(n + (Character.isDigit(n.charAt(n.length() - 1)) ? " " : "") + "删掉了", "放回来", () -> {
      if (s.plan != p) return;
      l.add(Math.min(i, l.size()), m);
      save();
    });
  }

  // ---------- 放声音 ----------
  private void adding() {
    int[] k = Scene.PALETTE[s.plan.world];
    Ui.Grid g = new Ui.Grid(s, 104, k.length > 3 ? k.length == 4 ? new int[] {2, 2} : new int[] {3, 3} : new int[] {3});
    for (int i : k) g.addView(live(new Kind(i)));
    s.sheet.show("add", "放声音", "点一下选，或者直接拖到地图上", null, g);
  }

  private void small(Pen c, int k, Mark m, double x, double y, double z) {
    Things.Now o = m == null ? new Things.Now() : small;
    o.mini = true;
    o.t = s.T + k;
    o.lv = m == null ? .5 : m.lv;
    o.live = m == null || s.live && s.heard(m);
    o.seed = k;
    o.v = m == null ? "ferry" : m.variant;
    c.push(x, y + (k == 2 ? -5 : 0), 0, z);
    Things.draw(c, k, 0, 0, o);
    c.pop();
  }

  private final Things.Now small = new Things.Now();

  /** 一种声音。点一下拿起来，或者直接往地图上拖 */
  private final class Kind extends View {
    final int k;
    private final Pen pen = new Pen();
    private double x0, y0;
    private boolean pulled;

    Kind(int k) {
      super(s.getContext());
      this.k = k;
      setContentDescription(Scene.N[k]);
      setClickable(true);
      setFocusable(true);
      setBackground(Ui.pressed(s, Look.S2, Look.S3, 18));
      setOnClickListener(v -> s.carry(k, null));
    }

    @Override
    protected void onDraw(Canvas q) {
      Pen c = pen.on(q);
      q.save();
      q.scale(s.dp, s.dp);
      double w = getWidth() / s.dp;
      small(c, k, null, w / 2, 38, 1.25);
      c.font(400, 16);
      c.ink(Look.INK);
      c.fillText(Scene.N[k], w / 2, 82);
      q.restore();
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
      double x = e.getRawX() / s.dp, y = e.getRawY() / s.dp;
      int act = e.getActionMasked();
      if (act == MotionEvent.ACTION_DOWN) {
        x0 = x;
        y0 = y;
        pulled = false;
        getParent().requestDisallowInterceptTouchEvent(true);
        return super.onTouchEvent(e);
      }
      int[] o = new int[2];
      s.getLocationOnScreen(o);
      double mx = x - o[0] / s.dp, my = y - o[1] / s.dp - s.top;
      if (act == MotionEvent.ACTION_MOVE && !pulled && Math.hypot(x - x0, y - y0) > 12) {
        pulled = true;
        MotionEvent c = MotionEvent.obtain(e);
        c.setAction(MotionEvent.ACTION_CANCEL);
        super.onTouchEvent(c);
        c.recycle();
        s.sheet.close();
      }
      if (!pulled) return super.onTouchEvent(e);
      if (act == MotionEvent.ACTION_MOVE) s.pull(k, mx, my);
      else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) s.letGo(act == MotionEvent.ACTION_UP, my);
      return true;
    }

    @Override
    public CharSequence getAccessibilityClassName() { return "android.widget.Button"; }
  }

  // ---------- 混音 ----------
  private void mixing() {
    Plan p = s.plan;
    List<View> b = new ArrayList<>();
    if (p.world == 0) b.add(new Row(p.groups.isEmpty() ? new Mark() : p.groups.get(0), "鸥群", p.gullVol, p.gulls, v -> p.gullVol = v, on -> p.gulls = on, this::gulls));
    for (Mark m : p.layers) b.add(new Row(m, s.nameOf(m), m.vol * 100, m.on, v -> m.vol = v / 100, on -> m.on = on, () -> source(m)));
    if (p.layers.isEmpty()) b.add(Ui.para(s, p.world == 0 ? "现在只有海鸥。" : "这里还很安静。"));
    b.add(Ui.hr(s));
    b.add(Ui.item(s, "导出这份配方", "", "out", false, s.host::exportFile));
    b.add(Ui.item(s, "画面", MOTION[s.host.motion()], "flow", false, this::motion));
    b.add(Ui.item(s, "关于和录音署名", "", "info", false, this::about));
    s.sheet.show("mix", "混音", "", null, b.toArray(new View[0]));
  }

  private interface Switch {
    void set(boolean on);
  }

  private static final double[] SIZE = {.92, .8, .86, .74, .72, .8, .86, .72, .86, .84, .74, .76};

  /** 混音里的一行：图标是开关，中间是音量，右边进去细调 */
  private final class Row extends ViewGroup {
    final Level level;
    final View art, go;
    boolean on;

    Row(Mark m, String name, double v, boolean on, app.soundatlas.kit.Line.Set set, Switch sw, Runnable more) {
      super(s.getContext());
      this.on = on;
      setBackground(Ui.round(s, Look.S2, 16));
      LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, s.px(52));
      p.topMargin = s.px(8);
      setLayoutParams(p);
      addView(level = Ui.level(s, name, v, x -> { set.set(x); s.dirty(); }).color(Things.COL[m.kind]).row(!on).end(x -> changed(m)));
      addView(art = live(new View(s.getContext()) {
        final Pen pen = new Pen();
        final Paint grey = grey();

        @Override
        protected void onDraw(Canvas q) {
          Pen c = pen.on(q);
          boolean off = !Row.this.on;
          int n = off ? q.saveLayer(0, 0, getWidth(), getHeight(), grey) : q.save();
          q.scale(s.dp, s.dp);
          small(c, m.kind, m, 23, 26, SIZE[m.kind]);
          q.restoreToCount(n);
          if (!off) return;
          q.save();
          q.scale(s.dp, s.dp);
          c.push(24, 26, -Math.PI / 4, 1);
          c.ink(Look.INK2);
          c.fillRound(-12, -1, 24, 2, 1);
          c.pop();
          q.restore();
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo n) {
          super.onInitializeAccessibilityNodeInfo(n);
          n.setCheckable(true);
          n.setChecked(Row.this.on);
        }

        @Override
        public CharSequence getAccessibilityClassName() { return "android.widget.Switch"; }
      }));
      art.setContentDescription(name + "开关");
      art.setOnClickListener(q -> {
        this.on = !this.on;
        level.row(!this.on);
        sw.set(this.on);
        changed(m);
      });
      addView(go = new View(s.getContext()) {
        final Pen pen = new Pen();

        @Override
        protected void onDraw(Canvas q) {
          q.save();
          q.scale(s.dp, s.dp);
          Ico.draw(pen.on(q), "right", 48 - 10.3 - 18, 17, 18, Look.MUTE);
          q.restore();
        }

        @Override
        public CharSequence getAccessibilityClassName() { return "android.widget.Button"; }
      });
      go.setContentDescription(name + "更多");
      go.setOnClickListener(q -> more.run());
    }

    @Override
    protected void onMeasure(int w, int h) { setMeasuredDimension(MeasureSpec.getSize(w), s.px(52)); }

    @Override
    protected void onLayout(boolean c, int l, int t, int r, int b) {
      int w = r - l, h = b - t, k = s.px(48);
      put(level, 0, w - k, h);
      put(art, 0, k, h);
      put(go, w - k, w, h);
    }

    private void put(View v, int a, int z, int h) {
      v.measure(MeasureSpec.makeMeasureSpec(z - a, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY));
      v.layout(a, 0, z, h);
    }
  }

  private static Paint grey() {
    ColorMatrix m = new ColorMatrix();
    m.setSaturation(0);
    Paint p = new Paint();
    p.setColorFilter(new ColorMatrixColorFilter(m));
    p.setAlpha(89);
    return p;
  }

  private void gulls() {
    Plan p = s.plan;
    int n = 0;
    for (Mark m : p.groups) n += m.n;
    int col = Things.COL[0];
    s.sheet.show("gulls", "鸥群", p.groups.size() + " 群 · " + n + " 只", s::comeBack,
        Ui.level(s, "音量", p.gullVol, v -> { p.gullVol = v; s.dirty(); }).color(col).end(v -> save()),
        quiet(col),
        Ui.seg(s, "接叫", new String[] {"疏", "中", "密"}, p.density, i -> { p.density = i; changed(null); }),
        Ui.toggle(s, "偶尔挪窝", "", p.flock, v -> { p.flock = v; changed(null); }));
    s.leave();
    s.focus(0, 200, false);
  }

  private Level quiet(int col) { return Ui.level(s, "安静圈", s.plan.safe, 100, 1000, 10, Show::far, v -> { s.plan.safe = v; s.dirty(); }).color(col).end(v -> save()); }

  private void motion() {
    View[] v = new View[3];
    for (int i = 0; i < 3; i++) {
      int n = i;
      v[i] = Ui.item(s, MOTION[i], "", null, s.host.motion() == i, () -> { s.host.motion(n); mixing(); });
    }
    s.sheet.show("mix", "画面", "", null, v);
  }

  private void about() {
    Ui.Group g = new Ui.Group(s, 12);
    Pattern head = Pattern.compile("^(.*) — recording #(\\d+)");
    try {
      String[] all = Scene.txt(s.getContext().getAssets().open("credits.txt"), 100000).split("\\r?\\n\\s*\\r?\\n");
      for (int i = 1; i < all.length; i++) {
        String[] l = all[i].trim().split("\\r?\\n");
        if (l.length < 2) continue;
        Matcher m = head.matcher(l[0]);
        boolean ok = m.find();
        g.addView(Ui.credit(s, ok ? m.group(1) : l[0], "freesound " + (ok ? m.group(2) : "") + (l.length > 2 ? " · " + l[2].split(":")[0] : "")));
      }
    } catch (Exception e) {
      g.addView(Ui.para(s, "署名没读出来"));
    }
    g.addView(Ui.credit(s, "Geist 字体", "Vercel · SIL OFL 1.1"));
    s.sheet.show("mix", "关于声境", "", null, Ui.para(s, "地图是虚构的，录音是真的。距离、窗户和回声按物理规律近似，不是现场测量。"), Ui.para(s, "不联网，不要账号，关了屏幕也继续播。"), g);
  }

  // ---------- 窗边 ----------
  private void you() {
    Plan p = s.plan;
    s.sheet.show("you", "窗边", "", s::comeBack,
        Ui.seg(s, "窗户", new String[] {"开窗", "留缝", "关窗"}, Math.max(0, Arrays.asList(WIN).indexOf(p.window)), i -> { p.window = WIN[i]; changed(null); }),
        Ui.seg(s, "面朝", new String[] {"北", "东", "南", "西"}, (int) Math.round(p.heading / 90) % 4, i -> { p.heading = i * 90; changed(null); }),
        Ui.level(s, p.world == 1 ? "林谷余音" : "楼间回声", p.street, v -> { p.street = v; s.dirty(); }).end(v -> save()),
        p.world == 0 ? quiet(s.look.accent) : null);
    s.leave();
    s.focus(0, 0, false);
  }

  // ---------- 睡前定时 ----------
  private void timer() { s.sheet.show("timer", "睡前定时", "", null, live(new Dial()), Ui.acts(s, Ui.btn(s, "熄灯", 0, () -> s.dark(true)))); }

  private final class Dial extends View {
    int at;
    final Spring knob;
    private final Pen pen = new Pen();
    private double last;

    Dial() {
      super(s.getContext());
      for (int i = 0; i < TIMES.length; i++) if (Math.abs(TIMES[i] - s.plan.timer) < Math.abs(TIMES[at] - s.plan.timer)) at = i;
      knob = new Spring(at, 4, .8);
      last = s.T;
      setLayoutParams(new LinearLayout.LayoutParams(-1, s.px(110)));
      setFocusable(true);
      tell();
    }

    private void tell() { setContentDescription("多久以后停 " + (TIMES[at] == 0 ? "不限" : TIMES[at] + " 分钟")); }

    private void set(int i) {
      i = (int) clamp(i, 0, TIMES.length - 1);
      if (i == at) return;
      at = i;
      s.plan.timer = TIMES[i];
      performHapticFeedback(android.view.HapticFeedbackConstants.CLOCK_TICK);
      tell();
      save();
    }

    private double x(double i) { return lerp(12, getWidth() / s.dp - 12, i / (TIMES.length - 1)); }

    @Override
    protected void onDraw(Canvas q) {
      Pen c = pen.on(q);
      q.save();
      q.scale(s.dp, s.dp);
      double w = getWidth() / s.dp, dt = Math.min(.05, s.T - last), y = 80;
      last = s.T;
      knob.to = at;
      if (s.calm) knob.set(at);
      knob.step(dt);
      int m = TIMES[at];
      c.align(-1);
      c.font(620, 40);
      c.ink(s.look.accent);
      String n = m == 0 ? "不限" : m < 60 ? String.valueOf(m) : m % 60 == 0 ? String.valueOf(m / 60) : m / 60 + ".5";
      c.fillText(n, 0, 24);
      double nw = c.measure(n);
      if (m > 0) { c.font(500, 17); c.fillText(m < 60 ? "分钟" : "小时", nw + 6, 31.5); }
      c.align(1);
      c.font(400, 16);
      c.ink(Look.INK2);
      String end = "一直放到你按停";
      if (m > 0) {
        double left = s.left();
        Calendar t = Calendar.getInstance();
        t.add(Calendar.SECOND, (int) (left < 0 ? m * 60 : left));
        end = String.format(Locale.ROOT, "%02d:%02d 停", t.get(Calendar.HOUR_OF_DAY), t.get(Calendar.MINUTE));
      }
      c.fillText(end, w, 32);
      c.align(0);
      c.ink(0x2bffffff);
      c.fillRound(12, y - 1, w - 24, 2, 1);
      c.ink(0x66ffffff);
      for (int i = 0; i < TIMES.length; i++) c.fillRound(x(i) - 1, y - 4, 2, 8, 1);
      double k = x(knob.v);
      c.disc(k, y, 12, mixc(s.look.accent, 0xff000000, .15));
      c.save();
      c.beginPath();
      c.arc(k, y, 12, 0, TAU);
      c.clip();
      c.disc(k + 3, y + 1.5, 11.4, s.look.accent);
      c.restore();
      q.restore();
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
      int act = e.getActionMasked();
      if (act == MotionEvent.ACTION_DOWN) {
        if (e.getY() / s.dp < 50) return false;
        getParent().requestDisallowInterceptTouchEvent(true);
      }
      if (act == MotionEvent.ACTION_DOWN || act == MotionEvent.ACTION_MOVE) set((int) Math.round((e.getX() / s.dp - 12) / (getWidth() / s.dp - 24) * (TIMES.length - 1)));
      return true;
    }

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo n) {
      super.onInitializeAccessibilityNodeInfo(n);
      n.setRangeInfo(AccessibilityNodeInfo.RangeInfo.obtain(AccessibilityNodeInfo.RangeInfo.RANGE_TYPE_INT, 0, TIMES.length - 1, at));
      n.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
      n.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
    }

    @Override
    public boolean performAccessibilityAction(int act, Bundle b) {
      if (act != AccessibilityNodeInfo.ACTION_SCROLL_FORWARD && act != AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD) return super.performAccessibilityAction(act, b);
      set(at + (act == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD ? 1 : -1));
      return true;
    }

    @Override
    public CharSequence getAccessibilityClassName() { return "android.widget.SeekBar"; }
  }
}
