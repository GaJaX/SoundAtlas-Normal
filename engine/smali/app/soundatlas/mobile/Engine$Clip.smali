.class final Lapp/soundatlas/mobile/Engine$Clip;
.super Ljava/lang/Object;
.source "Engine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/soundatlas/mobile/Engine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Clip"
.end annotation


# instance fields
.field data:Ljava/nio/ByteBuffer;

.field frames:I

.field id:I

.field last:D

.field variant:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, -0x3ed17b8000000000L    # -1000000.0

    iput-wide v0, p0, Lapp/soundatlas/mobile/Engine$Clip;->last:D

    return-void
.end method
