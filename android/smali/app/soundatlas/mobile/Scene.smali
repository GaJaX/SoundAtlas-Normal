.class final Lapp/soundatlas/mobile/Scene;
.super Ljava/lang/Object;
.source "Scene.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/soundatlas/mobile/Scene$Src;
    }
.end annotation


# static fields
.field static final COL:[I

.field static final K:[Ljava/lang/String;

.field static final LAT:D = 0.0

.field static final LAT_M:D = 111110.0

.field static final LON:D = 0.0

.field static final LON_M:D = 80639.2

.field static final N:[Ljava/lang/String;

.field static final NC:I = 0xb4

.field static final NR:I = 0xb4

.field static final PALETTE:[[I

.field static final PRESETS:[[Ljava/lang/String;

.field static final SUB:[[Ljava/lang/String;

.field static final VIEWS:[[D

.field static final WORLD:[Ljava/lang/String;

.field static final heights:[[S

.field static final waters:[[B


# instance fields
.field final density:I

.field final echo:D

.field final flock:Z

.field final groups:[Lapp/soundatlas/mobile/Scene$Src;

.field final gull:Z

.field final gvol:D

.field final heading:D

.field final layers:[Lapp/soundatlas/mobile/Scene$Src;

.field final preset:Ljava/lang/String;

.field final safe:I

.field final timer:I

.field final volume:D

.field final win:Ljava/lang/String;

.field final world:I


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 5
    const-string v0, "\u6708\u4e0b\u5bc6\u6797"

    const-string v1, "\u57ce\u5e02\u4e2d\u5fc3"

    const-string v2, "\u6d77\u6e2f\u5c0f\u9547"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Scene;->WORLD:[Ljava/lang/String;

    .line 6
    const-string v0, "\u8fdc\u96f7\u8fc7\u6e2f"

    const-string v1, "\u98ce\u6d6a\u4e0e\u8fdc\u8239"

    const-string v2, "\u5173\u7a97\u542c\u9e25"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u866b\u9e23\u590f\u591c"

    const-string v2, "\u6797\u96e8\u4e0e\u591c\u9e1f"

    const-string v3, "\u6797\u95f4\u6eaa\u6d41"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u8857\u706f\u4e0e\u8f66\u6d41"

    const-string v3, "\u672b\u73ed\u7535\u8f66"

    const-string v4, "\u9ad8\u697c\u591c\u96e8"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Scene;->PRESETS:[[Ljava/lang/String;

    .line 7
    const-string v0, "\u6d77\u98ce\u3001\u8fdc\u96f7\u548c\u4f4e\u6c89\u8239\u7b1b"

    const-string v1, "\u6709\u6d6a\uff0c\u6709\u98ce\uff0c\u5076\u5c14\u6709\u6e21\u8f6e"

    const-string v2, "\u53ea\u7559\u8fdc\u5904\u7684\u9e25\u7fa4"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u8349\u4e1b\u866b\u9e23\uff0c\u8fdc\u5904\u5076\u6709\u591c\u9e1f"

    const-string v2, "\u96e8\u843d\u6811\u51a0\uff0c\u6797\u91cc\u5076\u6709\u9e2e\u53eb"

    const-string v3, "\u6eaa\u6d41\u548c\u8f7b\u8f7b\u6447\u52a8\u7684\u6811\u53f6"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u4ece\u697c\u4e0a\u542c\u8857\u9053\u7ecf\u8fc7"

    const-string v3, "\u8fdc\u5904\u7684\u8f68\u9053\u58f0\u5076\u5c14\u7ecf\u8fc7"

    const-string v4, "\u73bb\u7483\u5916\u7684\u96e8\u548c\u8fdc\u5904\u8f66\u6d41"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Scene;->SUB:[[Ljava/lang/String;

    .line 8
    const-string v11, "traffic"

    const-string v12, "tram"

    const-string v1, "gull"

    const-string v2, "rain"

    const-string v3, "thunder"

    const-string v4, "wind"

    const-string v5, "waves"

    const-string v6, "horn"

    const-string v7, "leaves"

    const-string v8, "brook"

    const-string v9, "insects"

    const-string v10, "owl"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Scene;->K:[Ljava/lang/String;

    const-string v11, "\u8fdc\u5904\u8f66\u6d41"

    const-string v12, "\u7535\u8f66"

    const-string v1, "\u9e25\u7fa4"

    const-string v2, "\u96e8\u533a"

    const-string v3, "\u96f7\u66b4"

    const-string v4, "\u6d77\u98ce"

    const-string v5, "\u62cd\u5cb8\u6d6a"

    const-string v6, "\u8239\u7b1b"

    const-string v7, "\u6811\u53f6\u98ce"

    const-string v8, "\u6eaa\u6d41"

    const-string v9, "\u866b\u9e23"

    const-string v10, "\u591c\u9e2e"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Scene;->N:[Ljava/lang/String;

    const/4 v0, 0x6

    .line 9
    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x4

    aput v3, v1, v2

    const/4 v4, 0x2

    const/4 v5, 0x5

    aput v5, v1, v4

    const/4 v6, 0x3

    aput v6, v1, v6

    aput v2, v1, v3

    aput v4, v1, v5

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    const/16 v5, 0xa

    const/16 v7, 0xb

    filled-new-array {v5, v7, v2, v4}, [I

    move-result-object v5

    filled-new-array {v1, v0, v5}, [[I

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Scene;->PALETTE:[[I

    const/16 v0, 0xc

    .line 10
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lapp/soundatlas/mobile/Scene;->COL:[I

    const-wide v0, -0x3f6a200000000000L    # -1400.0

    .line 11
    invoke-static {v0, v1}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v0

    const-wide v7, -0x3f6f980000000000L    # -1050.0

    invoke-static {v7, v8}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v7

    const-wide v9, 0x4095e00000000000L    # 1400.0

    invoke-static {v9, v10}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v9

    const-wide v11, 0x4090680000000000L    # 1050.0

    invoke-static {v11, v12}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v11

    new-array v5, v3, [D

    const/4 v13, 0x0

    aput-wide v0, v5, v13

    aput-wide v7, v5, v2

    aput-wide v9, v5, v4

    aput-wide v11, v5, v6

    const-wide v0, -0x3f59580000000000L    # -2900.0

    invoke-static {v0, v1}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v0

    const-wide v7, -0x3f5d400000000000L    # -2400.0

    invoke-static {v7, v8}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v7

    const-wide v9, 0x40a6a80000000000L    # 2900.0

    invoke-static {v9, v10}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v9

    const-wide v11, 0x40a2c00000000000L    # 2400.0

    invoke-static {v11, v12}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v11

    new-array v14, v3, [D

    aput-wide v0, v14, v13

    aput-wide v7, v14, v2

    aput-wide v9, v14, v4

    aput-wide v11, v14, v6

    const-wide v0, -0x3f3dd60000000000L    # -9300.0

    invoke-static {v0, v1}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v0

    const-wide v7, -0x3f40c00000000000L    # -8000.0

    invoke-static {v7, v8}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v7

    const-wide v9, 0x40c22a0000000000L    # 9300.0

    invoke-static {v9, v10}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v9

    const-wide v11, 0x40bf400000000000L    # 8000.0

    invoke-static {v11, v12}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v11

    new-array v3, v3, [D

    aput-wide v0, v3, v13

    aput-wide v7, v3, v2

    aput-wide v9, v3, v4

    aput-wide v11, v3, v6

    filled-new-array {v5, v14, v3}, [[D

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Scene;->VIEWS:[[D

    .line 12
    new-array v0, v6, [[B

    sput-object v0, Lapp/soundatlas/mobile/Scene;->waters:[[B

    new-array v0, v6, [[S

    sput-object v0, Lapp/soundatlas/mobile/Scene;->heights:[[S

    return-void

    :array_0
    .array-data 4
        0x7
        0x6
        0x8
        0x9
        0x1
        0x2
    .end array-data

    :array_1
    .array-data 4
        -0x73177
        -0x7f3212
        -0x375604
        -0x662b4c
        -0x9d262d
        -0x4b79
        -0x5e265d
        -0x731b1c
        -0x19237e
        -0x253901
        -0x3454
        -0x4b470e
    .end array-data
.end method

.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 43
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 44
    const-string v2, "world"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    int-to-double v4, v2

    const-wide/16 v6, 0x0

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    invoke-static/range {v4 .. v9}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v4

    double-to-int v2, v4

    iput v2, v0, Lapp/soundatlas/mobile/Scene;->world:I

    const-string v4, "preset"

    const-string v5, "\u81ea\u5b9a\u4e49"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lapp/soundatlas/mobile/Scene;->preset:Ljava/lang/String;

    .line 45
    const-string v4, "controls"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_0

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    const-string v5, "safe"

    const-wide v6, 0x4066800000000000L    # 180.0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    const-wide v12, 0x408f400000000000L    # 1000.0

    invoke-static/range {v8 .. v13}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v8

    double-to-int v5, v8

    iput v5, v0, Lapp/soundatlas/mobile/Scene;->safe:I

    .line 46
    const-string v5, "timer"

    const-wide/high16 v8, 0x404e000000000000L    # 60.0

    invoke-virtual {v4, v5, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    const-wide/16 v12, 0x0

    const-wide v14, 0x4086800000000000L    # 720.0

    invoke-static/range {v10 .. v15}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v8

    double-to-int v5, v8

    iput v5, v0, Lapp/soundatlas/mobile/Scene;->timer:I

    const-string v5, "density"

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v4, v5, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v14, 0x4008000000000000L    # 3.0

    invoke-static/range {v10 .. v15}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v8

    double-to-int v5, v8

    iput v5, v0, Lapp/soundatlas/mobile/Scene;->density:I

    .line 47
    const-string v5, "vol"

    const-wide v8, 0x4040800000000000L    # 33.0

    invoke-virtual {v4, v5, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    const-wide/16 v12, 0x0

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    invoke-static/range {v10 .. v15}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v8

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    div-double/2addr v8, v10

    iput-wide v8, v0, Lapp/soundatlas/mobile/Scene;->volume:D

    const-string v5, "heading"

    const-wide/16 v8, 0x0

    invoke-virtual {v4, v5, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    const-wide v12, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v12

    div-double/2addr v8, v6

    iput-wide v8, v0, Lapp/soundatlas/mobile/Scene;->heading:D

    .line 48
    const-string v5, "street"

    const-wide/high16 v6, 0x4050000000000000L    # 64.0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    const-wide/16 v14, 0x0

    const-wide/high16 v16, 0x4059000000000000L    # 100.0

    invoke-static/range {v12 .. v17}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v5

    div-double/2addr v5, v10

    iput-wide v5, v0, Lapp/soundatlas/mobile/Scene;->echo:D

    const-string v5, "gullVol"

    invoke-virtual {v4, v5, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    invoke-static/range {v12 .. v17}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v5

    div-double/2addr v5, v10

    iput-wide v5, v0, Lapp/soundatlas/mobile/Scene;->gvol:D

    const-string v5, "gullsOn"

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, v0, Lapp/soundatlas/mobile/Scene;->gull:Z

    const-string v5, "flock"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, v0, Lapp/soundatlas/mobile/Scene;->flock:Z

    const-string v5, "window"

    const-string v7, "closed"

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    .line 49
    const-string v4, "groups"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v4, v6, v2}, Lapp/soundatlas/mobile/Scene;->take(Lorg/json/JSONArray;ZI)[Lapp/soundatlas/mobile/Scene$Src;

    move-result-object v4

    iput-object v4, v0, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    const-string v4, "layers"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1, v3, v2}, Lapp/soundatlas/mobile/Scene;->take(Lorg/json/JSONArray;ZI)[Lapp/soundatlas/mobile/Scene$Src;

    move-result-object v1

    iput-object v1, v0, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    return-void
.end method

.method static allowed(II)Z
    .locals 4

    .line 25
    sget-object v0, Lapp/soundatlas/mobile/Scene;->PALETTE:[[I

    aget-object p0, v0, p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-lt v2, v0, :cond_0

    return v1

    :cond_0
    aget v3, p0, v2

    if-ne p1, v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static bound(DDD)D
    .locals 1

    .line 56
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p4, p5, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0

    :cond_0
    return-wide p2
.end method

.method static cell(DD)I
    .locals 7

    .line 21
    sget-object v0, Lapp/soundatlas/mobile/Scene;->VIEWS:[[D

    const/4 v1, 0x2

    aget-object v0, v0, v1

    const/4 v2, 0x0

    aget-wide v2, v0, v2

    sub-double/2addr p2, v2

    aget-wide v4, v0, v1

    sub-double/2addr v4, v2

    div-double/2addr p2, v4

    const-wide v1, 0x4066800000000000L    # 180.0

    mul-double/2addr p2, v1

    invoke-static {p2, p3}, Ljava/lang/Math;->floor(D)D

    move-result-wide p2

    double-to-int p2, p2

    const/4 p3, 0x3

    aget-wide v3, v0, p3

    sub-double p0, v3, p0

    const/4 p3, 0x1

    aget-wide v5, v0, p3

    sub-double/2addr v3, v5

    div-double/2addr p0, v3

    mul-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide p0

    double-to-int p0, p0

    if-ltz p2, :cond_1

    if-ltz p0, :cond_1

    const/16 p1, 0xb4

    if-ge p2, p1, :cond_1

    if-lt p0, p1, :cond_0

    goto :goto_0

    :cond_0
    mul-int/2addr p0, p1

    add-int/2addr p0, p2

    return p0

    :cond_1
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method static defaults()Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    .line 62
    invoke-static {v0, v0}, Lapp/soundatlas/mobile/Scene;->preset(II)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method static dstr(D)Ljava/lang/String;
    .locals 3

    const-wide v0, 0x408f400000000000L    # 1000.0

    cmpg-double v2, p0, v0

    if-gez v2, :cond_0

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, " m"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f km"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static elev(IDD)D
    .locals 0

    .line 23
    invoke-static {p3, p4}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide p3

    invoke-static {p1, p2}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide p1

    invoke-static {p3, p4, p1, p2}, Lapp/soundatlas/mobile/Scene;->cell(DD)I

    move-result p1

    if-gez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    sget-object p2, Lapp/soundatlas/mobile/Scene;->heights:[[S

    aget-object p0, p2, p0

    aget-short p0, p0, p1

    :goto_0
    int-to-double p0, p0

    return-wide p0
.end method

.method static event(I)Z
    .locals 1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xb

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static group(DDILjava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 58
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "x"

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "y"

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-static {v0, p0, p1}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "n"

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p0, p1}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "name"

    invoke-static {v0, p0, p5}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method static lat(D)D
    .locals 2

    const-wide v0, 0x40fb206000000000L    # 111110.0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method static layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    const/4 v4, 0x1

    .line 60
    const-string v5, ""

    move-wide v0, p1

    move-wide v2, p3

    invoke-static/range {v0 .. v5}, Lapp/soundatlas/mobile/Scene;->group(DDILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "n"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string p2, "name"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    sget-object p2, Lapp/soundatlas/mobile/Scene;->K:[Ljava/lang/String;

    aget-object p0, p2, p0

    const-string p2, "kind"

    invoke-static {p1, p2, p0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "vol"

    invoke-static {p5, p6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p1, p0, p2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "radius"

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p0, p2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const-string p2, "on"

    invoke-static {p1, p2, p0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "freq"

    invoke-static {p8, p9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p1, p0, p2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "intensity"

    invoke-static/range {p10 .. p10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p0, p2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "variant"

    move-object/from16 p2, p11

    invoke-static {p1, p0, p2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "surface"

    move-object/from16 p2, p12

    invoke-static {p1, p0, p2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object p1
.end method

.method static declared-synchronized load(Landroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lapp/soundatlas/mobile/Scene;

    monitor-enter v0

    .line 17
    :try_start_0
    sget-object v1, Lapp/soundatlas/mobile/Scene;->waters:[[B

    const/4 v2, 0x2

    aget-object v1, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-lt v2, v3, :cond_1

    .line 20
    monitor-exit v0

    return-void

    .line 18
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ground"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ".bin"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    const v4, 0x61a80

    invoke-static {v3, v4}, Lapp/soundatlas/mobile/Scene;->read(Ljava/io/InputStream;I)[B

    move-result-object v3

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    const/16 v4, 0x7e90

    .line 19
    new-array v5, v4, [B

    new-array v6, v4, [S

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    move v7, v1

    :goto_1
    if-lt v7, v4, :cond_2

    sget-object v3, Lapp/soundatlas/mobile/Scene;->waters:[[B

    aput-object v5, v3, v2

    sget-object v3, Lapp/soundatlas/mobile/Scene;->heights:[[S

    aput-object v6, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    aput-short v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static lon(D)D
    .locals 2

    const-wide v0, 0x40f3aff333333333L    # 80639.2

    div-double/2addr p0, v0

    return-wide p0
.end method

.method static migrate(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 87
    const-string v1, "v"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_4

    .line 88
    const-string v2, "groups"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v5, "layers"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/4 v6, 0x0

    move v7, v6

    .line 89
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    add-int/2addr v8, v9

    if-lt v7, v8, :cond_1

    .line 95
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "world"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "preset"

    const-string v2, "\u5bfc\u5165\u7684\u6d77\u6e2f"

    invoke-static {v0, v1, v2}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0

    .line 90
    :cond_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_2

    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    sub-int v8, v7, v8

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 91
    :goto_1
    const-string v9, "lon"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    const-wide v12, 0x402071d29dc725c4L    # 8.22231

    add-double/2addr v10, v12

    const-wide v12, 0x40f3aff333333333L    # 80639.2

    mul-double/2addr v10, v12

    const-string v12, "lat"

    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v13

    const-wide v15, 0x4045bdcbbac5988eL    # 43.4827798333

    sub-double/2addr v13, v15

    const-wide v15, 0x40fb206000000000L    # 111110.0

    mul-double/2addr v13, v15

    .line 92
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v9, "x"

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-static {v8, v9, v10}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v9, "y"

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-static {v8, v9, v10}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 93
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_3

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u5bfc\u5165\u9e25\u7fa4 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v10, v7, 0x1

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "name"

    invoke-static {v8, v10, v9}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    const-string v9, "legacy"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-static {v8, v9, v10}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 87
    :cond_4
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "\u4e0d\u652f\u6301\u8fd9\u4e2a\u914d\u65b9\u7248\u672c"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static preset(II)Lorg/json/JSONObject;
    .locals 22

    move/from16 v0, p0

    move/from16 v1, p1

    .line 65
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "{\"vol\":\"34\",\"window\":\"closed\",\"output\":\"stereo\",\"timer\":\"0\",\"heading\":\"0\",\"street\":\"56\",\"safe\":\"250\",\"flock\":true,\"gullsOn\":true,\"gullVol\":\"75\",\"density\":\"1\",\"zoom\":\"area\"}"

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 66
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    const-string v6, "v"

    const/4 v7, 0x2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2, v6, v8}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "world"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2, v6, v8}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "preset"

    sget-object v8, Lapp/soundatlas/mobile/Scene;->PRESETS:[[Ljava/lang/String;

    aget-object v8, v8, v0

    aget-object v8, v8, v1

    invoke-static {v2, v6, v8}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "controls"

    invoke-static {v2, v6, v3}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "groups"

    invoke-static {v2, v6, v4}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "layers"

    invoke-static {v2, v6, v5}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v6, 0x1

    if-nez v0, :cond_1

    .line 68
    const-string v13, "\u897f\u5317\u80cc\u8857"

    const-wide v8, -0x3f7f480000000000L    # -535.0

    const-wide v10, 0x4081300000000000L    # 550.0

    const/16 v12, 0xc

    invoke-static/range {v8 .. v13}, Lapp/soundatlas/mobile/Scene;->group(DDILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v4, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v13, "\u897f\u4fa7\u7801\u5934"

    const-wide/high16 v8, -0x3f78000000000000L    # -768.0

    const-wide v10, -0x3f7e300000000000L    # -570.0

    const/16 v12, 0x9

    invoke-static/range {v8 .. v13}, Lapp/soundatlas/mobile/Scene;->group(DDILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v4, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v13, "\u4e1c\u8fb9\u5824\u5cb8"

    const-wide v8, 0x408d100000000000L    # 930.0

    const-wide v10, 0x4081f80000000000L    # 575.0

    const/16 v12, 0xe

    invoke-static/range {v8 .. v13}, Lapp/soundatlas/mobile/Scene;->group(DDILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v4, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v13, "\u8fdc\u6e7e"

    const-wide v8, 0x409e080000000000L    # 1922.0

    const-wide v10, 0x408be80000000000L    # 893.0

    const/16 v12, 0xb

    invoke-static/range {v8 .. v13}, Lapp/soundatlas/mobile/Scene;->group(DDILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v4, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    if-ne v1, v6, :cond_0

    .line 69
    const-string v19, ""

    const-string v20, ""

    const/4 v8, 0x3

    const-wide v9, -0x3f80700000000000L    # -505.0

    const-wide v11, -0x3f76600000000000L    # -820.0

    const-wide v13, 0x3fcc28f5c28f5c29L    # 0.22

    const/16 v15, 0xc1c

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const/16 v18, 0x1

    invoke-static/range {v8 .. v20}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v17, ""

    const-string v18, "sea"

    const/4 v6, 0x2

    const-wide v7, -0x3f65700000000000L    # -1700.0

    const-wide v9, -0x3f5ad40000000000L    # -2710.0

    const-wide v11, 0x3fdae147ae147ae1L    # 0.42

    const/16 v13, 0x546

    const-wide v14, 0x400999999999999aL    # 3.2

    const/16 v16, 0x1

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v17, "cargo"

    const-string v18, "sea"

    const/4 v6, 0x5

    const-wide v7, -0x3f74d00000000000L    # -870.0

    const-wide v9, -0x3f5e580000000000L    # -2260.0

    const-wide v11, 0x3fd28f5c28f5c28fL    # 0.29

    const/16 v13, 0x1d4c

    const-wide v14, 0x400e666666666666L    # 3.8

    const/16 v16, 0x1

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    return-object v2

    :cond_0
    if-ne v1, v7, :cond_7

    .line 70
    const-string v17, ""

    const-string v18, ""

    const/4 v6, 0x4

    const-wide v7, 0x408a400000000000L    # 840.0

    const-wide v9, -0x3f7a700000000000L    # -690.0

    const-wide v11, 0x3fdae147ae147ae1L    # 0.42

    const/16 v13, 0xe74

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const/16 v16, 0x1

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v17, ""

    const-string v18, ""

    const/4 v6, 0x3

    const-wide v7, -0x3f7de00000000000L    # -580.0

    const-wide v9, 0x4078600000000000L    # 390.0

    const-wide v11, 0x3fd28f5c28f5c28fL    # 0.29

    const/16 v13, 0x9f6

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const/16 v16, 0x2

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v17, "ferry"

    const-string v18, "sea"

    const/4 v6, 0x5

    const-wide v7, 0x408a900000000000L    # 850.0

    const-wide v9, -0x3f60200000000000L    # -2040.0

    const-wide/high16 v11, 0x3fd0000000000000L    # 0.25

    const/16 v13, 0x16a8

    const-wide v14, 0x4006666666666666L    # 2.8

    const/16 v16, 0x1

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 71
    :cond_1
    const-string v4, "zoom"

    const-string v8, "window"

    const-string v9, "street"

    if-ne v0, v6, :cond_4

    .line 72
    :try_start_1
    const-string v0, "open"

    invoke-static {v3, v8, v0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "24"

    invoke-static {v3, v9, v0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "close"

    invoke-static {v3, v4, v0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez v1, :cond_2

    .line 73
    const-string v19, ""

    const-string v20, ""

    const/4 v8, 0x7

    const-wide v9, 0x4081200000000000L    # 548.0

    const-wide v11, 0x405f400000000000L    # 125.0

    const-wide v13, 0x3fe3851eb851eb85L    # 0.61

    const/16 v15, 0x8fc

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const/16 v18, 0x1

    invoke-static/range {v8 .. v20}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v19, ""

    const-string v20, ""

    const/4 v8, 0x6

    const-wide v9, -0x3f93200000000000L    # -231.0

    const-wide v11, 0x4073100000000000L    # 305.0

    const-wide v13, 0x3fd999999999999aL    # 0.4

    const/16 v15, 0x546

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const/16 v18, 0x2

    invoke-static/range {v8 .. v20}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2
    if-ne v1, v6, :cond_3

    .line 74
    const-string v19, ""

    const-string v20, ""

    const/16 v8, 0x8

    const-wide v9, -0x3f8b400000000000L    # -332.0

    const-wide v11, 0x4071200000000000L    # 274.0

    const-wide v13, 0x3fe147ae147ae148L    # 0.54

    const/16 v15, 0x47e

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const/16 v18, 0x1

    invoke-static/range {v8 .. v20}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v19, ""

    const-string v20, ""

    const/4 v8, 0x6

    const-wide v9, 0x4074f00000000000L    # 335.0

    const-wide v11, 0x4078100000000000L    # 385.0

    const-wide v13, 0x3fcae147ae147ae1L    # 0.21

    const/16 v15, 0x640

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const/16 v18, 0x1

    invoke-static/range {v8 .. v20}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v19, ""

    const-string v20, ""

    const/16 v8, 0x9

    const-wide v9, -0x3f78400000000000L    # -760.0

    const-wide v11, 0x407a400000000000L    # 420.0

    const-wide v13, 0x3fd28f5c28f5c28fL    # 0.29

    const/16 v15, 0x834

    const-wide/high16 v16, 0x4014000000000000L    # 5.0

    const/16 v18, 0x1

    invoke-static/range {v8 .. v20}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_3
    if-ne v1, v7, :cond_7

    .line 75
    const-string v17, ""

    const-string v18, ""

    const/4 v6, 0x1

    const-wide v7, -0x3fa8c00000000000L    # -93.0

    const-wide/high16 v9, 0x4074000000000000L    # 320.0

    const-wide v11, 0x3fe5c28f5c28f5c3L    # 0.68

    const/16 v13, 0x640

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const/16 v16, 0x2

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v17, ""

    const-string v18, ""

    const/4 v6, 0x6

    const-wide v7, 0x407db00000000000L    # 475.0

    const-wide v9, 0x407e500000000000L    # 485.0

    const-wide v11, 0x3fcc28f5c28f5c29L    # 0.22

    const/16 v13, 0x708

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const/16 v16, 0x1

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v17, ""

    const-string v18, ""

    const/16 v6, 0x9

    const-wide v7, 0x408a400000000000L    # 840.0

    const-wide v9, 0x4087c00000000000L    # 760.0

    const-wide/high16 v11, 0x3fd0000000000000L    # 0.25

    const/16 v13, 0x898

    const-wide/high16 v14, 0x4010000000000000L    # 4.0

    const/16 v16, 0x1

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    return-object v2

    .line 77
    :cond_4
    const-string v0, "73"

    invoke-static {v3, v9, v0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "area"

    invoke-static {v3, v4, v0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    if-nez v1, :cond_5

    .line 78
    const-string v20, ""

    const-string v21, ""

    const/4 v9, 0x1

    const-wide v10, -0x3fa4800000000000L    # -110.0

    const-wide v12, 0x4077c00000000000L    # 380.0

    const-wide v14, 0x3fe6147ae147ae14L    # 0.69

    const/16 v16, 0x9c4

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    const/16 v19, 0x2

    invoke-static/range {v9 .. v21}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v20, ""

    const-string v21, ""

    const/16 v9, 0xa

    const-wide v10, 0x4088100000000000L    # 770.0

    const-wide v12, -0x3f86e00000000000L    # -402.0

    const-wide v14, 0x3fd3333333333333L    # 0.3

    const/16 v16, 0x9c4

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    const/16 v19, 0x1

    invoke-static/range {v9 .. v21}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_5
    if-ne v1, v6, :cond_6

    .line 79
    const-string v0, "tilt"

    invoke-static {v3, v8, v0}, Lapp/soundatlas/mobile/Scene;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v20, ""

    const-string v21, ""

    const/16 v9, 0xa

    const-wide v10, -0x3f79c00000000000L    # -712.0

    const-wide v12, -0x3f7a700000000000L    # -690.0

    const-wide v14, 0x3fde147ae147ae14L    # 0.47

    const/16 v16, 0xa28

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    const/16 v19, 0x2

    invoke-static/range {v9 .. v21}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v19, ""

    const-string v20, ""

    const/16 v8, 0xa

    const-wide v9, 0x408b700000000000L    # 878.0

    const-wide v11, 0x4088600000000000L    # 780.0

    const-wide v13, 0x3fcc28f5c28f5c29L    # 0.22

    const/16 v15, 0x960

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const/16 v18, 0x1

    invoke-static/range {v8 .. v20}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_6
    if-ne v1, v7, :cond_7

    .line 80
    const-string v17, ""

    const-string v18, ""

    const/16 v6, 0xa

    const-wide v7, -0x3f7e580000000000L    # -565.0

    const-wide v9, 0x4088100000000000L    # 770.0

    const-wide v11, 0x3fc999999999999aL    # 0.2

    const/16 v13, 0xbb8

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const/16 v16, 0x1

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v17, ""

    const-string v18, ""

    const/16 v6, 0xb

    const-wide v7, 0x4089f00000000000L    # 830.0

    const-wide v9, 0x4083080000000000L    # 609.0

    const-wide v11, 0x3fd851eb851eb852L    # 0.38

    const/16 v13, 0xbb8

    const-wide/high16 v14, 0x4018000000000000L    # 6.0

    const/16 v16, 0x1

    invoke-static/range {v6 .. v18}, Lapp/soundatlas/mobile/Scene;->layer(IDDDIDILjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_7
    return-object v2

    :catch_0
    move-exception v0

    .line 83
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1
.end method

.method static put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 57
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method static read(Ljava/io/InputStream;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_6

    .line 14
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p0, :cond_0

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p1

    :catchall_0
    move-exception p0

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    return-object p1

    :cond_1
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p1, :cond_2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u6587\u4ef6\u8d85\u8fc7\u5927\u5c0f\u9650\u5236"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception p0

    :goto_1
    if-eqz p1, :cond_5

    if-eq p1, p0, :cond_4

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    move-object p0, p1

    :cond_5
    throw p0

    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static take(Lorg/json/JSONArray;ZI)[Lapp/soundatlas/mobile/Scene$Src;
    .locals 10

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-eqz p0, :cond_7

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-eqz p1, :cond_0

    const/16 v4, 0x20

    goto :goto_1

    :cond_0
    const/16 v4, 0x12

    :goto_1
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-lt v2, v3, :cond_1

    goto :goto_5

    .line 52
    :cond_1
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_4

    :cond_2
    if-eqz p1, :cond_3

    move v4, v1

    goto :goto_2

    :cond_3
    sget-object v4, Lapp/soundatlas/mobile/Scene;->K:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v5, "kind"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    .line 53
    :goto_2
    const-string v5, "x"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    const-string v7, "y"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    if-ltz v4, :cond_6

    invoke-static {p2, v4}, Lapp/soundatlas/mobile/Scene;->allowed(II)Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-static {v5, v6}, Ljava/lang/Double;->isFinite(D)Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-static {v7, v8}, Ljava/lang/Double;->isFinite(D)Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-static {v7, v8}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v7

    invoke-static {v5, v6}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v5

    invoke-static {v7, v8, v5, v6}, Lapp/soundatlas/mobile/Scene;->cell(DD)I

    move-result v5

    if-gez v5, :cond_4

    goto :goto_4

    .line 54
    :cond_4
    new-instance v5, Lapp/soundatlas/mobile/Scene$Src;

    if-eqz p1, :cond_5

    add-int/lit8 v6, v2, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 v6, v2, 0x64

    :goto_3
    invoke-direct {v5, v3, v4, v6}, Lapp/soundatlas/mobile/Scene$Src;-><init>(Lorg/json/JSONObject;II)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 55
    :cond_7
    :goto_5
    new-array p0, v1, [Lapp/soundatlas/mobile/Scene$Src;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lapp/soundatlas/mobile/Scene$Src;

    return-object p0
.end method

.method static txt(Ljava/io/InputStream;I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, p1}, Lapp/soundatlas/mobile/Scene;->read(Ljava/io/InputStream;I)[B

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method static valid(IIDDI)Ljava/lang/String;
    .locals 19

    move/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    .line 28
    invoke-static/range {p2 .. p5}, Lapp/soundatlas/mobile/Scene;->cell(DD)I

    move-result v6

    if-gez v6, :cond_0

    const-string v0, "\u8d85\u51fa\u573a\u666f\u5730\u56fe"

    return-object v0

    .line 29
    :cond_0
    invoke-static/range {p0 .. p1}, Lapp/soundatlas/mobile/Scene;->allowed(II)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v0, "\u5f53\u524d\u73af\u5883\u4e0d\u652f\u6301\u8fd9\u4e2a\u58f0\u97f3"

    return-object v0

    .line 30
    :cond_1
    invoke-static {v4, v5}, Lapp/soundatlas/mobile/Scene;->x(D)D

    move-result-wide v6

    invoke-static {v2, v3}, Lapp/soundatlas/mobile/Scene;->y(D)D

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    if-nez v1, :cond_2

    move/from16 v8, p6

    int-to-double v8, v8

    cmpg-double v8, v6, v8

    if-gez v8, :cond_2

    .line 31
    const-string v0, "\u8fd9\u91cc\u5728\u9e25\u7fa4\u5b89\u9759\u5708\u5185"

    return-object v0

    :cond_2
    const/4 v8, 0x5

    if-ne v1, v8, :cond_4

    const-wide v8, 0x4097700000000000L    # 1500.0

    cmpg-double v6, v6, v8

    if-gez v6, :cond_3

    .line 32
    const-string v0, "\u8239\u7b1b\u79bb\u542c\u70b9\u81f3\u5c11 1.5 km"

    return-object v0

    :cond_3
    invoke-static {v0, v2, v3, v4, v5}, Lapp/soundatlas/mobile/Scene;->water(IDD)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v0, "\u8239\u7b1b\u53ea\u80fd\u653e\u5728\u6d77\u4e0a"

    return-object v0

    :cond_4
    const/4 v6, 0x4

    if-eq v1, v6, :cond_5

    const/4 v7, 0x7

    if-ne v1, v7, :cond_b

    .line 33
    :cond_5
    invoke-static {v0, v2, v3, v4, v5}, Lapp/soundatlas/mobile/Scene;->water(IDD)Z

    move-result v7

    if-nez v7, :cond_b

    const/16 v7, 0x78

    const/4 v9, 0x0

    :goto_0
    const/16 v10, 0x168

    if-gt v7, v10, :cond_9

    if-eqz v9, :cond_6

    goto :goto_3

    :cond_6
    const/4 v10, 0x0

    :goto_1
    const/16 v11, 0x10

    if-lt v10, v11, :cond_7

    goto :goto_2

    :cond_7
    int-to-double v11, v10

    const-wide v13, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v11, v13

    const-wide/high16 v13, 0x4020000000000000L    # 8.0

    div-double/2addr v11, v13

    int-to-double v13, v7

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double/2addr v15, v13

    const-wide v17, 0x40fb206000000000L    # 111110.0

    div-double v15, v15, v17

    move/from16 v17, v9

    add-double v8, v2, v15

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    mul-double/2addr v13, v11

    const-wide v11, 0x40f3aff333333333L    # 80639.2

    div-double/2addr v13, v11

    add-double v11, v4, v13

    invoke-static {v0, v8, v9, v11, v12}, Lapp/soundatlas/mobile/Scene;->water(IDD)Z

    move-result v8

    if-eqz v8, :cond_8

    const/4 v9, 0x1

    :goto_2
    add-int/lit8 v7, v7, 0x78

    goto :goto_0

    :cond_8
    add-int/lit8 v10, v10, 0x1

    move/from16 v9, v17

    goto :goto_1

    :cond_9
    :goto_3
    move/from16 v17, v9

    if-nez v17, :cond_b

    if-ne v1, v6, :cond_a

    const-string v0, "\u62cd\u5cb8\u6d6a\u8981\u653e\u5728\u5cb8\u8fb9\u6216\u6c34\u4e0a"

    return-object v0

    :cond_a
    const-string v0, "\u628a\u6eaa\u6d41\u58f0\u653e\u5728\u5730\u56fe\u4e0a\u7684\u6c34\u8fb9"

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method static water(IDD)Z
    .locals 0

    .line 22
    invoke-static {p1, p2, p3, p4}, Lapp/soundatlas/mobile/Scene;->cell(DD)I

    move-result p1

    if-ltz p1, :cond_0

    sget-object p2, Lapp/soundatlas/mobile/Scene;->waters:[[B

    aget-object p0, p2, p0

    aget-byte p0, p0, p1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static x(D)D
    .locals 2

    const-wide v0, 0x40f3aff333333333L    # 80639.2

    mul-double/2addr p0, v0

    return-wide p0
.end method

.method static y(D)D
    .locals 2

    const-wide v0, 0x40fb206000000000L    # 111110.0

    mul-double/2addr p0, v0

    return-wide p0
.end method
