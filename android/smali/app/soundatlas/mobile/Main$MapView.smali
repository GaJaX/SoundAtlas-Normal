.class final Lapp/soundatlas/mobile/Main$MapView;
.super Landroid/view/View;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/soundatlas/mobile/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "MapView"
.end annotation


# instance fields
.field final b:[D

.field final bounds:Landroid/graphics/RectF;

.field dx:F

.field dy:F

.field final p:Landroid/graphics/Paint;

.field final slot:I

.field final synthetic this$0:Lapp/soundatlas/mobile/Main;

.field final w:I

.field final z:I


# direct methods
.method constructor <init>(Lapp/soundatlas/mobile/Main;)V
    .locals 6

    .line 288
    iput-object p1, p0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 286
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->bounds:Landroid/graphics/RectF;

    .line 287
    iget v0, p1, Lapp/soundatlas/mobile/Main;->zoom:I

    iput v0, p0, Lapp/soundatlas/mobile/Main$MapView;->z:I

    iget-object v1, p1, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->world:I

    iput v1, p0, Lapp/soundatlas/mobile/Main$MapView;->w:I

    mul-int/lit8 v2, v1, 0x3

    add-int/2addr v2, v0

    iput v2, p0, Lapp/soundatlas/mobile/Main$MapView;->slot:I

    sget-object v3, Lapp/soundatlas/mobile/Scene;->VIEWS:[[D

    iget v4, p1, Lapp/soundatlas/mobile/Main;->zoom:I

    aget-object v3, v3, v4

    iput-object v3, p0, Lapp/soundatlas/mobile/Main$MapView;->b:[D

    .line 288
    const-string v3, "\u865a\u6784\u573a\u666f\u5730\u56fe\uff0c\u53ef\u70b9\u9009\u58f0\u6e90\uff1b\u6df7\u97f3\u9875\u4e5f\u53ef\u8c03\u73af\u5883\u8f68\u3002"

    invoke-virtual {p0, v3}, Lapp/soundatlas/mobile/Main$MapView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lapp/soundatlas/mobile/Main$MapView;->setClickable(Z)V

    .line 289
    iget-object p0, p1, Lapp/soundatlas/mobile/Main;->maps:[Landroid/graphics/Bitmap;

    aget-object p0, p0, v2

    if-nez p0, :cond_3

    const/4 p0, 0x0

    :try_start_0
    invoke-virtual {p1}, Lapp/soundatlas/mobile/Main;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "map-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ".webp"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object p1, p1, Lapp/soundatlas/mobile/Main;->maps:[Landroid/graphics/Bitmap;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    aput-object v1, p1, v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_3

    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_0
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    if-eqz p0, :cond_1

    if-eq p0, p1, :cond_2

    :try_start_3
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    move-object p0, p1

    :cond_2
    :goto_0
    throw p0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    :cond_3
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 297
    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main$MapView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main$MapView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iget-object v3, v0, Lapp/soundatlas/mobile/Main$MapView;->bounds:Landroid/graphics/RectF;

    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const/high16 v6, 0x41a80000    # 21.0f

    invoke-virtual {v4, v6}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v4

    int-to-float v4, v4

    iget-object v7, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-virtual {v7, v6}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v6

    int-to-float v6, v6

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v4, v6, v7}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 298
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const v2, -0xdbbca9

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 299
    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget-object v2, v2, Lapp/soundatlas/mobile/Main;->maps:[Landroid/graphics/Bitmap;

    iget v3, v0, Lapp/soundatlas/mobile/Main$MapView;->slot:I

    aget-object v2, v2, v3

    const/4 v7, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget-object v2, v2, Lapp/soundatlas/mobile/Main;->maps:[Landroid/graphics/Bitmap;

    iget v3, v0, Lapp/soundatlas/mobile/Main$MapView;->slot:I

    aget-object v2, v2, v3

    iget-object v3, v0, Lapp/soundatlas/mobile/Main$MapView;->bounds:Landroid/graphics/RectF;

    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_0
    const-wide/16 v2, 0x0

    .line 300
    invoke-virtual {v0, v2, v3}, Lapp/soundatlas/mobile/Main$MapView;->px(D)F

    move-result v4

    invoke-virtual {v0, v2, v3}, Lapp/soundatlas/mobile/Main$MapView;->py(D)F

    move-result v3

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/DashPathEffect;

    iget-object v8, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-virtual {v8, v9}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v8

    int-to-float v8, v8

    iget-object v9, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const/high16 v10, 0x40800000    # 4.0f

    invoke-virtual {v9, v10}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v9

    int-to-float v9, v9

    const/4 v10, 0x2

    new-array v11, v10, [F

    const/4 v12, 0x0

    aput v8, v11, v12

    const/4 v8, 0x1

    aput v9, v11, v8

    invoke-direct {v6, v11, v5}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    iget v2, v0, Lapp/soundatlas/mobile/Main$MapView;->w:I

    if-nez v2, :cond_1

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget-object v2, v2, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v2, v2, Lapp/soundatlas/mobile/Scene;->safe:I

    int-to-double v5, v2

    move v2, v4

    move-wide v4, v5

    const/16 v6, -0x1a58

    invoke-virtual/range {v0 .. v6}, Lapp/soundatlas/mobile/Main$MapView;->ring(Landroid/graphics/Canvas;FFDI)V

    goto :goto_0

    :cond_1
    move v2, v4

    :goto_0
    iget-object v1, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 301
    iget-object v1, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget v1, v1, Lapp/soundatlas/mobile/Main;->place:I

    const/4 v4, 0x5

    if-ne v1, v4, :cond_2

    const-wide v4, 0x4097700000000000L    # 1500.0

    const v6, -0x5517e

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Lapp/soundatlas/mobile/Main$MapView;->ring(Landroid/graphics/Canvas;FFDI)V

    goto :goto_1

    :cond_2
    move-object/from16 v1, p1

    :goto_1
    move v7, v2

    move v9, v3

    .line 302
    new-array v11, v10, [[Lapp/soundatlas/mobile/Scene$Src;

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget-object v2, v2, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v2, v2, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    aput-object v2, v11, v12

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget-object v2, v2, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v2, v2, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    aput-object v2, v11, v8

    move v13, v12

    :goto_2
    const/high16 v14, 0x41200000    # 10.0f

    if-lt v13, v10, :cond_4

    .line 310
    sget-object v2, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    const/high16 v3, 0x40c00000    # 6.0f

    if-eqz v2, :cond_3

    iget v4, v2, Lapp/soundatlas/mobile/Engine;->flockTag:I

    if-ltz v4, :cond_3

    iget-wide v4, v2, Lapp/soundatlas/mobile/Engine;->flockX:D

    invoke-static {v4, v5}, Ljava/lang/Double;->isFinite(D)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 311
    iget-wide v4, v2, Lapp/soundatlas/mobile/Engine;->flockX:D

    invoke-static {v4, v5}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lapp/soundatlas/mobile/Main$MapView;->px(D)F

    move-result v4

    iget-wide v5, v2, Lapp/soundatlas/mobile/Engine;->flockY:D

    invoke-static {v5, v6}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lapp/soundatlas/mobile/Main$MapView;->py(D)F

    move-result v2

    iget-object v5, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    const v6, -0x66000e56

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-virtual {v5, v3}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 313
    :cond_3
    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    const v4, -0xedceb6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-virtual {v2, v14}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    const v4, -0x53120c

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-virtual {v2, v3}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 314
    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    const v3, -0x170b08

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    iget-object v3, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-virtual {v2, v14}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const/high16 v4, 0x41b80000    # 23.0f

    invoke-virtual {v3, v4}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v3

    int-to-float v3, v3

    iget-object v0, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    const-string v4, "\u2191 N"

    invoke-virtual {v1, v4, v2, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 315
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    return-void

    .line 302
    :cond_4
    aget-object v15, v11, v13

    array-length v2, v15

    move v3, v12

    :goto_3
    if-lt v3, v2, :cond_5

    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_2

    :cond_5
    aget-object v4, v15, v3

    .line 303
    iget-wide v5, v4, Lapp/soundatlas/mobile/Scene$Src;->lon:D

    invoke-virtual {v0, v5, v6}, Lapp/soundatlas/mobile/Main$MapView;->px(D)F

    move-result v5

    move-object/from16 v16, v11

    iget-wide v10, v4, Lapp/soundatlas/mobile/Scene$Src;->lat:D

    invoke-virtual {v0, v10, v11}, Lapp/soundatlas/mobile/Main$MapView;->py(D)F

    move-result v6

    const/high16 v10, -0x3e100000    # -30.0f

    cmpg-float v11, v5, v10

    if-ltz v11, :cond_d

    cmpg-float v10, v6, v10

    if-ltz v10, :cond_d

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main$MapView;->getWidth()I

    move-result v10

    add-int/lit8 v10, v10, 0x1e

    int-to-float v10, v10

    cmpl-float v10, v5, v10

    if-gtz v10, :cond_d

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main$MapView;->getHeight()I

    move-result v10

    add-int/lit8 v10, v10, 0x1e

    int-to-float v10, v10

    cmpl-float v10, v6, v10

    if-lez v10, :cond_6

    goto/16 :goto_9

    .line 304
    :cond_6
    iget v10, v4, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-eqz v10, :cond_8

    iget v10, v4, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget-object v11, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget v11, v11, Lapp/soundatlas/mobile/Main;->selectTag:I

    if-eq v10, v11, :cond_7

    iget v10, v4, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget-object v11, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget v11, v11, Lapp/soundatlas/mobile/Main;->moveTag:I

    if-ne v10, v11, :cond_8

    :cond_7
    iget-wide v10, v4, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    sget-object v17, Lapp/soundatlas/mobile/Scene;->COL:[I

    iget v8, v4, Lapp/soundatlas/mobile/Scene$Src;->k:I

    aget v8, v17, v8

    move/from16 v18, v8

    move v8, v2

    move v2, v5

    move-wide/from16 v19, v10

    move v10, v3

    move-object v11, v4

    move v3, v6

    move/from16 v6, v18

    move-wide/from16 v4, v19

    invoke-virtual/range {v0 .. v6}, Lapp/soundatlas/mobile/Main$MapView;->ring(Landroid/graphics/Canvas;FFDI)V

    goto :goto_4

    :cond_8
    move v8, v2

    move v10, v3

    move-object v11, v4

    move v2, v5

    move v3, v6

    .line 305
    :goto_4
    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    const v5, -0xe8cdba

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget v5, v11, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget-object v6, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget v6, v6, Lapp/soundatlas/mobile/Main;->selectTag:I

    if-ne v5, v6, :cond_9

    const/16 v5, 0x10

    goto :goto_5

    :cond_9
    const/16 v5, 0xd

    :goto_5
    int-to-float v5, v5

    invoke-virtual {v4, v5}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 306
    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    iget-boolean v5, v11, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    if-eqz v5, :cond_a

    sget-object v5, Lapp/soundatlas/mobile/Scene;->COL:[I

    iget v6, v11, Lapp/soundatlas/mobile/Scene$Src;->k:I

    aget v5, v5, v6

    goto :goto_6

    :cond_a
    const v5, -0x7c6b65

    :goto_6
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget v5, v11, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    iget-object v6, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    iget v6, v6, Lapp/soundatlas/mobile/Main;->selectTag:I

    if-ne v5, v6, :cond_b

    const/16 v5, 0xe

    goto :goto_7

    :cond_b
    const/16 v5, 0xb

    :goto_7
    int-to-float v5, v5

    invoke-virtual {v4, v5}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 307
    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    const v5, -0xefdacf

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    iget-object v5, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-virtual {v5, v14}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 308
    iget v4, v11, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-nez v4, :cond_c

    iget v4, v11, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    goto :goto_8

    :cond_c
    sget-object v4, Lapp/soundatlas/mobile/Scene;->N:[Ljava/lang/String;

    iget v5, v11, Lapp/soundatlas/mobile/Scene$Src;->k:I

    aget-object v4, v4, v5

    const/4 v5, 0x1

    invoke-virtual {v4, v12, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :goto_8
    iget-object v6, v0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const v11, 0x40533333    # 3.3f

    invoke-virtual {v6, v11}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v3

    iget-object v3, v0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_a

    :cond_d
    :goto_9
    move v10, v3

    move v5, v8

    move v8, v2

    :goto_a
    add-int/lit8 v3, v10, 0x1

    move v2, v8

    move-object/from16 v11, v16

    const/4 v10, 0x2

    move v8, v5

    goto/16 :goto_3
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 291
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iget-object p2, p0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const/high16 v0, 0x43aa0000    # 340.0f

    invoke-virtual {p2, v0}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result p2

    int-to-double v0, p1

    const-wide v2, 0x3fe8a3d70a3d70a4L    # 0.77

    mul-double/2addr v0, v2

    double-to-int v0, v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lapp/soundatlas/mobile/Main$MapView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 14

    .line 318
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lapp/soundatlas/mobile/Main$MapView;->dx:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lapp/soundatlas/mobile/Main$MapView;->dy:F

    return v1

    .line 319
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lapp/soundatlas/mobile/Main$MapView;->dx:F

    sub-float/2addr v0, v2

    float-to-double v2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v4, p0, Lapp/soundatlas/mobile/Main$MapView;->dy:F

    sub-float/2addr v0, v4

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v0, v4}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v0

    int-to-double v4, v0

    cmpg-double v0, v2, v4

    if-gez v0, :cond_1

    .line 320
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->performClick()Z

    iget-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->b:[D

    const/4 v2, 0x0

    aget-wide v3, v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v0, v5

    float-to-double v5, v0

    iget-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->b:[D

    const/4 v7, 0x2

    aget-wide v7, v0, v7

    aget-wide v9, v0, v2

    sub-double/2addr v7, v9

    mul-double/2addr v5, v7

    add-double v10, v3, v5

    const/4 v2, 0x3

    aget-wide v3, v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    float-to-double v5, p1

    iget-object p1, p0, Lapp/soundatlas/mobile/Main$MapView;->b:[D

    aget-wide v7, p1, v2

    aget-wide v12, p1, v1

    sub-double/2addr v7, v12

    mul-double/2addr v5, v7

    sub-double v8, v3, v5

    .line 321
    iget-object v7, p0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->xs()D

    move-result-wide v12

    invoke-virtual/range {v7 .. v13}, Lapp/soundatlas/mobile/Main;->mapTap(DDD)V

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 0

    .line 324
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result p0

    return p0
.end method

.method px(D)F
    .locals 5

    .line 292
    iget-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->b:[D

    const/4 v1, 0x0

    aget-wide v1, v0, v1

    sub-double/2addr p1, v1

    const/4 v3, 0x2

    aget-wide v3, v0, v3

    sub-double/2addr v3, v1

    div-double/2addr p1, v3

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->getWidth()I

    move-result p0

    int-to-double v0, p0

    mul-double/2addr p1, v0

    double-to-float p0, p1

    return p0
.end method

.method py(D)F
    .locals 5

    .line 292
    iget-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->b:[D

    const/4 v1, 0x3

    aget-wide v1, v0, v1

    sub-double p1, v1, p1

    const/4 v3, 0x1

    aget-wide v3, v0, v3

    sub-double/2addr v1, v3

    div-double/2addr p1, v1

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->getHeight()I

    move-result p0

    int-to-double v0, p0

    mul-double/2addr p1, v0

    double-to-float p0, p1

    return p0
.end method

.method ring(Landroid/graphics/Canvas;FFDI)V
    .locals 6

    .line 294
    iget-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main$MapView;->this$0:Lapp/soundatlas/mobile/Main;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    float-to-double v0, p2

    .line 295
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->xs()D

    move-result-wide v2

    mul-double/2addr v2, p4

    sub-double v2, v0, v2

    double-to-float p2, v2

    float-to-double v2, p3

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->ys()D

    move-result-wide v4

    mul-double/2addr v4, p4

    sub-double v4, v2, v4

    double-to-float p3, v4

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->xs()D

    move-result-wide v4

    mul-double/2addr v4, p4

    add-double/2addr v0, v4

    double-to-float p6, v0

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->ys()D

    move-result-wide v0

    mul-double/2addr p4, v0

    add-double/2addr v2, p4

    double-to-float p5, v2

    move p4, p6

    iget-object p6, p0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    iget-object p0, p0, Lapp/soundatlas/mobile/Main$MapView;->p:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method xs()D
    .locals 6

    .line 293
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->getWidth()I

    move-result v0

    int-to-double v0, v0

    iget-object p0, p0, Lapp/soundatlas/mobile/Main$MapView;->b:[D

    const/4 v2, 0x2

    aget-wide v2, p0, v2

    const/4 v4, 0x0

    aget-wide v4, p0, v4

    sub-double/2addr v2, v4

    const-wide v4, 0x40f3aff333333333L    # 80639.2

    mul-double/2addr v2, v4

    div-double/2addr v0, v2

    return-wide v0
.end method

.method ys()D
    .locals 6

    .line 293
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->getHeight()I

    move-result v0

    int-to-double v0, v0

    iget-object p0, p0, Lapp/soundatlas/mobile/Main$MapView;->b:[D

    const/4 v2, 0x3

    aget-wide v2, p0, v2

    const/4 v4, 0x1

    aget-wide v4, p0, v4

    sub-double/2addr v2, v4

    const-wide v4, 0x40fb206000000000L    # 111110.0

    mul-double/2addr v2, v4

    div-double/2addr v0, v2

    return-wide v0
.end method
