package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import app.soundatlas.kit.Pen;

/** 地图上的声音：不用图标，直接把发出声音的东西画出来。
 * 有镜头时按真实位置画（浪贴着岸线、车走在街上），没镜头时画成缩小版放进列表。 */
final class Things {
  static final int[] COL = {0xffefdfce, 0xff9fbdd4, 0xffc3b8ea, 0xffb9c8cc, 0xff96bfe0, 0xfff3c77d, 0xffb3c9a0, 0xff8fcbcb, 0xffdde08e, 0xffeebb7c, 0xfff2b79a, 0xffcdbcf0};
  private static final double[] PIT = {.62, .78};

  /** 画的时候要知道的：时间、响度、在不在响…… */
  static final class Now {
    double t, lv, R = 900, flash, run = -1;
    boolean live = true, mini;
    int n = 9, q = 1, seed;
    String v = "cargo";
    Camera cam;
    Mark m;
    double[] hole;
  }

  private Things() {}

  static double hash(double a, double b) {
    double s = Math.sin(a * 127.1 + b * 311.7) * 43758.5453;
    return s - Math.floor(s);
  }

  /** 名字占掉的那一小块，雨丝风丝从旁边绕过去 */
  private static boolean hid(Now o, double x, double y) { return o.hole != null && x > o.hole[0] && x < o.hole[2] && y > o.hole[1] && y < o.hole[3]; }

  static int flock(int n) { return n <= 3 ? n : n <= 9 ? 3 : n <= 14 ? 4 : 5; }

  static double flockR(int n) { return 11 + flock(n) * 3.2; }

  /** 每种东西在屏幕上占多大：左右、上、下。0 表示散开的，名字直接写在正中 */
  static double[] body(Mark m) {
    switch (m.kind) {
      case 0: double r = flockR(m.n); return a(r * 1.2 + 14, r * .7 + 24, r * .7 + 5);
      case 2: return a(33, 22, 20);
      case 5: return m.variant.equals("tug") ? a(22, 18, 14) : a(m.variant.equals("ferry") ? 33 : 38, 28, 14);
      case 6: return a(36, 28, 28);
      case 9: return a(29, 18, 20);
      case 11: return a(27, 14, 14);
      default: return a(0, 0, 0);
    }
  }

  static void draw(Pen c, int kind, double x, double y, Now o) {
    double was = c.alpha;
    switch (kind) {
      case 0: gulls(c, x, y, o); break;
      case 1: rain(c, x, y, o); break;
      case 2: storm(c, x, y, o); break;
      case 3: wind(c, x, y, o); break;
      case 4: surf(c, x, y, o); break;
      case 5: ship(c, x, y, o); break;
      case 6: leaves(c, x, y, o); break;
      case 7: brook(c, x, y, o); break;
      case 8: bugs(c, x, y, o); break;
      case 9: owl(c, x, y, o); break;
      case 10: cars(c, x, y, o); break;
      default: tram(c, x, y, o);
    }
    c.alpha = was;
  }

  // ---------- 海鸥 ----------
  /** 一只在飞的海鸥。翅膀是三维的两节，投影到屏幕上，所以转弯时左右翅膀自然一高一低。
   * k 是大小，yaw 朝向（0 朝右，往屏幕里转为负），flap 相位，amp 扇多大，open 张嘴 */
  static void gull(Pen c, double x, double y, double k, double yaw, double flap, double amp, double roll, double open) {
    double[] v = {Math.cos(yaw), Math.sin(yaw), k};
    double t1 = .2 + amp * .66 * Math.sin(flap), t2 = t1 * .42 - .2 + amp * .85 * Math.sin(flap - 1.1);
    int near = v[0] >= 0 ? 1 : -1;
    c.save();
    c.translate(x, y);
    wing(c, v, -near, t1, t2, roll);
    double[][] ax = new double[6][];
    double[] f = {-15, -8.6, -1, 5.4, 9.6, 12.2}, r = {0, 1.9, 3.2, 3.1, 2.7, 1.6};
    for (int i = 0; i < 6; i++) ax[i] = at(v, f[i], 0, f[i] > 7 ? 1 : 0);
    double d = Math.atan2(ax[5][1] - ax[0][1], ax[5][0] - ax[0][0]), nx = -Math.sin(d) * near, ny = Math.cos(d) * near;
    fill(c, 0xfff3eae3, at(v, -7, 1.4, 0), at(v, -15.6, 3.6, 0), at(v, -15.6, -3.6, 0), at(v, -7, -1.4, 0));
    double[] body = new double[24], shade = new double[20];
    for (int i = 0; i < 6; i++) {
      double w = r[i] * k;
      body[i * 2] = ax[i][0] - nx * w;
      body[i * 2 + 1] = ax[i][1] - ny * w;
      body[22 - i * 2] = ax[i][0] + nx * w;
      body[23 - i * 2] = ax[i][1] + ny * w;
      if (i > 0) { shade[i * 2 - 2] = ax[i][0]; shade[i * 2 - 1] = ax[i][1]; }
    }
    System.arraycopy(body, 12, shade, 10, 10);
    c.poly(body, 0xfff8f0e8);
    c.poly(shade, 0xffd3c9c6);
    double[] b0 = at(v, 11.6, 0, 1.1), b1 = at(v, 16.4, 0, .1 + open * .8), b2 = at(v, 15.4, 0, -.6 - open * 2.2);
    c.poly(a(b0[0], b0[1] - 1.1 * k, b1[0], b1[1], b0[0], b0[1] + .9 * k), 0xfff0b465);
    if (open > .1) c.poly(a(b0[0], b0[1], b2[0], b2[1], b0[0], b0[1] + 1.4 * k), 0xffd98a4a);
    double[] e = at(v, 10, near * 1.6, 1.9);
    c.disc(e[0], e[1], Math.max(.55, .62 * k), 0xff231f24);
    wing(c, v, near, t1, t2, roll);
    c.restore();
  }

  private static double[] at(double[] v, double f, double z, double u) { return a((f * v[0] - z * v[1]) * v[2], ((f * v[1] + z * v[0]) * PIT[0] - u * PIT[1]) * v[2]); }

  private static void fill(Pen c, double col, double[]... p) {
    c.beginPath();
    for (int i = 0; i < p.length; i++) if (i == 0) c.moveTo(p[i][0], p[i][1]); else c.lineTo(p[i][0], p[i][1]);
    c.closePath();
    c.fill(col);
  }

  private static void wing(Pen c, double[] v, int s, double t1, double t2, double roll) {
    double r = roll * s, z1 = 2 + 11.5 * Math.cos(t1 + r), u1 = 1 + 11.5 * Math.sin(t1 + r), z2 = z1 + 15 * Math.cos(t2 + r), u2 = u1 + 15 * Math.sin(t2 + r);
    double[] R1 = at(v, 4, 2 * s, 1), R2 = at(v, -4.4, 2 * s, .6), W1 = at(v, 6.2, z1 * s, u1), W2 = at(v, -3.4, z1 * s, u1 - .4), E = at(v, -5.4, z2 * s, u2);
    double[] M1 = at(v, lerp(6.2, -5.4, .56), lerp(z1, z2, .62) * s, lerp(u1, u2, .62)), M2 = at(v, -5.6, lerp(z1, z2, .55) * s, lerp(u1, u2, .55));
    boolean top = ((W1[0] - R1[0]) * (R2[1] - R1[1]) - (W1[1] - R1[1]) * (R2[0] - R1[0])) * s < 0;
    fill(c, top ? 0xffa8a9b6 : 0xffece3dd, R1, W1, W2, R2);
    fill(c, top ? 0xff8b8c9a : 0xffd5ccca, W1, M1, M2, W2);
    fill(c, 0xff3b3c46, M1, E, M2);
    fill(c, top ? 0xffd9d2d2 : 0xfff6eee8, W2, R2, at(v, -3.2, 3 * s, .6), at(v, -2, z1 * s * .96, u1 - .2));
  }

  private static void gulls(Pen c, double x, double y, Now o) {
    if (o.mini) {
      gull(c, x - 2, y + 3, .72, Math.PI - .35, o.t * 5, .8, .12, 0);
      gull(c, x + 12, y - 11, .4, Math.PI + .5, o.t * 6 + 2, .7, 0, 0);
      return;
    }
    int n = flock(o.n);
    double R = flockR(o.n), sp = o.live ? .42 : .2, was = c.alpha;
    double[][] L = new double[n][];
    for (int i = 0; i < n; i++) {
      double h = hash(i, o.seed), h2 = hash(i, 3 + o.seed), a = o.t * sp * (.86 + h * .3) + i / (double) n * TAU + h * .9, r = R * (.72 + .5 * h2), g = smooth(-.35, .5, Math.sin(o.t * .42 + h * 11 + i * 2.1));
      L[i] = a(Math.sin(a) * r * .66, Math.cos(a) * r * 1.2, a, h, h2, o.live ? .2 + g * .8 : .1 + g * .5, i);
    }
    java.util.Arrays.sort(L, (p, q) -> Double.compare(p[0], q[0]));
    c.alpha = was * (o.live ? 1 : .88);
    for (double[] p : L) {
      double i = p[6], h = p[3], open = o.lv > .25 ? o.lv * (Math.sin(o.t * 17 + i * 2) > 0 ? 1 : .2) : 0;
      gull(c, x + p[1], y - 10 + p[0] + Math.sin(o.t * .7 + i * 2) * 3, .56 + .1 * h + p[0] / R * .1, p[2] + Math.PI / 2, o.t * (o.live ? 9.5 : 6) * (.85 + p[4] * .3) + h * 9, p[5], -.24, open);
    }
  }

  // ---------- 天气 ----------
  private static void rain(Pen c, double x, double y, Now o) {
    double R = o.mini ? 20 : clamp(o.R * .42, 46, 150), sp = o.live ? 1.25 : .5;
    long n = Math.round((o.mini ? 14 : 26 + R * .22) * (.6 + o.q * .4));
    c.cap(true);
    c.width(o.mini ? 1.7 : 1.3);
    for (int i = 0; i < n; i++) {
      double w = o.t * sp * (.8 + hash(i, 1) * .5) + hash(i, 2), cyc = Math.floor(w), p = w - cyc, a = hash(i, cyc + o.seed) * TAU, r = Math.sqrt(hash(i + 50, cyc)) * R, px = x + Math.cos(a) * r, py = y + Math.sin(a) * r * .8, f = (1 - r / R * .75) * (o.mini ? 1.3 : o.live ? .5 + o.lv * .5 : .36);
      if (hid(o, px, py)) continue;
      c.beginPath();
      if (p < .5) {
        double q = p * 2, yy = py - (1 - q) * 22;
        c.pen(rgba(COL[1], f * q));
        c.moveTo(px + 2.4 * (1 - q), yy - 7);
        c.lineTo(px + 1.4 * (1 - q), yy);
      } else {
        double q = (p - .5) * 2;
        c.pen(rgba(COL[1], f * (1 - q) * .9));
        c.ellipse(px, py, 1 + q * 5, .6 + q * 2.6, 0, 0, TAU);
      }
      c.stroke();
    }
  }

  private static void storm(Pen c, double x, double y, Now o) {
    double k = o.mini ? .72 : 1.25, f = o.flash, z = clamp(f * 1.1 + o.lv * .25), was = c.alpha;
    c.push(x, y, 0, k);
    if (f > 0) c.glow(0, 4, 90, 0xffd9d2ff, f * .55);
    c.translate(Math.sin(o.t * .35) * 1.6, 0);
    c.poly(a(-24, 6, -20, -5, -9, -9, 3, -3, 6, 9, -16, 11), mixc(0xff4a4a56, 0xffcfc8f4, z));
    c.poly(a(-10, 8, -8, -9, 3, -17, 15, -11, 19, 1, 13, 10), mixc(0xff5b5b69, 0xffe6e1ff, z));
    c.poly(a(6, 10, 11, -5, 20, -6, 27, 2, 24, 10), mixc(0xff42424d, 0xffbdb5ea, z));
    c.poly(a(-16, 11, 24, 10, 15, 14, -8, 14), mixc(0xff34343d, 0xff8f88b8, z));
    if (f > .25 || o.mini) {
      c.alpha = was * (o.mini ? .9 : clamp(f * 1.4));
      c.line(a(4, 12, -2, 21, 4, 22, -3, 34), o.mini ? COL[2] : 0xfff5f1ff, 2, true);
    }
    c.pop();
  }

  private static void wind(Pen c, double x, double y, Now o) {
    double R = o.mini ? 21 : clamp(o.R * .4, 50, 135);
    int n = o.mini ? 4 : 8 + o.q * 2;
    c.cap(true);
    c.width(o.mini ? 1.7 : 1.5);
    for (int i = 0; i < n; i++) {
      double w = o.t * (o.live ? .2 : .07) * (.7 + hash(i, 4) * .7) + hash(i, 9), p = w - Math.floor(w), yy = y + (i / (n - 1.0) - .5) * R * 1.25, L = R * (.5 + hash(i, 2) * .5), x0 = x - R + p * (2 * R - L * .3) - L * .3;
      c.beginPath();
      for (int k = 0; k <= 12; k++) {
        double u = x0 + L * k / 12, v = yy + Math.sin((u - x) / R * 3 + i + o.t * .5) * R * .07;
        if (k > 0 && !hid(o, u, v)) c.lineTo(u, v);
        else c.moveTo(u, v);
      }
      c.pen(rgba(COL[3], Math.sin(p * Math.PI) * (o.live ? .4 + o.lv * .6 : .4)));
      c.stroke();
    }
  }

  // ---------- 水 ----------
  private static void surf(Pen c, double x, double y, Now o) {
    if (o.mini || o.cam == null) {
      c.cap(true);
      for (int i = 0; i < 3; i++) {
        double w = o.t * .16 + i / 3.0, p = w - Math.floor(w);
        c.pen(rgba(COL[4], Math.sin(p * Math.PI)));
        c.width(1.6 + p);
        c.beginPath();
        for (int k = 0; k <= 14; k++) {
          double u = -22 + k * 44 / 14.0, v = 14 - p * 26 + Math.sin(u * .16 + i * 2) * 2.6;
          if (k > 0) c.lineTo(x + u, y + v);
          else c.moveTo(x + u, y + v);
        }
        c.stroke();
      }
      return;
    }
    c.cap(false);
    double half = clamp(o.m.radius * .55, 420, 1200);
    for (int i = 0; i < 4; i++) {
      double w = o.t * (o.live ? .13 : .06) + i / 4.0, p = w - Math.floor(w), e = 1 - Math.pow(1 - p, 1.7), a = Math.sin(Math.min(1, p * 1.04) * Math.PI) * (o.live ? .45 + o.lv * .55 : .45);
      c.width(1 + p * 1.5);
      for (int q = 0; q < 14; q++) {
        double u0 = -1 + q / 7.0, u1 = u0 + 1 / 7.0, f = 1 - Math.pow(Math.abs((u0 + u1) / 2), 2.2);
        if (f <= 0 || a * f < .01) continue;
        c.pen(rgba(COL[4], a * f));
        c.beginPath();
        for (int k = 0; k <= 4; k++) {
          double wx = o.m.x + lerp(u0, u1, k / 4.0) * half, wy = Land.shoreY(wx) - (1 - e) * 300 + 10 + Math.sin(wx / 90 + i * 2 + o.t * .3) * 16 * (1 - e);
          if (k > 0) c.lineTo(o.cam.px(wx), o.cam.py(wy));
          else c.moveTo(o.cam.px(wx), o.cam.py(wy));
        }
        c.stroke();
      }
    }
    c.cap(true);
  }

  private static void ship(Pen c, double x, double y, Now o) {
    boolean cargo = o.v.equals("cargo") || o.v.isEmpty(), ferry = o.v.equals("ferry");
    double k = (o.mini ? .78 : 1.32) * (cargo ? 1.08 : ferry ? 1 : .82), was = c.alpha;
    c.push(x, y + Math.sin(o.t * .8 + o.seed) * 1.2, Math.sin(o.t * .6 + o.seed) * .022, k);
    c.glow(0, -4, 34, COL[5], .1 + o.lv * .4);
    if (cargo) {
      c.poly(a(-25, -2, 26, -2, 20, 7, -21, 7), 0xff565863);
      c.poly(a(-25, -2, 26, -2, 24, 1, -24, 1), 0xff7b7a85);
      c.poly(a(-21, -2, -21, -14, -11, -14, -11, -2), 0xffb7b0b3);
      c.poly(a(-18, -14, -17, -20, -13, -20, -13, -14), 0xff8a6a5c);
      c.poly(a(-7, -2, -7, -8, 3, -8, 3, -2), 0xff6d6a77);
      c.poly(a(4, -2, 4, -10, 13, -10, 13, -2), 0xff5f6273);
      c.poly(a(14, -2, 14, -7, 20, -7, 20, -2), 0xff777280);
    } else if (ferry) {
      c.poly(a(-23, -1, 24, -1, 19, 7, -20, 7), 0xff5c6170);
      c.poly(a(-19, -1, -17, -8, 15, -8, 18, -1), 0xffcfc6c4);
      c.poly(a(-12, -8, -10, -14, 7, -14, 9, -8), 0xffa9a2a6);
      c.poly(a(-3, -14, -2, -20, 3, -20, 3, -14), 0xff8a6a5c);
    } else {
      c.poly(a(-16, 0, 19, -3, 15, 7, -14, 7), 0xff5a5560);
      c.poly(a(-6, 0, -5, -10, 6, -10, 8, -1), 0xffc9bfbc);
      c.poly(a(-13, 0, -12, -7, -8, -7, -8, 0), 0xff8a6a5c);
    }
    c.ink(COL[5]);
    for (int i = 0; i < (ferry ? 6 : 3); i++) c.fillRect(ferry ? -14 + i * 5 : cargo ? -19.4 + i * 3 : -3 + i * 3.4, ferry ? -5.6 : cargo ? -11 : -7.6, 1.8, 2.2);
    c.alpha = was * (.5 + .5 * Math.sin(o.t * 2.4));
    c.disc(cargo ? 24 : 0, cargo ? -5 : ferry ? -22 : -13, 1.4, COL[5]);
    c.alpha = was;
    c.line(a(-30, 9, -14, 9), rgb(205, 215, 230, .32), 1.2);
    c.line(a(-8, 10.4, 22, 10.4), rgb(205, 215, 230, .32), 1.2);
    c.pop();
  }

  private static void brook(Pen c, double x, double y, Now o) {
    c.cap(true);
    if (o.mini || o.cam == null) {
      for (int j = 0; j < 3; j++) {
        // 虚线自己一段段画：9 实 7 空，往右流
        double go = o.t * (9 + j * 4) % 16;
        c.pen(rgba(COL[7], .28 + j * .18));
        c.width(1.8);
        for (double u = -22 + go - 16; u < 22; u += 16) {
          double p = Math.max(-22, u), q = Math.min(22, u + 9);
          if (q <= p) continue;
          c.beginPath();
          for (int k = 0; k <= 4; k++) {
            double w = lerp(p, q, k / 4.0), v = -8 + j * 8 + Math.sin(w * .13 + j) * 3.4;
            if (k > 0) c.lineTo(x + w, y + v);
            else c.moveTo(x + w, y + v);
          }
          c.stroke();
        }
      }
      return;
    }
    double half = clamp(o.m.radius * .5, 320, 1000), w = Math.max(74 * o.cam.s.v, 5) * .32;
    c.width(1.5);
    for (int i = 0; i < 16; i++) {
      double g = o.t * (o.live ? .075 : .03) * (.8 + hash(i, 1) * .5) + hash(i, 2), p = g - Math.floor(g), d = o.m.near + (p * 2 - 1) * half, off = (hash(i, 5) - .5) * 2 * w;
      c.pen(rgba(COL[7], Math.sin(p * Math.PI) * (o.live ? .5 + o.lv * .5 : .5)));
      c.beginPath();
      for (int k = 0; k <= 4; k++) {
        double[] q = Land.along(Land.brook, d + k * 26);
        if (k > 0) c.lineTo(o.cam.px(q[0]) + off, o.cam.py(q[1]));
        else c.moveTo(o.cam.px(q[0]) + off, o.cam.py(q[1]));
      }
      c.stroke();
    }
  }

  // ---------- 林子里 ----------
  private static final int[] LIGHT = {0xff8c9c80, 0xffa4b694, 0xff77876e}, DARK = {0xff6d7b64, 0xff87987a, 0xff5d6a57};

  private static void leaves(Pen c, double x, double y, Now o) {
    int n = o.mini ? 9 : 17;
    double R = o.mini ? 16 : 30, w = o.live ? .5 + o.lv * 1.6 : .35, was = c.alpha;
    for (int i = 0; i < n; i++) {
      double a = hash(i, 7 + o.seed) * TAU, r = Math.sqrt(hash(i, 8)) * R, sw = Math.sin(o.t * (1 + hash(i, 1)) + i) * w, px = x + Math.cos(a) * r + sw * 2.6, py = y + Math.sin(a) * r * .8, L = 5.5 + hash(i, 3) * 4;
      if (hid(o, px, py)) continue;
      c.push(px, py, a + sw * .32, 1);
      c.poly(a(-L, 0, -L * .2, -L * .42, L, 0), LIGHT[i % 3]);
      c.poly(a(-L, 0, -L * .2, L * .42, L, 0), DARK[i % 3]);
      c.pop();
    }
    if (o.live && !o.mini) for (int i = 0; i < 5; i++) {
      double g = o.t * .1 + i / 5.0, p = g - Math.floor(g);
      c.alpha = was * Math.sin(p * Math.PI) * (.3 + o.lv * .7);
      c.push(x + R * .4 + p * 60 + Math.sin(p * 9 + i) * 6, y - 14 + p * 44 + i * 3, p * 7 + i, 1);
      c.poly(a(-4, 0, 0, -1.8, 4, 0, 0, 1.8), 0xffb3c9a0);
      c.pop();
      c.alpha = was;
    }
  }

  private static void bugs(Pen c, double x, double y, Now o) {
    int n = o.mini ? 7 : 16;
    double R = o.mini ? 17 : 34;
    for (int i = 0; i < n; i++) {
      double a = hash(i, 3 + o.seed) * TAU + Math.sin(o.t * .3 + i) * .4, r = Math.sqrt(hash(i, 6)) * R, px = x + Math.cos(a) * r + Math.sin(o.t * .7 + i * 2) * 3, py = y + Math.sin(a) * r * .75 + Math.cos(o.t * .5 + i) * 3, b = Math.pow(.5 + .5 * Math.sin(o.t * (o.live ? 2.6 : .9) * (.7 + hash(i, 2) * .6) + i * 1.7), 3), al = o.live ? .3 + b * .7 : .2 + b * .5;
      if (hid(o, px, py)) continue;
      c.glow(px, py, 7, COL[8], al * .5);
      c.disc(px, py, 1.5, rgba(COL[8], al));
    }
  }

  private static void owl(Pen c, double x, double y, Now o) {
    double puff = 1 + o.lv * .09, g = o.t * .31 + o.seed * .37, bl = g - Math.floor(g) > .965 ? .1 : 1, lx = Math.sin(Math.floor(o.t * .23 + o.seed) * 7.3) * 1.3;
    c.push(x, y + 2, 0, o.mini ? 1 : 1.12);
    c.poly(a(-24, 14, -6, 12, 14, 13, 25, 9, 14, 16, -7, 16), 0xff4b4a4c);
    c.save();
    c.scale(puff, 2 - puff);
    c.poly(a(-9, 13, -11, -4, -8, -15, -3, -11.5, 3, -11.5, 8, -15, 11, -4, 9, 13), 0xff6c665f);
    c.poly(a(-6, 13, -7, -1, 0, 3, 7, -1, 6, 13), 0xff8f8577);
    c.poly(a(9, 13, 11, -4, 6.6, 0, 5.6, 13), 0xff544f4b);
    c.restore();
    for (int s = -1; s <= 1; s += 2) {
      c.disc(s * 4.1, -5.4, 4.3, 0xff3a3533);
      if (o.live) c.glow(s * 4.1, -5.4, 9, COL[9], .2 + o.lv * .5);
      c.beginPath();
      c.ellipse(s * 4.1, -5.4, 3, 3 * bl, 0, 0, TAU);
      c.fill(COL[9]);
      if (bl == 1) c.disc(s * 4.1 + lx, -5.4, 1.4, 0xff1c1917);
    }
    c.poly(a(-1.4, -3.4, 1.4, -3.4, 0, -.2), 0xffd99a58);
    c.pop();
  }

  // ---------- 街上 ----------
  private static final int FRONT = 0xfffbe8cf, REAR = 0xffef8572;

  private static double close(double[] l, double v) {
    double b = l[0];
    for (double q : l) if (Math.abs(q - v) < Math.abs(b - v)) b = q;
    return b;
  }

  private static void cars(Pen c, double x, double y, Now o) {
    double was = c.alpha;
    if (o.mini || o.cam == null) {
      c.line(a(x - 20, y, x + 20, y), 0xff4a4a54, 13);
      for (int i = 0; i < 3; i++) {
        double g = o.t * .16 + i / 3.0, p = g - Math.floor(g);
        c.alpha = was * Math.sin(p * Math.PI);
        c.disc(x - 22 + p * 44, y + 3.2, 1.9, FRONT);
        c.disc(x + 22 - p * 44, y - 3.2, 1.9, REAR);
      }
      return;
    }
    double half = clamp(o.m.radius * .5, 700, 1700), ry = close(Land.ROADY, o.m.y), rx = close(Land.ROADX, o.m.x), g = Math.max(12 * o.cam.s.v, 2.2);
    for (int v = 0; v < 2; v++) for (int i = 0; i < 7 + o.q * 3; i++) {
      double z = o.t * (o.live ? .035 : .012) * (.7 + hash(i, v) * .7) + hash(i, 4 + v), p = z - Math.floor(z), w = i % 2 != 0 ? 1 : -1, u = (p * 2 - 1) * half * w;
      double X = v != 0 ? o.cam.px(rx) - g * w : o.cam.px(o.m.x + u), Y = v != 0 ? o.cam.py(o.m.y + u) : o.cam.py(ry) + g * w, a = Math.sin(p * Math.PI) * (o.live ? .6 + o.lv * .4 : .5);
      int col = (v != 0 ? w < 0 : w > 0) ? FRONT : REAR;
      c.glow(X, Y, 7, col, a * .4);
      c.disc(X, Y, 1.6, rgba(col, a));
    }
  }

  private static void car(Pen c, double x, double y, double r, double k, double lit) {
    c.push(x, y, r, k);
    for (int i = -1; i <= 1; i++) {
      c.ink(i != 0 ? 0xff8f8aa2 : 0xffa29cb6);
      c.fillRect(i * 13 - 6, -4, 12, 8);
      c.ink(lit > .3 ? rgba(0xffffe9c4, .5 + lit * .5) : 0xff5d596c);
      for (int q = 0; q < 3; q++) c.fillRect(i * 13 - 4.4 + q * 3.4, -2, 2, 4);
    }
    c.pop();
  }

  private static void tram(Pen c, double x, double y, Now o) {
    if (o.mini || o.cam == null) {
      c.line(a(x - 25, y + 8, x + 25, y + 8), 0xff6a6678, 1.4);
      car(c, x, y, 0, 1.05, 1);
      return;
    }
    double run = o.run < 0 ? 0 : (smooth(0, 1, o.run) - .5) * 1700;
    double[] q = Land.along(Land.TRAM, o.m.near + run);
    double X = o.cam.px(q[0]), Y = o.cam.py(q[1]);
    c.glow(X, Y, 32, COL[11], .1 + o.lv * .4);
    car(c, X, Y, -q[2], o.cam.s.v > .15 ? 1.5 : 1.25, o.live ? .4 + o.lv : .2);
    if (o.lv > .3 && Math.random() < .25) c.glow(X, Y, 14, 0xffffffff, .7);
    o.m.sx = X;
    o.m.sy = Y;
  }

  // ---------- 听的人：一扇亮着的窗 ----------
  static void window(Pen c, double x, double y, String win, double lit, double k, double beat) {
    c.push(x, y, 0, k);
    c.glow(0, 0, 40 + beat * 16, 0xfff3c77d, (.16 + beat * .3) * lit);
    c.ink(0xff1a191d);
    c.fillRect(-12, -14.5, 24, 29);
    double b = clamp(.18 + lit * .82);
    c.ink(mixc(0xff4a4246, 0xfff7d495, b));
    c.fillRect(-9.5, -12, 19, 24);
    c.poly(a(-9.5, 12, 9.5, -12, 9.5, 12), mixc(0xff3a3438, 0xffe0a75c, b));
    c.ink(0xffefe6e0);
    if (win.equals("open")) { sash(c, -1, 9); sash(c, 1, 9); }
    else {
      c.fillRect(-1, -12, 2, 24);
      c.fillRect(-9.5, -2, 19, 2);
      if (win.equals("tilt")) sash(c, 1, 3.6);
    }
    c.pen(0xffefe6e0);
    c.width(2.2);
    c.strokeRound(-10.6, -13.1, 21.2, 26.2, .4);
    c.ink(0xffefe6e0);
    c.fillRect(-14, 14, 28, 3);
    c.pop();
  }

  private static void sash(Pen c, double s, double w) {
    c.poly(a(s * 9.5, -12, s * (9.5 + w), -14.5, s * (9.5 + w), 14.5, s * 9.5, 12), 0xffb7b0b3);
    c.poly(a(s * 10.4, -9.6, s * (8.6 + w), -11.5, s * (8.6 + w), 11.5, s * 10.4, 9.6), 0xff5b5a66);
  }
}
