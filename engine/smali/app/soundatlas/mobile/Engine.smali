.class final Lapp/soundatlas/mobile/Engine;
.super Ljava/lang/Object;
.source "Engine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/soundatlas/mobile/Engine$Clip;
    }
.end annotation


# static fields
.field static final BLOCK:I = 0x3c0

.field static final BROOK:I = 0xb

.field static final DRIFT:I = 0x4

.field static final FLOOR:I = 0x3

.field static final HORN:I = 0x9

.field static final INSECTS:I = 0xc

.field static final KEYS:[Ljava/lang/String;

.field static final LEAD:I = 0x0

.field static final LEAVES:I = 0xa

.field static final OWL:I = 0xd

.field static final PACK:I = 0x2

.field static final RAIN:I = 0x5

.field static final REPLY:I = 0x1

.field static final SR:I = 0xbb80

.field static final THUNDER:I = 0x6

.field static final TRAFFIC:I = 0xe

.field static final TRAM:I = 0xf

.field static final TYPES:[Ljava/lang/String;

.field static final WAVES:I = 0x8

.field static final WIND:I = 0x7


# instance fields
.field final banks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Lapp/soundatlas/mobile/Engine$Clip;",
            ">;>;"
        }
    .end annotation
.end field

.field volatile calls:I

.field private final ctx:Landroid/content/Context;

.field final due:[D

.field volatile error:Ljava/lang/String;

.field flightEnd:D

.field flightFrom:D

.field volatile flockTag:I

.field volatile flockX:D

.field volatile flockY:D

.field final floor:[D

.field volatile focus:F

.field fx:D

.field fy:D

.field volatile hint:Ljava/lang/String;

.field final llast:[I

.field volatile muted:Z

.field volatile newScene:Lapp/soundatlas/mobile/Scene;

.field nextFlight:D

.field prevGroup:I

.field final previews:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "[I>;"
        }
    .end annotation
.end field

.field final random:Ljava/util/Random;

.field volatile running:Z

.field private s:Lapp/soundatlas/mobile/Scene;

.field volatile seconds:D

.field stopAt:D

.field tx:D

.field ty:D

.field volatile underruns:I

.field used:[Z

.field volatile voicesDropped:I

.field waveAt:D


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 4
    const-string v0, "soundatlas"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 11
    const-string v15, "traffic"

    const-string v16, "tram"

    const-string v1, "lead"

    const-string v2, "reply"

    const-string v3, "pack"

    const-string v4, "floor"

    const-string v5, "drift"

    const-string v6, "rain"

    const-string v7, "thunder"

    const-string v8, "wind"

    const-string v9, "waves"

    const-string v10, "horn"

    const-string v11, "leaves"

    const-string v12, "brook"

    const-string v13, "insects"

    const-string v14, "owl"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Engine;->KEYS:[Ljava/lang/String;

    .line 12
    const-string v0, "ferry"

    const-string v1, "tug"

    const-string v2, "cargo"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Engine;->TYPES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lapp/soundatlas/mobile/Scene;)V
    .locals 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/soundatlas/mobile/Engine;->banks:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lapp/soundatlas/mobile/Engine;->random:Ljava/util/Random;

    const/16 v0, 0x12

    new-array v1, v0, [D

    iput-object v1, p0, Lapp/soundatlas/mobile/Engine;->due:[D

    const/4 v1, 0x3

    new-array v1, v1, [D

    iput-object v1, p0, Lapp/soundatlas/mobile/Engine;->floor:[D

    new-array v0, v0, [I

    iput-object v0, p0, Lapp/soundatlas/mobile/Engine;->llast:[I

    .line 15
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lapp/soundatlas/mobile/Engine;->previews:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lapp/soundatlas/mobile/Engine;->running:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/soundatlas/mobile/Engine;->muted:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lapp/soundatlas/mobile/Engine;->focus:F

    .line 17
    iput v0, p0, Lapp/soundatlas/mobile/Engine;->underruns:I

    iput v0, p0, Lapp/soundatlas/mobile/Engine;->voicesDropped:I

    const-string v0, "\u51c6\u5907\u5f55\u97f3\u2026"

    iput-object v0, p0, Lapp/soundatlas/mobile/Engine;->hint:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lapp/soundatlas/mobile/Engine;->error:Ljava/lang/String;

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lapp/soundatlas/mobile/Engine;->flockX:D

    const/4 v0, -0x1

    iput v0, p0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    const-wide/high16 v1, 0x4014000000000000L    # 5.0

    .line 18
    iput-wide v1, p0, Lapp/soundatlas/mobile/Engine;->waveAt:D

    const-wide v1, 0x4045800000000000L    # 43.0

    iput-wide v1, p0, Lapp/soundatlas/mobile/Engine;->nextFlight:D

    iput v0, p0, Lapp/soundatlas/mobile/Engine;->prevGroup:I

    const/16 v0, 0x76

    .line 19
    new-array v0, v0, [Z

    iput-object v0, p0, Lapp/soundatlas/mobile/Engine;->used:[Z

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    .line 156
    iput-wide v0, p0, Lapp/soundatlas/mobile/Engine;->stopAt:D

    .line 20
    iput-object p1, p0, Lapp/soundatlas/mobile/Engine;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lapp/soundatlas/mobile/Engine;->newScene:Lapp/soundatlas/mobile/Scene;

    return-void
.end method

.method static native cut(I)V
.end method

.method static native mix(Ljava/nio/ByteBuffer;IF)V
.end method

.method static native reset(I)V
.end method

.method static same(Lapp/soundatlas/mobile/Scene$Src;Lapp/soundatlas/mobile/Scene$Src;)Z
    .locals 4

    if-eqz p0, :cond_0

    .line 154
    iget v0, p0, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget v1, p1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    iget v1, p1, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lapp/soundatlas/mobile/Scene$Src;->lat:D

    iget-wide v2, p1, Lapp/soundatlas/mobile/Scene$Src;->lat:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lapp/soundatlas/mobile/Scene$Src;->lon:D

    iget-wide v2, p1, Lapp/soundatlas/mobile/Scene$Src;->lon:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    iget-boolean v1, p1, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    iget-wide v2, p1, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    iget-wide v2, p1, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p0, Lapp/soundatlas/mobile/Scene$Src;->freq:D

    iget-wide v2, p1, Lapp/soundatlas/mobile/Scene$Src;->freq:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    iget v0, p0, Lapp/soundatlas/mobile/Scene$Src;->variant:I

    iget v1, p1, Lapp/soundatlas/mobile/Scene$Src;->variant:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    iget v1, p1, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lapp/soundatlas/mobile/Scene$Src;->surface:Ljava/lang/String;

    iget-object p1, p1, Lapp/soundatlas/mobile/Scene$Src;->surface:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static native voice(Ljava/nio/ByteBuffer;IIDFFFFFFFF)I
.end method


# virtual methods
.method bed(Lapp/soundatlas/mobile/Scene$Src;DZ)D
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    .line 100
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x1

    const/16 v13, 0x8

    const/4 v14, 0x5

    const/4 v15, 0x7

    if-ne v1, v2, :cond_0

    move v1, v14

    goto :goto_0

    :cond_0
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    move v1, v15

    goto :goto_0

    :cond_1
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_2

    move v1, v13

    goto :goto_0

    :cond_2
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_3

    const/16 v1, 0xa

    goto :goto_0

    :cond_3
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-ne v1, v15, :cond_4

    const/16 v1, 0xb

    goto :goto_0

    :cond_4
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-ne v1, v13, :cond_5

    const/16 v1, 0xc

    goto :goto_0

    :cond_5
    const/16 v1, 0xe

    :goto_0
    iget v2, v8, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    add-int/lit8 v16, v2, -0x64

    .line 101
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->llast:[I

    aget v7, v2, v16

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-wide/from16 v2, p2

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Engine;->pick(IDDLjava/lang/String;I)Lapp/soundatlas/mobile/Engine$Clip;

    move-result-object v4

    if-nez v4, :cond_6

    const-wide/high16 v0, 0x4014000000000000L    # 5.0

    return-wide v0

    .line 102
    :cond_6
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->llast:[I

    iget v3, v4, Lapp/soundatlas/mobile/Engine$Clip;->id:I

    aput v3, v2, v16

    const-wide v2, 0x3fee872b020c49baL    # 0.954

    const-wide v5, 0x3ff0b4395810624eL    # 1.044

    invoke-virtual {v0, v2, v3, v5, v6}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v5

    const-wide v16, 0x40d7700000000000L    # 24000.0

    const-wide/16 v2, 0x0

    if-eqz p4, :cond_7

    goto :goto_1

    .line 103
    :cond_7
    iget v7, v4, Lapp/soundatlas/mobile/Engine$Clip;->frames:I

    int-to-double v9, v7

    div-double v9, v9, v16

    const-wide v20, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double v9, v9, v20

    const-wide v11, 0x3ffe666666666666L    # 1.9

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    invoke-virtual {v0, v2, v3, v9, v10}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v2

    :goto_1
    move-wide/from16 v21, v2

    iget v2, v4, Lapp/soundatlas/mobile/Engine$Clip;->frames:I

    int-to-double v2, v2

    div-double v2, v2, v16

    sub-double v2, v2, v21

    div-double v23, v2, v5

    if-ne v1, v14, :cond_8

    const-wide v2, 0x3ff7333333333333L    # 1.45

    goto :goto_2

    :cond_8
    if-ne v1, v15, :cond_9

    const-wide v2, 0x3ff570a3d70a3d71L    # 1.34

    goto :goto_2

    :cond_9
    if-ne v1, v13, :cond_a

    const-wide v2, 0x40028f5c28f5c28fL    # 2.32

    goto :goto_2

    :cond_a
    const/16 v2, 0xc

    if-ne v1, v2, :cond_b

    const-wide v2, 0x3ffa666666666666L    # 1.65

    goto :goto_2

    :cond_b
    const-wide/high16 v2, 0x4002000000000000L    # 2.25

    .line 105
    :goto_2
    iget-wide v9, v8, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    invoke-virtual/range {p0 .. p1}, Lapp/soundatlas/mobile/Engine;->bedPower(Lapp/soundatlas/mobile/Scene$Src;)D

    move-result-wide v11

    mul-double/2addr v9, v11

    mul-double/2addr v9, v2

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Engine;->wnd()D

    move-result-wide v2

    mul-double/2addr v9, v2

    iget-wide v2, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    const-wide v11, 0x40b3ec0000000000L    # 5100.0

    div-double/2addr v2, v11

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    add-double/2addr v2, v11

    div-double v11, v9, v2

    .line 106
    iget-wide v2, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    if-ne v1, v14, :cond_c

    const/16 v1, 0x4d8

    goto :goto_3

    :cond_c
    if-ne v1, v15, :cond_d

    const/16 v1, 0x38e

    goto :goto_3

    :cond_d
    const/16 v9, 0xc

    if-ne v1, v9, :cond_e

    const/16 v1, 0x125c

    goto :goto_3

    :cond_e
    const/16 v9, 0xb

    if-ne v1, v9, :cond_f

    const/16 v1, 0xa8c

    goto :goto_3

    :cond_f
    const/16 v7, 0xa

    if-ne v1, v7, :cond_10

    const/16 v1, 0x834

    goto :goto_3

    :cond_10
    const/16 v7, 0xe

    if-ne v1, v7, :cond_11

    const/16 v1, 0x5b4

    goto :goto_3

    :cond_11
    const/16 v1, 0x42e

    :goto_3
    int-to-double v9, v1

    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    int-to-double v13, v1

    const-wide v15, 0x3fcae147ae147ae1L    # 0.21

    mul-double/2addr v13, v15

    const-wide v15, 0x3fea3d70a3d70a3dL    # 0.82

    add-double/2addr v13, v15

    mul-double/2addr v9, v13

    invoke-virtual {v0, v2, v3, v9, v10}, Lapp/soundatlas/mobile/Engine;->color(DD)D

    move-result-wide v13

    .line 107
    iget v2, v8, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget-wide v9, v8, Lapp/soundatlas/mobile/Scene$Src;->x:D

    iget-wide v7, v8, Lapp/soundatlas/mobile/Scene$Src;->y:D

    const-wide/high16 v15, 0x3fd0000000000000L    # 0.25

    mul-double v0, v23, v15

    move v15, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v17

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v19

    move-wide v0, v2

    move v2, v15

    const-wide v15, 0x3fb999999999999aL    # 0.1

    move-wide v0, v9

    move-wide v9, v7

    move-wide v7, v0

    move-object/from16 v0, p0

    move-object v1, v4

    move-wide/from16 v3, p2

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    const-wide v1, 0x3fcc28f5c28f5c29L    # 0.22

    mul-double v1, v1, v23

    const-wide v3, 0x400599999999999aL    # 2.7

    .line 108
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    sub-double v23, v23, v1

    const-wide v1, -0x403f5c28f5c28f5cL    # -0.13

    const-wide v3, 0x3fcd70a3d70a3d71L    # 0.23

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v0

    add-double v0, v23, v0

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method bedPower(Lapp/soundatlas/mobile/Scene$Src;)D
    .locals 13

    .line 94
    iget-wide v0, p1, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-wide v2, p1, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    div-double/2addr v0, v2

    iget p0, p1, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x1

    if-ne p0, v2, :cond_0

    const-wide v2, 0x3ff428f5c28f5c29L    # 1.26

    sub-double/2addr v2, v0

    const-wide v0, 0x4003333333333333L    # 2.4

    mul-double v4, v2, v0

    const-wide/16 v6, 0x0

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v4 .. v9}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v0

    iget p0, p1, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    int-to-double p0, p0

    const-wide v2, 0x3fd147ae147ae148L    # 0.27

    mul-double/2addr p0, v2

    const-wide v2, 0x3fe7ae147ae147aeL    # 0.74

    :goto_0
    add-double/2addr p0, v2

    mul-double/2addr v0, p0

    return-wide v0

    .line 95
    :cond_0
    iget p0, p1, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x6

    const-wide v3, 0x3fcc28f5c28f5c29L    # 0.22

    if-lt p0, v2, :cond_1

    const-wide v5, 0x3ff3d70a3d70a3d7L    # 1.24

    sub-double v7, v5, v0

    const-wide/16 v9, 0x0

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v7 .. v12}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v0

    const-wide v5, 0x3ff35c28f5c28f5cL    # 1.21

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget p0, p1, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    int-to-double p0, p0

    mul-double/2addr p0, v3

    const-wide/high16 v2, 0x3fe8000000000000L    # 0.75

    goto :goto_0

    .line 96
    :cond_1
    iget p0, p1, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x3

    if-ne p0, v2, :cond_2

    const-wide v5, 0x3fea8f5c28f5c28fL    # 0.83

    mul-double/2addr v0, v5

    const-wide v5, 0x3ff28f5c28f5c28fL    # 1.16

    sub-double v7, v5, v0

    const-wide/16 v9, 0x0

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v7 .. v12}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v0

    const-wide v5, 0x3ff4cccccccccccdL    # 1.3

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget p0, p1, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    int-to-double p0, p0

    mul-double/2addr p0, v3

    const-wide v2, 0x3fe3333333333333L    # 0.6

    goto :goto_0

    :cond_2
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double v4, v2, v0

    const-wide/16 v6, 0x0

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    .line 97
    invoke-static/range {v4 .. v9}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v0

    const-wide v2, 0x3ff8cccccccccccdL    # 1.55

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget p0, p1, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    int-to-double p0, p0

    const-wide v2, 0x3fc851eb851eb852L    # 0.19

    mul-double/2addr p0, v2

    const-wide v2, 0x3fec7ae147ae147bL    # 0.89

    goto :goto_0
.end method

.method chorus(D)V
    .locals 11

    .line 86
    iget-object v0, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v0, v0, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    :goto_0
    const/16 v3, 0x18

    if-lt v2, v3, :cond_1

    move-object v5, v1

    goto :goto_1

    .line 87
    :cond_1
    iget-object v3, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v3, v3, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    iget-object v4, p0, Lapp/soundatlas/mobile/Engine;->random:Ljava/util/Random;

    iget-object v5, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v5, v5, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v5, v5

    invoke-virtual {v4, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    aget-object v3, v3, v4

    iget v4, v3, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget v5, p0, Lapp/soundatlas/mobile/Engine;->prevGroup:I

    if-eq v4, v5, :cond_6

    iget-wide v4, v3, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-object v6, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v6, v6, Lapp/soundatlas/mobile/Scene;->safe:I

    int-to-double v6, v6

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_6

    iget-wide v4, v3, Lapp/soundatlas/mobile/Scene$Src;->d:D

    const-wide v6, 0x4095e00000000000L    # 1400.0

    cmpg-double v1, v4, v6

    if-gez v1, :cond_5

    move-object v5, v3

    :goto_1
    if-nez v5, :cond_2

    :goto_2
    return-void

    .line 88
    :cond_2
    iget v1, v5, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iput v1, p0, Lapp/soundatlas/mobile/Engine;->prevGroup:I

    const-wide v1, 0x3fc3333333333333L    # 0.15

    add-double v7, p1, v1

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    const/4 v6, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v10}, Lapp/soundatlas/mobile/Engine;->gull(Lapp/soundatlas/mobile/Scene$Src;IDD)D

    const-wide v1, 0x3fe4cccccccccccdL    # 0.65

    const-wide v6, 0x3ff2e147ae147ae1L    # 1.18

    invoke-virtual {v4, v1, v2, v6, v7}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v1

    add-double/2addr v1, p1

    move-wide v7, v1

    .line 89
    :goto_3
    iget p0, v5, Lapp/soundatlas/mobile/Scene$Src;->n:I

    add-int/lit8 p0, p0, -0x1

    const-wide/high16 v1, 0x4018000000000000L    # 6.0

    const-wide/high16 v9, 0x4026000000000000L    # 11.0

    invoke-virtual {v4, v1, v2, v9, v10}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    if-lt v0, p0, :cond_4

    .line 90
    iget p0, v5, Lapp/soundatlas/mobile/Scene$Src;->n:I

    const/4 v0, 0x4

    if-lt p0, v0, :cond_3

    const-wide v0, 0x3ff3333333333333L    # 1.2

    const-wide v2, 0x4001333333333333L    # 2.15

    invoke-virtual {v4, v0, v1, v2, v3}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v0

    add-double v7, p1, v0

    const-wide v9, 0x3fea3d70a3d70a3dL    # 0.82

    const/4 v6, 0x2

    invoke-virtual/range {v4 .. v10}, Lapp/soundatlas/mobile/Engine;->gull(Lapp/soundatlas/mobile/Scene$Src;IDD)D

    .line 91
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u9e25\u7fa4\u63a5\u53eb \u00b7 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, v5, Lapp/soundatlas/mobile/Scene$Src;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v4, Lapp/soundatlas/mobile/Engine;->hint:Ljava/lang/String;

    return-void

    :cond_4
    const-wide v1, 0x3fe3d70a3d70a3d7L    # 0.62

    const-wide v9, 0x3fee147ae147ae14L    # 0.94

    .line 89
    invoke-virtual {v4, v1, v2, v9, v10}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v9

    const/4 v6, 0x1

    invoke-virtual/range {v4 .. v10}, Lapp/soundatlas/mobile/Engine;->gull(Lapp/soundatlas/mobile/Scene$Src;IDD)D

    const-wide v1, 0x3fde147ae147ae14L    # 0.47

    const-wide v9, 0x3ff147ae147ae148L    # 1.08

    invoke-virtual {v4, v1, v2, v9, v10}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v1

    add-double/2addr v7, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_5
    move-object v4, p0

    move-object v1, v3

    goto :goto_4

    :cond_6
    move-object v4, p0

    :goto_4
    add-int/lit8 v2, v2, 0x1

    move-object p0, v4

    goto/16 :goto_0
.end method

.method color(DD)D
    .locals 2

    .line 42
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Engine;->wnd()D

    move-result-wide v0

    mul-double/2addr p3, v0

    const-wide v0, 0x40a1300000000000L    # 2200.0

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    add-double/2addr p1, v0

    div-double/2addr p3, p1

    const-wide p0, 0x4066800000000000L    # 180.0

    invoke-static {p0, p1, p3, p4}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method flight(D)V
    .locals 28

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    .line 54
    iget-object v3, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v3, v3, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v3, v3

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    iget-object v3, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v3, v3, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    iget-object v4, v0, Lapp/soundatlas/mobile/Engine;->random:Ljava/util/Random;

    iget-object v5, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v5, v5, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v5, v5

    invoke-virtual {v4, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    aget-object v3, v3, v4

    .line 55
    iget-wide v4, v0, Lapp/soundatlas/mobile/Engine;->flightEnd:D

    cmpg-double v4, v1, v4

    if-gez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v3, v1, v2}, Lapp/soundatlas/mobile/Engine;->pos(Lapp/soundatlas/mobile/Scene$Src;D)[D

    move-result-object v4

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/16 v7, 0x8

    if-lt v6, v7, :cond_2

    :goto_1
    return-void

    :cond_2
    const-wide/16 v7, 0x0

    const-wide v9, 0x401921fb54442d18L    # 6.283185307179586

    .line 56
    invoke-virtual {v0, v7, v8, v9, v10}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v7

    const-wide v9, 0x405b800000000000L    # 110.0

    const-wide v11, 0x4080400000000000L    # 520.0

    invoke-virtual {v0, v9, v10, v11, v12}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v9

    aget-wide v11, v4, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    mul-double/2addr v13, v9

    add-double/2addr v11, v13

    const/4 v13, 0x1

    aget-wide v14, v4, v13

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    mul-double/2addr v7, v9

    add-double/2addr v14, v7

    .line 57
    invoke-static {v14, v15}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v7

    move/from16 v16, v5

    move/from16 v17, v6

    invoke-static {v11, v12}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v5

    invoke-static {v7, v8, v5, v6}, Lapp/soundatlas/mobile/Scene;->cell(DD)I

    move-result v5

    if-gez v5, :cond_3

    goto :goto_2

    .line 58
    :cond_3
    aget-wide v5, v4, v16

    sub-double v7, v11, v5

    aget-wide v18, v4, v13

    sub-double v20, v14, v18

    mul-double/2addr v5, v7

    mul-double v18, v18, v20

    add-double v5, v5, v18

    neg-double v5, v5

    mul-double/2addr v9, v9

    div-double v22, v5, v9

    const-wide/16 v24, 0x0

    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v22 .. v27}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v5

    .line 59
    aget-wide v9, v4, v16

    mul-double/2addr v7, v5

    add-double/2addr v9, v7

    aget-wide v7, v4, v13

    mul-double v20, v20, v5

    add-double v7, v7, v20

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    iget-object v7, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v7, v7, Lapp/soundatlas/mobile/Scene;->safe:I

    add-int/lit8 v7, v7, 0x32

    int-to-double v7, v7

    cmpg-double v5, v5, v7

    if-gez v5, :cond_4

    :goto_2
    add-int/lit8 v6, v17, 0x1

    move/from16 v5, v16

    goto :goto_0

    .line 60
    :cond_4
    iget v3, v3, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iput v3, v0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    aget-wide v5, v4, v16

    iput-wide v5, v0, Lapp/soundatlas/mobile/Engine;->fx:D

    aget-wide v3, v4, v13

    iput-wide v3, v0, Lapp/soundatlas/mobile/Engine;->fy:D

    iput-wide v11, v0, Lapp/soundatlas/mobile/Engine;->tx:D

    iput-wide v14, v0, Lapp/soundatlas/mobile/Engine;->ty:D

    iput-wide v1, v0, Lapp/soundatlas/mobile/Engine;->flightFrom:D

    const-wide/high16 v3, 0x4030000000000000L    # 16.0

    const-wide v5, 0x4043800000000000L    # 39.0

    invoke-virtual {v0, v3, v4, v5, v6}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v3

    add-double/2addr v1, v3

    iput-wide v1, v0, Lapp/soundatlas/mobile/Engine;->flightEnd:D

    return-void
.end method

.method get([Lapp/soundatlas/mobile/Scene$Src;I)Lapp/soundatlas/mobile/Scene$Src;
    .locals 3

    .line 155
    array-length p0, p1

    const/4 v0, 0x0

    :goto_0
    if-lt v0, p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    aget-object v1, p1, v0

    iget v2, v1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    if-ne v2, p2, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method gull(Lapp/soundatlas/mobile/Scene$Src;IDD)D
    .locals 38

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-wide/from16 v2, p3

    .line 64
    invoke-virtual {v0, v8, v2, v3}, Lapp/soundatlas/mobile/Engine;->pos(Lapp/soundatlas/mobile/Scene$Src;D)[D

    move-result-object v1

    const/4 v9, 0x0

    aget-wide v4, v1, v9

    const-wide/high16 v6, -0x3fca000000000000L    # -22.0

    const-wide/high16 v10, 0x4036000000000000L    # 22.0

    invoke-virtual {v0, v6, v7, v10, v11}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v12

    add-double/2addr v12, v4

    const/16 v23, 0x1

    aget-wide v4, v1, v23

    invoke-virtual {v0, v6, v7, v10, v11}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v6

    add-double v10, v4, v6

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v14

    .line 65
    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->safe:I

    int-to-double v4, v1

    cmpg-double v1, v14, v4

    if-ltz v1, :cond_9

    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-boolean v1, v1, Lapp/soundatlas/mobile/Scene;->gull:Z

    if-eqz v1, :cond_9

    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v4, v1, Lapp/soundatlas/mobile/Scene;->gvol:D

    const-wide/16 v24, 0x0

    cmpg-double v1, v4, v24

    if-gtz v1, :cond_0

    goto/16 :goto_6

    :cond_0
    const/4 v1, 0x5

    .line 66
    new-array v4, v1, [D

    fill-array-data v4, :array_0

    aget-wide v4, v4, p2

    const/4 v6, 0x0

    const/4 v7, -0x1

    move v9, v1

    move/from16 v1, p2

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Engine;->pick(IDDLjava/lang/String;I)Lapp/soundatlas/mobile/Engine$Clip;

    move-result-object v4

    if-nez v4, :cond_1

    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    return-wide v0

    :cond_1
    const/4 v2, 0x2

    if-lt v1, v2, :cond_2

    move/from16 v16, v23

    goto :goto_0

    :cond_2
    const/16 v16, 0x0

    :goto_0
    const-wide v2, 0x3fef020c49ba5e35L    # 0.969

    const-wide v5, 0x3ff07ef9db22d0e5L    # 1.031

    .line 68
    invoke-virtual {v0, v2, v3, v5, v6}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v5

    .line 69
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v2, v2, Lapp/soundatlas/mobile/Scene;->gvol:D

    mul-double v2, v2, p5

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Engine;->wnd()D

    move-result-wide v17

    mul-double v2, v2, v17

    new-array v7, v9, [D

    fill-array-data v7, :array_1

    aget-wide v17, v7, v1

    mul-double v2, v2, v17

    const-wide v17, 0x407a400000000000L    # 420.0

    move-wide/from16 p5, v2

    div-double v2, v14, v17

    move-object v7, v4

    move-wide/from16 v17, v5

    const-wide v4, 0x3ff47ae147ae147bL    # 1.28

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double/2addr v2, v4

    div-double v2, p5, v2

    const-wide v4, 0x4075700000000000L    # 343.0

    div-double v4, v14, v4

    add-double v4, p3, v4

    const/4 v6, 0x4

    if-ne v1, v6, :cond_3

    const/16 v9, 0x56e

    goto :goto_1

    :cond_3
    const/16 v9, 0xbcc

    :goto_1
    move-object/from16 p5, v7

    int-to-double v6, v9

    .line 70
    invoke-virtual {v0, v14, v15, v6, v7}, Lapp/soundatlas/mobile/Engine;->color(DD)D

    move-result-wide v6

    move-wide/from16 v19, v10

    move-wide v9, v12

    move-wide v11, v2

    .line 71
    iget v2, v8, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget-object v3, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v0, v3, Lapp/soundatlas/mobile/Scene;->echo:D

    const-wide v21, 0x3fc1eb851eb851ecL    # 0.14

    mul-double v0, v0, v21

    if-eqz v16, :cond_4

    const-wide v21, 0x3fd851eb851eb852L    # 0.38

    goto :goto_2

    :cond_4
    const-wide v21, 0x3fb1eb851eb851ecL    # 0.07

    :goto_2
    if-eqz v16, :cond_5

    const-wide v26, 0x3ff199999999999aL    # 1.1

    goto :goto_3

    :cond_5
    const-wide v26, 0x3fc999999999999aL    # 0.2

    :goto_3
    move-wide v3, v4

    move-wide v15, v14

    move-wide v13, v6

    move-wide/from16 v5, v17

    move-wide/from16 v17, v21

    const-wide/16 v21, 0x0

    move-wide v7, v9

    move-wide/from16 v9, v19

    move-wide/from16 v19, v26

    move-wide/from16 v26, v15

    move-wide v15, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    move-wide/from16 v28, v7

    move-wide/from16 v30, v9

    move-wide/from16 v32, v11

    move-wide/from16 v34, v13

    .line 72
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v7, v2, Lapp/soundatlas/mobile/Scene;->echo:D

    const-wide v9, 0x3fa47ae147ae147bL    # 0.04

    cmpl-double v2, v7, v9

    if-lez v2, :cond_8

    move/from16 v2, p2

    const/4 v7, 0x4

    if-eq v2, v7, :cond_8

    const-wide v7, 0x40c25c0000000000L    # 9400.0

    div-double v14, v26, v7

    const-wide v7, 0x3fd7ae147ae147aeL    # 0.37

    .line 73
    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    const-wide v9, 0x3fb810624dd2f1aaL    # 0.094

    add-double/2addr v7, v9

    move-object/from16 v2, p1

    .line 74
    iget v9, v2, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    add-double/2addr v3, v7

    const-wide v7, 0x3fde147ae147ae14L    # 0.47

    mul-double v12, v28, v7

    cmpl-double v24, v30, v24

    if-lez v24, :cond_6

    const/16 v7, 0x55

    goto :goto_4

    :cond_6
    const/16 v7, -0x5f

    :goto_4
    int-to-double v7, v7

    add-double/2addr v7, v12

    const-wide v10, 0x3fe47ae147ae147bL    # 0.64

    mul-double v10, v10, v30

    iget-object v12, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v12, v12, Lapp/soundatlas/mobile/Scene;->echo:D

    mul-double v12, v12, v32

    const-wide v14, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v12, v14

    const-wide v14, 0x3fe3d70a3d70a3d7L    # 0.62

    mul-double v14, v14, v34

    move-object/from16 p5, v1

    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v0, v1, Lapp/soundatlas/mobile/Scene;->echo:D

    const-wide v16, 0x3fb999999999999aL    # 0.1

    mul-double v0, v0, v16

    const-wide v19, 0x3fe3d70a3d70a3d7L    # 0.62

    const-wide/16 v21, 0x0

    const-wide v17, 0x3fc3333333333333L    # 0.15

    move v2, v9

    move-wide v9, v10

    move-wide v11, v12

    move-wide v13, v14

    move-wide v15, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    move-object/from16 v2, p1

    .line 75
    iget v2, v2, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    const-wide v7, 0x3fcd70a3d70a3d71L    # 0.23

    add-double/2addr v3, v7

    const-wide v7, 0x3fe2e147ae147ae1L    # 0.59

    mul-double v12, v28, v7

    if-lez v24, :cond_7

    const/16 v7, 0x3e

    goto :goto_5

    :cond_7
    const/16 v7, -0x4b

    :goto_5
    int-to-double v7, v7

    sub-double v7, v12, v7

    const-wide v9, 0x3fdeb851eb851eb8L    # 0.48

    mul-double v11, v30, v9

    iget-object v13, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v13, v13, Lapp/soundatlas/mobile/Scene;->echo:D

    mul-double v13, v13, v32

    const-wide v15, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double/2addr v13, v15

    mul-double v9, v9, v34

    const-wide v19, 0x3fe6666666666666L    # 0.7

    const-wide/16 v21, 0x0

    const-wide/16 v15, 0x0

    const-wide v17, 0x3fcc28f5c28f5c29L    # 0.22

    move-wide/from16 v36, v13

    move-wide v13, v9

    move-wide v9, v11

    move-wide/from16 v11, v36

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    .line 77
    :cond_8
    iget v2, v0, Lapp/soundatlas/mobile/Engine;->calls:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lapp/soundatlas/mobile/Engine;->calls:I

    iget v0, v1, Lapp/soundatlas/mobile/Engine$Clip;->frames:I

    int-to-double v0, v0

    const-wide v2, 0x40d7700000000000L    # 24000.0

    div-double/2addr v0, v2

    div-double/2addr v0, v5

    return-wide v0

    :cond_9
    :goto_6
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    return-wide v0

    :array_0
    .array-data 8
        0x4032000000000000L    # 18.0
        0x403f000000000000L    # 31.0
        0x404d800000000000L    # 59.0
        0x4043000000000000L    # 38.0
        0x4033000000000000L    # 19.0
    .end array-data

    :array_1
    .array-data 8
        0x400ccccccccccccdL    # 3.6
        0x4006666666666666L    # 2.8
        0x4010666666666666L    # 4.1
        0x401c666666666666L    # 7.1
        0x4000cccccccccccdL    # 2.1
    .end array-data
.end method

.method load()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 23
    :goto_0
    sget-object v2, Lapp/soundatlas/mobile/Engine;->KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-lt v1, v2, :cond_5

    .line 24
    new-instance v2, Lorg/json/JSONArray;

    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v3, "bank.json"

    invoke-virtual {v1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    const v3, 0xf4240

    invoke-static {v1, v3}, Lapp/soundatlas/mobile/Scene;->txt(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move v1, v0

    .line 25
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v1, v3, :cond_1

    .line 33
    iget-object v0, p0, Lapp/soundatlas/mobile/Engine;->banks:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lapp/soundatlas/mobile/Engine;->banks:Ljava/util/ArrayList;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lapp/soundatlas/mobile/Engine;->banks:Ljava/util/ArrayList;

    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "\u5f55\u97f3\u52a0\u8f7d\u4e0d\u5b8c\u6574"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 26
    :cond_1
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    sget-object v4, Lapp/soundatlas/mobile/Engine;->KEYS:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v5, "kind"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    if-gez v4, :cond_2

    goto/16 :goto_4

    .line 27
    :cond_2
    iget-object v5, p0, Lapp/soundatlas/mobile/Engine;->ctx:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v6, "file"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    const v7, 0x4c4b40

    invoke-static {v5, v7}, Lapp/soundatlas/mobile/Scene;->read(Ljava/io/InputStream;I)[B

    move-result-object v5

    new-instance v7, Lapp/soundatlas/mobile/Engine$Clip;

    invoke-direct {v7}, Lapp/soundatlas/mobile/Engine$Clip;-><init>()V

    iput v1, v7, Lapp/soundatlas/mobile/Engine$Clip;->id:I

    array-length v8, v5

    div-int/lit8 v8, v8, 0x2

    iput v8, v7, Lapp/soundatlas/mobile/Engine$Clip;->frames:I

    const-string v8, "variant"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lapp/soundatlas/mobile/Engine$Clip;->variant:Ljava/lang/String;

    .line 28
    array-length v8, v5

    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v8

    iput-object v8, v7, Lapp/soundatlas/mobile/Engine$Clip;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, ".dpc"

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v3, v0

    move v6, v3

    .line 29
    :goto_2
    iget v8, v7, Lapp/soundatlas/mobile/Engine$Clip;->frames:I

    if-lt v3, v8, :cond_3

    .line 30
    iget-object v3, v7, Lapp/soundatlas/mobile/Engine$Clip;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    goto :goto_3

    .line 29
    :cond_3
    aget-byte v8, v5, v3

    and-int/lit16 v8, v8, 0xff

    iget v9, v7, Lapp/soundatlas/mobile/Engine$Clip;->frames:I

    add-int/2addr v9, v3

    aget-byte v9, v5, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    add-int/2addr v6, v8

    const v8, 0xffff

    and-int/2addr v6, v8

    iget-object v8, v7, Lapp/soundatlas/mobile/Engine$Clip;->data:Ljava/nio/ByteBuffer;

    int-to-short v9, v6

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 31
    :cond_4
    iget-object v3, v7, Lapp/soundatlas/mobile/Engine$Clip;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    :goto_3
    iget-object v3, p0, Lapp/soundatlas/mobile/Engine;->banks:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    .line 23
    :cond_5
    iget-object v2, p0, Lapp/soundatlas/mobile/Engine;->banks:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0
.end method

.method note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V
    .locals 12

    if-eqz p1, :cond_1

    const-wide v0, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpg-double v0, p11, v0

    if-gez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static/range {p1 .. p22}, Lapp/soundatlas/mobile/Waves;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    .line 44
    iget-object v0, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v0, v0, Lapp/soundatlas/mobile/Scene;->heading:D

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    mul-double v0, v0, p7

    iget-object v2, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v2, v2, Lapp/soundatlas/mobile/Scene;->heading:D

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double v2, v2, p9

    sub-double/2addr v0, v2

    const-wide v2, 0x3febd70a3d70a3d7L    # 0.87

    mul-double/2addr v0, v2

    .line 45
    invoke-static/range {p7 .. p10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    div-double/2addr v0, v2

    sub-double v2, v4, v0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    add-double/2addr v0, v4

    div-double/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 46
    iget-object v6, p1, Lapp/soundatlas/mobile/Engine$Clip;->data:Ljava/nio/ByteBuffer;

    iget p1, p1, Lapp/soundatlas/mobile/Engine$Clip;->frames:I

    move-wide/from16 v7, p5

    double-to-float v7, v7

    mul-double v2, v2, p11

    double-to-float v2, v2

    mul-double v0, v0, p11

    double-to-float v0, v0

    const-wide v8, -0x3fe6de04abbbd2e8L    # -6.283185307179586

    mul-double v8, v8, p13

    const-wide v10, 0x40e7700000000000L    # 48000.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    sub-double/2addr v4, v8

    double-to-float v1, v4

    mul-double v3, p11, p15

    double-to-float v3, v3

    move-wide/from16 v4, p17

    double-to-float v4, v4

    move-wide/from16 v8, p19

    double-to-float v5, v8

    move-wide/from16 v8, p21

    double-to-float v8, v8

    move/from16 p6, p1

    move/from16 p7, p2

    move-wide/from16 p8, p3

    move/from16 p12, v0

    move/from16 p13, v1

    move/from16 p11, v2

    move/from16 p14, v3

    move/from16 p15, v4

    move/from16 p16, v5

    move-object/from16 p5, v6

    move/from16 p10, v7

    move/from16 p17, v8

    invoke-static/range {p5 .. p17}, Lapp/soundatlas/mobile/Engine;->voice(Ljava/nio/ByteBuffer;IIDFFFFFFFF)I

    move-result p1

    if-nez p1, :cond_1

    iget p1, p0, Lapp/soundatlas/mobile/Engine;->voicesDropped:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lapp/soundatlas/mobile/Engine;->voicesDropped:I

    :cond_1
    :goto_0
    return-void
.end method

.method pick(IDDLjava/lang/String;I)Lapp/soundatlas/mobile/Engine$Clip;
    .locals 5

    .line 36
    iget-object v0, p0, Lapp/soundatlas/mobile/Engine;->banks:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    iget-object p0, p0, Lapp/soundatlas/mobile/Engine;->random:Ljava/util/Random;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    const/4 v0, 0x0

    .line 37
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_2

    if-eqz v1, :cond_1

    .line 39
    iput-wide p2, v1, Lapp/soundatlas/mobile/Engine$Clip;->last:D

    :cond_1
    return-object v1

    :cond_2
    add-int v2, p0, v0

    .line 37
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v2, v3

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/soundatlas/mobile/Engine$Clip;

    if-eqz p6, :cond_3

    iget-object v3, v2, Lapp/soundatlas/mobile/Engine$Clip;->variant:Ljava/lang/String;

    invoke-virtual {p6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_1

    .line 38
    :cond_3
    iget-wide v3, v2, Lapp/soundatlas/mobile/Engine$Clip;->last:D

    sub-double v3, p2, v3

    cmpl-double v3, v3, p4

    if-ltz v3, :cond_4

    iget v3, v2, Lapp/soundatlas/mobile/Engine$Clip;->id:I

    if-eq v3, p7, :cond_4

    iput-wide p2, v2, Lapp/soundatlas/mobile/Engine$Clip;->last:D

    return-object v2

    :cond_4
    const-wide/16 v3, 0x0

    cmpl-double v3, p4, v3

    if-nez v3, :cond_6

    if-eqz v1, :cond_5

    iget v3, v2, Lapp/soundatlas/mobile/Engine$Clip;->id:I

    if-eq v3, p7, :cond_6

    :cond_5
    move-object v1, v2

    :cond_6
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method port(Lapp/soundatlas/mobile/Scene$Src;D)V
    .locals 48

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    .line 111
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    const/16 v23, 0x1

    goto :goto_0

    :cond_0
    const/16 v23, 0x0

    :goto_0
    iget-wide v1, v8, Lapp/soundatlas/mobile/Scene$Src;->x:D

    iget-wide v5, v8, Lapp/soundatlas/mobile/Scene$Src;->y:D

    iget-boolean v7, v8, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    if-eqz v7, :cond_19

    iget-wide v9, v8, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    const-wide/16 v11, 0x0

    cmpg-double v7, v9, v11

    if-gtz v7, :cond_1

    goto/16 :goto_11

    :cond_1
    if-eqz v23, :cond_4

    .line 112
    iget-boolean v3, v8, Lapp/soundatlas/mobile/Scene$Src;->legacy:Z

    if-nez v3, :cond_2

    iget-object v3, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v13, v3, Lapp/soundatlas/mobile/Scene;->world:I

    iget v14, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    move-wide/from16 v20, v5

    iget-wide v4, v8, Lapp/soundatlas/mobile/Scene$Src;->lat:D

    iget-wide v9, v8, Lapp/soundatlas/mobile/Scene$Src;->lon:D

    const/16 v19, 0x0

    move-wide v15, v4

    move-wide/from16 v17, v9

    invoke-static/range {v13 .. v19}, Lapp/soundatlas/mobile/Scene;->valid(IIDDI)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_19

    goto :goto_1

    :cond_2
    move-wide/from16 v20, v5

    :goto_1
    iget-wide v3, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    const-wide v5, 0x4097700000000000L    # 1500.0

    cmpg-double v3, v3, v5

    if-ltz v3, :cond_19

    iget-wide v3, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-wide v5, v8, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    cmpl-double v3, v3, v5

    if-lez v3, :cond_3

    goto/16 :goto_11

    :cond_3
    move-wide/from16 v13, v20

    goto/16 :goto_4

    :cond_4
    move-wide/from16 v20, v5

    const/4 v4, 0x0

    :goto_2
    const/16 v9, 0x20

    if-lt v4, v9, :cond_5

    const/4 v3, 0x0

    goto/16 :goto_3

    :cond_5
    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    .line 115
    invoke-virtual {v0, v11, v12, v1, v2}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v1

    iget-wide v5, v8, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v11, v12, v9, v10}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    mul-double/2addr v5, v9

    const-wide v9, 0x3febd70a3d70a3d7L    # 0.87

    mul-double/2addr v5, v9

    iget-wide v9, v8, Lapp/soundatlas/mobile/Scene$Src;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    mul-double/2addr v13, v5

    add-double/2addr v9, v13

    iget-wide v13, v8, Lapp/soundatlas/mobile/Scene$Src;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double/2addr v1, v5

    add-double v5, v13, v1

    .line 116
    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->world:I

    invoke-static {v5, v6}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v13

    move v15, v4

    invoke-static {v9, v10}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v3

    invoke-static {v1, v13, v14, v3, v4}, Lapp/soundatlas/mobile/Scene;->water(IDD)Z

    move-result v1

    invoke-static {v9, v10, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    const-wide v13, 0x407a400000000000L    # 420.0

    cmpg-double v3, v3, v13

    if-ltz v3, :cond_18

    invoke-static {v5, v6}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v3

    invoke-static {v9, v10}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v13

    invoke-static {v3, v4, v13, v14}, Lapp/soundatlas/mobile/Scene;->cell(DD)I

    move-result v3

    if-gez v3, :cond_6

    goto/16 :goto_10

    .line 117
    :cond_6
    iget-object v3, v8, Lapp/soundatlas/mobile/Scene$Src;->surface:Ljava/lang/String;

    const-string v4, "sea"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    if-eqz v1, :cond_18

    :cond_7
    iget-object v3, v8, Lapp/soundatlas/mobile/Scene$Src;->surface:Ljava/lang/String;

    const-string v4, "land"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    if-eqz v1, :cond_8

    goto/16 :goto_10

    :cond_8
    move-wide v1, v9

    const/4 v3, 0x1

    :goto_3
    if-nez v3, :cond_9

    goto/16 :goto_11

    :cond_9
    move-wide v13, v5

    :goto_4
    move-wide v9, v1

    .line 120
    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    if-eqz v23, :cond_a

    const-wide/high16 v3, 0x4020000000000000L    # 8.0

    goto :goto_5

    :cond_a
    iget-object v3, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v3, v3, Lapp/soundatlas/mobile/Scene;->world:I

    invoke-static {v3, v9, v10, v13, v14}, Lapp/soundatlas/mobile/Scene;->elev(IDD)D

    move-result-wide v3

    const-wide v5, 0x4071800000000000L    # 280.0

    const-wide v11, 0x4083100000000000L    # 610.0

    invoke-virtual {v0, v5, v6, v11, v12}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v5

    add-double/2addr v3, v5

    :goto_5
    const-wide/high16 v11, 0x4039000000000000L    # 25.0

    sub-double/2addr v3, v11

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v18

    const-wide/16 v5, 0x0

    const/4 v7, 0x1

    const-wide/16 v26, 0x0

    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    const-wide/16 v32, 0x0

    :goto_6
    const/16 v15, 0x10

    if-le v7, v15, :cond_15

    if-eqz v23, :cond_b

    const/4 v3, 0x3

    .line 128
    new-array v3, v3, [D

    fill-array-data v3, :array_0

    iget v4, v8, Lapp/soundatlas/mobile/Scene$Src;->variant:I

    aget-wide v3, v3, v4

    goto :goto_7

    :cond_b
    const-wide v3, 0x4090400000000000L    # 1040.0

    .line 129
    :goto_7
    iget-wide v11, v8, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Engine;->wnd()D

    move-result-wide v15

    mul-double/2addr v11, v15

    if-eqz v23, :cond_c

    const-wide v15, 0x3fef5c28f5c28f5cL    # 0.98

    goto :goto_8

    :cond_c
    const-wide v15, 0x3ff7333333333333L    # 1.45

    :goto_8
    mul-double/2addr v11, v15

    const-wide v15, 0x40a5180000000000L    # 2700.0

    move-wide/from16 v20, v3

    div-double v3, v1, v15

    move-wide/from16 v34, v9

    const-wide v9, 0x3ff4f5c28f5c28f6L    # 1.31

    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    add-double v3, v3, v24

    div-double/2addr v11, v3

    if-eqz v23, :cond_d

    const/16 v3, 0x37

    goto :goto_9

    :cond_d
    const/16 v3, 0x5c

    :goto_9
    int-to-double v3, v3

    div-double v3, v5, v3

    add-double v3, v3, v24

    div-double/2addr v11, v3

    if-eqz v23, :cond_e

    .line 130
    iget-wide v3, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-wide v9, v8, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    div-double/2addr v3, v9

    sub-double v9, v24, v3

    const-wide v3, 0x4006666666666666L    # 2.8

    mul-double v36, v9, v3

    const-wide/16 v38, 0x0

    const-wide/high16 v40, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v36 .. v41}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v3

    mul-double/2addr v11, v3

    :cond_e
    const-wide/high16 v3, 0x4046000000000000L    # 44.0

    div-double v3, v26, v3

    const-wide v9, 0x3fec28f5c28f5c29L    # 0.88

    add-double/2addr v3, v9

    mul-double v3, v3, v20

    .line 131
    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/soundatlas/mobile/Engine;->color(DD)D

    move-result-wide v3

    const-wide/high16 v9, 0x4069000000000000L    # 200.0

    div-double/2addr v5, v9

    const-wide/high16 v24, 0x3ff0000000000000L    # 1.0

    add-double v5, v5, v24

    div-double v9, v3, v5

    if-eqz v23, :cond_f

    const/16 v3, 0x9

    goto :goto_a

    :cond_f
    const/4 v3, 0x6

    :goto_a
    if-eqz v23, :cond_10

    .line 132
    sget-object v4, Lapp/soundatlas/mobile/Engine;->TYPES:[Ljava/lang/String;

    iget v5, v8, Lapp/soundatlas/mobile/Scene$Src;->variant:I

    aget-object v4, v4, v5

    goto :goto_b

    :cond_10
    const/4 v4, 0x0

    :goto_b
    move-object v6, v4

    iget-object v4, v0, Lapp/soundatlas/mobile/Engine;->llast:[I

    iget v5, v8, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    add-int/lit8 v5, v5, -0x64

    aget v7, v4, v5

    const-wide/16 v4, 0x0

    move-wide/from16 v42, v1

    move v1, v3

    move-wide/from16 v2, p2

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Engine;->pick(IDDLjava/lang/String;I)Lapp/soundatlas/mobile/Engine$Clip;

    move-result-object v1

    if-nez v1, :cond_11

    goto/16 :goto_11

    .line 133
    :cond_11
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->llast:[I

    iget v3, v8, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    add-int/lit8 v3, v3, -0x64

    iget v4, v1, Lapp/soundatlas/mobile/Engine$Clip;->id:I

    aput v4, v2, v3

    const-wide v2, 0x3fee5e353f7ced91L    # 0.949

    const-wide v4, 0x3ff0b020c49ba5e3L    # 1.043

    invoke-virtual {v0, v2, v3, v4, v5}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v5

    const-wide v36, 0x4075333333333333L    # 339.2

    div-double v38, v18, v36

    add-double v3, p2, v38

    .line 134
    iget v2, v8, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget-object v7, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    move-object v15, v1

    iget-wide v0, v7, Lapp/soundatlas/mobile/Scene;->echo:D

    const-wide v16, 0x3fbeb851eb851eb8L    # 0.12

    mul-double v0, v0, v16

    if-eqz v23, :cond_12

    const-wide v16, 0x3fdccccccccccccdL    # 0.45

    move-wide/from16 v17, v16

    goto :goto_c

    :cond_12
    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    :goto_c
    const-wide v19, 0x3ff6666666666666L    # 1.4

    const-wide/16 v21, 0x0

    move-wide v7, v0

    move-object v1, v15

    move-wide v15, v7

    move-wide v7, v13

    move-wide v13, v9

    move-wide v9, v7

    move-object/from16 v0, p0

    move-wide/from16 v7, v34

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    move-wide/from16 v44, v3

    move-wide/from16 v40, v9

    move-wide/from16 v46, v11

    move-wide/from16 v24, v13

    .line 135
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v2, v2, Lapp/soundatlas/mobile/Scene;->echo:D

    const-wide v7, 0x3f947ae147ae147bL    # 0.02

    cmpl-double v2, v2, v7

    if-lez v2, :cond_13

    move-object/from16 v2, p1

    .line 136
    iget v3, v2, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    const-wide v7, 0x3fc1eb851eb851ecL    # 0.14

    add-double v7, v44, v7

    const-wide v9, 0x3fa47ae147ae147bL    # 0.04

    mul-double v26, v26, v9

    add-double v7, v7, v26

    const-wide v9, 0x3fe6147ae147ae14L    # 0.69

    mul-double v9, v9, v34

    const-wide/high16 v11, 0x405e000000000000L    # 120.0

    sub-double/2addr v9, v11

    const-wide v11, 0x3feb333333333333L    # 0.85

    mul-double v13, v40, v11

    const-wide v11, 0x4067c00000000000L    # 190.0

    add-double/2addr v13, v11

    iget-object v4, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v11, v4, Lapp/soundatlas/mobile/Scene;->echo:D

    mul-double v11, v11, v46

    const-wide v15, 0x3fd147ae147ae148L    # 0.27

    mul-double/2addr v11, v15

    const-wide v15, 0x3fe51eb851eb851fL    # 0.66

    mul-double v15, v15, v24

    const-wide/high16 v19, 0x3ff8000000000000L    # 1.5

    const-wide/16 v21, 0x0

    move v2, v3

    move-wide v3, v7

    move-wide v7, v9

    move-wide v9, v13

    move-wide v13, v15

    const-wide v15, 0x3fb47ae147ae147bL    # 0.08

    const-wide v17, 0x3fe999999999999aL    # 0.8

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    const-wide v2, 0x4046800000000000L    # 45.0

    cmpl-double v2, v28, v2

    if-lez v2, :cond_13

    move-wide/from16 v7, v30

    move-wide/from16 v9, v32

    .line 138
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    sub-double v11, v34, v7

    sub-double v13, v40, v9

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    add-double/2addr v2, v11

    sub-double v2, v2, v42

    div-double v2, v2, v36

    move-object/from16 v13, p1

    .line 139
    iget v4, v13, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    const-wide v11, 0x3fe3d70a3d70a3d7L    # 0.62

    invoke-static {v11, v12, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    add-double v2, v44, v2

    iget-object v11, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v11, v11, Lapp/soundatlas/mobile/Scene;->echo:D

    mul-double v11, v11, v46

    const-wide v13, 0x3fcc28f5c28f5c29L    # 0.22

    mul-double/2addr v11, v13

    const-wide v13, 0x3fe3333333333333L    # 0.6

    mul-double v13, v13, v24

    const-wide v19, 0x3ffe666666666666L    # 1.9

    const-wide/16 v21, 0x0

    const-wide/16 v15, 0x0

    const-wide v17, 0x3ff199999999999aL    # 1.1

    move-wide/from16 v30, v2

    move v2, v4

    move-wide/from16 v3, v30

    move-wide/from16 v30, v42

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    goto :goto_d

    :cond_13
    move-wide/from16 v30, v42

    .line 142
    :goto_d
    new-instance v1, Ljava/lang/StringBuilder;

    if-eqz v23, :cond_14

    const-string v2, "\u8239\u7b1b"

    goto :goto_e

    :cond_14
    const-string v2, "\u8fdc\u96f7"

    :goto_e
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v30 .. v31}, Lapp/soundatlas/mobile/Scene;->dstr(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v38 .. v39}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u79d2\u540e\u62b5\u8fbe"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lapp/soundatlas/mobile/Engine;->hint:Ljava/lang/String;

    return-void

    :cond_15
    move-wide/from16 v34, v9

    move-wide/from16 v40, v13

    move-wide/from16 v16, v30

    move-wide/from16 v9, v32

    move-wide/from16 v30, v1

    move-object v13, v8

    int-to-double v1, v7

    const-wide/high16 v14, 0x4031000000000000L    # 17.0

    div-double/2addr v1, v14

    mul-double v14, v34, v1

    move-wide/from16 v20, v11

    mul-double v11, v40, v1

    .line 122
    iget-object v8, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v8, v8, Lapp/soundatlas/mobile/Scene;->world:I

    invoke-static {v8, v14, v15, v11, v12}, Lapp/soundatlas/mobile/Scene;->elev(IDD)D

    move-result-wide v32

    .line 123
    iget-object v8, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v8, v8, Lapp/soundatlas/mobile/Scene;->world:I

    move-wide/from16 v36, v1

    invoke-static {v11, v12}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v1

    move-wide/from16 v38, v3

    invoke-static {v14, v15}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v3

    invoke-static {v8, v1, v2, v3, v4}, Lapp/soundatlas/mobile/Scene;->water(IDD)Z

    move-result v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    if-eqz v1, :cond_16

    add-double v26, v26, v3

    :cond_16
    mul-double v1, v38, v36

    add-double v1, v1, v20

    sub-double v1, v32, v1

    .line 124
    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    move-wide/from16 v1, v30

    .line 125
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v24

    div-double v24, v40, v24

    const-wide v30, 0x408c200000000000L    # 900.0

    mul-double v24, v24, v30

    sub-double v14, v14, v24

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v24

    div-double v24, v34, v24

    mul-double v24, v24, v30

    add-double v11, v11, v24

    iget-object v8, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v8, v8, Lapp/soundatlas/mobile/Scene;->world:I

    invoke-static {v8, v14, v15, v11, v12}, Lapp/soundatlas/mobile/Scene;->elev(IDD)D

    move-result-wide v24

    cmpl-double v8, v24, v28

    if-lez v8, :cond_17

    move-wide/from16 v32, v11

    move-wide/from16 v30, v14

    move-wide/from16 v28, v24

    goto :goto_f

    :cond_17
    move-wide/from16 v32, v9

    move-wide/from16 v30, v16

    :goto_f
    add-int/lit8 v7, v7, 0x1

    move-object v8, v13

    move-wide/from16 v11, v20

    move-wide/from16 v9, v34

    move-wide/from16 v3, v38

    move-wide/from16 v13, v40

    goto/16 :goto_6

    :cond_18
    :goto_10
    move-object v13, v8

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    add-int/lit8 v1, v15, 0x1

    move v4, v1

    move-wide v1, v9

    move-object v8, v13

    const-wide/16 v11, 0x0

    goto/16 :goto_2

    :cond_19
    :goto_11
    return-void

    nop

    :array_0
    .array-data 8
        0x4088600000000000L    # 780.0
        0x4090400000000000L    # 1040.0
        0x4095680000000000L    # 1370.0
    .end array-data
.end method

.method pos(Lapp/soundatlas/mobile/Scene$Src;D)[D
    .locals 11

    .line 49
    iget v0, p0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    iget v1, p1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eq v0, v1, :cond_0

    iget-wide p2, p1, Lapp/soundatlas/mobile/Scene$Src;->x:D

    iget-wide p0, p1, Lapp/soundatlas/mobile/Scene$Src;->y:D

    new-array v0, v4, [D

    aput-wide p2, v0, v3

    aput-wide p0, v0, v2

    return-object v0

    .line 50
    :cond_0
    iget-wide v0, p0, Lapp/soundatlas/mobile/Engine;->flightFrom:D

    sub-double/2addr p2, v0

    iget-wide v5, p0, Lapp/soundatlas/mobile/Engine;->flightEnd:D

    sub-double/2addr v5, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    div-double v5, p2, v0

    const-wide/16 v7, 0x0

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v5 .. v10}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide p1

    mul-double v0, p1, p1

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr p1, v5

    const-wide/high16 v5, 0x4008000000000000L    # 3.0

    sub-double/2addr v5, p1

    mul-double/2addr v0, v5

    .line 51
    iget-wide p1, p0, Lapp/soundatlas/mobile/Engine;->fx:D

    iget-wide v5, p0, Lapp/soundatlas/mobile/Engine;->tx:D

    sub-double/2addr v5, p1

    mul-double/2addr v5, v0

    add-double/2addr p1, v5

    iget-wide v5, p0, Lapp/soundatlas/mobile/Engine;->fy:D

    iget-wide v7, p0, Lapp/soundatlas/mobile/Engine;->ty:D

    sub-double/2addr v7, v5

    mul-double/2addr v7, v0

    add-double/2addr v5, v7

    new-array p0, v4, [D

    aput-wide p1, p0, v3

    aput-wide v5, p0, v2

    return-object p0
.end method

.method process(D)V
    .locals 18

    move-object/from16 v0, p0

    move-wide/from16 v7, p1

    .line 169
    invoke-virtual/range {p0 .. p2}, Lapp/soundatlas/mobile/Engine;->update(D)V

    .line 170
    :goto_0
    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->previews:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/16 v2, 0x64

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-nez v1, :cond_11

    .line 176
    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-boolean v1, v1, Lapp/soundatlas/mobile/Scene;->flock:Z

    if-eqz v1, :cond_0

    iget-wide v3, v0, Lapp/soundatlas/mobile/Engine;->nextFlight:D

    cmpl-double v1, v7, v3

    if-ltz v1, :cond_0

    invoke-virtual/range {p0 .. p2}, Lapp/soundatlas/mobile/Engine;->flight(D)V

    const-wide v3, 0x404c800000000000L    # 57.0

    const-wide v5, 0x4063400000000000L    # 154.0

    invoke-virtual {v0, v3, v4, v5, v6}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v3

    add-double/2addr v3, v7

    iput-wide v3, v0, Lapp/soundatlas/mobile/Engine;->nextFlight:D

    .line 177
    :cond_0
    iget v1, v0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    if-ltz v1, :cond_1

    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v1, v1, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    iget v3, v0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    invoke-virtual {v0, v1, v3}, Lapp/soundatlas/mobile/Engine;->get([Lapp/soundatlas/mobile/Scene$Src;I)Lapp/soundatlas/mobile/Scene$Src;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v1, v7, v8}, Lapp/soundatlas/mobile/Engine;->pos(Lapp/soundatlas/mobile/Scene$Src;D)[D

    move-result-object v1

    aget-wide v3, v1, v9

    iput-wide v3, v0, Lapp/soundatlas/mobile/Engine;->flockX:D

    aget-wide v3, v1, v10

    iput-wide v3, v0, Lapp/soundatlas/mobile/Engine;->flockY:D

    goto :goto_1

    :cond_1
    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    iput-wide v3, v0, Lapp/soundatlas/mobile/Engine;->flockX:D

    .line 178
    :cond_2
    :goto_1
    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-boolean v1, v1, Lapp/soundatlas/mobile/Scene;->gull:Z

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_8

    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v5, v1, Lapp/soundatlas/mobile/Scene;->gvol:D

    cmpl-double v1, v5, v3

    if-lez v1, :cond_8

    iget-wide v5, v0, Lapp/soundatlas/mobile/Engine;->waveAt:D

    cmpl-double v1, v7, v5

    if-ltz v1, :cond_5

    invoke-virtual/range {p0 .. p2}, Lapp/soundatlas/mobile/Engine;->chorus(D)V

    const-wide/high16 v5, 0x402c000000000000L    # 14.0

    const-wide/high16 v11, 0x403e000000000000L    # 30.0

    invoke-virtual {v0, v5, v6, v11, v12}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v5

    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->density:I

    if-ne v1, v10, :cond_3

    const-wide v11, 0x3fe4cccccccccccdL    # 0.65

    goto :goto_2

    :cond_3
    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->density:I

    const/4 v11, 0x2

    if-ne v1, v11, :cond_4

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    goto :goto_2

    :cond_4
    const-wide v11, 0x3ff47ae147ae147bL    # 1.28

    :goto_2
    div-double/2addr v5, v11

    add-double/2addr v5, v7

    iput-wide v5, v0, Lapp/soundatlas/mobile/Engine;->waveAt:D

    :cond_5
    move v1, v9

    :goto_3
    const/4 v5, 0x3

    if-lt v1, v5, :cond_6

    goto :goto_4

    .line 179
    :cond_6
    iget-object v5, v0, Lapp/soundatlas/mobile/Engine;->floor:[D

    aget-wide v5, v5, v1

    cmpl-double v5, v7, v5

    if-ltz v5, :cond_7

    invoke-virtual {v0, v7, v8, v1}, Lapp/soundatlas/mobile/Engine;->seabed(DI)V

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 180
    :cond_8
    :goto_4
    iget-object v1, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v5, v1, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v6, v5

    move v1, v9

    :goto_5
    if-lt v1, v6, :cond_9

    return-void

    :cond_9
    aget-object v11, v5, v1

    .line 181
    iget v12, v11, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    sub-int/2addr v12, v2

    iget-boolean v13, v11, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    if-eqz v13, :cond_10

    iget-wide v13, v11, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    cmpg-double v13, v13, v3

    if-lez v13, :cond_10

    iget-object v13, v0, Lapp/soundatlas/mobile/Engine;->due:[D

    aget-wide v13, v13, v12

    cmpg-double v13, v7, v13

    if-gez v13, :cond_a

    goto/16 :goto_9

    .line 182
    :cond_a
    iget v13, v11, Lapp/soundatlas/mobile/Scene$Src;->k:I

    invoke-static {v13}, Lapp/soundatlas/mobile/Scene;->event(I)Z

    move-result v13

    if-eqz v13, :cond_e

    .line 183
    iget-object v13, v0, Lapp/soundatlas/mobile/Engine;->used:[Z

    iget v14, v11, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    aget-boolean v13, v13, v14

    if-nez v13, :cond_d

    iget-object v13, v0, Lapp/soundatlas/mobile/Engine;->used:[Z

    iget v3, v11, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    aput-boolean v10, v13, v3

    iget-object v3, v0, Lapp/soundatlas/mobile/Engine;->due:[D

    iget v4, v11, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/16 v13, 0x9

    if-eq v4, v13, :cond_c

    iget v4, v11, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/16 v13, 0xb

    if-ne v4, v13, :cond_b

    goto :goto_6

    :cond_b
    const-wide v16, 0x40ac200000000000L    # 3600.0

    const-wide v14, 0x3fbeb851eb851eb8L    # 0.12

    move-object v13, v3

    const-wide v2, 0x3fd28f5c28f5c28fL    # 0.29

    invoke-virtual {v0, v14, v15, v2, v3}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v2

    mul-double v2, v2, v16

    iget-wide v14, v11, Lapp/soundatlas/mobile/Scene$Src;->freq:D

    div-double/2addr v2, v14

    goto :goto_7

    :cond_c
    :goto_6
    move-object v13, v3

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    const-wide/high16 v14, 0x4041000000000000L    # 34.0

    invoke-virtual {v0, v2, v3, v14, v15}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v2

    :goto_7
    add-double/2addr v2, v7

    aput-wide v2, v13, v12

    goto :goto_9

    :cond_d
    const-wide v16, 0x40ac200000000000L    # 3600.0

    const-wide v2, 0x3fb1eb851eb851ecL    # 0.07

    add-double/2addr v2, v7

    .line 184
    invoke-virtual {v0, v11, v2, v3}, Lapp/soundatlas/mobile/Engine;->single(Lapp/soundatlas/mobile/Scene$Src;D)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->due:[D

    const-wide v13, 0x3fe0a3d70a3d70a4L    # 0.52

    move-object v3, v5

    const-wide v4, 0x3ff599999999999aL    # 1.35

    invoke-virtual {v0, v13, v14, v4, v5}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v4

    mul-double v4, v4, v16

    iget-wide v13, v11, Lapp/soundatlas/mobile/Scene$Src;->freq:D

    div-double/2addr v4, v13

    add-double/2addr v4, v7

    aput-wide v4, v2, v12

    goto :goto_a

    :cond_e
    move-object v3, v5

    .line 185
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->due:[D

    invoke-virtual {v0, v11}, Lapp/soundatlas/mobile/Engine;->bedPower(Lapp/soundatlas/mobile/Scene$Src;)D

    move-result-wide v4

    const-wide v13, 0x3f70624dd2f1a9fcL    # 0.004

    cmpl-double v4, v4, v13

    if-lez v4, :cond_f

    const-wide v4, 0x3fa89374bc6a7efaL    # 0.048

    add-double/2addr v4, v7

    invoke-virtual {v0, v11, v4, v5, v9}, Lapp/soundatlas/mobile/Engine;->bed(Lapp/soundatlas/mobile/Scene$Src;DZ)D

    move-result-wide v4

    goto :goto_8

    :cond_f
    const-wide v4, 0x400199999999999aL    # 2.2

    :goto_8
    add-double/2addr v4, v7

    aput-wide v4, v2, v12

    goto :goto_a

    :cond_10
    :goto_9
    move-object v3, v5

    :goto_a
    add-int/lit8 v1, v1, 0x1

    move-object v5, v3

    const/16 v2, 0x64

    const-wide/16 v3, 0x0

    goto/16 :goto_5

    .line 171
    :cond_11
    aget v2, v1, v9

    const/16 v4, 0x64

    if-ge v2, v4, :cond_12

    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v2, v2, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    goto :goto_b

    :cond_12
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v2, v2, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    :goto_b
    aget v1, v1, v9

    invoke-virtual {v0, v2, v1}, Lapp/soundatlas/mobile/Engine;->get([Lapp/soundatlas/mobile/Scene$Src;I)Lapp/soundatlas/mobile/Scene$Src;

    move-result-object v1

    if-nez v1, :cond_13

    goto/16 :goto_0

    .line 172
    :cond_13
    iget v2, v1, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-nez v2, :cond_15

    iget v2, v1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iput v2, v0, Lapp/soundatlas/mobile/Engine;->prevGroup:I

    const-wide v2, 0x3fc3333333333333L    # 0.15

    add-double v3, v7, v2

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    const/4 v2, 0x0

    invoke-virtual/range {v0 .. v6}, Lapp/soundatlas/mobile/Engine;->gull(Lapp/soundatlas/mobile/Scene$Src;IDD)D

    :goto_c
    iget v0, v1, Lapp/soundatlas/mobile/Scene$Src;->n:I

    sub-int/2addr v0, v10

    const/4 v2, 0x5

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-lt v9, v0, :cond_14

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_14
    const-wide v2, 0x3fe999999999999aL    # 0.8

    add-double/2addr v2, v7

    int-to-double v4, v9

    const-wide v11, 0x3fe47ae147ae147bL    # 0.64

    mul-double/2addr v4, v11

    add-double v3, v2, v4

    const-wide v5, 0x3fea8f5c28f5c28fL    # 0.83

    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lapp/soundatlas/mobile/Engine;->gull(Lapp/soundatlas/mobile/Scene$Src;IDD)D

    add-int/lit8 v9, v9, 0x1

    goto :goto_c

    .line 173
    :cond_15
    iget v2, v1, Lapp/soundatlas/mobile/Scene$Src;->k:I

    invoke-static {v2}, Lapp/soundatlas/mobile/Scene;->event(I)Z

    move-result v2

    if-eqz v2, :cond_16

    iget v2, v1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-static {v2}, Lapp/soundatlas/mobile/Engine;->cut(I)V

    const-wide v2, 0x3fb999999999999aL    # 0.1

    add-double/2addr v2, v7

    invoke-virtual {v0, v1, v2, v3}, Lapp/soundatlas/mobile/Engine;->single(Lapp/soundatlas/mobile/Scene$Src;D)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->due:[D

    iget v3, v1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    const/16 v4, 0x64

    sub-int/2addr v3, v4

    iget-object v5, v0, Lapp/soundatlas/mobile/Engine;->due:[D

    iget v6, v1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    sub-int/2addr v6, v4

    aget-wide v4, v5, v6

    const-wide/high16 v11, 0x4043000000000000L    # 38.0

    add-double/2addr v11, v7

    invoke-static {v4, v5, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    aput-wide v4, v2, v3

    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->used:[Z

    iget v1, v1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    aput-boolean v10, v2, v1

    goto/16 :goto_0

    .line 174
    :cond_16
    iget v2, v1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-static {v2}, Lapp/soundatlas/mobile/Engine;->cut(I)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->due:[D

    iget v1, v1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    const/16 v4, 0x64

    sub-int/2addr v1, v4

    const-wide v3, 0x3fb70a3d70a3d70aL    # 0.09

    add-double/2addr v3, v7

    aput-wide v3, v2, v1

    goto/16 :goto_0
.end method

.method run(Ljava/lang/Runnable;)V
    .locals 18

    move-object/from16 v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 191
    :try_start_0
    invoke-virtual {v1}, Lapp/soundatlas/mobile/Engine;->load()V

    iget-boolean v0, v1, Lapp/soundatlas/mobile/Engine;->running:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 220
    iput-boolean v2, v1, Lapp/soundatlas/mobile/Engine;->running:Z

    invoke-interface/range {p1 .. p1}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_0
    const/16 v0, -0x10

    .line 192
    :try_start_1
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    const/16 v0, 0xc

    const/4 v4, 0x2

    const v5, 0xbb80

    .line 193
    invoke-static {v5, v0, v4}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v6

    if-lez v6, :cond_b

    .line 195
    new-instance v7, Landroid/media/AudioTrack$Builder;

    invoke-direct {v7}, Landroid/media/AudioTrack$Builder;-><init>()V

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/media/AudioTrack$Builder;->setPerformanceMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object v7

    .line 196
    new-instance v9, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v9}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v9, v8}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v9

    invoke-virtual {v9}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v7

    .line 197
    new-instance v9, Landroid/media/AudioFormat$Builder;

    invoke-direct {v9}, Landroid/media/AudioFormat$Builder;-><init>()V

    invoke-virtual {v9, v5}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    mul-int/lit8 v6, v6, 0x3

    .line 198
    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v3

    .line 199
    invoke-virtual {v3}, Landroid/media/AudioTrack;->getState()I

    move-result v0

    if-ne v0, v8, :cond_a

    .line 200
    invoke-static {v5}, Lapp/soundatlas/mobile/Engine;->reset(I)V

    iget-object v0, v1, Lapp/soundatlas/mobile/Engine;->llast:[I

    const/4 v5, -0x1

    invoke-static {v0, v5}, Ljava/util/Arrays;->fill([II)V

    iget-object v0, v1, Lapp/soundatlas/mobile/Engine;->floor:[D

    const-wide v5, 0x3ff8cccccccccccdL    # 1.55

    aput-wide v5, v0, v8

    const-wide v5, 0x400199999999999aL    # 2.2

    aput-wide v5, v0, v4

    const/16 v0, 0xf00

    .line 201
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 203
    const-string v5, "\u539f\u751f\u97f3\u9891 \u00b7 \u6b63\u5728\u8046\u542c"

    iput-object v5, v1, Lapp/soundatlas/mobile/Engine;->hint:Ljava/lang/String;

    move v7, v2

    const-wide/16 v9, 0x0

    .line 204
    :cond_1
    :goto_0
    iget-boolean v11, v1, Lapp/soundatlas/mobile/Engine;->running:Z

    if-nez v11, :cond_2

    goto :goto_1

    :cond_2
    long-to-double v11, v9

    const-wide v13, 0x40e7700000000000L    # 48000.0

    div-double/2addr v11, v13

    .line 205
    iput-wide v11, v1, Lapp/soundatlas/mobile/Engine;->seconds:D

    .line 206
    invoke-virtual {v1, v11, v12}, Lapp/soundatlas/mobile/Engine;->process(D)V

    iget-wide v13, v1, Lapp/soundatlas/mobile/Engine;->stopAt:D
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    cmpl-double v13, v11, v13

    if-ltz v13, :cond_3

    .line 220
    :goto_1
    iput-boolean v2, v1, Lapp/soundatlas/mobile/Engine;->running:Z

    if-eqz v3, :cond_c

    :try_start_2
    invoke-virtual {v3}, Landroid/media/AudioTrack;->pause()V

    invoke-virtual {v3}, Landroid/media/AudioTrack;->flush()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_4

    .line 207
    :cond_3
    :try_start_3
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v13, v1, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v13, v13, Lapp/soundatlas/mobile/Scene;->volume:D

    const-wide v15, 0x3fea8f5c28f5c28fL    # 0.83

    mul-double/2addr v13, v15

    iget v15, v1, Lapp/soundatlas/mobile/Engine;->focus:F

    const-wide/16 v16, 0x0

    float-to-double v5, v15

    mul-double/2addr v13, v5

    iget-wide v5, v1, Lapp/soundatlas/mobile/Engine;->stopAt:D

    sub-double/2addr v5, v11

    const-wide/high16 v11, 0x4032000000000000L    # 18.0

    div-double/2addr v5, v11

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    invoke-static {v11, v12, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    mul-double/2addr v13, v5

    double-to-float v5, v13

    const/16 v6, 0x3c0

    invoke-static {v4, v6, v5}, Lapp/soundatlas/mobile/Engine;->mix(Ljava/nio/ByteBuffer;IF)V

    invoke-static {v4}, Lapp/soundatlas/mobile/Waves;->meter(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 208
    const-string v5, "AudioTrack: "

    if-nez v7, :cond_6

    .line 209
    :try_start_4
    invoke-virtual {v3, v4, v0, v8}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    move-result v6

    if-ltz v6, :cond_5

    const-wide/16 v11, 0xf00

    cmp-long v6, v9, v11

    if-gez v6, :cond_4

    .line 211
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v6

    if-eqz v6, :cond_6

    :cond_4
    invoke-virtual {v3}, Landroid/media/AudioTrack;->play()V

    move v7, v8

    goto :goto_2

    .line 210
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 213
    :cond_6
    :goto_2
    iget-boolean v6, v1, Lapp/soundatlas/mobile/Engine;->running:Z

    if-eqz v6, :cond_9

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_3

    .line 214
    :cond_7
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    invoke-virtual {v3, v4, v6, v2}, Landroid/media/AudioTrack;->write(Ljava/nio/ByteBuffer;II)I

    move-result v6

    if-ltz v6, :cond_8

    if-nez v6, :cond_6

    const-wide/16 v11, 0x4

    .line 216
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_2

    .line 215
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    :goto_3
    const-wide/16 v5, 0x3c0

    add-long/2addr v9, v5

    const-wide/32 v5, 0xbb80

    .line 218
    rem-long v5, v9, v5

    cmp-long v5, v5, v16

    if-nez v5, :cond_1

    invoke-virtual {v3}, Landroid/media/AudioTrack;->getUnderrunCount()I

    move-result v5

    iput v5, v1, Lapp/soundatlas/mobile/Engine;->underruns:I

    goto/16 :goto_0

    .line 199
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "\u7cfb\u7edf\u97f3\u9891\u672a\u80fd\u542f\u52a8"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 194
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "\u8bbe\u5907\u4e0d\u53ef\u7528\u7684\u97f3\u9891\u683c\u5f0f"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_5

    :catch_0
    move-exception v0

    .line 220
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lapp/soundatlas/mobile/Engine;->error:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    iput-boolean v2, v1, Lapp/soundatlas/mobile/Engine;->running:Z

    if-eqz v3, :cond_c

    :try_start_6
    invoke-virtual {v3}, Landroid/media/AudioTrack;->pause()V

    invoke-virtual {v3}, Landroid/media/AudioTrack;->flush()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    :goto_4
    invoke-virtual {v3}, Landroid/media/AudioTrack;->release()V

    :cond_c
    invoke-interface/range {p1 .. p1}, Ljava/lang/Runnable;->run()V

    return-void

    :goto_5
    iput-boolean v2, v1, Lapp/soundatlas/mobile/Engine;->running:Z

    if-eqz v3, :cond_d

    :try_start_7
    invoke-virtual {v3}, Landroid/media/AudioTrack;->pause()V

    invoke-virtual {v3}, Landroid/media/AudioTrack;->flush()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    :catch_2
    invoke-virtual {v3}, Landroid/media/AudioTrack;->release()V

    :cond_d
    invoke-interface/range {p1 .. p1}, Ljava/lang/Runnable;->run()V

    throw v0
.end method

.method seabed(DI)V
    .locals 10

    .line 80
    iget-object v0, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v0, v0, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v0, v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lapp/soundatlas/mobile/Engine;->floor:[D

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    add-double/2addr p1, v0

    aput-wide p1, p0, p3

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xa

    if-lt v1, v2, :cond_1

    move-object v4, v0

    goto :goto_1

    .line 81
    :cond_1
    iget-object v2, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v2, v2, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    iget-object v3, p0, Lapp/soundatlas/mobile/Engine;->random:Ljava/util/Random;

    iget-object v4, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v4, v4, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v4, v4

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    aget-object v2, v2, v3

    iget-wide v3, v2, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-object v5, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget v5, v5, Lapp/soundatlas/mobile/Scene;->safe:I

    int-to-double v5, v5

    cmpl-double v3, v3, v5

    if-ltz v3, :cond_8

    iget-wide v3, v2, Lapp/soundatlas/mobile/Scene$Src;->d:D

    const-wide v5, 0x4083100000000000L    # 610.0

    cmpl-double v0, v3, v5

    if-ltz v0, :cond_7

    move-object v4, v2

    :goto_1
    const/4 v0, 0x2

    if-nez v4, :cond_2

    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    move-object v3, p0

    goto :goto_5

    :cond_2
    if-ne p3, v0, :cond_3

    const/4 v1, 0x4

    goto :goto_2

    :cond_3
    const/4 v1, 0x3

    :goto_2
    move v5, v1

    const-wide v1, 0x3fa47ae147ae147bL    # 0.04

    add-double v6, p1, v1

    if-nez p3, :cond_4

    const-wide v1, 0x3fe851eb851eb852L    # 0.76

    :goto_3
    move-object v3, p0

    move-wide v8, v1

    goto :goto_4

    :cond_4
    const/4 v1, 0x1

    if-ne p3, v1, :cond_5

    const-wide v1, 0x3fe3d70a3d70a3d7L    # 0.62

    goto :goto_3

    :cond_5
    const-wide v1, 0x3fe8f5c28f5c28f6L    # 0.78

    goto :goto_3

    .line 82
    :goto_4
    invoke-virtual/range {v3 .. v9}, Lapp/soundatlas/mobile/Engine;->gull(Lapp/soundatlas/mobile/Scene$Src;IDD)D

    move-result-wide v1

    .line 83
    :goto_5
    iget-object p0, v3, Lapp/soundatlas/mobile/Engine;->floor:[D

    if-ne p3, v0, :cond_6

    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    const-wide v4, 0x401ecccccccccccdL    # 7.7

    invoke-virtual {v3, v0, v1, v4, v5}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v0

    goto :goto_6

    :cond_6
    const-wide/high16 v4, 0x4002000000000000L    # 2.25

    sub-double/2addr v1, v4

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v3, v4, v5, v6, v7}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v3

    add-double/2addr v1, v3

    const-wide v3, 0x400599999999999aL    # 2.7

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    :goto_6
    add-double/2addr p1, v0

    aput-wide p1, p0, p3

    return-void

    :cond_7
    move-object v0, v2

    :cond_8
    move-object v3, p0

    add-int/lit8 v1, v1, 0x1

    move-object p0, v3

    goto/16 :goto_0
.end method

.method single(Lapp/soundatlas/mobile/Scene$Src;D)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    .line 145
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_7

    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    goto/16 :goto_3

    .line 146
    :cond_0
    iget-boolean v1, v8, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    if-eqz v1, :cond_6

    iget-wide v1, v8, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    const-wide/16 v3, 0x0

    cmpg-double v1, v1, v3

    if-lez v1, :cond_6

    iget-wide v1, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-wide v3, v8, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    cmpl-double v1, v1, v3

    if-lez v1, :cond_1

    goto/16 :goto_2

    .line 147
    :cond_1
    iget v1, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/16 v2, 0x9

    const/16 v9, 0xd

    if-ne v1, v2, :cond_2

    move v1, v9

    goto :goto_0

    :cond_2
    const/16 v1, 0xf

    :goto_0
    iget v2, v8, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    add-int/lit8 v10, v2, -0x64

    .line 148
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->llast:[I

    aget v7, v2, v10

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-wide/from16 v2, p2

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Engine;->pick(IDDLjava/lang/String;I)Lapp/soundatlas/mobile/Engine$Clip;

    move-result-object v4

    if-nez v4, :cond_3

    goto/16 :goto_2

    :cond_3
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->llast:[I

    iget v3, v4, Lapp/soundatlas/mobile/Engine$Clip;->id:I

    aput v3, v2, v10

    .line 149
    iget-wide v2, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    const-wide v5, 0x4075333333333333L    # 339.2

    div-double/2addr v2, v5

    add-double v2, p2, v2

    const-wide v5, 0x3fee147ae147ae14L    # 0.94

    const-wide v10, 0x3ff0f5c28f5c28f6L    # 1.06

    invoke-virtual {v0, v5, v6, v10, v11}, Lapp/soundatlas/mobile/Engine;->u(DD)D

    move-result-wide v5

    iget-wide v10, v8, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Engine;->wnd()D

    move-result-wide v12

    mul-double/2addr v10, v12

    iget-wide v12, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    const-wide v14, 0x408f400000000000L    # 1000.0

    div-double/2addr v12, v14

    const-wide v14, 0x3ff451eb851eb852L    # 1.27

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v12

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    add-double/2addr v12, v14

    div-double/2addr v10, v12

    const-wide v12, 0x4000cccccccccccdL    # 2.1

    mul-double v11, v10, v12

    iget-wide v13, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    if-ne v1, v9, :cond_4

    const/16 v1, 0xe42

    goto :goto_1

    :cond_4
    const/16 v1, 0x898

    :goto_1
    int-to-double v9, v1

    invoke-virtual {v0, v13, v14, v9, v10}, Lapp/soundatlas/mobile/Engine;->color(DD)D

    move-result-wide v13

    move-object v1, v4

    move-wide v3, v2

    .line 150
    iget v2, v8, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget-wide v9, v8, Lapp/soundatlas/mobile/Scene$Src;->x:D

    move-wide v15, v9

    iget-wide v9, v8, Lapp/soundatlas/mobile/Scene$Src;->y:D

    iget-object v7, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    move-object/from16 p2, v1

    iget-wide v0, v7, Lapp/soundatlas/mobile/Scene;->echo:D

    const-wide v17, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double v0, v0, v17

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    const-wide/16 v21, 0x0

    const-wide v17, 0x3fdccccccccccccdL    # 0.45

    move-wide v7, v15

    move-wide v15, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    .line 151
    iget-object v2, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v7, v2, Lapp/soundatlas/mobile/Scene;->echo:D

    const-wide v9, 0x3fa47ae147ae147bL    # 0.04

    cmpl-double v2, v7, v9

    if-lez v2, :cond_5

    move-object/from16 v2, p1

    iget v7, v2, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    const-wide v8, 0x3fcc28f5c28f5c29L    # 0.22

    add-double/2addr v3, v8

    iget-wide v8, v2, Lapp/soundatlas/mobile/Scene$Src;->x:D

    const-wide v15, 0x3fdd70a3d70a3d71L    # 0.46

    mul-double/2addr v8, v15

    const-wide v15, 0x4057c00000000000L    # 95.0

    sub-double/2addr v8, v15

    move-wide/from16 p2, v3

    iget-wide v3, v2, Lapp/soundatlas/mobile/Scene$Src;->y:D

    const-wide v15, 0x3fe28f5c28f5c28fL    # 0.58

    mul-double/2addr v3, v15

    iget-object v10, v0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    move-object v15, v1

    iget-wide v0, v10, Lapp/soundatlas/mobile/Scene;->echo:D

    mul-double/2addr v11, v0

    const-wide v0, 0x3fceb851eb851eb8L    # 0.24

    mul-double/2addr v11, v0

    const-wide v0, 0x3fe570a3d70a3d71L    # 0.67

    mul-double/2addr v13, v0

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    const-wide/16 v21, 0x0

    move-object v1, v15

    const-wide v15, 0x3fbeb851eb851eb8L    # 0.12

    const-wide v17, 0x3fe4cccccccccccdL    # 0.65

    move-object/from16 v0, p0

    move v2, v7

    move-wide v7, v8

    move-wide v9, v3

    move-wide/from16 v3, p2

    invoke-virtual/range {v0 .. v22}, Lapp/soundatlas/mobile/Engine;->note(Lapp/soundatlas/mobile/Engine$Clip;IDDDDDDDDDD)V

    .line 152
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lapp/soundatlas/mobile/Scene;->N:[Ljava/lang/String;

    move-object/from16 v8, p1

    iget v3, v8, Lapp/soundatlas/mobile/Scene$Src;->k:I

    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v8, Lapp/soundatlas/mobile/Scene$Src;->d:D

    invoke-static {v2, v3}, Lapp/soundatlas/mobile/Scene;->dstr(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lapp/soundatlas/mobile/Engine;->hint:Ljava/lang/String;

    :cond_6
    :goto_2
    return-void

    .line 145
    :cond_7
    :goto_3
    invoke-virtual/range {p0 .. p3}, Lapp/soundatlas/mobile/Engine;->port(Lapp/soundatlas/mobile/Scene$Src;D)V

    return-void
.end method

.method u(DD)D
    .locals 2

    sub-double/2addr p3, p1

    .line 21
    iget-object p0, p0, Lapp/soundatlas/mobile/Engine;->random:Ljava/util/Random;

    invoke-virtual {p0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    mul-double/2addr p3, v0

    add-double/2addr p1, p3

    return-wide p1
.end method

.method update(D)V
    .locals 11

    .line 158
    iget-object v0, p0, Lapp/soundatlas/mobile/Engine;->newScene:Lapp/soundatlas/mobile/Scene;

    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    if-ne v1, v0, :cond_0

    return-void

    :cond_0
    if-eqz v1, :cond_1

    .line 159
    iget v1, v1, Lapp/soundatlas/mobile/Scene;->timer:I

    iget v2, v0, Lapp/soundatlas/mobile/Scene;->timer:I

    if-eq v1, v2, :cond_3

    :cond_1
    iget v1, v0, Lapp/soundatlas/mobile/Scene;->timer:I

    if-nez v1, :cond_2

    const-wide/high16 v1, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    goto :goto_0

    :cond_2
    iget v1, v0, Lapp/soundatlas/mobile/Scene;->timer:I

    int-to-double v1, v1

    const-wide/high16 v3, 0x404e000000000000L    # 60.0

    mul-double/2addr v1, v3

    add-double/2addr v1, p1

    :goto_0
    iput-wide v1, p0, Lapp/soundatlas/mobile/Engine;->stopAt:D

    .line 160
    :cond_3
    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    if-eqz v1, :cond_d

    .line 161
    iget v1, v1, Lapp/soundatlas/mobile/Scene;->world:I

    iget v2, v0, Lapp/soundatlas/mobile/Scene;->world:I

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_6

    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v1, v1, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v2, v1

    move v5, v4

    :goto_1
    if-lt v5, v2, :cond_5

    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v6, v1, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v7, v6

    move v1, v4

    :goto_2
    if-lt v1, v7, :cond_4

    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->used:[Z

    invoke-static {v1, v4}, Ljava/util/Arrays;->fill([ZZ)V

    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->due:[D

    const-wide v5, 0x3fb47ae147ae147bL    # 0.08

    add-double/2addr v5, p1

    invoke-static {v1, v5, v6}, Ljava/util/Arrays;->fill([DD)V

    iput v3, p0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    const-wide/high16 v1, 0x4014000000000000L    # 5.0

    add-double/2addr v1, p1

    iput-wide v1, p0, Lapp/soundatlas/mobile/Engine;->waveAt:D

    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->floor:[D

    const-wide v5, 0x3fc3333333333333L    # 0.15

    add-double/2addr v5, p1

    invoke-static {v1, v5, v6}, Ljava/util/Arrays;->fill([DD)V

    goto :goto_3

    :cond_4
    aget-object v2, v6, v1

    iget v2, v2, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-static {v2}, Lapp/soundatlas/mobile/Engine;->cut(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    aget-object v6, v1, v5

    iget v6, v6, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-static {v6}, Lapp/soundatlas/mobile/Engine;->cut(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 162
    :cond_6
    :goto_3
    iget-object v1, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v1, v1, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v2, v1

    move v5, v4

    :goto_4
    if-lt v5, v2, :cond_a

    .line 163
    iget-object p1, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v6, p1, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v7, v6

    :goto_5
    if-lt v4, v7, :cond_7

    .line 164
    iget-boolean p1, v0, Lapp/soundatlas/mobile/Scene;->flock:Z

    if-nez p1, :cond_d

    iput v3, p0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    goto/16 :goto_6

    .line 163
    :cond_7
    aget-object p1, v6, v4

    iget-object p2, v0, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    iget v1, p1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-virtual {p0, p2, v1}, Lapp/soundatlas/mobile/Engine;->get([Lapp/soundatlas/mobile/Scene$Src;I)Lapp/soundatlas/mobile/Scene$Src;

    move-result-object p2

    if-eqz p2, :cond_8

    iget-wide v1, p2, Lapp/soundatlas/mobile/Scene$Src;->lat:D

    iget-wide v8, p1, Lapp/soundatlas/mobile/Scene$Src;->lat:D

    cmpl-double v1, v1, v8

    if-nez v1, :cond_8

    iget-wide v1, p2, Lapp/soundatlas/mobile/Scene$Src;->lon:D

    iget-wide v8, p1, Lapp/soundatlas/mobile/Scene$Src;->lon:D

    cmpl-double v1, v1, v8

    if-nez v1, :cond_8

    iget v1, p1, Lapp/soundatlas/mobile/Scene$Src;->n:I

    iget v2, p2, Lapp/soundatlas/mobile/Scene$Src;->n:I

    if-ne v1, v2, :cond_8

    iget-wide v1, p2, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget p2, v0, Lapp/soundatlas/mobile/Scene;->safe:I

    int-to-double v8, p2

    cmpg-double p2, v1, v8

    if-ltz p2, :cond_8

    iget-boolean p2, v0, Lapp/soundatlas/mobile/Scene;->gull:Z

    if-eqz p2, :cond_8

    iget-wide v1, v0, Lapp/soundatlas/mobile/Scene;->gvol:D

    const-wide/16 v8, 0x0

    cmpl-double p2, v1, v8

    if-nez p2, :cond_9

    :cond_8
    iget p2, p1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-static {p2}, Lapp/soundatlas/mobile/Engine;->cut(I)V

    iget p2, p0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    iget p1, p1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    if-ne p2, p1, :cond_9

    iput v3, p0, Lapp/soundatlas/mobile/Engine;->flockTag:I

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 162
    :cond_a
    aget-object v6, v1, v5

    iget-object v7, v0, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    iget v8, v6, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-virtual {p0, v7, v8}, Lapp/soundatlas/mobile/Engine;->get([Lapp/soundatlas/mobile/Scene$Src;I)Lapp/soundatlas/mobile/Scene$Src;

    move-result-object v7

    if-eqz v7, :cond_b

    invoke-static {v6, v7}, Lapp/soundatlas/mobile/Engine;->same(Lapp/soundatlas/mobile/Scene$Src;Lapp/soundatlas/mobile/Scene$Src;)Z

    move-result v7

    if-eqz v7, :cond_b

    iget-object v7, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v7, v7, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    iget-object v8, v0, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    iget-object v7, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-wide v7, v7, Lapp/soundatlas/mobile/Scene;->heading:D

    iget-wide v9, v0, Lapp/soundatlas/mobile/Scene;->heading:D

    cmpl-double v7, v7, v9

    if-eqz v7, :cond_c

    :cond_b
    iget v7, v6, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-static {v7}, Lapp/soundatlas/mobile/Engine;->cut(I)V

    iget-object v7, p0, Lapp/soundatlas/mobile/Engine;->due:[D

    iget v8, v6, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    add-int/lit8 v8, v8, -0x64

    const-wide v9, 0x3fb851eb851eb852L    # 0.095

    add-double/2addr v9, p1

    aput-wide v9, v7, v8

    iget-object v7, p0, Lapp/soundatlas/mobile/Engine;->used:[Z

    iget v6, v6, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    aput-boolean v4, v7, v6

    :cond_c
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_4

    .line 166
    :cond_d
    :goto_6
    iput-object v0, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    return-void
.end method

.method wnd()D
    .locals 2

    .line 41
    iget-object v0, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object v0, v0, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    const-string v1, "open"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0

    :cond_0
    iget-object p0, p0, Lapp/soundatlas/mobile/Engine;->s:Lapp/soundatlas/mobile/Scene;

    iget-object p0, p0, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    const-string v0, "tilt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-wide v0, 0x3fe999999999999aL    # 0.8

    return-wide v0

    :cond_1
    const-wide v0, 0x3fe2e147ae147ae1L    # 0.59

    return-wide v0
.end method
