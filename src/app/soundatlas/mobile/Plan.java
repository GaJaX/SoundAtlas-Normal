package app.soundatlas.mobile;

import static app.soundatlas.kit.U.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** 一份配方：在哪、窗户怎么开、哪儿有什么声音。读写的格式跟旧版一样，旧文件照样能导入。 */
final class Plan {
  static final int GROUPS = 32, LAYERS = 18;
  private static final String[] ZOOM = {"close", "area", "wide"};
  private static final List<String> KINDS = Arrays.asList(Scene.K);

  JSONObject raw, opts;
  int world, density, zoom = 1;
  String preset, window = "closed";
  double vol = 34, timer, heading, street = 56, safe = 250, gullVol = 75;
  boolean flock = true, gulls = true;
  final List<Mark> groups = new ArrayList<>(), layers = new ArrayList<>();

  static Plan preset(int w, int i) {
    try {
      return new Plan(Scene.preset(w, i));
    } catch (JSONException e) {
      throw new IllegalStateException(e);
    }
  }

  Plan(JSONObject given) throws JSONException {
    raw = Scene.migrate(given);
    JSONArray g = raw.optJSONArray("groups"), l = raw.optJSONArray("layers");
    if (g == null || l == null) throw new JSONException("不是声境的配方");
    if (g.length() > GROUPS || l.length() > LAYERS) throw new JSONException("声源太多，放不下");
    world = (int) clamp(raw.optInt("world", 0), 0, 2);
    preset = raw.optString("preset", "导入的配方");
    if (preset.length() > 24) preset = preset.substring(0, 24);
    opts = raw.optJSONObject("controls");
    if (opts == null) opts = new JSONObject();
    vol = num("vol", 33, 0, 100);
    timer = num("timer", 60, 0, 720);
    heading = num("heading", 0, 0, 359);
    street = num("street", 64, 0, 100);
    safe = num("safe", 180, 100, 1000);
    gullVol = num("gullVol", 100, 0, 100);
    density = (int) num("density", 1, 1, 3) - 1;
    window = opts.optString("window", "closed");
    flock = opts.optBoolean("flock", true);
    gulls = opts.optBoolean("gullsOn", true);
    zoom = Math.max(0, Arrays.asList(ZOOM).indexOf(opts.optString("zoom", "area")));
    for (int i = 0; i < g.length(); i++) groups.add(read(g.getJSONObject(i), 0));
    for (int i = 0; i < l.length(); i++) {
      int k = KINDS.indexOf(l.getJSONObject(i).optString("kind"));
      if (k < 1 || !Scene.allowed(world, k)) throw new JSONException("里面有这张地图没有的声音");
      layers.add(read(l.getJSONObject(i), k));
    }
  }

  private double num(String k, double v, double a, double b) {
    double d = opts.optDouble(k, v);
    return Double.isFinite(d) ? clamp(d, a, b) : v;
  }

  private static Mark read(JSONObject o, int kind) throws JSONException {
    Mark m = new Mark();
    m.raw = o;
    m.kind = kind;
    m.x = o.getDouble("x");
    m.y = o.getDouble("y");
    if (!Double.isFinite(m.x) || !Double.isFinite(m.y) || Land.cell(m.x, m.y) < 0) throw new JSONException("有声源超出地图");
    m.on = o.optBoolean("on", true);
    m.n = (int) clamp(o.optInt("n", 9), 1, 24);
    m.name = o.optString("name", "");
    if (m.name.length() > 12) m.name = m.name.substring(0, 11) + "…";
    m.vol = clamp(o.optDouble("vol", .3), 0, 1);
    m.radius = clamp(o.optDouble("radius", 1800), 150, 12000);
    m.freq = clamp(o.optDouble("freq", 1.2), .2, 8);
    m.intensity = (int) clamp(o.optInt("intensity", 1), 1, 3);
    m.variant = o.optString("variant", "");
    m.surface = o.optString("surface", "any");
    return m;
  }

  List<Mark> all() {
    List<Mark> l = new ArrayList<>(groups);
    l.addAll(layers);
    return l;
  }

  /** 引擎用编号认声源：鸥群从 1 排，别的从 100 排 */
  int tag(Mark m) { return m.kind == 0 ? groups.indexOf(m) + 1 : layers.indexOf(m) + 100; }

  Mark byTag(int t) {
    List<Mark> l = t < 100 ? groups : layers;
    int i = t < 100 ? t - 1 : t - 100;
    return i >= 0 && i < l.size() ? l.get(i) : null;
  }

  /** 镜头要照顾到的左右范围 */
  double[] span() {
    double a = -500, b = 500;
    for (Mark m : all()) if (Math.abs(m.x) < 2600) { a = Math.min(a, m.x); b = Math.max(b, m.x); }
    return a(a, b);
  }

  private static String whole(double v) { return String.valueOf(Math.round(v)); }

  JSONObject pack() {
    try {
      raw.put("v", 2).put("world", world).put("preset", preset);
      opts.put("vol", whole(vol)).put("timer", whole(timer)).put("heading", whole(heading)).put("street", whole(street)).put("safe", whole(safe)).put("gullVol", whole(gullVol));
      opts.put("density", String.valueOf(density + 1)).put("window", window).put("flock", flock).put("gullsOn", gulls).put("zoom", ZOOM[zoom]);
      raw.put("controls", opts);
      JSONArray g = new JSONArray(), l = new JSONArray();
      for (Mark m : groups) g.put(m.raw.put("x", m.x).put("y", m.y).put("n", m.n).put("name", m.name).put("on", m.on));
      for (Mark m : layers) l.put(m.raw.put("kind", Scene.K[m.kind]).put("x", m.x).put("y", m.y).put("vol", m.vol).put("radius", m.radius).put("on", m.on).put("freq", m.freq).put("intensity", m.intensity).put("variant", m.variant).put("surface", m.surface));
      return raw.put("groups", g).put("layers", l);
    } catch (JSONException e) {
      throw new IllegalStateException(e);
    }
  }
}
