.class public final Lapp/soundatlas/mobile/Player;
.super Landroid/app/Service;
.source "Player.java"


# static fields
.field static final START:Ljava/lang/String; = "app.soundatlas.mobile.START"

.field static final STOP:Ljava/lang/String; = "app.soundatlas.mobile.STOP"

.field static volatile engine:Lapp/soundatlas/mobile/Engine;

.field static volatile lastError:Ljava/lang/String;

.field static volatile next:Lapp/soundatlas/mobile/Scene;


# instance fields
.field af:Landroid/media/AudioFocusRequest;

.field am:Landroid/media/AudioManager;

.field becomingNoisy:Landroid/content/BroadcastReceiver;

.field lock:Landroid/os/PowerManager$WakeLock;

.field media:Landroid/media/session/MediaSession;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static active()Z
    .locals 1

    .line 5
    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    iget-boolean v0, v0, Lapp/soundatlas/mobile/Engine;->running:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method halt()V
    .locals 1

    .line 41
    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz v0, :cond_0

    sget-object p0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/soundatlas/mobile/Engine;->running:Z

    return-void

    :cond_0
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->stopSelf()V

    return-void
.end method

.method synthetic lambda$0$app-soundatlas-mobile-Player(I)V
    .locals 2

    .line 31
    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, -0x1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->halt()V

    return-void

    :cond_1
    const/4 p0, 0x1

    if-ne p1, p0, :cond_2

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    const/4 p0, -0x3

    if-ne p1, p0, :cond_3

    const p0, 0x3e3851ec    # 0.18f

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    iput p0, v0, Lapp/soundatlas/mobile/Engine;->focus:F

    return-void
.end method

.method synthetic lambda$1$app-soundatlas-mobile-Player(Lapp/soundatlas/mobile/Engine;)V
    .locals 1

    .line 38
    new-instance v0, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda3;-><init>(Lapp/soundatlas/mobile/Player;Lapp/soundatlas/mobile/Engine;)V

    invoke-virtual {p1, v0}, Lapp/soundatlas/mobile/Engine;->run(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$2$app-soundatlas-mobile-Player(Lapp/soundatlas/mobile/Engine;)V
    .locals 2

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda2;-><init>(Lapp/soundatlas/mobile/Player;Lapp/soundatlas/mobile/Engine;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$3$app-soundatlas-mobile-Player(Lapp/soundatlas/mobile/Engine;)V
    .locals 1

    .line 38
    iget-object v0, p1, Lapp/soundatlas/mobile/Engine;->error:Ljava/lang/String;

    sput-object v0, Lapp/soundatlas/mobile/Player;->lastError:Ljava/lang/String;

    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    sput-object p1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Player;->stopForeground(I)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->stopSelf()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onDestroy()V
    .locals 2

    .line 43
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->halt()V

    iget-object v0, p0, Lapp/soundatlas/mobile/Player;->lock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/soundatlas/mobile/Player;->lock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    iget-object v0, p0, Lapp/soundatlas/mobile/Player;->am:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lapp/soundatlas/mobile/Player;->af:Landroid/media/AudioFocusRequest;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    :cond_1
    iget-object v0, p0, Lapp/soundatlas/mobile/Player;->media:Landroid/media/session/MediaSession;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V

    .line 44
    :cond_2
    iget-object v0, p0, Lapp/soundatlas/mobile/Player;->becomingNoisy:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_3

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Player;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_3
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 9

    const/4 p2, 0x0

    const/4 p3, 0x2

    if-eqz p1, :cond_6

    .line 11
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "app.soundatlas.mobile.STOP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_1

    .line 12
    :cond_0
    sget-object p1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz p1, :cond_1

    sget-object p1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    iget-boolean p1, p1, Lapp/soundatlas/mobile/Engine;->running:Z

    if-eqz p1, :cond_1

    return p3

    .line 13
    :cond_1
    sget-object p1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz p1, :cond_2

    return p3

    .line 14
    :cond_2
    sget-object p1, Lapp/soundatlas/mobile/Player;->next:Lapp/soundatlas/mobile/Scene;

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->stopSelf()V

    return p3

    :cond_3
    const/4 p1, 0x0

    .line 15
    sput-object p1, Lapp/soundatlas/mobile/Player;->lastError:Ljava/lang/String;

    .line 16
    const-class p1, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Player;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    .line 17
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u58f0\u5883 \u00b7 \u64ad\u653e"

    const-string v3, "night"

    invoke-direct {v1, v3, v2, p3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {p1, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 18
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lapp/soundatlas/mobile/Main;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const/high16 v1, 0xc000000

    const/4 v2, 0x1

    .line 19
    invoke-static {p0, v2, p1, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 20
    new-instance v1, Landroid/content/Intent;

    const-class v4, Lapp/soundatlas/mobile/Player;

    invoke-direct {v1, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x4000000

    invoke-static {p0, p3, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 21
    new-instance v1, Landroid/media/session/MediaSession;

    const-string v4, "SoundAtlas"

    invoke-direct {v1, p0, v4}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Lapp/soundatlas/mobile/Player;->media:Landroid/media/session/MediaSession;

    invoke-virtual {v1, p1}, Landroid/media/session/MediaSession;->setSessionActivity(Landroid/app/PendingIntent;)V

    iget-object v1, p0, Lapp/soundatlas/mobile/Player;->media:Landroid/media/session/MediaSession;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession;->setActive(Z)V

    .line 22
    iget-object v1, p0, Lapp/soundatlas/mobile/Player;->media:Landroid/media/session/MediaSession;

    new-instance v4, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v4}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    const-wide/16 v5, 0x3

    invoke-virtual {v4, v5, v6}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object v4

    const-wide/16 v5, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x3

    invoke-virtual {v4, v8, v5, v6, v7}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    .line 23
    iget-object v1, p0, Lapp/soundatlas/mobile/Player;->media:Landroid/media/session/MediaSession;

    new-instance v4, Lapp/soundatlas/mobile/Player$1;

    invoke-direct {v4, p0}, Lapp/soundatlas/mobile/Player$1;-><init>(Lapp/soundatlas/mobile/Player;)V

    invoke-virtual {v1, v4}, Landroid/media/session/MediaSession;->setCallback(Landroid/media/session/MediaSession$Callback;)V

    .line 24
    new-instance v1, Landroid/app/Notification$Action$Builder;

    const v4, 0x1080023

    const-string v5, "\u505c\u6b62"

    invoke-direct {v1, v4, v5, v0}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    .line 25
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/high16 v3, 0x7f010000

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v3, "\u58f0\u5883"

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 26
    const-string v3, "\u6b63\u5728\u64ad\u653e\u4f60\u7684\u58f0\u666f"

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 27
    new-instance v0, Landroid/app/Notification$MediaStyle;

    invoke-direct {v0}, Landroid/app/Notification$MediaStyle;-><init>()V

    iget-object v1, p0, Lapp/soundatlas/mobile/Player;->media:Landroid/media/session/MediaSession;

    invoke-virtual {v1}, Landroid/media/session/MediaSession;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$MediaStyle;->setMediaSession(Landroid/media/session/MediaSession$Token;)Landroid/app/Notification$MediaStyle;

    move-result-object v0

    filled-new-array {p2}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$MediaStyle;->setShowActionsInCompactView([I)Landroid/app/Notification$MediaStyle;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const/16 v0, 0x2d

    .line 28
    invoke-virtual {p0, v0, p1}, Lapp/soundatlas/mobile/Player;->startForeground(ILandroid/app/Notification;)V

    .line 29
    const-class p1, Landroid/media/AudioManager;

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Player;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lapp/soundatlas/mobile/Player;->am:Landroid/media/AudioManager;

    .line 30
    new-instance p1, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {p1, v2}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v0, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p1

    .line 31
    new-instance v0, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda0;-><init>(Lapp/soundatlas/mobile/Player;)V

    invoke-virtual {p1, v0}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object p1

    .line 30
    iput-object p1, p0, Lapp/soundatlas/mobile/Player;->af:Landroid/media/AudioFocusRequest;

    .line 32
    iget-object v0, p0, Lapp/soundatlas/mobile/Player;->am:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    move-result p1

    if-eq p1, v2, :cond_4

    const-string p1, "\u7cfb\u7edf\u6682\u672a\u6388\u4e88\u97f3\u9891\u7126\u70b9"

    sput-object p1, Lapp/soundatlas/mobile/Player;->lastError:Ljava/lang/String;

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->stopSelf()V

    return p3

    .line 33
    :cond_4
    const-class p1, Landroid/os/PowerManager;

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Player;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const-string v0, "soundatlas:audio"

    invoke-virtual {p1, v2, v0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, Lapp/soundatlas/mobile/Player;->lock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1, p2}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    iget-object p1, p0, Lapp/soundatlas/mobile/Player;->lock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v0, 0x2ca1c80

    invoke-virtual {p1, v0, v1}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 34
    new-instance p1, Lapp/soundatlas/mobile/Player$2;

    invoke-direct {p1, p0}, Lapp/soundatlas/mobile/Player$2;-><init>(Lapp/soundatlas/mobile/Player;)V

    iput-object p1, p0, Lapp/soundatlas/mobile/Player;->becomingNoisy:Landroid/content/BroadcastReceiver;

    .line 35
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x21

    const-string v0, "android.media.AUDIO_BECOMING_NOISY"

    if-lt p1, p2, :cond_5

    iget-object p1, p0, Lapp/soundatlas/mobile/Player;->becomingNoisy:Landroid/content/BroadcastReceiver;

    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x4

    invoke-virtual {p0, p1, p2, v0}, Lapp/soundatlas/mobile/Player;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    .line 36
    :cond_5
    iget-object p1, p0, Lapp/soundatlas/mobile/Player;->becomingNoisy:Landroid/content/BroadcastReceiver;

    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lapp/soundatlas/mobile/Player;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 37
    :goto_0
    new-instance p1, Lapp/soundatlas/mobile/Engine;

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    sget-object v0, Lapp/soundatlas/mobile/Player;->next:Lapp/soundatlas/mobile/Scene;

    invoke-direct {p1, p2, v0}, Lapp/soundatlas/mobile/Engine;-><init>(Landroid/content/Context;Lapp/soundatlas/mobile/Scene;)V

    sput-object p1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    .line 38
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda1;-><init>(Lapp/soundatlas/mobile/Player;Lapp/soundatlas/mobile/Engine;)V

    const-string p0, "SoundAtlasAudio"

    invoke-direct {p2, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return p3

    .line 11
    :cond_6
    :goto_1
    sget-object p1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz p1, :cond_7

    sget-object p1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    iput-boolean p2, p1, Lapp/soundatlas/mobile/Engine;->running:Z

    :cond_7
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->stopSelf()V

    return p3
.end method
