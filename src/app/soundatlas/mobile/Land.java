package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import android.content.Context;
import android.graphics.Path;
import java.io.DataInputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/** 地图的形状：真实地形算出来的等高层、岸线、溪流和电车线，加上固定种子摆出来的镇子、树林和街区。
 * 单位是米，北边为正，听的人在原点。 */
final class Land {
  static final double EX = 9300, EY = 8000, AVE = 84;
  static final double[] TRAM = {-9300, -1118, -785, -546, 242, 585, 9300, 1425}, ROADY = {1506, 782, -6, -585, -1453}, ROADX = {-1816, -624, 742, 1934}, PARK = {-689, 848, 1027, 868}, CHURCH = {760, 700};
  static final double[] HILL = {-160, -470, -235, -250, -330, 150, -250, 480, 60, 700, 190, 920, 60, 1180, -140, 1420, -80, 1700, 260, 1880, 420, 2150, 300, 2480, 480, 2900, 900, 3300};
  static final double[] LIGHTHOUSE = {1560, -1180};

  static Path[][] layers;
  static double[] shore, brook;
  static Path river, shoreP, brookP, hillP, tramP, aveP, offAve;

  /** 镇子：房子 {x,y,宽,高,角度,瓦色}，灯 {x,y,先后,在山路上,离窗多远}，亮着的窗 {x,y,先后,相位,离窗多远}，树 {x,y,大小,色,角度} */
  static final List<double[]> houses = new ArrayList<>(), lamps = new ArrayList<>(), win = new ArrayList<>(), piers = new ArrayList<>(), trees = new ArrayList<>(), sheds = new ArrayList<>();
  /** 树冠：三圈轮廓，色，位置，大小 */
  static final List<Tree> woods = new ArrayList<>();
  static final List<Block> blocks = new ArrayList<>();
  static final List<double[]> lit = new ArrayList<>(), tower = new ArrayList<>(), face = new ArrayList<>();

  static volatile boolean ready;

  static final class Tree {
    double[][] ring = new double[3][];
    double x, y, r;
    int tone;
  }

  static final class Block {
    double x, y, w, h;
    List<double[]> bits = new ArrayList<>();
  }

  private Land() {}

  // ---------- 问路 ----------
  static int cell(double x, double y) {
    int i = (int) Math.floor((x + EX) / (2 * EX) * 180), j = (int) Math.floor((EY - y) / (2 * EY) * 180);
    return i < 0 || j < 0 || i >= 180 || j >= 180 ? -1 : j * 180 + i;
  }

  static boolean water(int w, double x, double y) {
    int c = cell(x, y);
    return c >= 0 && Scene.waters[w][c] > 0;
  }

  /** 海港那条岸线在 x 处的位置 */
  static double shoreY(double x) {
    int a = 0, b = shore.length / 2 - 1;
    if (x <= shore[0]) return shore[1];
    if (x >= shore[b * 2]) return shore[b * 2 + 1];
    while (b - a > 1) {
      int m = a + b >> 1;
      if (shore[m * 2] < x) a = m;
      else b = m;
    }
    return lerp(shore[a * 2 + 1], shore[b * 2 + 1], (x - shore[a * 2]) / (shore[b * 2] - shore[a * 2]));
  }

  /** 折线上离起点 d 米的点：x, y, 朝向 */
  static double[] along(double[] p, double d) {
    for (int i = 0; ; i += 2) {
      double dx = p[i + 2] - p[i], dy = p[i + 3] - p[i + 1], n = Math.hypot(dx, dy);
      if (d <= n || i == p.length - 4) {
        double t = clamp(d / n);
        return a(p[i] + dx * t, p[i + 1] + dy * t, Math.atan2(dy, dx));
      }
      d -= n;
    }
  }

  /** 折线上最近的一点离起点多远，和离它多远 */
  static double[] nearest(double[] p, double x, double y) {
    double best = 1e18, at = 0, d = 0;
    for (int i = 0; i < p.length - 2; i += 2) {
      double ax = p[i], ay = p[i + 1], dx = p[i + 2] - ax, dy = p[i + 3] - ay, n = Math.hypot(dx, dy);
      if (n == 0) n = 1;
      double t = clamp(((x - ax) * dx + (y - ay) * dy) / (n * n)), px = ax + dx * t - x, py = ay + dy * t - y, q = px * px + py * py;
      if (q < best) { best = q; at = d + t * n; }
      d += n;
    }
    return a(at, Math.sqrt(best));
  }

  private static double away(double[] p, double x, double y) { return nearest(p, x, y)[1]; }

  // ---------- 读形状 ----------
  static synchronized void load(Context x) throws Exception {
    if (ready) return;
    Scene.load(x);
    try (DataInputStream in = new DataInputStream(new java.io.BufferedInputStream(x.getAssets().open("land.bin")))) {
      layers = new Path[3][];
      for (int w = 0; w < 3; w++) {
        layers[w] = new Path[in.readUnsignedShort()];
        for (int i = 0; i < layers[w].length; i++) layers[w][i] = shapes(in);
      }
      shore = flat(in);
      brook = flat(in);
      river = shapes(in);
    }
    shoreP = bend(shore);
    brookP = bend(brook);
    hillP = bend(HILL);
    tramP = straight(TRAM, false);
    aveP = straight(strip(TRAM, AVE), true);
    offAve = new Path(aveP);
    offAve.addRect((float) -EX, (float) -EY, (float) EX, (float) EY, Path.Direction.CW);
    offAve.setFillType(Path.FillType.EVEN_ODD);
    town();
    woods();
    city();
    ready = true;
  }

  private static double[] flat(DataInputStream in) throws IOException {
    double[] p = new double[in.readUnsignedShort()];
    for (int i = 0; i < p.length; i++) p[i] = in.readShort();
    return p;
  }

  private static Path shapes(DataInputStream in) throws IOException {
    Path p = new Path();
    p.setFillType(Path.FillType.EVEN_ODD);
    for (int k = in.readUnsignedShort(); k > 0; k--) {
      double[] q = flat(in);
      int n = q.length;
      p.moveTo((float) (q[n - 2] + q[0]) / 2, (float) (q[n - 1] + q[1]) / 2);
      for (int i = 0; i < n; i += 2) {
        int j = (i + 2) % n;
        p.quadTo((float) q[i], (float) q[i + 1], (float) (q[i] + q[j]) / 2, (float) (q[i + 1] + q[j + 1]) / 2);
      }
      p.close();
    }
    return p;
  }

  private static Path bend(double[] q) {
    Path p = new Path();
    int n = q.length;
    p.moveTo((float) q[0], (float) q[1]);
    for (int i = 2; i < n - 2; i += 2) p.quadTo((float) q[i], (float) q[i + 1], (float) (q[i] + q[i + 2]) / 2, (float) (q[i + 1] + q[i + 3]) / 2);
    p.lineTo((float) q[n - 2], (float) q[n - 1]);
    return p;
  }

  private static Path straight(double[] q, boolean close) {
    Path p = new Path();
    p.moveTo((float) q[0], (float) q[1]);
    for (int i = 2; i < q.length; i += 2) p.lineTo((float) q[i], (float) q[i + 1]);
    if (close) p.close();
    return p;
  }

  /** 折线往两边各让出 w，围成一条带子 */
  private static double[] strip(double[] p, double w) {
    int n = p.length;
    double[] o = new double[n * 2];
    for (int i = 0; i < n; i += 2) {
      double[] f = i > 0 ? side(p[i] - p[i - 2], p[i + 1] - p[i - 1]) : null, g = i < n - 2 ? side(p[i + 2] - p[i], p[i + 3] - p[i + 1]) : null;
      if (f == null) f = g;
      if (g == null) g = f;
      double mx = (f[0] + g[0]) / 2, my = (f[1] + g[1]) / 2, k = w / (mx * mx + my * my);
      o[i] = p[i] + mx * k;
      o[i + 1] = p[i + 1] + my * k;
      o[n * 2 - 2 - i] = p[i] - mx * k;
      o[n * 2 - 1 - i] = p[i + 1] - my * k;
    }
    return o;
  }

  private static double[] side(double x, double y) {
    double l = Math.hypot(x, y);
    return a(-y / l, x / l);
  }

  private static double bump(double x, double y, double cx, double cy, double rx, double ry) {
    double p = (x - cx) / rx, q = (y - cy) / ry;
    return Math.exp(-(p * p + q * q));
  }

  private static double[] with(double... v) { return v; }

  // ---------- 海港小镇 ----------
  private static double dense(double x, double y) { return Math.max(bump(x, y, 120, 120, 900, 640) * 1.08, Math.max(bump(x, y, -1050, -330, 520, 330) * .85, bump(x, y, 1900, 300, 620, 520) * .8)); }

  private static void town() {
    Seed r = new Seed(11);
    // 房子沿着跟海岸平行的几条街排，隔几栋断一条巷子
    for (int k = 0; k < 24; k++) {
      double up = 118 + k * 104, x = -3300 + r.next() * 80;
      for (int n = 1; x < 3200; n++) {
        double w = 58 + r.next() * 52, y = shoreY(x) * Math.exp(-up / 3000) + up + (r.next() - .5) * 14, q = Math.atan2(shoreY(x + 160) - shoreY(x - 160), 320) * Math.exp(-up / 1300), d = dense(x, y);
        if (n % 6 == 0) x += 46;
        if (r.next() < d + .035 && away(HILL, x, y) > 62 && Math.hypot(x, y) > 150) {
          double h = 46 + r.next() * 24;
          houses.add(with(x, y, w, h, q, Math.floor(r.next() * 3)));
          if (r.next() < .62) spark(win, x + (r.next() - .5) * w * .5, y - h * .2, r.next(), r.next() * TAU);
        }
        x += w + 16 + r.next() * 14;
      }
    }
    for (double x = -3000; x < 3000; x += 116) spark(lamps, x, shoreY(x) + 34, r.next(), 0);
    for (double d = 170; d < 4600; d += 168) {
      double[] q = along(HILL, d);
      spark(lamps, q[0] + 26, q[1], r.next() * .9, 1);
    }
    for (double x : a(-2767, -1643, -760, 834, 1450, 2441)) {
      double y = shoreY(x);
      piers.add(with(x, y + 30, x + 38, y - 430));
      sheds.add(with(x - 150, shoreY(x - 150) + 78, 190, 66, Math.atan2(y - shoreY(x - 300), 300)));
    }
    for (int i = 0; i < 5200; i++) {
      double x = (r.next() * 2 - 1) * 5200, y = -200 + r.next() * 6400, up = y - shoreY(x);
      if (up < 260) continue;
      double n = Math.sin(x / 430 + y / 700) * Math.cos(y / 380 - x / 900) * .5 + .5;
      if (r.next() > n * 1.5 - .42 - dense(x, y) * 1.3 + smooth(900, 2600, up) * .12) continue;
      if (away(HILL, x, y) < 90 || Math.hypot(x - 760, y - 700) < 230) continue;
      trees.add(with(x, y, 40 + r.next() * r.next() * 58, Math.floor(r.next() * 2), r.next() * TAU));
    }
    trees.sort((p, q) -> Double.compare(q[1], p[1]));
  }

  private static void spark(List<double[]> l, double x, double y, double turn, double phase) { l.add(with(x, y, turn, phase, Math.hypot(x, y))); }

  // ---------- 月下密林：从上往下看的树冠，三层带尖的纸片 ----------
  private static void woods() {
    Seed r = new Seed(5);
    double[] z = {1, .66, .34};
    for (int i = 0; i < 9000; i++) {
      double x = (r.next() * 2 - 1) * 6200, y = (r.next() * 2 - 1) * 7400, n = Math.sin(x / 520 + 1 + y / 900) * Math.cos(y / 430 - x / 1100) * .5 + .5;
      if (r.next() > .22 + n * .85) continue;
      double R = 34 + r.next() * r.next() * 70 + n * 14;
      if (away(brook, x, y) < 58 + R || Math.hypot(x, y) < 118 + R) continue;
      int k = 7 + (int) Math.floor(r.next() * 3);
      double q0 = r.next() * TAU;
      Tree t = new Tree();
      for (int g = 0; g < 3; g++) {
        double[] p = t.ring[g] = new double[k * 4];
        for (int j = 0; j < k * 2; j++) {
          double q = q0 + j / (k * 2.0) * TAU + (1 - z[g]) * .5, w = R * z[g] * (j % 2 != 0 ? .7 : 1) * (.92 + r.next() * .16);
          p[j * 2] = x + Math.cos(q) * w - (1 - z[g]) * R * .12;
          p[j * 2 + 1] = y + Math.sin(q) * w + (1 - z[g]) * R * .16;
        }
      }
      t.tone = (int) Math.floor(r.next() * 3);
      t.x = x;
      t.y = y;
      t.r = R;
      woods.add(t);
    }
    woods.sort((p, q) -> Double.compare(q.y, p.y));
  }

  // ---------- 城市中心：大街把地切成几大块，大块再随机往下劈，电车那条斜街从中间划过去 ----------
  private static double core(double x, double y) { return Math.max(bump(x, y, 250, -250, 1500, 1150), bump(x, y, 2700, 1900, 900, 900) * .9); }

  private static void city() {
    Seed r = new Seed(21);
    double[] X = {-EX, ROADX[0], ROADX[1], ROADX[2], ROADX[3], EX}, Y = {-EY, ROADY[4], ROADY[3], ROADY[2], ROADY[1], ROADY[0], EY};
    for (int i = 0; i < X.length - 1; i++) for (int j = 0; j < Y.length - 1; j++) cut(r, X[i] + 34, Y[j] + 34, X[i + 1] - 34, Y[j + 1] - 34, 0);
    tower.sort((p, q) -> Double.compare(q[1], p[1]));
  }

  private static void cut(Seed r, double x0, double y0, double x1, double y1, int d) {
    double w = x1 - x0, h = y1 - y0, cx = (x0 + x1) / 2, cy = (y0 + y1) / 2, goal = 210 + 230 * smooth(600, 4200, Math.hypot(cx, cy)) + r.next() * 170;
    if (Math.max(w, h) > goal * 1.25 && d < 9) {
      double g = d < 2 ? 34 : d < 4 ? 26 : 18, t = .5 + (r.next() - .5) * (w > 2000 || h > 2000 ? .16 : .36);
      if (w > h * (.86 + r.next() * .3)) {
        double m = x0 + w * t;
        cut(r, x0, y0, m - g / 2, y1, d + 1);
        cut(r, m + g / 2, y0, x1, y1, d + 1);
      } else {
        double m = y0 + h * t;
        cut(r, x0, y0, x1, m - g / 2, d + 1);
        cut(r, x0, m + g / 2, x1, y1, d + 1);
      }
      return;
    }
    if (cell(cx, cy) < 0 || water(2, cx, cy) || water(2, cx + 160, cy) || water(2, cx - 160, cy)) return;
    double k = core(cx, cy);
    Block b = new Block();
    b.x = x0;
    b.y = y0;
    b.w = w;
    b.h = h;
    int nx = w > h ? w > 230 ? 3 : 2 : w > 190 ? 2 : 1, ny = w > h ? h > 190 ? 2 : 1 : h > 230 ? 3 : 2;
    for (int i = 0; i < nx; i++) for (int j = 0; j < ny; j++) if (r.next() < .84) {
      double bw = w / nx, bh = h / ny, q = 9 + r.next() * 14;
      b.bits.add(with(x0 + bw * i + q, y0 + bh * j + q, bw - q * 1.7, bh - q * 1.7, Math.floor(clamp(.5 + .62 * Math.sin(cx / 610 + 1) * Math.cos(cy / 470) + (r.next() - .5) * .7, 0, .99) * 4)));
    }
    blocks.add(b);
    if (Math.hypot(cx, cy) < 5600) for (double[] q : b.bits) for (int i = 0; i < 2; i++) if (r.next() < .3 + k * .35) spark(lit, q[0] + r.next() * q[2], q[1] + r.next() * q[3], r.next(), r.next() * TAU);
    if (r.next() < k * .5 && Math.min(w, h) > 120 && away(TRAM, cx, cy) > AVE + 90 && !(Math.abs(cx + 175) < 640 && cy > 560 && cy < 1800) && !(Math.abs(cx) < 230 && cy < 330 && cy > -760)) {
      double tw = Math.min(150, w * .62) * (.8 + r.next() * .25), td = Math.min(120, h * .55) * (.8 + r.next() * .25), H = 130 + k * 330 * (.55 + r.next() * .6), ty = cy - h * .12;
      tower.add(with(cx, ty, tw, td, H, Math.floor(r.next() * 3)));
      int fx = (int) Math.max(2, Math.round(tw / 32)), fy = (int) Math.floor(H / 40);
      for (int i = 0; i < fx; i++) for (int j = 0; j < fy; j++) if (r.next() < .5) spark(face, cx - tw / 2 + (i + .5) * tw / fx, ty - td / 2 + (j + .55) * H / fy, r.next(), r.next() * TAU);
    }
  }
}
