.class Lapp/soundatlas/mobile/Main$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/soundatlas/mobile/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/soundatlas/mobile/Main;


# direct methods
.method constructor <init>(Lapp/soundatlas/mobile/Main;)V
    .locals 0

    .line 10
    iput-object p1, p0, Lapp/soundatlas/mobile/Main$1;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 10
    iget-object v0, p0, Lapp/soundatlas/mobile/Main$1;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->refresh()V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main$1;->this$0:Lapp/soundatlas/mobile/Main;

    iget-object v0, v0, Lapp/soundatlas/mobile/Main;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
