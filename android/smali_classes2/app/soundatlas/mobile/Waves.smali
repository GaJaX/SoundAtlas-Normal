.class public final Lapp/soundatlas/mobile/Waves;
.super Ljava/lang/Object;
.source "Waves.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/soundatlas/mobile/Waves$ActState;,
        Lapp/soundatlas/mobile/Waves$Motion;,
        Lapp/soundatlas/mobile/Waves$Ribbons;
    }
.end annotation


# static fields
.field private static final MODES:[Ljava/lang/String;

.field private static backdrop:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lapp/soundatlas/mobile/Waves$Motion;",
            ">;"
        }
    .end annotation
.end field

.field private static lastSample:F

.field private static lowHead:F

.field private static volatile signal:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 27
    const-string v0, "\u5300\u901f\u6162\u6d41"

    const-string v1, "\u9759\u6b62"

    const-string v2, "\u968f\u58f0\u97f3\u7f13\u7f13\u6d41\u52a8"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/soundatlas/mobile/Waves;->MODES:[Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lapp/soundatlas/mobile/Waves;->backdrop:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 0

    .line 84
    invoke-static {p0}, Lapp/soundatlas/mobile/Waves;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1()J
    .locals 2

    .line 28
    sget-wide v0, Lapp/soundatlas/mobile/Waves;->signal:J

    return-wide v0
.end method

.method static synthetic access$2(JJ)J
    .locals 0

    .line 88
    invoke-static {p0, p1, p2, p3}, Lapp/soundatlas/mobile/Waves;->age(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private static age(JJ)J
    .locals 1

    const/16 v0, 0x20

    ushr-long/2addr p2, v0

    sub-long/2addr p0, p2

    const-wide p2, 0xffffffffL

    and-long/2addr p0, p2

    return-wide p0
.end method

.method public static controls(Landroid/widget/LinearLayout;)V
    .locals 7

    .line 69
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 70
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v2, -0x413111

    .line 71
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0x11

    .line 72
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v0, v2}, Lapp/soundatlas/mobile/Waves;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u80cc\u666f\u52a8\u6548 \u00b7 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lapp/soundatlas/mobile/Waves;->MODES:[Ljava/lang/String;

    invoke-static {v0}, Lapp/soundatlas/mobile/Waves;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "mode"

    const/4 v6, 0x0

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0x37d4c6ab

    const v5, -0x3fefe1cf

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v3, 0x41b80000    # 23.0f

    .line 75
    invoke-static {v0, v3}, Lapp/soundatlas/mobile/Waves;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v3}, Lapp/soundatlas/mobile/Waves;->dp(Landroid/content/Context;F)I

    move-result v3

    const v4, -0x7fac9578

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 76
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v0, v3}, Lapp/soundatlas/mobile/Waves;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    new-instance p0, Lapp/soundatlas/mobile/Waves$$ExternalSyntheticLambda1;

    invoke-direct {p0, v0, v1}, Lapp/soundatlas/mobile/Waves$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 85
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static hero(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 10

    .line 90
    sget-object v0, Lapp/soundatlas/mobile/Waves;->backdrop:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/soundatlas/mobile/Waves$Motion;

    if-eqz v0, :cond_1

    .line 91
    iget-object v1, v0, Lapp/soundatlas/mobile/Waves$Motion;->hero:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p0, :cond_0

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Lapp/soundatlas/mobile/Waves$Motion;->hero:Ljava/lang/ref/WeakReference;

    :cond_0
    iget-object v2, v0, Lapp/soundatlas/mobile/Waves$Motion;->front:Lapp/soundatlas/mobile/Waves$Ribbons;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    iget v6, v0, Lapp/soundatlas/mobile/Waves$Motion;->world:I

    iget v7, v0, Lapp/soundatlas/mobile/Waves$Motion;->phase:F

    iget v8, v0, Lapp/soundatlas/mobile/Waves$Motion;->heave:F

    iget v9, v0, Lapp/soundatlas/mobile/Waves$Motion;->detail:F

    move-object v3, p1

    invoke-virtual/range {v2 .. v9}, Lapp/soundatlas/mobile/Waves$Ribbons;->paint(Landroid/graphics/Canvas;IIIFFF)V

    return-void

    :cond_1
    move-object v3, p1

    const p0, -0xecd8c3

    .line 92
    invoke-virtual {v3, p0}, Landroid/graphics/Canvas;->drawColor(I)V

    return-void
.end method

.method public static install(Landroid/app/Activity;)V
    .locals 5

    const v0, 0x1020002

    .line 53
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 54
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 55
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 56
    instance-of v3, v2, Landroid/widget/FrameLayout;

    if-eqz v3, :cond_1

    :goto_0
    return-void

    .line 57
    :cond_1
    new-instance v3, Lapp/soundatlas/mobile/Waves$Motion;

    invoke-direct {v3, p0}, Lapp/soundatlas/mobile/Waves$Motion;-><init>(Landroid/app/Activity;)V

    .line 58
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lapp/soundatlas/mobile/Waves;->backdrop:Ljava/lang/ref/WeakReference;

    .line 59
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const p0, -0xf7ebdc

    .line 60
    invoke-virtual {v4, p0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 61
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 62
    invoke-virtual {v2, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 63
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    invoke-virtual {v2}, Landroid/view/View;->requestApplyInsets()V

    return-void
.end method

.method static synthetic lambda$0(Landroid/content/Context;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    .line 77
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u80cc\u666f\u52a8\u6548"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 78
    sget-object v0, Lapp/soundatlas/mobile/Waves;->MODES:[Ljava/lang/String;

    invoke-static {p0}, Lapp/soundatlas/mobile/Waves;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "mode"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    new-instance v2, Lapp/soundatlas/mobile/Waves$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lapp/soundatlas/mobile/Waves$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {p2, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 82
    const-string p1, "\u53d6\u6d88"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic lambda$1(Landroid/content/Context;Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 79
    invoke-static {p0}, Lapp/soundatlas/mobile/Waves;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "mode"

    invoke-interface {p0, v0, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 80
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u80cc\u666f\u52a8\u6548 \u00b7 "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lapp/soundatlas/mobile/Waves;->MODES:[Ljava/lang/String;

    aget-object v0, v0, p3

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p0, Lapp/soundatlas/mobile/Waves;->backdrop:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lapp/soundatlas/mobile/Waves$Motion;

    if-eqz p0, :cond_0

    iput p3, p0, Lapp/soundatlas/mobile/Waves$Motion;->mode:I

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Waves$Motion;->invalidate()V

    .line 81
    :cond_0
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public static meter(Ljava/nio/ByteBuffer;)V
    .locals 10

    .line 35
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    const/16 v1, 0xf00

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 36
    sget v1, Lapp/soundatlas/mobile/Waves;->lastSample:F

    sget v2, Lapp/soundatlas/mobile/Waves;->lowHead:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v4, v3

    :goto_0
    add-int/lit8 v7, v5, 0x3

    if-lt v7, v0, :cond_1

    .line 46
    sput v2, Lapp/soundatlas/mobile/Waves;->lowHead:F

    sput v1, Lapp/soundatlas/mobile/Waves;->lastSample:F

    if-gtz v6, :cond_0

    return-void

    :cond_0
    int-to-float p0, v6

    div-float/2addr v3, p0

    const/high16 v0, 0x41500000    # 13.0f

    mul-float/2addr v3, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 48
    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x477fff00    # 65535.0f

    mul-float/2addr v1, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v1, v3

    float-to-int v1, v1

    div-float/2addr v4, p0

    const/high16 p0, 0x41b80000    # 23.0f

    mul-float/2addr v4, p0

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result p0

    mul-float/2addr p0, v2

    add-float/2addr p0, v3

    float-to-int p0, p0

    .line 49
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const/16 v0, 0x20

    shl-long/2addr v2, v0

    int-to-long v0, v1

    const/16 v4, 0x10

    shl-long/2addr v0, v4

    or-long/2addr v0, v2

    int-to-long v2, p0

    or-long/2addr v0, v2

    sput-wide v0, Lapp/soundatlas/mobile/Waves;->signal:J

    return-void

    .line 39
    :cond_1
    invoke-virtual {p0, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {p0, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v8, v9

    int-to-short v8, v8

    int-to-float v8, v8

    add-int/lit8 v9, v5, 0x2

    .line 40
    invoke-virtual {p0, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    invoke-virtual {p0, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v7, v9

    int-to-short v7, v7

    int-to-float v7, v7

    add-float/2addr v8, v7

    const/high16 v7, 0x37800000

    mul-float/2addr v7, v8

    sub-float v8, v7, v2

    const v9, 0x3eab851f    # 0.335f

    mul-float/2addr v8, v9

    add-float/2addr v2, v8

    .line 43
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v8

    add-float/2addr v3, v8

    sub-float v8, v7, v2

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v9, 0x3f3851ec    # 0.72f

    mul-float/2addr v8, v9

    sub-float v1, v7, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v9, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, v9

    add-float/2addr v8, v1

    add-float/2addr v4, v8

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v5, 0x30

    move v1, v7

    goto/16 :goto_0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 84
    const-string v0, "background-motion"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static wake()V
    .locals 1

    .line 87
    sget-object v0, Lapp/soundatlas/mobile/Waves;->backdrop:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/soundatlas/mobile/Waves$Motion;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Waves$Motion;->invalidate()V

    :cond_0
    return-void
.end method
