.class final Lapp/soundatlas/mobile/Waves$Motion;
.super Landroid/view/View;
.source "Waves.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/soundatlas/mobile/Waves;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Motion"
.end annotation


# instance fields
.field final behind:Lapp/soundatlas/mobile/Waves$Ribbons;

.field detail:F

.field disabled:Z

.field final front:Lapp/soundatlas/mobile/Waves$Ribbons;

.field heave:F

.field hero:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final host:Lapp/soundatlas/mobile/Waves$ActState;

.field last:J

.field mode:I

.field phase:F

.field powerEpoch:I

.field timePhase:D

.field world:I


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 4

    .line 99
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 95
    new-instance v0, Lapp/soundatlas/mobile/Waves$Ribbons;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lapp/soundatlas/mobile/Waves$Ribbons;-><init>(Z)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Motion;->behind:Lapp/soundatlas/mobile/Waves$Ribbons;

    new-instance v0, Lapp/soundatlas/mobile/Waves$Ribbons;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Lapp/soundatlas/mobile/Waves$Ribbons;-><init>(Z)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Motion;->front:Lapp/soundatlas/mobile/Waves$Ribbons;

    .line 96
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Motion;->hero:Ljava/lang/ref/WeakReference;

    const-wide/16 v2, 0x0

    .line 98
    iput-wide v2, p0, Lapp/soundatlas/mobile/Waves$Motion;->last:J

    .line 99
    new-instance v0, Lapp/soundatlas/mobile/Waves$ActState;

    invoke-direct {v0, p1}, Lapp/soundatlas/mobile/Waves$ActState;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Motion;->host:Lapp/soundatlas/mobile/Waves$ActState;

    invoke-static {p1}, Lapp/soundatlas/mobile/Waves;->access$0(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "mode"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lapp/soundatlas/mobile/Waves$Motion;->mode:I

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Waves$Motion;->setImportantForAccessibility(I)V

    return-void
.end method

.method static follow(FFFFF)F
    .locals 4

    float-to-double v0, p0

    sub-float v2, p1, p0

    float-to-double v2, v2

    neg-float p2, p2

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    move p3, p4

    :goto_0
    div-float/2addr p2, p3

    float-to-double p0, p2

    .line 124
    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p2, p0

    mul-double/2addr v2, p2

    add-double/2addr v0, v2

    double-to-float p0, v0

    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    .line 103
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 104
    iget v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->powerEpoch:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->powerEpoch:I

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x64

    if-ge v3, v8, :cond_0

    iget-wide v9, v0, Lapp/soundatlas/mobile/Waves$Motion;->last:J

    cmp-long v3, v9, v5

    if-nez v3, :cond_3

    :cond_0
    iput v7, v0, Lapp/soundatlas/mobile/Waves$Motion;->powerEpoch:I

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Waves$Motion;->getContext()Landroid/content/Context;

    move-result-object v3

    const-class v9, Landroid/os/PowerManager;

    invoke-virtual {v3, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/PowerManager;

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v9

    if-eqz v9, :cond_2

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v3

    if-nez v3, :cond_2

    :cond_1
    move v3, v7

    goto :goto_0

    :cond_2
    move v3, v4

    :goto_0
    iput-boolean v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->disabled:Z

    .line 105
    :cond_3
    iget-wide v9, v0, Lapp/soundatlas/mobile/Waves$Motion;->last:J

    cmp-long v3, v9, v5

    if-nez v3, :cond_4

    const v3, 0x3d4ccccd    # 0.05f

    goto :goto_1

    :cond_4
    sub-long v9, v1, v9

    long-to-float v3, v9

    const/high16 v9, 0x447a0000    # 1000.0f

    div-float/2addr v3, v9

    const v9, 0x3e0f5c29    # 0.14f

    invoke-static {v9, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const v9, 0x3c1374bc    # 0.009f

    invoke-static {v9, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    :goto_1
    iput-wide v1, v0, Lapp/soundatlas/mobile/Waves$Motion;->last:J

    .line 106
    iget-object v9, v0, Lapp/soundatlas/mobile/Waves$Motion;->host:Lapp/soundatlas/mobile/Waves$ActState;

    invoke-virtual {v9}, Lapp/soundatlas/mobile/Waves$ActState;->world()I

    move-result v9

    iput v9, v0, Lapp/soundatlas/mobile/Waves$Motion;->world:I

    .line 107
    iget v9, v0, Lapp/soundatlas/mobile/Waves$Motion;->mode:I

    const/4 v10, 0x2

    if-eq v9, v10, :cond_5

    iget-boolean v9, v0, Lapp/soundatlas/mobile/Waves$Motion;->disabled:Z

    if-nez v9, :cond_5

    iget-object v9, v0, Lapp/soundatlas/mobile/Waves$Motion;->host:Lapp/soundatlas/mobile/Waves$ActState;

    invoke-virtual {v9}, Lapp/soundatlas/mobile/Waves$ActState;->dim()Z

    move-result v9

    if-nez v9, :cond_5

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Waves$Motion;->getWindowVisibility()I

    move-result v9

    if-nez v9, :cond_5

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Waves$Motion;->isShown()Z

    move-result v9

    if-eqz v9, :cond_5

    move v9, v4

    goto :goto_2

    :cond_5
    move v9, v7

    :goto_2
    const-wide/16 v10, 0x10e

    const/4 v12, 0x0

    if-eqz v9, :cond_9

    .line 109
    invoke-static {}, Lapp/soundatlas/mobile/Waves;->access$1()J

    move-result-wide v13

    .line 110
    invoke-static {v1, v2, v13, v14}, Lapp/soundatlas/mobile/Waves;->access$2(JJ)J

    move-result-wide v15

    cmp-long v5, v15, v5

    if-ltz v5, :cond_6

    cmp-long v5, v15, v10

    if-gez v5, :cond_6

    .line 111
    iget v5, v0, Lapp/soundatlas/mobile/Waves$Motion;->mode:I

    if-nez v5, :cond_6

    goto :goto_3

    :cond_6
    move v4, v7

    :goto_3
    if-eqz v4, :cond_7

    const/16 v15, 0x10

    ushr-long v15, v13, v15

    const v17, 0x477fff00    # 65535.0f

    const-wide/32 v18, 0xffff

    and-long v5, v15, v18

    long-to-float v5, v5

    div-float v5, v5, v17

    goto :goto_4

    :cond_7
    const v17, 0x477fff00    # 65535.0f

    const-wide/32 v18, 0xffff

    move v5, v12

    :goto_4
    if-eqz v4, :cond_8

    and-long v6, v13, v18

    long-to-float v4, v6

    div-float v12, v4, v17

    .line 113
    :cond_8
    iget v4, v0, Lapp/soundatlas/mobile/Waves$Motion;->heave:F

    const v6, 0x3f028f5c    # 0.51f

    const v7, 0x3feccccd    # 1.85f

    invoke-static {v4, v5, v3, v6, v7}, Lapp/soundatlas/mobile/Waves$Motion;->follow(FFFFF)F

    move-result v4

    iput v4, v0, Lapp/soundatlas/mobile/Waves$Motion;->heave:F

    .line 114
    iget v4, v0, Lapp/soundatlas/mobile/Waves$Motion;->detail:F

    const v5, 0x3ea8f5c3    # 0.33f

    const v6, 0x3f933333    # 1.15f

    invoke-static {v4, v12, v3, v5, v6}, Lapp/soundatlas/mobile/Waves$Motion;->follow(FFFFF)F

    move-result v4

    iput v4, v0, Lapp/soundatlas/mobile/Waves$Motion;->detail:F

    .line 115
    iget-wide v4, v0, Lapp/soundatlas/mobile/Waves$Motion;->timePhase:D

    float-to-double v6, v3

    iget v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->heave:F

    float-to-double v12, v3

    const-wide v14, 0x3fac28f5c28f5c29L    # 0.055

    mul-double/2addr v12, v14

    const-wide v14, 0x3fc70a3d70a3d70aL    # 0.18

    add-double/2addr v12, v14

    mul-double/2addr v6, v12

    add-double/2addr v4, v6

    const-wide v6, 0x4083a28c49ba5e35L    # 628.3185

    rem-double/2addr v4, v6

    iput-wide v4, v0, Lapp/soundatlas/mobile/Waves$Motion;->timePhase:D

    double-to-float v3, v4

    .line 116
    iput v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->phase:F

    goto :goto_5

    .line 117
    :cond_9
    iput v12, v0, Lapp/soundatlas/mobile/Waves$Motion;->detail:F

    iput v12, v0, Lapp/soundatlas/mobile/Waves$Motion;->heave:F

    .line 118
    :goto_5
    iget-object v12, v0, Lapp/soundatlas/mobile/Waves$Motion;->behind:Lapp/soundatlas/mobile/Waves$Ribbons;

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Waves$Motion;->getWidth()I

    move-result v14

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Waves$Motion;->getHeight()I

    move-result v15

    iget v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->world:I

    iget v4, v0, Lapp/soundatlas/mobile/Waves$Motion;->phase:F

    iget v5, v0, Lapp/soundatlas/mobile/Waves$Motion;->heave:F

    iget v6, v0, Lapp/soundatlas/mobile/Waves$Motion;->detail:F

    move-object/from16 v13, p1

    move/from16 v16, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move/from16 v19, v6

    invoke-virtual/range {v12 .. v19}, Lapp/soundatlas/mobile/Waves$Ribbons;->paint(Landroid/graphics/Canvas;IIIFFF)V

    .line 119
    iget-object v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->hero:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual {v3}, Landroid/view/View;->invalidate()V

    :cond_a
    if-eqz v9, :cond_d

    .line 121
    iget-object v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->host:Lapp/soundatlas/mobile/Waves$ActState;

    invoke-virtual {v3}, Lapp/soundatlas/mobile/Waves$ActState;->listen()Z

    move-result v3

    if-eqz v3, :cond_c

    iget v3, v0, Lapp/soundatlas/mobile/Waves$Motion;->mode:I

    if-nez v3, :cond_b

    invoke-static {}, Lapp/soundatlas/mobile/Waves;->access$1()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lapp/soundatlas/mobile/Waves;->access$2(JJ)J

    move-result-wide v1

    cmp-long v1, v1, v10

    if-gez v1, :cond_b

    const/16 v8, 0x2a

    goto :goto_6

    :cond_b
    const/16 v8, 0x46

    :cond_c
    :goto_6
    int-to-long v1, v8

    invoke-virtual {v0, v1, v2}, Lapp/soundatlas/mobile/Waves$Motion;->postInvalidateDelayed(J)V

    :cond_d
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 100
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Waves$Motion;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 2

    .line 101
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lapp/soundatlas/mobile/Waves$Motion;->last:J

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Waves$Motion;->invalidate()V

    :cond_0
    return-void
.end method
