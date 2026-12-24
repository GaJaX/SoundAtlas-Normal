package app.soundatlas.mobile;

import app.soundatlas.kit.Spring;
import org.json.JSONObject;

/** 地图上的一个声源，连同它在画面上的样子 */
final class Mark {
  private static int ids;
  final int id = ++ids;
  /** 配方里原来那一条，不认识的字段原样带着 */
  JSONObject raw = new JSONObject();
  int kind, intensity = 1, n = 9;
  double x, y, vol = .42, radius = 1800, freq = 4;
  String name = "", variant = "", surface = "any";
  boolean on = true;

  // ---------- 画面 ----------
  /** 离溪流或电车线起点多远 */
  double near;
  double sx, sy, atX, atY, lv, flash, run = -1, ringAt, la, noteT;
  boolean away = true;
  int slot;
  double[] lr;
  String note = "";
  /** 拿起来变大，放下落一下，放不下就滑回去 */
  final Spring ox = new Spring(0, 2.3, .82), oy = new Spring(0, 2.3, .82), k = new Spring(1, 3.2, .62);
  final Things.Now now = new Things.Now();

  double far() { return Math.hypot(x, y); }

  boolean event() { return Scene.event(kind); }

  void anchor() {
    if (kind == 7) near = Land.nearest(Land.brook, x, y)[0];
    if (kind == 11) near = Land.nearest(Land.TRAM, x, y)[0];
  }
}
