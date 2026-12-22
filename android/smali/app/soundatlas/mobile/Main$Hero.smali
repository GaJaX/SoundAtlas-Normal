.class final Lapp/soundatlas/mobile/Main$Hero;
.super Landroid/view/View;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/soundatlas/mobile/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Hero"
.end annotation


# instance fields
.field final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lapp/soundatlas/mobile/Main;


# direct methods
.method constructor <init>(Lapp/soundatlas/mobile/Main;)V
    .locals 1

    .line 328
    iput-object p1, p0, Lapp/soundatlas/mobile/Main$Hero;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 327
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/soundatlas/mobile/Main$Hero;->p:Landroid/graphics/Paint;

    const/4 p1, 0x2

    .line 328
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main$Hero;->setImportantForAccessibility(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    invoke-static {p0, p1}, Lapp/soundatlas/mobile/Waves;->hero(Landroid/view/View;Landroid/graphics/Canvas;)V

    return-void
.end method
