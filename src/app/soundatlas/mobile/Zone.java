package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import android.graphics.Bitmap;
import app.soundatlas.kit.Pen;
import app.soundatlas.kit.Spring;

/** 拿着一样东西时：一格格问过去，能放的亮一层，不能放的压暗。小图拉大，边缘自然是软的。 */
final class Zone {
  private static final int Q = 9;
  private final Show s;
  private final Spring a = new Spring(0, 2.2, 1);
  private Bitmap bmp;
  private int kind = -1, w, h;
  private double[] key;

  Zone(Show s) { this.s = s; }

  private void map() {
    Camera cam = s.cam;
    int nw = (int) Math.ceil(s.W / Q) + 1, nh = (int) Math.ceil((s.H + s.top + s.shift) / Q) + 1;
    double[] k = a(kind, s.plan.world, s.plan.safe, nw, nh, Math.rint(cam.x.v), Math.rint(cam.y.v), Math.rint(cam.s.v * 1e4));
    if (java.util.Arrays.equals(k, key)) return;
    key = k;
    w = nw;
    h = nh;
    if (bmp == null || bmp.getWidth() != w || bmp.getHeight() != h) bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
    float[] f = new float[w * h];
    for (int j = 0, i = 0; j < h; j++) {
      double y = cam.wy(j * Q - s.top);
      for (int n = 0; n < w; n++, i++) f[i] = s.refuse(kind, cam.wx(n * Q), y).isEmpty() ? 1 : 0;
    }
    for (int z = 0; z < 3; z++) {
      float[] g = new float[w * h];
      for (int j = 0; j < h; j++) for (int n = 0; n < w; n++) {
        float v = 0;
        int m = 0;
        for (int b = Math.max(0, j - 1); b <= Math.min(h - 1, j + 1); b++) for (int q = Math.max(0, n - 1); q <= Math.min(w - 1, n + 1); q++) { v += f[b * w + q]; m++; }
        g[j * w + n] = v / m;
      }
      f = g;
    }
    int[] p = new int[w * h];
    for (int i = 0; i < p.length; i++) {
      double ok = smooth(.35, .95, f[i]), no = 1 - smooth(.05, .65, f[i]);
      p[i] = (int) rgb(lerp(8, 0xa9, ok), lerp(9, 0xc0, ok), lerp(12, 0xe2, ok), Math.max(no * .62, ok * .17));
    }
    bmp.setPixels(p, 0, w, 0, 0, w, h);
  }

  void draw(Pen c, int k, double dt) {
    a.to = k >= 0 ? 1 : 0;
    if (s.calm) a.set(a.to);
    a.step(dt);
    if (k >= 0) kind = k;
    if (kind < 0 || a.v < .01) return;
    map();
    double was = c.alpha;
    c.alpha = was * clamp(a.v);
    c.image(bmp, -Q / 2.0, -s.top - Q / 2.0, w * Q, h * Q);
    c.alpha = was;
  }
}
