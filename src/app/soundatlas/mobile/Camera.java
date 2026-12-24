package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import android.graphics.Bitmap;
import android.graphics.BlendMode;
import android.graphics.Canvas;
import app.soundatlas.kit.Pen;
import app.soundatlas.kit.Shell;
import app.soundatlas.kit.Spring;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** 镜头，和它看见的底图。底图比屏幕大一圈，在后台画好再换上来，手指不会被它绊住。 */
final class Camera {
  static final double AY = .44, PAD = .3;
  static final ExecutorService baker = Executors.newSingleThreadExecutor(r -> {
    Thread t = new Thread(r, "map");
    t.setDaemon(true);
    t.setPriority(Thread.NORM_PRIORITY - 1);
    return t;
  });

  final Shell sh;
  final Spring x = new Spring(0, 1.7, 1), y = new Spring(0, 1.7, 1), s = new Spring(0, 1.9, 1);
  int world;
  double[] fit;
  boolean held, frozen; // 手指按着；正在换地方，两张图都不能动

  Camera(Shell sh) { this.sh = sh; }

  // ---------- 取景 ----------
  /** 近、中、远三档，每米多少 dp */
  double[] stops() { return stops(world, fit); }

  private double[] stops(int w, double[] f) {
    double W = sh.W, full = sh.H * 1.02 / (Land.EY * 2);
    return a(W / 2100, f == null ? W / 3900 : Math.min(W / (w != 0 ? 4000 : 3800), w != 0 ? (W / 2 - 46) / Math.max(400, Math.max(-f[0], f[1])) : (W - 92) / (f[1] - f[0])), Math.max(full, W / 11800));
  }

  /** 每张图自己的取景。海港把窗放在左上三分之一，右边让给灯塔和远湾，下面让给海 */
  double[] home(int w, double[] f, int i) {
    double k = stops(w, f)[i];
    if (w != 0 || i == 2) return bound(0, 0, k);
    return bound(i != 0 && f != null ? (f[0] + f[1]) / 2 : 300, -(AY - (i != 0 ? .405 : .42)) * sh.H / k, k);
  }

  void home(int i, boolean jump) {
    double[] q = home(world, fit, i);
    go(q[0], q[1], q[2], jump);
  }

  double px(double q) { return sh.W / 2 + (q - x.v) * s.v; }

  double py(double q) { return sh.H * AY - (q - y.v) * s.v; }

  double wx(double q) { return x.v + (q - sh.W / 2) / s.v; }

  double wy(double q) { return y.v - (q - sh.H * AY) / s.v; }

  /** 不让镜头跑出地图 */
  double[] bound(double x, double y, double s) {
    double hw = sh.W / 2 / s, up = (sh.H * AY + sh.top) / s, dn = (sh.H * (1 - AY) + sh.shift) / s, lo = -Land.EY + dn;
    return a(Land.EX <= hw ? 0 : clamp(x, -Land.EX + hw, Land.EX - hw), clamp(y, lo, Math.max(lo, Land.EY - up)), s);
  }

  void go(double x, double y, double s, boolean jump) {
    double[] q = bound(x, y, s);
    this.x.hz = this.y.hz = 1.7;
    this.x.to = q[0];
    this.y.to = q[1];
    this.s.to = s;
    if (jump) land();
  }

  void set(double x, double y, double s) { go(x, y, s, true); }

  /** 松手以后接着手的速度滑出去，一路慢下来。vx vy 每秒多少 dp */
  void fling(double vx, double vy) {
    double w = TAU * 1.1, k = Math.min(1, 4200 / Math.max(1, Math.hypot(vx, vy))) / w / s.v;
    go(x.v - vx * k, y.v + vy * k, s.v, false);
    x.hz = y.hz = 1.1;
    x.d = (x.to - x.v) * w;
    y.d = (y.to - y.v) * w;
  }

  private void land() {
    x.set(x.to);
    y.set(y.to);
    s.set(s.to);
  }

  void step(double dt) {
    if (sh.calm) land();
    x.step(dt);
    y.step(dt);
    s.step(dt);
  }

  // ---------- 底图 ----------
  private static final class Plate {
    Bitmap sea, land, glow;
    int w = -1;
    double W, H, x, y, s, bw, bh, cx, cy;
    volatile boolean busy;

    /** soft 是测试里用的：软件画布画不了显存里的图 */
    void make(int w, double W, double H, double x, double y, double s, double dp, boolean soft) {
      this.w = w;
      this.W = W;
      this.H = H;
      this.x = x;
      this.y = y;
      this.s = s;
      bw = W * (1 + 2 * PAD);
      bh = H * (1 + 1.4 * PAD);
      cx = bw / 2;
      cy = H * AY + H * .7 * PAD;
      Ground.Eye v = new Ground.Eye(x, y, s, cx, cy, bw, bh);
      Bitmap a = desk[0] = fresh(desk[0], dp), b = w == 0 ? desk[1] = fresh(desk[1], dp) : null, g = desk[2] = fresh(desk[2], .5);
      Pen c = pen(a, dp);
      Ground.paint(w == 0 ? pen(b, dp) : c, c, w, v, false);
      Ground.warm(pen(g, .5), w, v);
      land = up(land, a, soft);
      if (w == 0) sea = up(sea, b, soft);
      glow = up(glow, g, soft);
    }

    private static Bitmap up(Bitmap old, Bitmap b, boolean soft) {
      if (old != null) old.recycle();
      Bitmap q = soft ? null : Shell.gpu(b);
      return q != null ? q : b.copy(Bitmap.Config.ARGB_8888, false);
    }

    /** 几张底图轮流用的画板 */
    private static final Bitmap[] desk = new Bitmap[3];

    private Bitmap fresh(Bitmap b, double k) {
      int a = (int) Math.round(bw * k), z = (int) Math.round(bh * k);
      if (b == null || b.getWidth() != a || b.getHeight() != z) return Bitmap.createBitmap(a, z, Bitmap.Config.ARGB_8888);
      b.eraseColor(0);
      return b;
    }

    private Pen pen(Bitmap b, double k) {
      Canvas q = new Canvas(b);
      q.scale((float) k, (float) k);
      return new Pen().on(q);
    }
  }

  /** 前两张轮着画眼前这一块；第三张是这个地方的全景，粗一点，常备着，眼前那张盖不满时垫在下面 */
  private final Plate[] plate = {new Plate(), new Plate(), new Plate()};
  private Plate near, wide;
  private double mix;
  private boolean job;
  boolean soft;
  private double seen;

  private boolean mine(Plate p, int w) { return !p.busy && p.w == w && p.W == sh.W && p.H == sh.H; }

  /** 这张图拿来看 (x, y, s) 合不合适：缩放差太多、边上露底都不行 */
  private boolean fits(Plate p, double x, double y, double s) {
    double k = s / p.s, room = held ? .55 : 1;
    if (held ? k < .72 || k > 1.6 : Math.abs(k - 1) > .002) return false;
    return Math.abs(p.x - x) * s <= sh.W * PAD * k * room - 4 && Math.abs(p.y - y) * s <= sh.H * PAD * .7 * k * room - 4 - Math.max(sh.top, sh.shift);
  }

  /** 四边至少比屏幕多出多少，负的就是露底了 */
  private double spare(Plate p) {
    double[] q = box(p);
    return Math.min(Math.min(-q[0], -sh.top - q[1]), Math.min(q[0] + q[2] - sh.W, q[1] + q[3] - sh.H - sh.shift));
  }

  /** 眼下拿哪张来画：先要盖得满，再要缩放接近 */
  private Plate best() {
    Plate b = null;
    double bd = 1e9;
    for (int i = 0; i < 2; i++) {
      Plate p = plate[i];
      if (!mine(p, world)) continue;
      double d = Math.abs(Math.log(s.v / p.s)) + (spare(p) > 0 ? 0 : 20);
      if (d < bd) { bd = d; b = p; }
    }
    return b;
  }

  private double[] box(Plate p) {
    double k = s.v / p.s;
    return a(sh.W / 2 + (p.x - x.v) * s.v - p.cx * k, sh.H * AY - (p.y - y.v) * s.v - p.cy * k, p.bw * k, p.bh * k);
  }

  private static boolean same(Plate p, double[] at) { return Math.abs(at[2] / p.s - 1) < .002 && Math.abs(p.x - at[0]) * at[2] < 30 && Math.abs(p.y - at[1]) * at[2] < 30; }

  /** 那边的底图备好没有；没备就开始备 */
  boolean ready(int w, double[] at) {
    for (int i = 0; i < 2; i++) if (mine(plate[i], w) && same(plate[i], at)) return true;
    if (!job && !frozen && Land.ready) bake(spareOne(), w, at);
    return sh.manual && !frozen && Land.ready;
  }

  private Plate spareOne() { return best() == plate[0] ? plate[1] : plate[0]; }

  /** 每帧看一眼要不要重画：镜头要去哪就先画哪，闲下来再备全景 */
  private void tend() {
    if (job || frozen || !Land.ready || sh.W < 10) return;
    double[] to = held ? a(x.v, y.v, s.v) : a(x.to, y.to, s.to);
    boolean ok = false;
    for (int i = 0; i < 2; i++) ok |= mine(plate[i], world) && fits(plate[i], to[0], to[1], to[2]);
    if (!ok) { bake(spareOne(), world, to); return; }
    double[] far = home(world, fit, 2);
    if (!held && !(mine(plate[2], world) && same(plate[2], far))) bake(plate[2], world, far);
  }

  private void bake(Plate p, int w, double[] at) {
    double W = sh.W, H = sh.H, dp = p == plate[2] ? 1 : Math.min(2, sh.dp);
    if (sh.manual) { p.make(w, W, H, at[0], at[1], at[2], dp, true); return; }
    p.busy = job = true;
    baker.execute(() -> {
      p.make(w, W, H, at[0], at[1], at[2], dp, soft);
      sh.post(() -> { p.busy = job = false; });
    });
  }

  /** 画底。返回这帧能不能往上面画东西 */
  boolean draw(Pen c, double dt) {
    tend();
    near = best();
    wide = mine(plate[2], world) ? plate[2] : null;
    mix = near == null ? 0 : wide == null ? 1 : smooth(0, 44, spare(near));
    if (wide != null && near != null && Math.abs(Math.log(s.v / wide.s)) < Math.abs(Math.log(s.v / near.s))) mix = Math.min(mix, smooth(1, 1.25, s.v / wide.s)); // 已经退到全景那一档了
    c.ink(Ground.BASE[world]);
    c.fillRect(0, -sh.top, sh.W, sh.H + sh.top + sh.shift);
    if (near == null && wide == null) return false;
    seen = sh.calm ? 1 : Math.min(1, seen + dt * 3);
    if (world == 0) both(c, 0, seen);
    return true;
  }

  /** 陆地盖在水光上面 */
  void shore(Pen c) { both(c, 1, seen); }

  void warm(Pen c, double a) {
    if (a < .01) return;
    c.blend(BlendMode.PLUS);
    both(c, 2, a);
    c.blend(null);
  }

  /** 全景垫底，近景盖上去；光是加上去的，所以两张按比例分 */
  private void both(Pen c, int what, double a) {
    if (wide != null && mix < 1) image(c, wide, what, what == 2 ? a * (1 - mix) : a);
    if (near != null && mix > 0) image(c, near, what, a * mix);
  }

  private void image(Pen c, Plate p, int what, double a) {
    double was = c.alpha;
    double[] q = box(p);
    c.alpha = was * a;
    c.image(what == 0 ? p.sea : what == 1 ? p.land : p.glow, q[0], q[1], q[2], q[3]);
    c.alpha = was;
  }
}
