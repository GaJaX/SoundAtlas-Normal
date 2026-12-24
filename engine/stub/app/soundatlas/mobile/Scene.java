package app.soundatlas.mobile;

import android.content.Context;
import java.io.InputStream;
import org.json.JSONException;
import org.json.JSONObject;

/** 只给 javac 看的签名，见 Engine */
final class Scene {
  static String[] WORLD, K, N;
  static String[][] PRESETS, SUB;
  static int[][] PALETTE;
  static byte[][] waters;
  int world;
  double heading;
  String win;
  Src[] layers;

  static final class Src {
    int k, tag;
    boolean on;
    double vol;
  }

  Scene(JSONObject o) {}

  static native boolean event(int kind);

  static native boolean allowed(int world, int kind);

  static native JSONObject preset(int world, int i);

  static native JSONObject migrate(JSONObject o) throws JSONException;

  static native String txt(InputStream in, int max) throws java.io.IOException;

  static native void load(Context x) throws Exception;
}
