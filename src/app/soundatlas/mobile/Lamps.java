package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import app.soundatlas.kit.Pen;
import java.util.List;

/** 地上的灯。停着只有零星几盏；开始听的时候，从窗口往外一圈圈亮起来；定时快到，再一盏盏灭。 */
final class Lamps {
  private static final int WARM = 0xffffcd80, PALE = 0xffffe8cd, BLUE = 0xffced6ff, STEPS = 20;
  private static final int[] INK = {WARM, PALE, BLUE};
  /** 几百个小方点按颜色和亮度分堆，一堆一笔画完 */
  private final float[][] heap = new float[INK.length * STEPS][64];
  private final int[] fill = new int[INK.length * STEPS];
  private final Show s;
  private Camera cam;
  private double lit, wave;

  Lamps(Show s) { this.s = s; }

  /** 亮的那一圈走到这儿没有 */
  private double on(double far) { return lit * smooth(0, 420, wave - far); }

  private void dot(double x, double y, double a, int ink) {
    double X = cam.px(x), Y = cam.py(y);
    int q = (int) Math.min(STEPS - 1, a * STEPS);
    if (a < .02 || X < -4 || Y < -4 - s.top || X > s.W + 4 || Y > s.H + s.shift + 4) return;
    int k = ink * STEPS + q;
    if (fill[k] + 2 > heap[k].length) heap[k] = java.util.Arrays.copyOf(heap[k], heap[k].length * 2);
    heap[k][fill[k]++] = (float) X;
    heap[k][fill[k]++] = (float) Y;
  }

  private void flush(Pen c, double w) {
    for (int k = 0; k < fill.length; k++) {
      if (fill[k] > 0) c.dots(heap[k], fill[k], w, rgba(INK[k / STEPS], (k % STEPS + .5) / STEPS));
      fill[k] = 0;
    }
  }

  /** left 是定时还剩几成，不限就是 1 */
  void draw(Pen c, double lit, double wave, double left, double t) {
    this.lit = lit;
    this.wave = wave;
    cam = s.cam;
    double z = cam.s.v, k = z > .15 ? 3 : z > .06 ? 2.1 : 1.3;
    if (s.plan.world == 0) harbor(c, z, k, left, t);
    else if (s.plan.world == 2) city(c, k, left, t);
    else brook(c, t);
  }

  private void harbor(Pen c, double z, double k, double left, double t) {
    for (double[] p : Land.win) if (p[2] < left) dot(p[0], p[1], Math.max(p[2] < .13 ? .6 : 0, on(p[4]) * (.82 + .18 * Math.sin(t * .4 + p[3]))), p[2] > .74 ? 1 : 0);
    flush(c, k);
    for (double[] p : Land.lamps) {
      if (p[2] > left + .1) continue;
      double a = Math.max(.3, on(p[4])), X = cam.px(p[0]), Y = cam.py(p[1]);
      if (X < -20 || X > s.W + 20 || Y < -s.top || Y > s.H + s.shift) continue;
      if (a > .4 && z > .05) c.glow(X, Y, 12, 0xfff3b765, .26 * a);
      dot(p[0], p[1], a, 0);
      if (p[3] == 0 && z > .05) c.fall(X + Math.sin(t * 1.3 + p[0] * .1) * 1.6 - 1.3, cam.py(Land.shoreY(p[0])) + 4, 2.6, (10 + 26 * p[2]) * (.5 + a * .7) + 4 * Math.sin(t * 1.7 + p[0]), 0xffffc476, (.2 + .3 * p[2]) * a);
    }
    flush(c, k * 1.1);
    double a = Math.max(.35, on(990)), x = Land.CHURCH[0] - 109, y = Land.CHURCH[1] - 14;
    c.glow(cam.px(x), cam.py(y), 16, 0xfff3b765, .3 * a);
    dot(x, y, a, 1);
    flush(c, k * 1.5);
    lighthouse(c, z, t);
  }

  private void lighthouse(Pen c, double z, double t) {
    double X = cam.px(Land.LIGHTHOUSE[0]), Y = cam.py(Land.LIGHTHOUSE[1]), glow = .45 + lit * .55, a = (s.calm ? 2.5 : t * .42) % TAU, q = clamp(z / .1, .7, 1.5);
    if (X < -260 || X > s.W + 260) return;
    for (int i = 0; i < 2; i++) {
      double o = a + i * Math.PI;
      c.beam(X, Y, 260, o - .12, o + .12, 0xffffecce, .2 * glow);
      c.beam(X, Y, 130, o - .12, o + .12, 0xffffecce, .14 * glow);
    }
    c.glow(X, Y, 22 * q, 0xffffe9c8, .6 * glow);
    c.push(X, Y, 0, q * 1.5);
    c.poly(a(-3.4, 5, -2.2, -7, 2.2, -7, 3.4, 5), 0xffefe6e0);
    c.poly(a(.4, 5, .4, -7, 2.2, -7, 3.4, 5), 0xffc4b9b8);
    c.poly(a(-2.9, .6, 2.9, .6, 2.6, -2.4, -2.6, -2.4), 0xffc9695c);
    c.ink(0xffffd994);
    c.fillRect(-1.8, -10, 3.6, 3);
    c.poly(a(-2.6, -10, 0, -12.6, 2.6, -10), 0xff8a4a44);
    c.pop();
  }

  private void rooms(List<double[]> l, double left, double t) { for (double[] p : l) if (p[2] < left) dot(p[0], p[1], Math.max(p[2] < .16 ? .5 : 0, on(p[4]) * (.7 + .2 * Math.sin(t * .3 + p[3]))), p[2] > .66 ? 2 : p[2] > .4 ? 1 : 0); }

  private void city(Pen c, double k, double left, double t) {
    rooms(Land.lit, left, t);
    flush(c, k * .8);
    rooms(Land.face, left, t);
    flush(c, k * .95);
    for (int i = 0; i < 26; i++) { // 电车街两边的路灯
      double[] q = Land.along(Land.TRAM, 6200 + i * 260);
      double a = Math.max(.25, on(Math.hypot(q[0], q[1]))), dx = Math.sin(q[2]) * Land.AVE * .82, dy = Math.cos(q[2]) * Land.AVE * .82;
      dot(q[0] + dx, q[1] - dy, a * .9, 0);
      dot(q[0] - dx, q[1] + dy, a * .9, 0);
    }
    flush(c, k * .8);
  }

  private void brook(Pen c, double t) {
    Seed r = new Seed(31);
    for (int i = 0; i < 46; i++) {
      double u = r.next(), v = r.next(), z = r.next(), a = Math.pow(.5 + .5 * Math.sin(t * (.3 + z * .5) + i * 2.1), 5) * .4;
      if (a < .03) continue;
      double[] q = Land.along(Land.brook, 4200 + u * 8000);
      double X = cam.px(q[0] + (v - .5) * 40) + Math.sin(t * .1 + i) * 4, Y = cam.py(q[1]);
      c.line(a(X, Y, X + 5 + z * 9, Y), rgb(214, 220, 234, a), 1.3);
    }
  }
}
