package app.soundatlas.mobile;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.media.AudioManager;
import android.os.Build;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import org.json.JSONException;
import org.json.JSONObject;

/** 开和停、存和取。放音在 Player 服务里，关了屏幕照样走；画面全在 Show 里。 */
public final class Main extends Activity implements Show.Host {
  private static final int IN = 10, OUT = 11;
  Show show;
  private SharedPreferences look;
  private int motion;

  @Override
  public void onCreate(Bundle b) {
    super.onCreate(b);
    setVolumeControlStream(AudioManager.STREAM_MUSIC);
    look = getSharedPreferences("background-motion", 0);
    motion = Math.max(0, Math.min(2, look.getInt("mode", 0)));
    Window w = getWindow();
    w.setStatusBarColor(0);
    w.setNavigationBarColor(0);
    w.setNavigationBarContrastEnforced(false);
    w.getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
    show = new Show(this, this);
    if (Build.VERSION.SDK_INT >= 33) show.onBusy = this::watchBack;
    Camera.baker.execute(() -> {
      try {
        Land.load(getApplicationContext());
      } catch (Exception e) {
        show.post(() -> show.say("地图没读出来，重装一次试试"));
      }
    });
    show.enter(saved());
    setContentView(show);
  }

  // ---------- 存取：键名和格式跟旧版一样，升级上来配方还在 ----------
  private Plan saved() {
    SharedPreferences p = getPreferences(0);
    int w = Math.max(0, Math.min(2, p.getInt("last-world", 0)));
    String s = p.getString("world-" + w, null);
    try {
      if (s != null) return new Plan(new JSONObject(s));
    } catch (JSONException | RuntimeException e) {
      android.util.Log.w("SoundAtlas", "Saved scene ignored", e);
    }
    return Plan.preset(w, w == 0 && s == null ? 2 : 0);
  }

  @Override
  public void push(boolean keep) {
    JSONObject o = show.plan.pack();
    Scene s = new Scene(o);
    Player.next = s;
    Engine e = Player.engine;
    if (e != null) e.newScene = s;
    if (keep) getPreferences(0).edit().putInt("last-world", s.world).putString("world-" + s.world, o.toString()).apply();
  }

  // ---------- 放音 ----------
  // 引擎在服务里自己起、自己停（定时到了、通知里按停、耳机拔了），这里只管想不想听，每帧对一次
  private boolean want, asked, seen;
  private long askedAt;
  private long until; // 定时到点的那一刻
  private Mark taste;

  @Override
  public void start() {
    want = true;
    asked = seen = false;
    Player.lastError = null;
    show.playing(true);
    tick();
  }

  @Override
  public void stop() {
    want = false;
    taste = null;
    Engine e = Player.engine;
    if (e != null) e.running = false;
    show.playing(false);
  }

  @Override
  public void tick() {
    Engine e = Player.engine;
    if (!want) {
      if (e != null && e.running) { want = asked = seen = true; show.playing(true); } // 回到界面时它本来就在放
      return;
    }
    if (e != null && e.running) {
      seen = true;
      until = Double.isInfinite(e.stopAt) ? Long.MAX_VALUE : SystemClock.elapsedRealtime() + (long) ((e.stopAt - e.seconds) * 1000);
      if (taste != null && e.seconds > 0) {
        int t = show.plan.tag(taste);
        if (t > 0 && t != 99) { Ear.soon(t); e.previews.add(new int[] {t}); }
        taste = null;
      }
      return;
    }
    if (seen) { // 自己停了
      stop();
      show.say(Player.lastError != null ? Player.lastError : SystemClock.elapsedRealtime() > until - 2000 ? "时间到，晚安" : "停了");
    } else if (e == null && !asked) {
      asked = true;
      askedAt = SystemClock.elapsedRealtime();
      try {
        Player.next = new Scene(show.plan.pack());
        startForegroundService(new Intent(this, Player.class).setAction(Player.START));
      } catch (RuntimeException x) {
        stop();
        show.say("没播起来，再点一次试试");
      }
    } else if (asked && (Player.lastError != null || SystemClock.elapsedRealtime() - askedAt > 8000)) {
      stop();
      show.say(Player.lastError != null ? Player.lastError : "没播起来，再点一次试试");
    }
  }

  @Override
  public void taste(Mark m) {
    taste = m;
    if (!want) start();
  }

  // ---------- 配方 ----------
  @Override
  public void importFile() { ask(new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*"), IN); }

  @Override
  public void exportFile() { ask(new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("application/json").putExtra(Intent.EXTRA_TITLE, "声境_配方.json"), OUT); }

  private void ask(Intent i, int code) {
    try {
      startActivityForResult(i, code);
    } catch (RuntimeException e) {
      show.say("这台手机上没有能选文件的应用");
    }
  }

  @Override
  protected void onActivityResult(int code, int result, Intent i) {
    super.onActivityResult(code, result, i);
    if (result != RESULT_OK || i == null || i.getData() == null) return;
    if (code == IN) {
      try {
        Plan p = new Plan(new JSONObject(Scene.txt(getContentResolver().openInputStream(i.getData()), 250000)));
        show.sheet.close();
        show.apply(p, false);
        show.say("换成 " + p.preset);
      } catch (JSONException e) {
        String m = e.getMessage();
        show.say(m != null && !m.isEmpty() && m.charAt(0) > 0x2e80 ? m : "这个文件读不懂");
      } catch (Exception e) {
        show.say("这个文件读不懂");
      }
    } else if (code == OUT) {
      try (OutputStream o = getContentResolver().openOutputStream(i.getData(), "wt")) {
        o.write(show.plan.pack().toString(2).getBytes(StandardCharsets.UTF_8));
        show.say("配方存好了");
      } catch (Exception e) {
        show.say("这里存不了，换个地方试试");
      }
    }
  }

  // ---------- 系统的事 ----------
  @Override
  public void dark(boolean on) {
    WindowManager.LayoutParams a = getWindow().getAttributes();
    a.screenBrightness = on ? .04f : WindowManager.LayoutParams.BRIGHTNESS_OVERRIDE_NONE;
    getWindow().setAttributes(a);
  }

  @Override
  public int motion() { return motion; }

  @Override
  public void motion(int m) {
    motion = m;
    look.edit().putInt("mode", m).apply();
  }

  private Object back;

  private void watchBack() {
    OnBackInvokedDispatcher d = getOnBackInvokedDispatcher();
    boolean busy = show.busy();
    if (busy && back == null) {
      OnBackInvokedCallback c = show::back;
      d.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_DEFAULT, c);
      back = c;
    } else if (!busy && back != null) {
      d.unregisterOnBackInvokedCallback((OnBackInvokedCallback) back);
      back = null;
    }
  }

  @Override
  public void onBackPressed() { if (!show.back()) super.onBackPressed(); }

  @Override
  protected void onStart() {
    super.onStart();
    show.wake(true);
    show.remind();
  }

  @Override
  protected void onStop() {
    show.wake(false);
    super.onStop();
  }
}
