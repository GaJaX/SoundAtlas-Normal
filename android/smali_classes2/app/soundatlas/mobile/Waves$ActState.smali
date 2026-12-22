.class final Lapp/soundatlas/mobile/Waves$ActState;
.super Ljava/lang/Object;
.source "Waves.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/soundatlas/mobile/Waves;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ActState"
.end annotation


# instance fields
.field final m:Lapp/soundatlas/mobile/Main;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p1, Lapp/soundatlas/mobile/Main;

    iput-object p1, p0, Lapp/soundatlas/mobile/Waves$ActState;->m:Lapp/soundatlas/mobile/Main;

    return-void
.end method


# virtual methods
.method dim()Z
    .locals 0

    .line 130
    iget-object p0, p0, Lapp/soundatlas/mobile/Waves$ActState;->m:Lapp/soundatlas/mobile/Main;

    iget-boolean p0, p0, Lapp/soundatlas/mobile/Main;->dim:Z

    return p0
.end method

.method listen()Z
    .locals 0

    .line 131
    iget-object p0, p0, Lapp/soundatlas/mobile/Waves$ActState;->m:Lapp/soundatlas/mobile/Main;

    iget p0, p0, Lapp/soundatlas/mobile/Main;->tab:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method world()I
    .locals 2

    .line 129
    iget-object v0, p0, Lapp/soundatlas/mobile/Waves$ActState;->m:Lapp/soundatlas/mobile/Main;

    iget-object v0, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lapp/soundatlas/mobile/Waves$ActState;->m:Lapp/soundatlas/mobile/Main;

    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget p0, p0, Lapp/soundatlas/mobile/Scene;->world:I

    const/4 v0, 0x2

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method
