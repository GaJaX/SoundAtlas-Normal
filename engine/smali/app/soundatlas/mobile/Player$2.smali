.class Lapp/soundatlas/mobile/Player$2;
.super Landroid/content/BroadcastReceiver;
.source "Player.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/soundatlas/mobile/Player;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/soundatlas/mobile/Player;


# direct methods
.method constructor <init>(Lapp/soundatlas/mobile/Player;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lapp/soundatlas/mobile/Player$2;->this$0:Lapp/soundatlas/mobile/Player;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 34
    iget-object p0, p0, Lapp/soundatlas/mobile/Player$2;->this$0:Lapp/soundatlas/mobile/Player;

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Player;->halt()V

    return-void
.end method
