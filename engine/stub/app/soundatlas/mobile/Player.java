package app.soundatlas.mobile;

/** 只给 javac 看的签名，见 Engine */
public final class Player extends android.app.Service {
  static final String START = "app.soundatlas.mobile.START", STOP = "app.soundatlas.mobile.STOP";
  static volatile Engine engine;
  static volatile String lastError;
  static volatile Scene next;

  @Override
  public android.os.IBinder onBind(android.content.Intent i) { return null; }
}
