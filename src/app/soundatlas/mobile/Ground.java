package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import android.graphics.Path;
import app.soundatlas.kit.Pen;

/** 画一张底图：一层层黑灰纸片叠上去。慢，所以只在镜头停稳时画进位图，平时移动位图。 */
final class Ground {
  static final int[] BASE = {0xff0b0d10, 0xff131615, 0xff121317};
  private static final int[][] FILL = {
    {0xff0c0f12, 0xff0e1115, 0xff101418, 0xff12171c, 0xff141a20, 0xff33343c, 0xff3a3b43, 0xff40414a, 0xff464751, 0xff4c4d57, 0xff52535e, 0xff585965},
    {0xff171a19, 0xff1a1e1c, 0xff1f2321, 0xff242927, 0xff2a2f2c, 0xff303633, 0xff373d39, 0xff3e4541, 0xff464d49, 0xff4e5651},
    {0xff141519, 0xff16171b, 0xff18191e, 0xff1a1b20}
  };
  private static final int[][] ROOF = {{0xff5d5e69, 0xff494a54}, {0xff676874, 0xff50515c}, {0xff72737f, 0xff595a66}}, TREE = {{0xff2f3138, 0xff454752}, {0xff33353c, 0xff4b4d58}}, WOOD = {{0xff232926, 0xff2f3733, 0xff404a44}, {0xff262d29, 0xff343d38, 0xff48534c}, {0xff29302d, 0xff39433d, 0xff505c54}};
  private static final int[] BLOCK = {0xff2a2b32, 0xff2f3038, 0xff34353e, 0xff3a3b45}, TOP = {0xff565765, 0xff616271, 0xff6d6e7e}, FACE = {0xff2c2d37, 0xff32333e, 0xff383945}, LAWN = {0xff2d3630, 0xff364039, 0xff3f4a42};
  /** 从第几层开始是陆地；海港的水光夹在这中间 */
  static final int COAST = 5;

  /** 从哪看：地图上的点、每米多少 dp，落在图上哪个位置，图多大 */
  static final class Eye {
    double x, y, s, cx, cy, W, H;

    Eye(double x, double y, double s, double cx, double cy, double W, double H) {
      this.x = x;
      this.y = y;
      this.s = s;
      this.cx = cx;
      this.cy = cy;
      this.W = W;
      this.H = H;
    }

    double px(double q) { return cx + (q - x) * s; }

    double py(double q) { return cy - (q - y) * s; }

    boolean sees(double q, double r, double m) {
      double a = px(q), b = py(r);
      return a > -m && b > -m && a < W + m && b < H + m;
    }

    /** 之后按米画，北朝上 */
    void in(Pen c) {
      c.save();
      c.translate(cx - x * s, cy + y * s);
      c.scale(s, -s);
    }
  }

  private Ground() {}

  /** 影子按屏幕上的大小给，换算到米 */
  private static void shade(Pen c, Eye v, double blur, double dy, double a) { c.shadow(blur / v.s, -dy / v.s, a); }

  /** sea 是水底那几层，land 是水面以上；不是海港就只用 land */
  static void paint(Pen sea, Pen land, int w, Eye v, boolean mini) {
    Pen c = w == 0 ? sea : land;
    c.ink(BASE[w]);
    c.fillRect(0, 0, v.W, v.H);
    for (int i = 0; i < Land.layers[w].length; i++) {
      if (w == 0 && i == COAST) c = land;
      v.in(c);
      shade(c, v, mini ? 5 : 15, mini ? 1 : 3, .62);
      c.fill(Land.layers[w][i], FILL[w][i]);
      c.noShadow();
      c.restore();
    }
    v.in(c);
    if (w == 0) harbor(c, v, mini);
    else if (w == 1) forest(c, v);
    else city(c, v);
    c.restore();
  }

  private static void harbor(Pen c, Eye v, boolean mini) {
    double s = v.s;
    // 岸线提一道亮边，港口的形状就出来了
    c.stroke(Land.shoreP, rgb(226, 218, 226, .34), (mini ? 1 : 1.3) / s);
    c.stroke(Land.hillP, 0xff5b5c67, Math.max(20, 1.6 / s));
    c.save();
    c.translate(0, 34);
    c.stroke(Land.shoreP, 0xff4a4b55, Math.max(26, 2 / s));
    c.restore();
    if (!mini) for (double[] t : Land.trees) {
      double x = t[0], y = t[1], R = t[2];
      if (!v.sees(x, y, 60)) continue;
      double[] p = new double[20], q = new double[20];
      for (int j = 0; j < 10; j++) {
        double z = t[4] + j / 10.0 * TAU, m = R * (j % 2 != 0 ? .78 : 1);
        p[j * 2] = x + Math.cos(z) * m;
        p[j * 2 + 1] = y + Math.sin(z) * m;
        q[j * 2] = x + Math.cos(z) * m * .56 - R * .1;
        q[j * 2 + 1] = y + Math.sin(z) * m * .56 + R * .14;
      }
      if (s > .08) shade(c, v, 4, 1.6, .45);
      c.poly(p, TREE[(int) t[3]][0]);
      c.noShadow();
      c.poly(q, TREE[(int) t[3]][1]);
    }
    for (double[] h : Land.sheds) house(c, v, h, 0xff545560, 0xff6a6b77, 5, 2);
    for (double[] h : Land.houses) house(c, v, h, ROOF[(int) h[5]][1], ROOF[(int) h[5]][0], 4, 1.8);
    if (!mini) church(c, v);
    quay(c, v);
  }

  private static void house(Pen c, Eye v, double[] h, int dark, int light, double blur, double dy) {
    if (!v.sees(h[0], h[1], 60)) return;
    c.push(h[0], h[1], h[4], 1);
    if (v.s > .06) shade(c, v, blur, dy, .55);
    c.ink(dark);
    c.fillRect(-h[2] / 2, -h[3] / 2, h[2], h[3]);
    c.noShadow();
    c.ink(light);
    c.fillRect(-h[2] / 2, 0, h[2], h[3] / 2);
    c.pop();
  }

  private static void church(Pen c, Eye v) {
    c.push(Land.CHURCH[0], Land.CHURCH[1], .12, 1);
    shade(c, v, 7, 3, .6);
    c.ink(0xff6b6c78);
    c.fillRect(-95, -34, 190, 68);
    c.fillRect(20, -78, 52, 156);
    c.noShadow();
    c.ink(0xff8b8c98);
    c.fillRect(-95, 0, 190, 34);
    c.fillRect(20, -78, 26, 156);
    shade(c, v, 6, 4, .6);
    c.ink(0xff9b9ca8);
    c.fillRect(-138, -36, 58, 72);
    c.noShadow();
    c.ink(0xffc0bfc8);
    c.fillRect(-138, 0, 58, 36);
    c.pop();
  }

  /** 码头和防波堤 */
  private static void quay(Pen c, Eye v) {
    double s = v.s;
    shade(c, v, 6, 2, .6);
    for (double[] p : Land.piers) c.line(p, 0xff4b4c57, Math.max(34, 2.6 / s), true);
    Path q = new Path();
    q.moveTo(2050, (float) Land.shoreY(2050) + 20);
    q.quadTo(2060, -900, (float) Land.LIGHTHOUSE[0], (float) Land.LIGHTHOUSE[1]);
    c.cap(true);
    c.stroke(q, 0xff555661, Math.max(46, 3 / s));
    c.noShadow();
  }

  private static void forest(Pen c, Eye v) {
    double s = v.s;
    shade(c, v, 10, 2, .5);
    c.stroke(Land.brookP, 0xff3a4543, Math.max(92, 6 / s));
    c.noShadow();
    c.stroke(Land.brookP, 0xff0c1012, Math.max(80, 4.4 / s));
    c.stroke(Land.brookP, rgb(160, 200, 204, .13), Math.max(26, 1.4 / s));
    for (Land.Tree t : Land.woods) {
      if (!v.sees(t.x, t.y, 60) || s < .06 && t.r < 58) continue;
      int[] tone = WOOD[t.tone];
      if (s > .06) shade(c, v, 5, 2, .55);
      c.poly(t.ring[0], tone[0]);
      c.noShadow();
      c.poly(t.ring[1], tone[1]);
      if (s > .06) c.poly(t.ring[2], tone[2]);
    }
  }

  private static void city(Pen c, Eye v) {
    double s = v.s;
    boolean near = s > .055;
    c.fill(Land.river, 0xff0f1014);
    c.stroke(Land.river, rgb(200, 205, 225, .12), 1 / s);
    c.save();
    c.clip(Land.offAve);
    for (Land.Block b : Land.blocks) {
      if (!v.sees(b.x + b.w / 2, b.y + b.h / 2, 90)) continue;
      c.ink(0xff212228);
      c.fillRect(b.x, b.y, b.w, b.h);
      if (near) shade(c, v, 3.5, 1.5, .6);
      for (double[] q : b.bits) {
        c.ink(BLOCK[(int) q[4]]);
        c.fillRect(q[0], q[1], q[2], q[3]);
      }
      c.noShadow();
    }
    c.restore();
    double[] K = Land.PARK;
    shade(c, v, 6, 1, .5);
    c.ink(0xff222925);
    c.fillRect(K[0], K[1], K[2], K[3]);
    c.noShadow();
    Seed r = new Seed(9);
    for (int i = 0; i < 90; i++) c.disc(K[0] + 40 + r.next() * (K[2] - 80), K[1] + 40 + r.next() * (K[3] - 80), 22 + r.next() * 30, LAWN[i % 3]);
    // 大街比小巷亮一档，主次就出来了
    c.beginPath();
    for (double y : Land.ROADY) { c.moveTo(-Land.EX, y); c.lineTo(Land.EX, y); }
    for (double x : Land.ROADX) { c.moveTo(x, -Land.EY); c.lineTo(x, Land.EY); }
    c.pen(rgb(214, 214, 232, .07));
    c.width(40);
    c.cap(false);
    c.stroke();
    c.fill(Land.aveP, 0xff2b2c36);
    c.stroke(Land.aveP, rgb(214, 208, 232, .2), 1 / s);
    c.stroke(Land.tramP, rgb(205, 188, 240, .16), Math.max(34, 4 / s));
    c.stroke(Land.tramP, 0xffb3a8cf, Math.max(5, 1.5 / s));
    c.cap(true);
    if (!near) return;
    // 高楼：先画地上的影子，再从远到近一栋栋立起来
    for (double[] t : Land.tower) {
      if (!v.sees(t[0], t[1], 120)) continue;
      double x = t[0], y = t[1], w = t[2] / 2, d = t[3] / 2, H = t[4];
      c.poly(a(x - w, y - d, x + w, y - d, x + w + H * .62, y - d - H * .3, x + w + H * .62, y + d - H * .3, x + w, y + d), rgb(0, 0, 0, .42));
    }
    for (double[] t : Land.tower) {
      if (!v.sees(t[0], t[1], 120)) continue;
      double w = t[2], d = t[3], H = t[4], x = t[0] - w / 2, y = t[1] - d / 2;
      int k = (int) t[5];
      rect(c, x, y, w, H, FACE[k]);
      rect(c, x + w * .7, y, w * .3, H, rgb(0, 0, 0, .2));
      shade(c, v, 5, -1, .4);
      rect(c, x, y + H, w, d, TOP[k]);
      c.noShadow();
      rect(c, x, y + H, w, Math.max(8, 1 / s), rgb(255, 255, 255, .13));
      rect(c, x + w * .3, y + H + d * .28, w * .4, d * .44, rgb(0, 0, 0, .22));
    }
  }

  private static void rect(Pen c, double x, double y, double w, double h, double col) {
    c.ink(col);
    c.fillRect(x, y, w, h);
  }

  /** 亮灯以后地上那层暖光，半分辨率就够 */
  static void warm(Pen g, int w, Eye v) {
    double s = v.s;
    if (w == 0) {
      pool(g, v, Land.win, clamp(300 * s, 9, 60), .075, 0xffe8a552);
      pool(g, v, Land.lamps, clamp(210 * s, 8, 44), .2, 0xfff3b765);
    } else if (w == 2) {
      pool(g, v, Land.lit, clamp(260 * s, 9, 50), .05, 0xffd99a5a);
      pool(g, v, Land.face, clamp(260 * s, 9, 50), .035, 0xffe8b070);
    }
  }

  private static void pool(Pen g, Eye v, java.util.List<double[]> l, double r, double a, int col) {
    for (double[] p : l) if (v.sees(p[0], p[1], r)) g.glow(v.px(p[0]), v.py(p[1]), r, col, a);
  }

  /** 换地方时卡片上的小图 */
  static void thumb(Pen c, int w, double W, double H) {
    double[] at = {250, 0, W / 3400, 150, 0, W / 3600, 120, 60, W / 2700};
    Eye v = new Eye(at[w * 3], at[w * 3 + 1], at[w * 3 + 2], W / 2, H / 2, W, H);
    paint(c, c, w, v, w == 0);
    c.ink(0xfff3c77d);
    if (w == 0) { specks(c, v, Land.lamps); specks(c, v, Land.win); }
    if (w == 2) { specks(c, v, Land.lit); specks(c, v, Land.face); }
  }

  private static void specks(Pen c, Eye v, java.util.List<double[]> l) { for (double[] p : l) if (p[2] < .7 && v.sees(p[0], p[1], 0)) c.fillRect(v.px(p[0]), v.py(p[1]), 1.2, 1.2); }
}
