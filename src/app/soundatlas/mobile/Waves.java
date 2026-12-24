package app.soundatlas.mobile;

import android.os.SystemClock;
import java.nio.ByteBuffer;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicInteger;

/** 引擎每放出一个声音都从这里过一下，画面就知道谁在什么时候响。
 * 引擎按类名和方法名来找，这三个名字不能改。 */
public final class Waves {
  static final class Note {
    Engine.Clip clip;
    int tag;
    /** 引擎的时钟上什么时候到耳边，和记下来的那一刻是几点 */
    double at, now, rate, x, y, from;
    long born;
  }

  private static final int KEEP = 96;
  private static final ConcurrentLinkedQueue<Note> box = new ConcurrentLinkedQueue<>();
  private static final AtomicInteger size = new AtomicInteger();

  private Waves() {}

  public static void meter(ByteBuffer b) {}

  /** 在放音线程里调，只记一笔。没人看的时候只留最近的一些 */
  static void note(Engine.Clip clip, int tag, double at, double rate, double x, double y, double gain, double cut, double wet, double in, double out, double from) {
    Note q = new Note();
    Engine e = Player.engine;
    q.clip = clip;
    q.tag = tag;
    q.at = at;
    q.now = e == null ? at : e.seconds;
    q.rate = rate;
    q.x = x;
    q.y = y;
    q.from = from;
    q.born = SystemClock.elapsedRealtime();
    box.add(q);
    if (size.incrementAndGet() > KEEP && box.poll() != null) size.decrementAndGet();
  }

  static Note next() {
    Note q = box.poll();
    if (q != null) size.decrementAndGet();
    return q;
  }
}
