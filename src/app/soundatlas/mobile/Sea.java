package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import android.graphics.Bitmap;
import app.soundatlas.kit.Pen;
import app.soundatlas.kit.Shell;
import java.util.Arrays;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** 水光：低分辨率的一小张灰图，三组正弦叠出来，拉大贴上去。后台一秒算三十张，水慢，看不出来。 */
final class Sea {
  private static final int CELL = 4, EDGE = 10;
  private static final float[] S = new float[2048];

  static { for (int i = 0; i < 2048; i++) S[i] = (float) Math.sin(i / 2048.0 * TAU); }

  private static final ExecutorService crew = Executors.newSingleThreadExecutor(r -> {
    Thread t = new Thread(r, "sea");
    t.setDaemon(true);
    return t;
  });

  /** 算这一张时镜头在哪，画的时候好对上 */
  private static final class View {
    double x, y, s;
  }

  private int w, h;
  private int[] px = {};
  private Bitmap bmp;
  private View done = new View(), next = new View();
  private volatile boolean busy, fresh;
  private double due;

  /** moon 是月亮在屏幕上的横坐标，vol 是音量，live 是亮了几分，y0 是海从哪开始 */
  void draw(Pen c, Shell sh, Camera cam, double t, double dt, double moon, double vol, double live, double y0) {
    due -= dt;
    if (fresh) {
      if (bmp == null || bmp.getWidth() != w || bmp.getHeight() != h) bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
      bmp.setPixels(px, 0, w, 0, 0, w, h);
      View q = done;
      done = next;
      next = q;
      fresh = false;
    }
    if (!busy && !fresh && due <= 0) {
      due = .032;
      busy = true;
      double W = sh.W, H = sh.H, top = sh.top;
      w = (int) Math.ceil(W / CELL) + 2 + EDGE * 2;
      h = (int) Math.ceil((H + top + sh.shift) / CELL) + 2 + EDGE * 2;
      if (px.length != w * h) px = new int[w * h];
      next.x = cam.x.v;
      next.y = cam.y.v;
      next.s = cam.s.v;
      Runnable r = () -> {
        fill(px, w, h, next, W, H, top, t, moon, vol, live, y0);
        busy = false;
        fresh = true;
      };
      if (sh.manual) { r.run(); if (bmp == null) { draw(c, sh, cam, t, 0, moon, vol, live, y0); return; } } else crew.execute(r);
    }
    if (bmp == null) return;
    double k = cam.s.v / done.s, x = sh.W / 2 + (done.x - cam.x.v) * cam.s.v, y = sh.H * Camera.AY - (done.y - cam.y.v) * cam.s.v;
    c.image(bmp, x - (sh.W / 2 + EDGE * CELL) * k, y - (sh.H * Camera.AY + sh.top + EDGE * CELL) * k, bmp.getWidth() * CELL * k, bmp.getHeight() * CELL * k);
  }

  private static float sn(double x) { return S[(int) (x * 2048) & 2047]; }

  private static void fill(int[] p, int w, int h, View v, double W, double H, double T, double t, double moon, double vol, double live, double y0) {
    double L = 4000 * Math.pow(.1026 / v.s, .5), wide = 40 + vol * 64, q = 1 / TAU, x0 = -EDGE * CELL, yy = -T - EDGE * CELL;
    float[] near = new float[w];
    for (int i = 0; i < w; i++) { double d = (x0 + i * CELL - moon) / wide; near[i] = (float) Math.exp(-d * d); }
    int top = (int) clamp(Math.floor((y0 - yy) / CELL), 0, h), k = top * w;
    Arrays.fill(p, 0, k, 0);
    for (int j = top; j < h; j++) {
      double sy = yy + j * CELL, b = -(v.y - (sy - H * Camera.AY) / v.s) / L, far = smooth(y0, H * .82, sy);
      for (int i = 0; i < w; i++, k++) {
        double u = (v.x + (x0 + i * CELL - W / 2) / v.s) / L;
        double a1 = sn(.5 * u + 12.5 * b + .24 * sn((u * 11 + b * 6) * q) - t * .2), a2 = sn(-5.2 * u + 7.4 * b + .3 * sn((u * 16 - b * 9) * q) - t * .15), a3 = sn(11 * u + 21 * b + .4 * sn((u * 9 + b * 15) * q) - t * .26);
        double patch = smooth(-.55, .8, sn((u * 6.1 + b * 4.3 + t * .1) * q) * sn((u * 2.7 - b * 10.3 - t * .07) * q + .25) + .3 * a2);
        double crest = smooth(.46, 1.25, a1 * .86 + a2 * .34 + a3 * .12), swell = Math.max(0, .6 * a1 + .3 * a2 + .3), m = near[i] * far, l = patch * crest * (118 + live * 26 + m * (90 + vol * 130)) + swell * (9 + m * (16 + vol * 44));
        p[k] = (int) Math.min(185, l) << 24 | tone(156 + l * .38 + m * 34) << 16 | tone(158 + l * .36 + m * 16) << 8 | tone(168 + l * .34 + m * 18);
      }
    }
  }

  private static int tone(double v) { return v > 255 ? 255 : (int) v; }
}
