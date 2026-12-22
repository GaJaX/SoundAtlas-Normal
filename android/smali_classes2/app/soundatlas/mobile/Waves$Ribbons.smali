.class final Lapp/soundatlas/mobile/Waves$Ribbons;
.super Ljava/lang/Object;
.source "Waves.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/soundatlas/mobile/Waves;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ribbons"
.end annotation


# instance fields
.field h:I

.field final hero:Z

.field final ink:[[I

.field lastWorld:I

.field light:Landroid/graphics/RadialGradient;

.field final paint:Landroid/graphics/Paint;

.field final path:Landroid/graphics/Path;

.field final ramp:[Landroid/graphics/LinearGradient;

.field sky:Landroid/graphics/LinearGradient;

.field final top:[[I

.field w:I


# direct methods
.method constructor <init>(Z)V
    .locals 5

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Ribbons;->path:Landroid/graphics/Path;

    const/4 v0, 0x4

    .line 135
    new-array v0, v0, [Landroid/graphics/LinearGradient;

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Ribbons;->ramp:[Landroid/graphics/LinearGradient;

    const v0, -0xf5ebdb

    const v1, -0xead7bc

    const v2, -0xefd8c0

    .line 136
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    const v1, -0xf4e6e2

    const v2, -0xdfc6c9

    const v3, -0xebd2d4

    filled-new-array {v3, v1, v2}, [I

    move-result-object v1

    const v2, -0xede6d2

    const v3, -0xccd8ba

    const v4, -0xdad9bc

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[I

    move-result-object v0

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Ribbons;->top:[[I

    const v0, -0xb98363

    const v1, -0x722e23

    const v2, -0xe2c4a5

    .line 137
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    const v1, -0xbe7187

    const v2, -0x482b60

    const v3, -0xdeb8bd

    filled-new-array {v3, v1, v2}, [I

    move-result-object v1

    const v2, -0x86905f

    const v3, -0x2f5733

    const v4, -0xc1caa3

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[I

    move-result-object v0

    iput-object v0, p0, Lapp/soundatlas/mobile/Waves$Ribbons;->ink:[[I

    const/4 v0, -0x1

    .line 139
    iput v0, p0, Lapp/soundatlas/mobile/Waves$Ribbons;->lastWorld:I

    .line 140
    iput-boolean p1, p0, Lapp/soundatlas/mobile/Waves$Ribbons;->hero:Z

    return-void
.end method

.method static withAlpha(II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method paint(Landroid/graphics/Canvas;IIIFFF)V
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    if-lez v1, :cond_9

    if-gtz v2, :cond_0

    goto/16 :goto_8

    :cond_0
    move/from16 v3, p4

    .line 154
    invoke-virtual {v0, v1, v2, v3}, Lapp/soundatlas/mobile/Waves$Ribbons;->shaders(III)V

    .line 155
    iget-object v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->sky:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    int-to-float v6, v1

    iget v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v7, v1

    iget-object v8, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 156
    iget-object v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    iget-object v3, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->light:Landroid/graphics/RadialGradient;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    int-to-float v12, v1

    iget v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v13, v1

    iget-object v14, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x4

    if-lt v3, v4, :cond_1

    .line 171
    iget-object v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    .line 159
    :cond_1
    iget v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v5, v4

    iget-boolean v6, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->hero:Z

    int-to-float v7, v3

    if-eqz v6, :cond_2

    const v8, 0x3dc8b439

    mul-float/2addr v7, v8

    const v8, 0x3efae148    # 0.49f

    goto :goto_1

    :cond_2
    const v8, 0x3e16872b    # 0.147f

    mul-float/2addr v7, v8

    const v8, 0x3e428f5c    # 0.19f

    :goto_1
    add-float/2addr v7, v8

    mul-float/2addr v5, v7

    int-to-float v4, v4

    if-eqz v6, :cond_3

    const v7, 0x3db851ec    # 0.09f

    goto :goto_2

    :cond_3
    const v7, 0x3d3020c5    # 0.043f

    :goto_2
    if-eqz v6, :cond_4

    const v6, 0x3da7ef9e    # 0.082f

    goto :goto_3

    :cond_4
    const v6, 0x3d1ba5e3    # 0.038f

    :goto_3
    mul-float v6, v6, p6

    add-float/2addr v7, v6

    mul-float/2addr v4, v7

    .line 161
    iget-object v6, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->path:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->rewind()V

    const/4 v6, 0x0

    :goto_4
    const/16 v7, 0x1e

    if-le v6, v7, :cond_6

    .line 168
    iget-object v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->path:Landroid/graphics/Path;

    iget v5, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    int-to-float v5, v5

    iget v6, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->path:Landroid/graphics/Path;

    iget v5, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v5, v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 169
    iget-object v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    iget-object v5, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->ramp:[Landroid/graphics/LinearGradient;

    aget-object v5, v5, v3

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    iget-boolean v5, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->hero:Z

    if-eqz v5, :cond_5

    const/16 v5, 0xe8

    goto :goto_5

    :cond_5
    const/16 v5, 0xc1

    :goto_5
    const/high16 v6, 0x41c80000    # 25.0f

    mul-float v6, v6, p7

    float-to-int v6, v6

    add-int/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->paint:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual {v9, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_6
    move-object/from16 v9, p1

    .line 163
    iget v7, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    mul-int/2addr v7, v6

    int-to-float v7, v7

    const/high16 v8, 0x41f00000    # 30.0f

    div-float/2addr v7, v8

    int-to-float v10, v6

    div-float/2addr v10, v8

    float-to-double v10, v10

    const-wide v12, 0x4018cccccccccccdL    # 6.2

    mul-double/2addr v12, v10

    move/from16 v8, p5

    float-to-double v14, v8

    const-wide v16, 0x3fed70a3d70a3d71L    # 0.92

    mul-double v16, v16, v14

    add-double v12, v12, v16

    int-to-double v1, v3

    const-wide v16, 0x3fe428f5c28f5c29L    # 0.63

    mul-double v16, v16, v1

    add-double v12, v12, v16

    .line 164
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    const-wide v16, 0x3fe570a3d70a3d71L    # 0.67

    mul-double v12, v12, v16

    const-wide v16, 0x4026333333333333L    # 11.1

    mul-double v16, v16, v10

    const-wide v18, 0x3fe47ae147ae147bL    # 0.64

    mul-double v18, v18, v14

    sub-double v16, v16, v18

    const-wide v18, 0x3fe5c28f5c28f5c3L    # 0.68

    mul-double v18, v18, v1

    add-double v16, v16, v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    const-wide v18, 0x3fd5c28f5c28f5c3L    # 0.34

    mul-double v16, v16, v18

    add-double v12, v12, v16

    double-to-float v12, v12

    mul-float/2addr v12, v4

    add-float/2addr v12, v5

    .line 165
    iget v13, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v13, v13

    move-wide/from16 v16, v1

    iget-boolean v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->hero:Z

    if-eqz v1, :cond_7

    const v1, 0x3ce56042    # 0.028f

    goto :goto_6

    :cond_7
    const v1, 0x3c9374bc    # 0.018f

    :goto_6
    mul-float/2addr v13, v1

    mul-float v13, v13, p7

    const-wide v1, 0x4020666666666666L    # 8.2

    mul-double/2addr v10, v1

    const-wide v1, 0x3ff0f5c28f5c28f6L    # 1.06

    mul-double/2addr v14, v1

    add-double/2addr v10, v14

    add-double v10, v10, v16

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v13, v1

    add-float/2addr v12, v13

    .line 166
    iget-object v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->path:Landroid/graphics/Path;

    if-nez v6, :cond_8

    invoke-virtual {v1, v7, v12}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_7

    :cond_8
    invoke-virtual {v1, v7, v12}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_7
    add-int/lit8 v6, v6, 0x1

    const/16 v2, 0xff

    goto/16 :goto_4

    :cond_9
    :goto_8
    return-void
.end method

.method shaders(III)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 142
    iget v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    if-ne v1, v4, :cond_0

    iget v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    if-ne v2, v4, :cond_0

    iget v4, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->lastWorld:I

    if-ne v3, v4, :cond_0

    goto :goto_2

    .line 143
    :cond_0
    iput v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    iput v2, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    iput v3, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->lastWorld:I

    .line 144
    new-instance v5, Landroid/graphics/LinearGradient;

    iget v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    int-to-float v1, v1

    const v2, 0x3f1c28f6    # 0.61f

    mul-float v8, v1, v2

    iget v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v9, v1

    iget-object v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->top:[[I

    aget-object v10, v1, v3

    const/4 v11, 0x0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->sky:Landroid/graphics/LinearGradient;

    .line 145
    new-instance v6, Landroid/graphics/RadialGradient;

    iget v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    int-to-float v2, v1

    const v4, 0x3f30a3d7    # 0.69f

    mul-float v7, v2, v4

    iget v2, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v4, v2

    const v5, 0x3e75c28f    # 0.24f

    mul-float v8, v4, v5

    int-to-float v1, v1

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v4

    int-to-float v2, v2

    const v4, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 146
    iget-object v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->ink:[[I

    aget-object v1, v1, v3

    const/4 v2, 0x2

    aget v1, v1, v2

    iget-boolean v5, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->hero:Z

    if-eqz v5, :cond_1

    const/16 v5, 0x59

    goto :goto_0

    :cond_1
    const/16 v5, 0x35

    :goto_0
    invoke-static {v1, v5}, Lapp/soundatlas/mobile/Waves$Ribbons;->withAlpha(II)I

    move-result v1

    const v5, 0x274660

    filled-new-array {v1, v5}, [I

    move-result-object v10

    const/4 v11, 0x0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 145
    iput-object v6, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->light:Landroid/graphics/RadialGradient;

    const/4 v1, 0x0

    move v5, v1

    :goto_1
    const/4 v6, 0x4

    if-lt v5, v6, :cond_2

    :goto_2
    return-void

    .line 148
    :cond_2
    iget-object v7, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->ramp:[Landroid/graphics/LinearGradient;

    new-instance v8, Landroid/graphics/LinearGradient;

    iget v9, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->w:I

    int-to-float v10, v9

    const v11, 0x3da3d70a    # 0.08f

    mul-float/2addr v10, v11

    iget v11, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->h:I

    int-to-float v12, v11

    iget-boolean v13, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->hero:Z

    if-eqz v13, :cond_3

    const v14, 0x3eb33333    # 0.35f

    goto :goto_3

    :cond_3
    const v14, 0x3e0f5c29    # 0.14f

    :goto_3
    mul-float/2addr v12, v14

    int-to-float v9, v9

    mul-float/2addr v9, v4

    int-to-float v11, v11

    const v14, 0x3f7d70a4    # 0.99f

    mul-float/2addr v11, v14

    .line 149
    iget-object v14, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->ink:[[I

    aget-object v14, v14, v3

    aget v14, v14, v1

    if-eqz v13, :cond_4

    const/16 v13, 0x6e

    goto :goto_4

    :cond_4
    const/16 v13, 0x52

    :goto_4
    invoke-static {v14, v13}, Lapp/soundatlas/mobile/Waves$Ribbons;->withAlpha(II)I

    move-result v13

    iget-object v14, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->ink:[[I

    aget-object v14, v14, v3

    const/4 v15, 0x1

    aget v14, v14, v15

    iget-boolean v15, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->hero:Z

    if-eqz v15, :cond_5

    mul-int/lit8 v15, v5, 0xd

    rsub-int v15, v15, 0x82

    goto :goto_5

    :cond_5
    mul-int/lit8 v15, v5, 0x9

    rsub-int/lit8 v15, v15, 0x5c

    :goto_5
    invoke-static {v14, v15}, Lapp/soundatlas/mobile/Waves$Ribbons;->withAlpha(II)I

    move-result v14

    iget-object v15, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->ink:[[I

    aget-object v15, v15, v3

    aget v15, v15, v2

    iget-boolean v1, v0, Lapp/soundatlas/mobile/Waves$Ribbons;->hero:Z

    if-eqz v1, :cond_6

    mul-int/lit8 v1, v5, 0x8

    rsub-int/lit8 v1, v1, 0x5b

    goto :goto_6

    :cond_6
    mul-int/lit8 v1, v5, 0x5

    rsub-int/lit8 v1, v1, 0x33

    :goto_6
    invoke-static {v15, v1}, Lapp/soundatlas/mobile/Waves$Ribbons;->withAlpha(II)I

    move-result v1

    const v15, 0x101824

    filled-new-array {v13, v14, v1, v15}, [I

    move-result-object v13

    .line 150
    new-array v14, v6, [F

    fill-array-data v14, :array_0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v16, v11

    move v11, v9

    move v9, v10

    move v10, v12

    move/from16 v12, v16

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 148
    aput-object v8, v7, v5

    add-int/lit8 v5, v5, 0x1

    const/4 v1, 0x0

    goto/16 :goto_1

    nop

    :array_0
    .array-data 4
        0x0
        0x3eb851ec    # 0.36f
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method
