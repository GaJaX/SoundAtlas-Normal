.class final Lapp/soundatlas/mobile/Scene$Src;
.super Ljava/lang/Object;
.source "Scene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/soundatlas/mobile/Scene;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Src"
.end annotation


# instance fields
.field final d:D

.field final freq:D

.field final intensity:I

.field final k:I

.field final lat:D

.field final legacy:Z

.field final lon:D

.field final n:I

.field final name:Ljava/lang/String;

.field final on:Z

.field final radius:D

.field final surface:Ljava/lang/String;

.field final tag:I

.field final variant:I

.field final vol:D

.field final x:D

.field final y:D


# direct methods
.method constructor <init>(Lorg/json/JSONObject;II)V
    .locals 8

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    iput p3, p0, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    const-string p2, "n"

    const/16 p3, 0x9

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    int-to-double v0, p2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v4, 0x4038000000000000L    # 24.0

    invoke-static/range {v0 .. v5}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide p2

    double-to-int p2, p2

    iput p2, p0, Lapp/soundatlas/mobile/Scene$Src;->n:I

    const-string p2, "x"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide p2

    iput-wide p2, p0, Lapp/soundatlas/mobile/Scene$Src;->x:D

    const-string v0, "y"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lapp/soundatlas/mobile/Scene$Src;->y:D

    invoke-static {v0, v1}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v2

    iput-wide v2, p0, Lapp/soundatlas/mobile/Scene$Src;->lat:D

    invoke-static {p2, p3}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v2

    iput-wide v2, p0, Lapp/soundatlas/mobile/Scene$Src;->lon:D

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p2

    iput-wide p2, p0, Lapp/soundatlas/mobile/Scene$Src;->d:D

    const-string p2, "name"

    const-string p3, "\u9e25\u7fa4"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lapp/soundatlas/mobile/Scene$Src;->name:Ljava/lang/String;

    .line 39
    const-string p2, "radius"

    const-wide v0, 0x409c200000000000L    # 1800.0

    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-wide v4, 0x4062c00000000000L    # 150.0

    const-wide v6, 0x40c7700000000000L    # 12000.0

    invoke-static/range {v2 .. v7}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide p2

    iput-wide p2, p0, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    const-string p2, "vol"

    const-wide v0, 0x3fd3333333333333L    # 0.3

    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-wide/16 v4, 0x0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v2 .. v7}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide p2

    iput-wide p2, p0, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    const-string p2, "freq"

    const-wide v0, 0x3ff3333333333333L    # 1.2

    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-wide v4, 0x3fc999999999999aL    # 0.2

    const-wide/high16 v6, 0x4020000000000000L    # 8.0

    invoke-static/range {v2 .. v7}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide p2

    iput-wide p2, p0, Lapp/soundatlas/mobile/Scene$Src;->freq:D

    const-string p2, "on"

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    const-string p2, "legacy"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lapp/soundatlas/mobile/Scene$Src;->legacy:Z

    .line 40
    const-string p2, "intensity"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    int-to-double v1, p2

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v5, 0x4008000000000000L    # 3.0

    invoke-static/range {v1 .. v6}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v1

    double-to-int p2, v1

    iput p2, p0, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    const-string p2, "variant"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "tug"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p3, 0x2

    goto :goto_0

    :cond_0
    const-string v1, "ferry"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    move p3, v0

    :goto_0
    iput p3, p0, Lapp/soundatlas/mobile/Scene$Src;->variant:I

    const-string p2, "surface"

    const-string p3, "any"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lapp/soundatlas/mobile/Scene$Src;->surface:Ljava/lang/String;

    return-void
.end method
