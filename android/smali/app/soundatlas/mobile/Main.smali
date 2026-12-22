.class public final Lapp/soundatlas/mobile/Main;
.super Landroid/app/Activity;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/soundatlas/mobile/Main$Change;,
        Lapp/soundatlas/mobile/Main$Hero;,
        Lapp/soundatlas/mobile/Main$MapView;
    }
.end annotation


# instance fields
.field final BG:I

.field final CYAN:I

.field final GLOW:I

.field final INK:I

.field final MUTE:I

.field final WHITE:I

.field body:Landroid/widget/LinearLayout;

.field caption:Landroid/widget/TextView;

.field clock:Landroid/widget/TextView;

.field data:Lorg/json/JSONObject;

.field dim:Z

.field dock:Landroid/widget/LinearLayout;

.field groups:Lorg/json/JSONArray;

.field headingLabel:Landroid/widget/TextView;

.field lastShownError:Ljava/lang/String;

.field layers:Lorg/json/JSONArray;

.field map:Lapp/soundatlas/mobile/Main$MapView;

.field maps:[Landroid/graphics/Bitmap;

.field moveTag:I

.field nav:Landroid/widget/LinearLayout;

.field oldBrightness:F

.field opts:Lorg/json/JSONObject;

.field place:I

.field play:Landroid/widget/TextView;

.field root:Landroid/widget/LinearLayout;

.field scene:Lapp/soundatlas/mobile/Scene;

.field sceneSummary:Landroid/widget/TextView;

.field scroll:Landroid/widget/ScrollView;

.field selectTag:I

.field tab:I

.field final ticker:Ljava/lang/Runnable;

.field final ui:Landroid/os/Handler;

.field wasRunning:Z

.field zoom:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 3
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const v0, -0xf8ebdc

    .line 4
    iput v0, p0, Lapp/soundatlas/mobile/Main;->BG:I

    const v0, -0x170b08

    iput v0, p0, Lapp/soundatlas/mobile/Main;->WHITE:I

    const v0, -0x573d2e

    iput v0, p0, Lapp/soundatlas/mobile/Main;->MUTE:I

    const v0, -0x53120c

    iput v0, p0, Lapp/soundatlas/mobile/Main;->CYAN:I

    const v0, -0x341007

    iput v0, p0, Lapp/soundatlas/mobile/Main;->GLOW:I

    const v0, -0xefdacf

    iput v0, p0, Lapp/soundatlas/mobile/Main;->INK:I

    const/16 v0, 0x9

    .line 7
    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->maps:[Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    iput v0, p0, Lapp/soundatlas/mobile/Main;->tab:I

    const/4 v1, 0x1

    iput v1, p0, Lapp/soundatlas/mobile/Main;->zoom:I

    const/4 v1, -0x1

    iput v1, p0, Lapp/soundatlas/mobile/Main;->place:I

    iput v0, p0, Lapp/soundatlas/mobile/Main;->selectTag:I

    iput v0, p0, Lapp/soundatlas/mobile/Main;->moveTag:I

    .line 8
    iput-boolean v0, p0, Lapp/soundatlas/mobile/Main;->dim:Z

    iput-boolean v0, p0, Lapp/soundatlas/mobile/Main;->wasRunning:Z

    const-string v0, ""

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->lastShownError:Ljava/lang/String;

    .line 9
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->ui:Landroid/os/Handler;

    .line 10
    new-instance v0, Lapp/soundatlas/mobile/Main$1;

    invoke-direct {v0, p0}, Lapp/soundatlas/mobile/Main$1;-><init>(Lapp/soundatlas/mobile/Main;)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->ticker:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic lambda$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 61
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$15(Lapp/soundatlas/mobile/Main$Change;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 122
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    invoke-interface {p0, p2}, Lapp/soundatlas/mobile/Main$Change;->accept(I)V

    return-void
.end method

.method static synthetic lambda$2(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 67
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method static synthetic lambda$3(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 68
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method


# virtual methods
.method about()V
    .locals 6

    .line 281
    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Android \u539f\u751f UI + ARM64 \u539f\u751f\u6df7\u97f3 + AudioTrack\nminSdk 29 \u00b7 targetSdk 36 \u00b7 \u7acb\u4f53\u58f0\u3002\n\n\u58f0\u8def\uff1a\u8ddd\u79bb\u8870\u51cf\u3001\u7a97\u6237\u6ee4\u6ce2\u3001\u8857\u533a\u4e0e\u5c71\u5411\u4f59\u97f3\u4e3a\u7269\u7406\u8fd1\u4f3c\u3002\u4e0d\u662f\u73b0\u573a\u58f0\u5b66\u6d4b\u91cf\u3002\n\u672c\u6b21\u7cfb\u7edf\u7f13\u51b2\u6b20\u8f7d\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lapp/soundatlas/mobile/Engine;->underruns:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u8fbe\u5230\u6df7\u97f3\u4e0a\u9650\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lapp/soundatlas/mobile/Engine;->voicesDropped:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "Android \u539f\u751f UI + ARM64 \u539f\u751f\u6df7\u97f3 + AudioTrack\nminSdk 29 \u00b7 targetSdk 36 \u00b7 \u7acb\u4f53\u58f0\u3002\n\n\u58f0\u8def\uff1a\u8ddd\u79bb\u8870\u51cf\u3001\u7a97\u6237\u6ee4\u6ce2\u3001\u8857\u533a\u4e0e\u5c71\u5411\u4f59\u97f3\u4e3a\u7269\u7406\u8fd1\u4f3c\u3002\u4e0d\u662f\u73b0\u573a\u58f0\u5b66\u6d4b\u91cf\u3002"

    .line 282
    :goto_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "credits.txt"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    const v3, 0x222e0

    invoke-static {v2, v3}, Lapp/soundatlas/mobile/Scene;->txt(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 283
    :catch_0
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0x170b08

    invoke-virtual {p0, v0, v2, v3}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v2, 0x41980000    # 19.0f

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v5

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    invoke-virtual {p0, v4}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "\u5173\u4e8e\u8fd9\u7247\u58f0\u666f"

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u5173\u95ed"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method build()V
    .locals 10

    .line 65
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 66
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    const v2, -0xebcfbb

    const v3, -0xf8ebdc

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v1, v4}, Lapp/soundatlas/mobile/Main;->shape(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->setContentView(Landroid/view/View;)V

    .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_0

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda40;

    invoke-direct {v2}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda40;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 68
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda41;

    invoke-direct {v2}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda41;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 69
    :cond_1
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestApplyInsets()V

    .line 70
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {p0, v3}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {p0, v6}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v7

    invoke-virtual {v0, v2, v5, v7, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41300000    # 11.0f

    const v5, -0x53120c

    .line 71
    const-string v7, "\u58f0\u5883  /  SOUND ATLAS"

    invoke-virtual {p0, v7, v2, v5}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const v5, 0x3e6b851f    # 0.23f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v5, 0x4

    invoke-virtual {p0, v0, v2, v5}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 72
    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda42;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v5, "\u5173\u4e8e"

    invoke-virtual {p0, v5, v1, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42820000    # 65.0f

    invoke-virtual {p0, v7}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-virtual {p0, v8}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->nav:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v5

    invoke-virtual {p0, v4}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v4

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {p0, v8}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v8

    invoke-virtual {v0, v5, v4, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->nav:Landroid/widget/LinearLayout;

    const v4, -0xefddca

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 74
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lapp/soundatlas/mobile/Main;->scroll:Landroid/widget/ScrollView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v5

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v7

    invoke-virtual {p0, v6}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v6

    invoke-virtual {v0, v5, v1, v7, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 76
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v1

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {p0, v5}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v5

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    invoke-virtual {p0, v3}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v5, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x1

    .line 77
    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->render(Z)V

    invoke-static/range {p0 .. p0}, Lapp/soundatlas/mobile/Waves;->install(Landroid/app/Activity;)V

    return-void
.end method

.method choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V
    .locals 1

    .line 122
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda47;

    invoke-direct {p1, p4}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda47;-><init>(Lapp/soundatlas/mobile/Main$Change;)V

    invoke-virtual {p0, p2, p3, p1}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u53d6\u6d88"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method col()Landroid/widget/LinearLayout;
    .locals 1

    .line 47
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method dark()V
    .locals 5

    .line 159
    iget-boolean v0, p0, Lapp/soundatlas/mobile/Main;->dim:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/soundatlas/mobile/Main;->dim:Z

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    iput v0, p0, Lapp/soundatlas/mobile/Main;->oldBrightness:F

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const v1, 0x3d23d70a    # 0.04f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 160
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, -0xfcf7f1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v2, 0x42640000    # 57.0f

    const v3, -0x987362

    const-string v4, "\u263e"

    invoke-virtual {p0, v4, v2, v3}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v2, 0x41b80000    # 23.0f

    const v3, -0x7e6a5f

    .line 161
    const-string v4, "\u591c\u6df1\u4e86"

    invoke-virtual {p0, v4, v2, v3}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v0, v2, v1}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v1, 0x19

    .line 162
    invoke-virtual {p0, v0, v1}, Lapp/soundatlas/mobile/Main;->space(Landroid/widget/LinearLayout;I)V

    new-instance v1, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda26;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v2, "\u56de\u5230\u58f0\u666f"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v1}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, 0x1020002

    .line 163
    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method dp(F)I
    .locals 2

    .line 12
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    float-to-double p0, p0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p0, v0

    double-to-int p0, p0

    return p0
.end method

.method edit(I)V
    .locals 14

    .line 215
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->src(I)Lapp/soundatlas/mobile/Scene$Src;

    move-result-object v0

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->obj(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v0, :cond_a

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 216
    :cond_0
    iput p1, p0, Lapp/soundatlas/mobile/Main;->selectTag:I

    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->map:Lapp/soundatlas/mobile/Main$MapView;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lapp/soundatlas/mobile/Main$MapView;->invalidate()V

    .line 217
    :cond_1
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v3

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {p0, v5}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v5

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {p0, v6}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v7

    invoke-virtual {v4, v3, v5, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 218
    new-instance v2, Ljava/lang/StringBuilder;

    iget-wide v7, v0, Lapp/soundatlas/mobile/Scene$Src;->d:D

    invoke-static {v7, v8}, Lapp/soundatlas/mobile/Scene;->dstr(D)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v3, v3, Lapp/soundatlas/mobile/Scene;->world:I

    iget-wide v7, v0, Lapp/soundatlas/mobile/Scene$Src;->lat:D

    iget-wide v9, v0, Lapp/soundatlas/mobile/Scene$Src;->lon:D

    invoke-static {v3, v7, v8, v9, v10}, Lapp/soundatlas/mobile/Scene;->water(IDD)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, " \u00b7 \u6d77\u4e0a"

    goto :goto_0

    :cond_2
    const-string v3, " \u00b7 \u9646\u5730"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, -0x573d2e

    invoke-virtual {p0, v2, v6, v3}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/4 v11, 0x2

    invoke-virtual {p0, v4, v2, v11}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 219
    iget v2, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v12, 0x5

    const/4 v13, 0x0

    if-nez v2, :cond_3

    iget v8, v0, Lapp/soundatlas/mobile/Scene$Src;->n:I

    new-instance v10, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda27;

    invoke-direct {v10, p0, v1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda27;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    const-string v5, "\u53ea\u6570"

    const/4 v6, 0x1

    const/16 v7, 0x18

    const-string v9, " \u53ea"

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    goto/16 :goto_3

    :cond_3
    move-object v3, p0

    .line 221
    iget-wide v5, v0, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v8, v5

    new-instance v10, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda29;

    invoke-direct {v10, v3, v1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda29;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    const-string v5, "\u97f3\u91cf"

    const/4 v6, 0x0

    const/16 v7, 0x64

    const-string v9, "%"

    invoke-virtual/range {v3 .. v10}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    .line 222
    iget p0, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-eq p0, v12, :cond_5

    iget p0, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x4

    if-ne p0, v2, :cond_4

    goto :goto_1

    :cond_4
    const-string p0, "\u8303\u56f4"

    goto :goto_2

    :cond_5
    :goto_1
    const-string p0, "\u53ef\u95fb\u8303\u56f4"

    :goto_2
    move-object v5, p0

    iget-wide v6, v0, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    double-to-int v8, v6

    new-instance v10, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda30;

    invoke-direct {v10, v3, v1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda30;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    const/16 v6, 0x96

    const/16 v7, 0x2ee0

    const-string v9, " m"

    invoke-virtual/range {v3 .. v10}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    .line 223
    iget p0, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    invoke-static {p0}, Lapp/soundatlas/mobile/Scene;->event(I)Z

    move-result p0

    if-eqz p0, :cond_6

    iget-wide v5, v0, Lapp/soundatlas/mobile/Scene$Src;->freq:D

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v8, v5

    new-instance v10, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda31;

    invoke-direct {v10, v3, v1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda31;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    const-string v5, "\u6bcf\u5c0f\u65f6\u5e73\u5747"

    const/4 v6, 0x1

    const/16 v7, 0x8

    const-string v9, " \u6b21"

    invoke-virtual/range {v3 .. v10}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    .line 224
    :cond_6
    iget p0, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x7

    if-ne p0, v12, :cond_7

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v5, "\u8239\u578b \u00b7 "

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "\u6e21\u8f6e"

    const-string v6, "\u5c0f\u8239"

    const-string v7, "\u8d27\u8239"

    filled-new-array {v7, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Lapp/soundatlas/mobile/Scene$Src;->variant:I

    aget-object v5, v5, v6

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v5, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda32;

    invoke-direct {v5, v3, p1, v1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda32;-><init>(Lapp/soundatlas/mobile/Main;ILorg/json/JSONObject;)V

    invoke-virtual {v3, p0, v13, v5}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v3, v4, p0, v2}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_3

    .line 225
    :cond_7
    iget p0, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-ne p0, v11, :cond_8

    new-instance p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda33;

    invoke-direct {p0, v3, v1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda33;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    const-string v1, "\u96f7\u843d\u70b9"

    invoke-virtual {v3, v1, v13, p0}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v3, v4, p0, v2}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_3

    .line 226
    :cond_8
    new-instance p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda34;

    invoke-direct {p0, v3, p1, v1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda34;-><init>(Lapp/soundatlas/mobile/Main;ILorg/json/JSONObject;)V

    const-string v1, "\u5f3a\u5ea6"

    invoke-virtual {v3, v1, v13, p0}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v3, v4, p0, v2}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 228
    :goto_3
    new-instance p0, Landroid/widget/ScrollView;

    invoke-direct {p0, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 229
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget v2, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-nez v2, :cond_9

    iget-object v2, v0, Lapp/soundatlas/mobile/Scene$Src;->name:Ljava/lang/String;

    goto :goto_4

    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v5, Lapp/soundatlas/mobile/Scene;->N:[Ljava/lang/String;

    iget v6, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    aget-object v5, v5, v6

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, p1, -0x63

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v1, "\u5b8c\u6210"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 230
    invoke-virtual {v3}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 231
    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda35;

    invoke-direct {v2, v3, p1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda35;-><init>(Lapp/soundatlas/mobile/Main;I)V

    const-string v5, "\u8bd5\u542c"

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v1, v2, v12}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 232
    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;

    invoke-direct {v2, v3, p0, v0, p1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;-><init>(Lapp/soundatlas/mobile/Main;Landroid/app/AlertDialog;Lapp/soundatlas/mobile/Scene$Src;I)V

    const-string v0, "\u6362\u4f4d\u7f6e"

    invoke-virtual {v3, v0, v13, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v1, v0, v12}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 233
    new-instance v0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda37;

    invoke-direct {v0, v3, p1, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda37;-><init>(Lapp/soundatlas/mobile/Main;ILandroid/app/AlertDialog;)V

    const-string p1, "\u5220\u9664"

    invoke-virtual {v3, p1, v13, v0}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, v1, p1, v13}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const/16 p1, 0xe

    .line 234
    invoke-virtual {v3, v4, v1, p1}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance p1, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda28;

    invoke-direct {p1, v3}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda28;-><init>(Lapp/soundatlas/mobile/Main;)V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    :cond_a
    :goto_5
    return-void
.end method

.method exportFile()V
    .locals 3

    .line 270
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "\u58f0\u5883_\u914d\u65b9.json"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {p0, v0, v1}, Lapp/soundatlas/mobile/Main;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method glass()Landroid/widget/LinearLayout;
    .locals 5

    .line 63
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0xbe9f89

    const/high16 v2, 0x41c00000    # 24.0f

    const v3, -0x30dfc5b2

    const v4, -0x2befe0cd

    invoke-virtual {p0, v3, v4, v1, v2}, Lapp/soundatlas/mobile/Main;->shape(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method importFile()V
    .locals 2

    .line 267
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lapp/soundatlas/mobile/Main;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method label(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 45
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method synthetic lambda$11$app-soundatlas-mobile-Main(I)V
    .locals 2

    .line 116
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    const-string v1, "vol"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$16$app-soundatlas-mobile-Main(I)V
    .locals 4

    .line 123
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    const-string v1, "tilt"

    const-string v2, "open"

    const-string v3, "closed"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    const-string v1, "window"

    invoke-virtual {p0, v0, v1, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$17$app-soundatlas-mobile-Main(I)V
    .locals 4

    .line 126
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v0, v0, Lapp/soundatlas/mobile/Scene;->world:I

    if-ne p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 127
    :try_start_0
    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "world-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-static {p1, v0}, Lapp/soundatlas/mobile/Scene;->preset(II)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->setData(Lorg/json/JSONObject;)V

    iput v0, p0, Lapp/soundatlas/mobile/Main;->selectTag:I

    iput v0, p0, Lapp/soundatlas/mobile/Main;->moveTag:I

    const/4 p1, -0x1

    iput p1, p0, Lapp/soundatlas/mobile/Main;->place:I

    iput v0, p0, Lapp/soundatlas/mobile/Main;->tab:I

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 128
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method synthetic lambda$18$app-soundatlas-mobile-Main(II)V
    .locals 10

    .line 137
    :try_start_0
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->data:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    const-string v1, "backup-"

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne p2, v2, :cond_0

    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {p0, v3}, Lapp/soundatlas/mobile/Main;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p1, p2}, Lapp/soundatlas/mobile/Scene;->preset(II)Lorg/json/JSONObject;

    move-result-object v4

    .line 139
    :goto_0
    const-string v5, "controls"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 140
    const-string v6, "vol"

    const-string v7, "timer"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    move v7, v3

    :goto_1
    const/4 v8, 0x2

    if-lt v7, v8, :cond_2

    .line 141
    invoke-virtual {p0, v3}, Lapp/soundatlas/mobile/Main;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 142
    invoke-virtual {p0, v4}, Lapp/soundatlas/mobile/Main;->setData(Lorg/json/JSONObject;)V

    iput v3, p0, Lapp/soundatlas/mobile/Main;->tab:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->render(Z)V

    if-ne p2, v2, :cond_1

    const-string p1, "\u5df2\u6062\u590d\u4e0a\u4e00\u4e2a\u6df7\u97f3"

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u5e94\u7528 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lapp/soundatlas/mobile/Scene;->PRESETS:[[Ljava/lang/String;

    aget-object p1, v1, p1

    aget-object p1, p1, p2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    .line 140
    :cond_2
    aget-object v8, v6, v7

    iget-object v9, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    iget-object v9, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {p0, v5, v8, v9}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 143
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$19$app-soundatlas-mobile-Main([II)V
    .locals 1

    .line 147
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    aget p1, p1, p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "timer"

    invoke-virtual {p0, v0, p2, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$21$app-soundatlas-mobile-Main(I)V
    .locals 4

    .line 170
    iput p1, p0, Lapp/soundatlas/mobile/Main;->zoom:I

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    const-string v1, "area"

    const-string v2, "wide"

    const-string v3, "close"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    const-string v1, "zoom"

    invoke-virtual {p0, v0, v1, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$22$app-soundatlas-mobile-Main()V
    .locals 1

    .line 0
    const/4 v0, -0x1

    .line 173
    iput v0, p0, Lapp/soundatlas/mobile/Main;->place:I

    const/4 v0, 0x0

    iput v0, p0, Lapp/soundatlas/mobile/Main;->moveTag:I

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$23$app-soundatlas-mobile-Main(I)V
    .locals 0

    .line 175
    iput p1, p0, Lapp/soundatlas/mobile/Main;->place:I

    const/4 p1, 0x0

    iput p1, p0, Lapp/soundatlas/mobile/Main;->moveTag:I

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$24$app-soundatlas-mobile-Main(Lapp/soundatlas/mobile/Scene$Src;)V
    .locals 0

    .line 178
    iget p1, p1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->edit(I)V

    return-void
.end method

.method synthetic lambda$25$app-soundatlas-mobile-Main()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 185
    iput v0, p0, Lapp/soundatlas/mobile/Main;->tab:I

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$27$app-soundatlas-mobile-Main()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 186
    iput v0, p0, Lapp/soundatlas/mobile/Main;->tab:I

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$28$app-soundatlas-mobile-Main(Lorg/json/JSONObject;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 191
    const-string p2, "on"

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$29$app-soundatlas-mobile-Main(Lapp/soundatlas/mobile/Scene$Src;)V
    .locals 0

    .line 193
    iget p1, p1, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->edit(I)V

    return-void
.end method

.method synthetic lambda$30$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V
    .locals 4

    .line 0
    int-to-double v0, p2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    .line 194
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    const-string v0, "vol"

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$31$app-soundatlas-mobile-Main(I)V
    .locals 2

    .line 199
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    const-string v1, "gullVol"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$32$app-soundatlas-mobile-Main(I)V
    .locals 2

    .line 200
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    const-string v1, "safe"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$33$app-soundatlas-mobile-Main(I)V
    .locals 2

    .line 201
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    const-string v1, "street"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, v1, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$34$app-soundatlas-mobile-Main()V
    .locals 4

    .line 202
    const-string v0, "\u4e2d"

    const-string v1, "\u5bc6"

    const-string v2, "\u758f"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->density:I

    add-int/lit8 v1, v1, -0x1

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda50;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda50;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v3, "\u63a5\u53eb\u5bc6\u5ea6"

    invoke-virtual {p0, v3, v0, v1, v2}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void
.end method

.method synthetic lambda$35$app-soundatlas-mobile-Main(I)V
    .locals 2

    .line 202
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "density"

    invoke-virtual {p0, v0, v1, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$36$app-soundatlas-mobile-Main()V
    .locals 5

    .line 203
    const-string v0, "\u5357"

    const-string v1, "\u897f"

    const-string v2, "\u5317"

    const-string v3, "\u4e1c"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-wide v1, v1, Lapp/soundatlas/mobile/Scene;->heading:D

    const-wide v3, 0x3ff921fb54442d18L    # 1.5707963267948966

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    rem-int/lit8 v1, v1, 0x4

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda20;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v3, "\u9762\u671d\u54ea\u4e2a\u65b9\u5411"

    invoke-virtual {p0, v3, v0, v1, v2}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void
.end method

.method synthetic lambda$37$app-soundatlas-mobile-Main(I)V
    .locals 2

    .line 203
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    mul-int/lit8 p1, p1, 0x5a

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "heading"

    invoke-virtual {p0, v0, v1, p1}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$41$app-soundatlas-mobile-Main(Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 212
    iget-object p2, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-virtual {p0, p2, p1, p3}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$42$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V
    .locals 1

    .line 219
    const-string v0, "n"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$43$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V
    .locals 4

    .line 0
    int-to-double v0, p2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    .line 221
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    const-string v0, "vol"

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$44$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V
    .locals 1

    .line 222
    const-string v0, "radius"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->map:Lapp/soundatlas/mobile/Main$MapView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main$MapView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$45$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V
    .locals 1

    .line 223
    const-string v0, "freq"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void
.end method

.method synthetic lambda$46$app-soundatlas-mobile-Main(ILorg/json/JSONObject;)V
    .locals 3

    .line 224
    const-string v0, "\u6e21\u8f6e"

    const-string v1, "\u5c0f\u8239"

    const-string v2, "\u8d27\u8239"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->src(I)Lapp/soundatlas/mobile/Scene$Src;

    move-result-object p1

    iget p1, p1, Lapp/soundatlas/mobile/Scene$Src;->variant:I

    new-instance v1, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0, p2}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda49;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    const-string p2, "\u8239\u578b"

    invoke-virtual {p0, p2, v0, p1, v1}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void
.end method

.method synthetic lambda$47$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V
    .locals 1

    .line 224
    sget-object v0, Lapp/soundatlas/mobile/Engine;->TYPES:[Ljava/lang/String;

    aget-object p2, v0, p2

    const-string v0, "variant"

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    const-string p1, "\u8239\u578b\u5df2\u66f4\u65b0"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$48$app-soundatlas-mobile-Main(Lorg/json/JSONObject;)V
    .locals 3

    .line 225
    const-string v0, "\u53ea\u843d\u6d77\u4e0a"

    const-string v1, "\u53ea\u843d\u9646\u5730"

    const-string v2, "\u6d77\u9646\u5747\u53ef"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda0;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    const-string p1, "\u96f7\u843d\u70b9"

    const/4 v2, -0x1

    invoke-virtual {p0, p1, v0, v2, v1}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void
.end method

.method synthetic lambda$49$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V
    .locals 3

    .line 225
    const-string v0, "sea"

    const-string v1, "land"

    const-string v2, "any"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    aget-object p2, v0, p2

    const-string v0, "surface"

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    const-string p1, "\u96f7\u843d\u70b9\u5df2\u66f4\u65b0"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$5$app-soundatlas-mobile-Main(I)V
    .locals 0

    .line 82
    iput p1, p0, Lapp/soundatlas/mobile/Main;->tab:I

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$50$app-soundatlas-mobile-Main(ILorg/json/JSONObject;)V
    .locals 3

    .line 226
    const-string v0, "\u4e2d"

    const-string v1, "\u5f3a"

    const-string v2, "\u8f7b"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->src(I)Lapp/soundatlas/mobile/Scene$Src;

    move-result-object p1

    iget p1, p1, Lapp/soundatlas/mobile/Scene$Src;->intensity:I

    add-int/lit8 p1, p1, -0x1

    new-instance v1, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda51;

    invoke-direct {v1, p0, p2}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda51;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    const-string p2, "\u5f3a\u5ea6"

    invoke-virtual {p0, p2, v0, p1, v1}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void
.end method

.method synthetic lambda$51$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V
    .locals 1

    .line 0
    add-int/lit8 p2, p2, 0x1

    .line 226
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "intensity"

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    const-string p1, "\u5f3a\u5ea6\u5df2\u66f4\u65b0"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$52$app-soundatlas-mobile-Main(I)V
    .locals 0

    .line 231
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->preview(I)V

    return-void
.end method

.method synthetic lambda$53$app-soundatlas-mobile-Main(Landroid/app/AlertDialog;Lapp/soundatlas/mobile/Scene$Src;I)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 232
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    iget p1, p2, Lapp/soundatlas/mobile/Scene$Src;->k:I

    iput p1, p0, Lapp/soundatlas/mobile/Main;->place:I

    iput p3, p0, Lapp/soundatlas/mobile/Main;->moveTag:I

    const/4 p1, 0x1

    iput p1, p0, Lapp/soundatlas/mobile/Main;->tab:I

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$54$app-soundatlas-mobile-Main(ILandroid/app/AlertDialog;)V
    .locals 2

    .line 233
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5220\u9664\u8fd9\u4e2a\u58f0\u6e90\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda54;

    invoke-direct {v1, p0, p1, p2}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda54;-><init>(Lapp/soundatlas/mobile/Main;ILandroid/app/AlertDialog;)V

    const-string p0, "\u5220\u9664"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u53d6\u6d88"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$55$app-soundatlas-mobile-Main(ILandroid/app/AlertDialog;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/16 p3, 0x64

    if-ge p1, p3, :cond_0

    .line 233
    iget-object p3, p0, Lapp/soundatlas/mobile/Main;->groups:Lorg/json/JSONArray;

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p3, p1}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p4, p0, Lapp/soundatlas/mobile/Main;->layers:Lorg/json/JSONArray;

    sub-int/2addr p1, p3

    invoke-virtual {p4, p1}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    :goto_0
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x0

    iput p1, p0, Lapp/soundatlas/mobile/Main;->selectTag:I

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$56$app-soundatlas-mobile-Main(Landroid/content/DialogInterface;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 234
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void
.end method

.method synthetic lambda$57$app-soundatlas-mobile-Main(II)V
    .locals 1

    .line 245
    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    iget-boolean v0, v0, Lapp/soundatlas/mobile/Engine;->running:Z

    if-eqz v0, :cond_0

    sget-object p0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    iget-object p0, p0, Lapp/soundatlas/mobile/Engine;->previews:Ljava/util/concurrent/ConcurrentLinkedQueue;

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    if-lez p2, :cond_1

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p0, p1, p2}, Lapp/soundatlas/mobile/Main;->waitPreview(II)V

    :cond_1
    return-void
.end method

.method synthetic lambda$8$app-soundatlas-mobile-Main(ZI)V
    .locals 1

    .line 86
    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->scroll:Landroid/widget/ScrollView;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move p2, v0

    :cond_0
    invoke-virtual {p0, v0, p2}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method listen()V
    .locals 14

    .line 105
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->glass()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Lapp/soundatlas/mobile/Main$Hero;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$Hero;-><init>(Lapp/soundatlas/mobile/Main;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x430a0000    # 138.0f

    invoke-virtual {p0, v4}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0x53120c

    .line 106
    const-string v3, "\u25cf  \u79bb\u7ebf\u58f0\u666f     /     \u539f\u751f\u97f3\u9891"

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {p0, v3, v4, v2}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const v3, 0x3de147ae    # 0.11f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v3, 0xa

    invoke-virtual {p0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 107
    sget-object v2, Lapp/soundatlas/mobile/Scene;->WORLD:[Ljava/lang/String;

    iget-object v5, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v5, v5, Lapp/soundatlas/mobile/Scene;->world:I

    aget-object v2, v2, v5

    const/16 v5, 0x20

    invoke-virtual {p0, v2, v5}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 108
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v3, v3, Lapp/soundatlas/mobile/Scene;->preset:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "   \u00b7   "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u6eaa\u8fb9\u7684\u6811\u5f71"

    const-string v5, "\u697c\u4e0a\u7684\u8857\u666f"

    const-string v6, "\u9694\u7a97\u542c\u6d77\u6e7e"

    filled-new-array {v6, v3, v5}, [Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v5, v5, Lapp/soundatlas/mobile/Scene;->world:I

    aget-object v3, v3, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41600000    # 14.0f

    const v5, -0x573d2e

    invoke-virtual {p0, v2, v3, v5}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {p0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 109
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const v6, -0x341007

    const-string v7, ""

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {p0, v7, v8, v6}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lapp/soundatlas/mobile/Main;->caption:Landroid/widget/TextView;

    invoke-virtual {p0, v7, v4, v5}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lapp/soundatlas/mobile/Main;->clock:Landroid/widget/TextView;

    iget-object v4, p0, Lapp/soundatlas/mobile/Main;->caption:Landroid/widget/TextView;

    invoke-virtual {p0, v2, v4, v3}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v4, p0, Lapp/soundatlas/mobile/Main;->clock:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v4, 0x11

    invoke-virtual {p0, v1, v2, v4}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 110
    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda43;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda43;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v4, "\u6362\u73af\u5883"

    const/4 v6, 0x1

    invoke-virtual {p0, v4, v6, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v9, 0x7

    invoke-virtual {p0, v1, v2, v9}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda11;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v4, "\u6362\u9884\u8bbe"

    const/4 v10, 0x0

    invoke-virtual {p0, v4, v10, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v10}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const/16 v11, 0xb

    invoke-virtual {p0, v2, v1, v11}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 112
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->glass()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 113
    const-string v2, "\u4eca\u665a\u7684\u58f0\u97f3"

    const/16 v4, 0x12

    invoke-virtual {p0, v2, v4}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v10}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 114
    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v2, v2, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v4, v2

    move v6, v10

    move v12, v6

    :goto_0
    if-lt v6, v4, :cond_1

    .line 115
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v4, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v4, v4, Lapp/soundatlas/mobile/Scene;->world:I

    if-nez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v6, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v6, v6, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v6, v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " \u4e2a\u9e25\u7fa4  \u00b7  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_0
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6761\u73af\u5883\u8f68\u5f00\u542f"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v8, v5}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lapp/soundatlas/mobile/Main;->sceneSummary:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 116
    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-wide v2, v2, Lapp/soundatlas/mobile/Scene;->volume:D

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    mul-double/2addr v2, v4

    double-to-int v5, v2

    new-instance v7, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda44;

    invoke-direct {v7, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda44;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v2, "\u603b\u97f3\u91cf"

    const/4 v3, 0x0

    const/16 v4, 0x64

    const-string v6, "%"

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    .line 117
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u7a97\u6237 \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->winName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda45;

    invoke-direct {v4, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda45;-><init>(Lapp/soundatlas/mobile/Main;)V

    invoke-virtual {p0, v3, v10, v4}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x6

    invoke-virtual {p0, v2, v3, v4}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v3, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda46;

    invoke-direct {v3, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda46;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v4, "\u7184\u706f"

    invoke-virtual {p0, v4, v10, v3}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p0, v2, v3, v10}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {p0, v1, v2, v9}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 118
    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const/16 v3, 0xc

    invoke-virtual {p0, v2, v1, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 119
    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda9;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v3, "\u5bfc\u5165\u5df2\u6709\u914d\u65b9"

    invoke-virtual {p0, v3, v10, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v11}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lapp/soundatlas/mobile/Waves;->controls(Landroid/widget/LinearLayout;)V

    return-void

    .line 114
    :cond_1
    aget-object v13, v2, v6

    iget-boolean v13, v13, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    if-eqz v13, :cond_2

    add-int/lit8 v12, v12, 0x1

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0
.end method

.method mapPage()V
    .locals 15

    .line 168
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const-string v1, "\u5728\u6e2f\u53e3\u6446\u58f0\u97f3"

    const/16 v2, 0x1a

    invoke-virtual {p0, v1, v2}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {p0, v0, v1, v2}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 169
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const v1, -0x573d2e

    const-string v3, "\u9009\u4e00\u4e2a\u58f0\u6e90\uff0c\u518d\u70b9\u5730\u56fe\u3002\u70b9\u5df2\u6709\u6807\u8bb0\u53ef\u8bd5\u542c\u3001\u79fb\u52a8\u6216\u8c03\u8282\u3002"

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {p0, v3, v4, v1}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v3, 0x9

    invoke-virtual {p0, v0, v1, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 170
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    move v5, v1

    :goto_0
    const/4 v6, 0x3

    const/4 v7, 0x1

    if-lt v5, v6, :cond_b

    iget-object v5, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const/16 v6, 0xc

    invoke-virtual {p0, v5, v0, v6}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 171
    new-instance v0, Lapp/soundatlas/mobile/Main$MapView;

    invoke-direct {v0, p0}, Lapp/soundatlas/mobile/Main$MapView;-><init>(Lapp/soundatlas/mobile/Main;)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->map:Lapp/soundatlas/mobile/Main$MapView;

    iget-object v5, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    invoke-virtual {p0, v5, v0, v6}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 172
    iget v0, p0, Lapp/soundatlas/mobile/Main;->place:I

    if-ltz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u70b9\u5730\u56fe"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lapp/soundatlas/mobile/Main;->moveTag:I

    if-nez v5, :cond_0

    const-string v5, "\u653e\u7f6e"

    goto :goto_1

    :cond_0
    const-string v5, "\u79fb\u52a8"

    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\uff1a"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lapp/soundatlas/mobile/Scene;->N:[Ljava/lang/String;

    iget v8, p0, Lapp/soundatlas/mobile/Main;->place:I

    aget-object v5, v5, v8

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_1
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v0, v0, Lapp/soundatlas/mobile/Scene;->world:I

    if-nez v0, :cond_2

    const-string v0, "\u542c\u70b9 \u00b7 \u865a\u7ebf\u5185\u4e0d\u6446\u9e25\u7fa4"

    goto :goto_2

    :cond_2
    const-string v0, "\u542c\u70b9 \u00b7 \u62d6\u52a8\u4e0d\u6539\u4f4d\u7f6e\uff0c\u70b9\u4e00\u4e0b\u653e\u7f6e"

    :goto_2
    const v5, -0x53120c

    invoke-virtual {p0, v0, v4, v5}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iget-object v5, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v5, v0, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 173
    iget v0, p0, Lapp/soundatlas/mobile/Main;->place:I

    const/4 v8, 0x4

    if-ltz v0, :cond_3

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    new-instance v3, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda3;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v5, "\u53d6\u6d88\u653e\u7f6e"

    invoke-virtual {p0, v5, v1, v3}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p0, v0, v3, v8}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 174
    :cond_3
    sget-object v0, Lapp/soundatlas/mobile/Scene;->PALETTE:[[I

    iget-object v3, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v3, v3, Lapp/soundatlas/mobile/Scene;->world:I

    aget-object v9, v0, v3

    move v10, v1

    .line 175
    :goto_3
    array-length v0, v9

    if-lt v10, v0, :cond_7

    .line 176
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v0, v0, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v0, v0

    if-lez v0, :cond_6

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->glass()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v2, "\u9e25\u7fa4\u4f4d\u7f6e"

    const/16 v3, 0x11

    invoke-virtual {p0, v2, v3}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v0, v2, v1}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 177
    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v2, v2, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v3, v2

    move v5, v1

    :goto_4
    if-lt v5, v3, :cond_4

    .line 179
    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0xe

    invoke-virtual {p0, v1, v0, v2}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void

    .line 177
    :cond_4
    aget-object v6, v2, v5

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    iget-object v10, v6, Lapp/soundatlas/mobile/Scene$Src;->name:Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, " \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v6, Lapp/soundatlas/mobile/Scene$Src;->n:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " \u53ea\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, v6, Lapp/soundatlas/mobile/Scene$Src;->d:D

    invoke-static {v10, v11}, Lapp/soundatlas/mobile/Scene;->dstr(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, v6, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-object v12, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v12, v12, Lapp/soundatlas/mobile/Scene;->safe:I

    int-to-double v12, v12

    cmpg-double v10, v10, v12

    if-gez v10, :cond_5

    const-string v10, " \u00b7 \u5708\u5185\u9759\u97f3"

    goto :goto_5

    :cond_5
    const-string v10, ""

    :goto_5
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const v10, -0x170b08

    invoke-virtual {p0, v9, v4, v10}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {p0, v7, v9, v8}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 178
    new-instance v9, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda5;

    invoke-direct {v9, p0, v6}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda5;-><init>(Lapp/soundatlas/mobile/Main;Lapp/soundatlas/mobile/Scene$Src;)V

    const-string v6, "\u8c03\u8282"

    invoke-virtual {p0, v6, v1, v9}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v6, 0x7

    invoke-virtual {p0, v0, v7, v6}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_6
    return-void

    .line 175
    :cond_7
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v11

    move v0, v10

    :goto_6
    array-length v3, v9

    add-int/lit8 v5, v10, 0x3

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-lt v0, v3, :cond_8

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v11, v6}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    move v10, v5

    goto/16 :goto_3

    :cond_8
    aget v3, v9, v0

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "+ "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v13, Lapp/soundatlas/mobile/Scene;->N:[Ljava/lang/String;

    aget-object v13, v13, v3

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    iget v13, p0, Lapp/soundatlas/mobile/Main;->place:I

    if-ne v13, v3, :cond_9

    move v13, v7

    goto :goto_7

    :cond_9
    move v13, v1

    :goto_7
    new-instance v14, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda4;

    invoke-direct {v14, p0, v3}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda4;-><init>(Lapp/soundatlas/mobile/Main;I)V

    invoke-virtual {p0, v12, v13, v14}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    array-length v12, v9

    invoke-static {v12, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v5, v7

    if-ge v0, v5, :cond_a

    move v5, v2

    goto :goto_8

    :cond_a
    move v5, v1

    :goto_8
    invoke-virtual {p0, v11, v3, v5}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 170
    :cond_b
    const-string v6, "\u5468\u8fb9"

    const-string v8, "\u5168\u666f"

    const-string v9, "\u8fd1\u5904"

    filled-new-array {v9, v6, v8}, [Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v5

    iget v8, p0, Lapp/soundatlas/mobile/Main;->zoom:I

    if-ne v8, v5, :cond_c

    goto :goto_9

    :cond_c
    move v7, v1

    :goto_9
    new-instance v8, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda2;

    invoke-direct {v8, p0, v5}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda2;-><init>(Lapp/soundatlas/mobile/Main;I)V

    invoke-virtual {p0, v6, v7, v8}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, 0x2

    if-ge v5, v7, :cond_d

    const/4 v7, 0x6

    goto :goto_a

    :cond_d
    move v7, v1

    :goto_a
    invoke-virtual {p0, v0, v6, v7}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0
.end method

.method mapTap(DDD)V
    .locals 18

    move-object/from16 v0, p0

    .line 247
    iget v1, v0, Lapp/soundatlas/mobile/Main;->place:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gez v1, :cond_4

    const/high16 v1, 0x41e80000    # 29.0f

    .line 248
    invoke-virtual {v0, v1}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v1

    int-to-double v5, v1

    div-double v5, v5, p5

    .line 249
    new-array v1, v2, [[Lapp/soundatlas/mobile/Scene$Src;

    iget-object v7, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v7, v7, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    aput-object v7, v1, v4

    iget-object v7, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v7, v7, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    aput-object v7, v1, v3

    move v3, v4

    move v7, v3

    :goto_0
    if-lt v7, v2, :cond_1

    if-eqz v3, :cond_0

    .line 253
    invoke-virtual {v0, v3}, Lapp/soundatlas/mobile/Main;->edit(I)V

    return-void

    :cond_0
    const-string v1, "\u5148\u9009\u4e00\u4e2a\u58f0\u6e90\uff0c\u518d\u70b9\u5730\u56fe\u653e\u7f6e"

    invoke-virtual {v0, v1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    .line 249
    :cond_1
    aget-object v8, v1, v7

    array-length v9, v8

    move v10, v4

    :goto_1
    if-lt v10, v9, :cond_2

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    aget-object v11, v8, v10

    .line 250
    iget-wide v12, v11, Lapp/soundatlas/mobile/Scene$Src;->x:D

    invoke-static/range {p3 .. p4}, Lapp/soundatlas/mobile/Scene;->x(D)D

    move-result-wide v14

    sub-double/2addr v12, v14

    iget-wide v14, v11, Lapp/soundatlas/mobile/Scene$Src;->y:D

    invoke-static/range {p1 .. p2}, Lapp/soundatlas/mobile/Scene;->y(D)D

    move-result-wide v16

    sub-double v14, v14, v16

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    cmpg-double v14, v12, v5

    if-gez v14, :cond_3

    .line 251
    iget v3, v11, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    move-wide v5, v12

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 255
    :cond_4
    iget-object v1, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v5, v1, Lapp/soundatlas/mobile/Scene;->world:I

    iget v6, v0, Lapp/soundatlas/mobile/Main;->place:I

    iget-object v1, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v11, v1, Lapp/soundatlas/mobile/Scene;->safe:I

    move-wide/from16 v7, p1

    move-wide/from16 v9, p3

    invoke-static/range {v5 .. v11}, Lapp/soundatlas/mobile/Scene;->valid(IIDDI)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v0, v1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    .line 256
    :cond_5
    iget v1, v0, Lapp/soundatlas/mobile/Main;->moveTag:I

    invoke-virtual {v0, v1}, Lapp/soundatlas/mobile/Main;->obj(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_c

    .line 258
    iget v1, v0, Lapp/soundatlas/mobile/Main;->place:I

    if-nez v1, :cond_6

    iget-object v1, v0, Lapp/soundatlas/mobile/Main;->groups:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v5, 0x20

    if-ge v1, v5, :cond_7

    :cond_6
    iget v1, v0, Lapp/soundatlas/mobile/Main;->place:I

    if-eqz v1, :cond_8

    iget-object v1, v0, Lapp/soundatlas/mobile/Main;->layers:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v5, 0x12

    if-lt v1, v5, :cond_8

    :cond_7
    const-string v1, "\u58f0\u6e90\u5df2\u5230\u4e0a\u9650"

    invoke-virtual {v0, v1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    .line 259
    :cond_8
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 260
    iget v5, v0, Lapp/soundatlas/mobile/Main;->place:I

    if-nez v5, :cond_9

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "n"

    invoke-virtual {v0, v1, v3, v2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "name"

    const-string v3, "\u81ea\u653e\u9e25\u7fa4"

    invoke-virtual {v0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->groups:Lorg/json/JSONArray;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->groups:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    iput v2, v0, Lapp/soundatlas/mobile/Main;->selectTag:I

    goto :goto_3

    .line 261
    :cond_9
    sget-object v5, Lapp/soundatlas/mobile/Scene;->K:[Ljava/lang/String;

    iget v6, v0, Lapp/soundatlas/mobile/Main;->place:I

    aget-object v5, v5, v6

    const-string v6, "kind"

    invoke-virtual {v0, v1, v6, v5}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v5, "on"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v0, v1, v5, v6}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-wide v5, 0x3fd28f5c28f5c28fL    # 0.29

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    const-string v6, "vol"

    invoke-virtual {v0, v1, v6, v5}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget v5, v0, Lapp/soundatlas/mobile/Main;->place:I

    const/4 v6, 0x5

    if-ne v5, v6, :cond_a

    const/16 v2, 0x1e78

    goto :goto_2

    :cond_a
    if-ne v5, v2, :cond_b

    const/16 v2, 0x960

    goto :goto_2

    :cond_b
    const/16 v2, 0x708

    :goto_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v5, "radius"

    invoke-virtual {v0, v1, v5, v2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-wide v5, 0x3ff3333333333333L    # 1.2

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-string v5, "freq"

    invoke-virtual {v0, v1, v5, v2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "intensity"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "surface"

    const-string v3, "any"

    invoke-virtual {v0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "variant"

    const-string v3, "cargo"

    invoke-virtual {v0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->layers:Lorg/json/JSONArray;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->layers:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x63

    iput v2, v0, Lapp/soundatlas/mobile/Main;->selectTag:I

    .line 263
    :cond_c
    :goto_3
    invoke-static/range {p3 .. p4}, Lapp/soundatlas/mobile/Scene;->x(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v0, v1, v3, v2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p1 .. p2}, Lapp/soundatlas/mobile/Scene;->y(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-string v3, "y"

    invoke-virtual {v0, v1, v3, v2}, Lapp/soundatlas/mobile/Main;->put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "legacy"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    iget v1, v0, Lapp/soundatlas/mobile/Main;->moveTag:I

    if-lez v1, :cond_d

    goto :goto_4

    :cond_d
    iget v1, v0, Lapp/soundatlas/mobile/Main;->selectTag:I

    .line 264
    :goto_4
    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->save()V

    const/4 v2, -0x1

    iput v2, v0, Lapp/soundatlas/mobile/Main;->place:I

    iput v4, v0, Lapp/soundatlas/mobile/Main;->moveTag:I

    invoke-virtual {v0, v4}, Lapp/soundatlas/mobile/Main;->render(Z)V

    invoke-virtual {v0, v1}, Lapp/soundatlas/mobile/Main;->edit(I)V

    return-void
.end method

.method mixing()V
    .locals 19

    move-object/from16 v0, p0

    .line 183
    iget-object v1, v0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u6df7\u97f3"

    const/16 v3, 0x1a

    invoke-virtual {v0, v2, v3}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x5

    invoke-virtual {v0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 184
    iget-object v1, v0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const-string v2, "\u5f00\u5173\u76f4\u63a5\u6539\uff1b\u97f3\u91cf\u3001\u8303\u56f4\u3001\u8bd5\u542c\u90fd\u5728\u6bcf\u6761\u8f68\u7684\u300c\u8c03\u8282\u300d\u3002"

    const/high16 v8, 0x41500000    # 13.0f

    const v9, -0x573d2e

    invoke-virtual {v0, v2, v8, v9}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 v10, 0x8

    invoke-virtual {v0, v1, v2, v10}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 185
    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda7;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v3, "+ \u6dfb\u52a0\u58f0\u6e90"

    const/4 v11, 0x1

    invoke-virtual {v0, v3, v11, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v12, 0x6

    invoke-virtual {v0, v1, v2, v12}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda9;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v3, "\u5bfc\u5165\u914d\u65b9"

    const/4 v13, 0x0

    invoke-virtual {v0, v3, v13, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v13}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const/16 v3, 0xc

    invoke-virtual {v0, v2, v1, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 186
    iget-object v1, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v1, v1, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v1, v1

    const/16 v14, 0x11

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->glass()Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v2, v2, Lapp/soundatlas/mobile/Scene;->world:I

    if-nez v2, :cond_0

    const-string v2, "\u73b0\u5728\u53ea\u6709\u9e25\u7fa4"

    goto :goto_0

    :cond_0
    const-string v2, "\u8fd8\u6ca1\u6709\u73af\u5883\u8f68"

    :goto_0
    invoke-virtual {v0, v2, v14}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v13}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const-string v2, "\u5230\u5730\u56fe\u4e0a\u653e\u58f0\u97f3\uff0c\u6216\u5148\u9009\u4e00\u4e2a\u573a\u666f\u9884\u8bbe\u3002"

    invoke-virtual {v0, v2, v8, v9}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v10}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda12;

    invoke-direct {v2, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda12;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v3, "\u53bb\u5730\u56fe\u52a0\u58f0\u97f3"

    invoke-virtual {v0, v3, v11, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0xd

    invoke-virtual {v0, v1, v2, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v1, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 187
    :cond_1
    iget-object v1, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v15, v1, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v1, v15

    move v2, v13

    :goto_1
    const/16 v3, 0x9

    const-wide/high16 v16, 0x4059000000000000L    # 100.0

    if-lt v2, v1, :cond_5

    .line 197
    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->glass()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u6574\u5ea7\u6e2f\u53e3"

    const/16 v14, 0x12

    invoke-virtual {v0, v2, v14}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v13}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 198
    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v2, v2, Lapp/soundatlas/mobile/Scene;->world:I

    if-nez v2, :cond_2

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-boolean v2, v2, Lapp/soundatlas/mobile/Scene;->gull:Z

    const-string v4, "\u9e25\u7fa4\u53eb\u58f0"

    const-string v5, "gullsOn"

    invoke-virtual {v0, v1, v4, v5, v2}, Lapp/soundatlas/mobile/Main;->toggleRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-boolean v2, v2, Lapp/soundatlas/mobile/Scene;->flock:Z

    const-string v4, "\u9e25\u7fa4\u5076\u5c14\u79fb\u52a8"

    const-string v5, "flock"

    invoke-virtual {v0, v1, v4, v5, v2}, Lapp/soundatlas/mobile/Main;->toggleRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 199
    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-wide v4, v2, Lapp/soundatlas/mobile/Scene;->gvol:D

    mul-double v4, v4, v16

    double-to-int v5, v4

    new-instance v7, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda16;

    invoke-direct {v7, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda16;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v2, "\u9e25\u7fa4\u97f3\u91cf"

    move v4, v3

    const/4 v3, 0x0

    move v6, v4

    const/16 v4, 0x64

    move v15, v6

    const-string v6, "%"

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    .line 200
    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v5, v2, Lapp/soundatlas/mobile/Scene;->safe:I

    new-instance v7, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda17;

    invoke-direct {v7, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda17;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v2, "\u5b89\u9759\u5708"

    const/16 v3, 0x64

    const/16 v4, 0x3e8

    const-string v6, " m"

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    goto :goto_2

    :cond_2
    move v15, v3

    .line 201
    :goto_2
    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v2, v2, Lapp/soundatlas/mobile/Scene;->world:I

    if-ne v2, v11, :cond_3

    const-string v2, "\u6797\u8c37\u4f59\u97f3"

    goto :goto_3

    :cond_3
    const-string v2, "\u697c\u95f4\u56de\u58f0"

    :goto_3
    iget-object v3, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-wide v3, v3, Lapp/soundatlas/mobile/Scene;->echo:D

    mul-double v3, v3, v16

    double-to-int v5, v3

    new-instance v7, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda18;

    invoke-direct {v7, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda18;-><init>(Lapp/soundatlas/mobile/Main;)V

    const/4 v3, 0x0

    const/16 v4, 0x64

    const-string v6, "%"

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    .line 202
    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, v0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v3, v3, Lapp/soundatlas/mobile/Scene;->world:I

    if-nez v3, :cond_4

    new-instance v3, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda19;

    invoke-direct {v3, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda19;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v4, "\u63a5\u53eb\u5bc6\u5ea6"

    invoke-virtual {v0, v4, v13, v3}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v12}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 203
    :cond_4
    new-instance v3, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda8;

    invoke-direct {v3, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda8;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v4, "\u671d\u5411"

    invoke-virtual {v0, v4, v13, v3}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v13}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 204
    invoke-virtual {v0, v1, v2, v10}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    const/16 v3, 0xf

    invoke-virtual {v0, v2, v1, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 205
    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->glass()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u573a\u666f\u914d\u65b9"

    invoke-virtual {v0, v2, v14}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v13}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 206
    const-string v2, "\u672c\u673a\u79bb\u7ebf\u4fdd\u5b58\u3002\u53ef\u5171\u4eab\u65b0\u7248\u914d\u65b9\uff0c\u4e5f\u53ef\u5bfc\u5165\u65e7\u7f51\u9875\u7684\u6d77\u6e2f v1 \u914d\u65b9\u3002\u65e7\u5730\u70b9\u540d\u4f1a\u66ff\u6362\u6210\u901a\u7528\u97f3\u6e90\u540d\u3002"

    invoke-virtual {v0, v2, v8, v9}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v10}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 207
    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v4, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda9;

    invoke-direct {v4, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda9;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v5, "\u5bfc\u5165 JSON"

    invoke-virtual {v0, v5, v11, v4}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v2, v4, v12}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v4, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda10;

    invoke-direct {v4, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda10;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v5, "\u5bfc\u51fa"

    invoke-virtual {v0, v5, v13, v4}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v2, v4, v13}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {v0, v1, v2, v15}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 208
    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda11;

    invoke-direct {v2, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda11;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v4, "\u6062\u590d\u672c\u73af\u5883\u9884\u8bbe"

    invoke-virtual {v0, v4, v13, v2}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {v0, v1, v2, v4}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 209
    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v1, v3}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void

    :cond_5
    move v4, v3

    .line 187
    aget-object v3, v15, v2

    move v5, v1

    .line 188
    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->glass()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 189
    new-instance v7, Ljava/lang/StringBuilder;

    sget-object v18, Lapp/soundatlas/mobile/Scene;->N:[Ljava/lang/String;

    iget v4, v3, Lapp/soundatlas/mobile/Scene$Src;->k:I

    aget-object v4, v18, v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v3, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    add-int/lit8 v4, v4, -0x63

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v14}, Lapp/soundatlas/mobile/Main;->title(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    const/4 v7, 0x3

    invoke-virtual {v0, v6, v4, v7}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 190
    new-instance v4, Landroid/widget/Switch;

    invoke-direct {v4, v0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iget-boolean v7, v3, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    invoke-virtual {v4, v7}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v7, Ljava/lang/StringBuilder;

    sget-object v18, Lapp/soundatlas/mobile/Scene;->N:[Ljava/lang/String;

    iget v11, v3, Lapp/soundatlas/mobile/Scene$Src;->k:I

    aget-object v11, v18, v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "\u5f00\u5173"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 191
    iget v7, v3, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    invoke-virtual {v0, v7}, Lapp/soundatlas/mobile/Main;->obj(I)Lorg/json/JSONObject;

    move-result-object v7

    new-instance v11, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda13;

    invoke-direct {v11, v0, v7}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda13;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    invoke-virtual {v4, v11}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1, v6, v13}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 192
    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    move-object/from16 v18, v15

    iget-wide v14, v3, Lapp/soundatlas/mobile/Scene$Src;->d:D

    invoke-static {v14, v15}, Lapp/soundatlas/mobile/Scene;->dstr(D)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v6, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v14, " \u00b7 "

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v3, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    mul-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v14

    invoke-virtual {v6, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v14, "% \u00b7 \u8303\u56f4 "

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v3, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    invoke-static {v14, v15}, Lapp/soundatlas/mobile/Scene;->dstr(D)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v8, v9}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    const/4 v14, 0x4

    invoke-virtual {v0, v4, v6, v14}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 193
    new-instance v6, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda14;

    invoke-direct {v6, v0, v3}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda14;-><init>(Lapp/soundatlas/mobile/Main;Lapp/soundatlas/mobile/Scene$Src;)V

    const-string v14, "\u8c03\u8282"

    invoke-virtual {v0, v14, v13, v6}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1, v4, v10}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 194
    iget-wide v3, v3, Lapp/soundatlas/mobile/Scene$Src;->vol:D

    mul-double v3, v3, v16

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v3, v3

    new-instance v4, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda15;

    invoke-direct {v4, v0, v7}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda15;-><init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V

    move v6, v2

    const-string v2, "\u97f3\u91cf"

    move v7, v5

    move v5, v3

    const/4 v3, 0x0

    move v14, v7

    move-object v7, v4

    const/16 v4, 0x64

    move v15, v6

    const-string v6, "%"

    const/16 v8, 0x9

    invoke-virtual/range {v0 .. v7}, Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    .line 195
    iget-object v2, v0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v1, v8}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    add-int/lit8 v2, v15, 0x1

    move v1, v14

    move-object/from16 v15, v18

    const/high16 v8, 0x41500000    # 13.0f

    const/4 v11, 0x1

    const/16 v14, 0x11

    goto/16 :goto_1
.end method

.method navigateBack()V
    .locals 1

    .line 26
    iget-boolean v0, p0, Lapp/soundatlas/mobile/Main;->dim:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->undim()V

    return-void

    :cond_0
    iget v0, p0, Lapp/soundatlas/mobile/Main;->tab:I

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput v0, p0, Lapp/soundatlas/mobile/Main;->tab:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->render(Z)V

    return-void

    :cond_1
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->finish()V

    return-void
.end method

.method obj(I)Lorg/json/JSONObject;
    .locals 1

    if-gtz p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v0, 0x64

    if-ge p1, v0, :cond_1

    .line 43
    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->groups:Lorg/json/JSONArray;

    add-int/lit8 p1, p1, -0x1

    :goto_0
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_1
    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->layers:Lorg/json/JSONArray;

    sub-int/2addr p1, v0

    goto :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 273
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_7

    if-eqz p3, :cond_7

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_4

    :cond_0
    const/16 p2, 0xa

    if-ne p1, p2, :cond_1

    .line 275
    :try_start_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    const v1, 0x3d090

    invoke-static {v0, v1}, Lapp/soundatlas/mobile/Scene;->txt(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lapp/soundatlas/mobile/Main;->setData(Lorg/json/JSONObject;)V

    const/4 p2, 0x0

    iput p2, p0, Lapp/soundatlas/mobile/Main;->tab:I

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lapp/soundatlas/mobile/Main;->render(Z)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u5df2\u5bfc\u5165 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lapp/soundatlas/mobile/Scene;->WORLD:[Ljava/lang/String;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->world:I

    aget-object v0, v0, v1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v0, v0, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    array-length v0, v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u6761\u73af\u5883\u8f68"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_3

    :cond_1
    :goto_0
    const/16 p2, 0xb

    if-ne p1, p2, :cond_7

    const/4 p1, 0x0

    .line 276
    :try_start_1
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    const-string v0, "wt"

    invoke-virtual {p2, p3, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p2, :cond_3

    :try_start_2
    iget-object p3, p0, Lapp/soundatlas/mobile/Main;->data:Lorg/json/JSONObject;

    const/4 v0, 0x2

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p3

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/OutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p2, :cond_2

    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_2
    :try_start_4
    const-string p1, "\u914d\u65b9\u5df2\u5bfc\u51fa"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_3
    :try_start_5
    new-instance p1, Ljava/io/IOException;

    const-string p3, "\u4e0d\u80fd\u5199\u5165\u6b64\u4f4d\u7f6e"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_1
    if-eqz p2, :cond_4

    :try_start_6
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    :cond_4
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception p2

    if-eqz p1, :cond_5

    if-eq p1, p2, :cond_6

    :try_start_7
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_5
    move-object p1, p2

    :cond_6
    :goto_2
    throw p1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 277
    :goto_3
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u914d\u65b9\u64cd\u4f5c\u5931\u8d25\uff1a"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    :cond_7
    :goto_4
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 25
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->navigateBack()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 14
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    new-instance v0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda1;-><init>(Lapp/soundatlas/mobile/Main;)V

    invoke-interface {p1, v1, v0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    :cond_0
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->setVolumeControlStream(I)V

    .line 16
    :try_start_0
    invoke-static {p0}, Lapp/soundatlas/mobile/Scene;->load(Landroid/content/Context;)V

    .line 17
    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "last-world"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 18
    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "world-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 19
    invoke-static {p1, v1}, Lapp/soundatlas/mobile/Scene;->preset(II)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_0

    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->setData(Lorg/json/JSONObject;)V

    .line 20
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->build()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u65e0\u6cd5\u6253\u5f00\u58f0\u666f\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41900000    # 18.0f

    const v1, -0x170b08

    invoke-virtual {p0, p1, v0, v1}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v1

    const/high16 v2, 0x42800000    # 64.0f

    invoke-virtual {p0, v2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v3

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 23
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 24
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    if-eqz p2, :cond_0

    const v0, -0xefdacf

    goto :goto_0

    :cond_0
    const v0, -0x170b08

    :goto_0
    const/high16 v1, 0x41600000    # 14.0f

    .line 57
    invoke-virtual {p0, p1, v1, v0}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v0, 0x11

    .line 58
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x42400000    # 48.0f

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {p0, v3}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v4

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v0

    invoke-virtual {p0, v3}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v3

    invoke-virtual {p1, v2, v4, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v0, 0x41e00000    # 28.0f

    if-eqz p2, :cond_1

    const p2, -0x7e4331

    const v2, -0x130301

    const v3, -0x260301

    goto :goto_1

    :cond_1
    const p2, -0xe7d4c3

    const v2, -0xa88e7c

    const v3, -0xcfb7a6

    .line 59
    :goto_1
    invoke-virtual {p0, v3, p2, v2, v0}, Lapp/soundatlas/mobile/Main;->shape(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    .line 60
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    const v3, 0x44ffffff    # 2047.9999f

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    const/4 v4, -0x1

    invoke-virtual {p0, v4, v4, v1, v0}, Lapp/soundatlas/mobile/Main;->shape(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-direct {v2, v3, p2, p0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 61
    new-instance p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda6;

    invoke-direct {p0, p3}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    return-object p1
.end method

.method presetChooser()V
    .locals 7

    .line 132
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v0, v0, Lapp/soundatlas/mobile/Scene;->world:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "backup-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x3

    if-eqz v2, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    move v4, v3

    .line 133
    :goto_0
    new-array v4, v4, [Ljava/lang/String;

    :goto_1
    if-lt v1, v3, :cond_2

    if-eqz v2, :cond_1

    .line 134
    const-string v1, "\u21b6 \u6062\u590d\u4e0a\u4e00\u4e2a\u6df7\u97f3"

    aput-object v1, v4, v3

    .line 135
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u9884\u8bbe \u00b7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lapp/soundatlas/mobile/Scene;->WORLD:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda38;

    invoke-direct {v2, p0, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda38;-><init>(Lapp/soundatlas/mobile/Main;I)V

    const/4 v0, -0x1

    invoke-virtual {p0, v1, v4, v0, v2}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void

    .line 133
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    sget-object v6, Lapp/soundatlas/mobile/Scene;->PRESETS:[[Ljava/lang/String;

    aget-object v6, v6, v0

    aget-object v6, v6, v1

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lapp/soundatlas/mobile/Scene;->SUB:[[Ljava/lang/String;

    aget-object v6, v6, v0

    aget-object v6, v6, v1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method preview(I)V
    .locals 5

    .line 237
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->src(I)Lapp/soundatlas/mobile/Scene$Src;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 238
    :cond_0
    iget v1, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Lapp/soundatlas/mobile/Scene$Src;->on:Z

    if-nez v1, :cond_1

    const-string p1, "\u5148\u5f00\u542f\u8fd9\u6761\u8f68\uff0c\u518d\u8bd5\u542c"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    .line 239
    :cond_1
    iget v1, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-nez v1, :cond_2

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-boolean v1, v1, Lapp/soundatlas/mobile/Scene;->gull:Z

    if-nez v1, :cond_2

    const-string p1, "\u5148\u6253\u5f00\u9e25\u7fa4\u58f0\u97f3"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    .line 240
    :cond_2
    iget v1, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    if-nez v1, :cond_3

    iget-wide v1, v0, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-object v3, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v3, v3, Lapp/soundatlas/mobile/Scene;->safe:I

    int-to-double v3, v3

    cmpg-double v1, v1, v3

    if-gez v1, :cond_3

    const-string p1, "\u8fd9\u4e2a\u9e25\u7fa4\u5728\u5b89\u9759\u5708\u5185"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    .line 241
    :cond_3
    iget v1, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_4

    iget-wide v1, v0, Lapp/soundatlas/mobile/Scene$Src;->d:D

    iget-wide v3, v0, Lapp/soundatlas/mobile/Scene$Src;->radius:D

    cmpl-double v1, v1, v3

    if-lez v1, :cond_4

    const-string p1, "\u542c\u70b9\u5728\u8239\u7b1b\u7684\u53ef\u95fb\u8303\u56f4\u5916"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    .line 242
    :cond_4
    sget-object v1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-nez v1, :cond_5

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->toggle()V

    const/16 v1, 0x14

    invoke-virtual {p0, p1, v1}, Lapp/soundatlas/mobile/Main;->waitPreview(II)V

    goto :goto_0

    :cond_5
    sget-object v1, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    iget-object v1, v1, Lapp/soundatlas/mobile/Engine;->previews:Ljava/util/concurrent/ConcurrentLinkedQueue;

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    .line 243
    :goto_0
    iget p1, v0, Lapp/soundatlas/mobile/Scene$Src;->k:I

    invoke-static {p1}, Lapp/soundatlas/mobile/Scene;->event(I)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "\u5df2\u89e6\u53d1\u3002\u8fdc\u5904\u7684\u58f0\u97f3\u7a0d\u540e\u62b5\u8fbe\u3002"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void

    :cond_6
    const-string p1, "\u5df2\u52a0\u5165\u5f53\u524d\u58f0\u666f\u8bd5\u542c"

    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method put(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 42
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method refresh()V
    .locals 7

    .line 89
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lapp/soundatlas/mobile/Main;->dim:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 90
    :cond_0
    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    invoke-static {}, Lapp/soundatlas/mobile/Player;->active()Z

    move-result v1

    .line 91
    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->play:Landroid/widget/TextView;

    if-eqz v2, :cond_2

    if-eqz v1, :cond_1

    const-string v3, "\u505c\u6b62"

    goto :goto_0

    :cond_1
    const-string v3, "\u25b6  \u5f00\u59cb\u542c"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    :cond_2
    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->caption:Landroid/widget/TextView;

    if-eqz v2, :cond_4

    iget v3, p0, Lapp/soundatlas/mobile/Main;->tab:I

    if-nez v3, :cond_4

    if-eqz v1, :cond_3

    iget-object v3, v0, Lapp/soundatlas/mobile/Engine;->hint:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string v3, "\u7b49\u5f85\u5165\u591c"

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    :cond_4
    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->clock:Landroid/widget/TextView;

    if-eqz v2, :cond_6

    iget v3, p0, Lapp/soundatlas/mobile/Main;->tab:I

    if-nez v3, :cond_6

    if-eqz v1, :cond_5

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v4, v0, Lapp/soundatlas/mobile/Engine;->seconds:D

    double-to-int v4, v4

    div-int/lit8 v4, v4, 0x3c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-wide v5, v0, Lapp/soundatlas/mobile/Engine;->seconds:D

    double-to-int v0, v5

    rem-int/lit8 v0, v0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "%02d:%02d"

    invoke-static {v3, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    const-string v0, "OFFLINE \u00b7 48 kHz"

    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    :cond_6
    iget v0, p0, Lapp/soundatlas/mobile/Main;->tab:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_7

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->map:Lapp/soundatlas/mobile/Main$MapView;

    if-eqz v0, :cond_7

    if-eqz v1, :cond_7

    invoke-virtual {v0}, Lapp/soundatlas/mobile/Main$MapView;->invalidate()V

    :cond_7
    if-nez v1, :cond_8

    .line 95
    sget-object v0, Lapp/soundatlas/mobile/Player;->lastError:Ljava/lang/String;

    if-eqz v0, :cond_8

    sget-object v0, Lapp/soundatlas/mobile/Player;->lastError:Ljava/lang/String;

    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->lastShownError:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    sget-object v0, Lapp/soundatlas/mobile/Player;->lastError:Ljava/lang/String;

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->lastShownError:Ljava/lang/String;

    sget-object v0, Lapp/soundatlas/mobile/Player;->lastError:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    .line 96
    :cond_8
    iput-boolean v1, p0, Lapp/soundatlas/mobile/Main;->wasRunning:Z

    :cond_9
    :goto_3
    return-void
.end method

.method render(Z)V
    .locals 8

    .line 80
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 81
    const-string v1, "\u5730\u56fe"

    const-string v2, "\u6df7\u97f3"

    const-string v3, "\u8046\u542c"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    const/4 v5, 0x1

    if-lt v3, v4, :cond_4

    .line 83
    iget v1, p0, Lapp/soundatlas/mobile/Main;->tab:I

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->listen()V

    goto :goto_1

    :cond_0
    if-ne v1, v5, :cond_1

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->mapPage()V

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->mixing()V

    .line 84
    :goto_1
    invoke-static {}, Lapp/soundatlas/mobile/Player;->active()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "\u505c\u6b62"

    goto :goto_2

    :cond_2
    const-string v1, "\u25b6  \u5f00\u59cb\u542c"

    :goto_2
    new-instance v3, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda22;-><init>(Lapp/soundatlas/mobile/Main;)V

    invoke-virtual {p0, v1, v5, v3}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lapp/soundatlas/mobile/Main;->play:Landroid/widget/TextView;

    iget-object v3, p0, Lapp/soundatlas/mobile/Main;->dock:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-virtual {p0, v3, v1, v4}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 85
    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->dock:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v3, v3, Lapp/soundatlas/mobile/Scene;->timer:I

    if-nez v3, :cond_3

    const-string v3, "\u5b9a\u65f6 \u00b7 \u4e0d\u9650"

    goto :goto_3

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5b9a\u65f6 \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v4, v4, Lapp/soundatlas/mobile/Scene;->timer:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u5206"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_3
    new-instance v4, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda23;

    invoke-direct {v4, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda23;-><init>(Lapp/soundatlas/mobile/Main;)V

    invoke-virtual {p0, v3, v2, v4}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p0, v1, v3, v2}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 86
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->refresh()V

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0, p1, v0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda24;-><init>(Lapp/soundatlas/mobile/Main;ZI)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 82
    :cond_4
    iget-object v4, p0, Lapp/soundatlas/mobile/Main;->nav:Landroid/widget/LinearLayout;

    aget-object v6, v1, v3

    iget v7, p0, Lapp/soundatlas/mobile/Main;->tab:I

    if-ne v3, v7, :cond_5

    goto :goto_4

    :cond_5
    move v5, v2

    :goto_4
    new-instance v7, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda21;

    invoke-direct {v7, p0, v3}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda21;-><init>(Lapp/soundatlas/mobile/Main;I)V

    invoke-virtual {p0, v6, v5, v7}, Lapp/soundatlas/mobile/Main;->pill(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x2

    if-ge v3, v6, :cond_6

    const/4 v6, 0x7

    goto :goto_5

    :cond_6
    move v6, v2

    :goto_5
    invoke-virtual {p0, v4, v5, v6}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0
.end method

.method row()Landroid/widget/LinearLayout;
    .locals 1

    .line 48
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method save()V
    .locals 3

    .line 41
    new-instance v0, Lapp/soundatlas/mobile/Scene;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->data:Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lapp/soundatlas/mobile/Scene;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    sput-object v0, Lapp/soundatlas/mobile/Player;->next:Lapp/soundatlas/mobile/Scene;

    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iput-object v1, v0, Lapp/soundatlas/mobile/Engine;->newScene:Lapp/soundatlas/mobile/Scene;

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->world:I

    const-string v2, "last-world"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "world-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v2, v2, Lapp/soundatlas/mobile/Scene;->world:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->data:Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setData(Lorg/json/JSONObject;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 28
    invoke-static {p1}, Lapp/soundatlas/mobile/Scene;->migrate(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 29
    const-string v0, "v"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    const-string v0, "groups"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_9

    const-string v2, "layers"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 30
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 31
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0x20

    if-gt v3, v4, :cond_8

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0x12

    if-gt v3, v4, :cond_8

    const/4 v3, 0x0

    move v4, v3

    .line 32
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    add-int/2addr v5, v6

    const/4 v6, 0x1

    if-lt v4, v5, :cond_3

    .line 37
    iput-object p1, p0, Lapp/soundatlas/mobile/Main;->data:Lorg/json/JSONObject;

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->groups:Lorg/json/JSONArray;

    iput-object v2, p0, Lapp/soundatlas/mobile/Main;->layers:Lorg/json/JSONArray;

    const-string v0, "controls"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    if-nez v2, :cond_0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iput-object v2, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 38
    :cond_0
    iget-object p1, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    const-string v0, "zoom"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "wide"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lapp/soundatlas/mobile/Main;->opts:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "close"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v6

    :goto_1
    iput v1, p0, Lapp/soundatlas/mobile/Main;->zoom:I

    .line 39
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->save()V

    return-void

    .line 33
    :cond_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_4

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    sub-int v5, v4, v5

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    :goto_2
    const-string v7, "y"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-static {v7, v8}, Lapp/soundatlas/mobile/Scene;->lat(D)D

    move-result-wide v7

    const-string v9, "x"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    invoke-static {v9, v10}, Lapp/soundatlas/mobile/Scene;->lon(D)D

    move-result-wide v9

    .line 34
    invoke-static {v7, v8}, Ljava/lang/Double;->isFinite(D)Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-static {v9, v10}, Ljava/lang/Double;->isFinite(D)Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-static {v7, v8, v9, v10}, Lapp/soundatlas/mobile/Scene;->cell(DD)I

    move-result v7

    if-ltz v7, :cond_7

    .line 35
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lt v4, v6, :cond_6

    const-string v6, "world"

    invoke-virtual {p1, v6, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    int-to-double v7, v6

    const-wide/16 v9, 0x0

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    invoke-static/range {v7 .. v12}, Lapp/soundatlas/mobile/Scene;->bound(DDD)D

    move-result-wide v6

    double-to-int v6, v6

    sget-object v7, Lapp/soundatlas/mobile/Scene;->K:[Ljava/lang/String;

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    const-string v8, "kind"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v7, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v6, v5}, Lapp/soundatlas/mobile/Scene;->allowed(II)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_3

    :cond_5
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u6709\u672a\u77e5\u8f68\u9053\u7c7b\u578b"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 34
    :cond_7
    new-instance p0, Lorg/json/JSONException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u7b2c "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr v4, v6

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u4e2a\u58f0\u6e90\u8d85\u51fa\u5730\u56fe"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 31
    :cond_8
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u6700\u591a 32 \u4e2a\u9e25\u7fa4\u548c 18 \u6761\u73af\u5883\u8f68"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 29
    :cond_9
    new-instance p0, Lorg/json/JSONException;

    const-string p1, "\u4e0d\u662f\u652f\u6301\u7684\u58f0\u666f\u914d\u65b9"

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method shape(IIIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 50
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, p4}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p3, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 51
    invoke-virtual {p0, p1}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V
    .locals 3

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0x170b08

    invoke-virtual {p0, v0, v1, v2}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0xe

    invoke-virtual {p0, p1, v0, v1}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 150
    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    sub-int/2addr p4, p3

    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setMax(I)V

    sub-int/2addr p5, p3

    invoke-static {p4, p5}, Ljava/lang/Math;->min(II)I

    move-result p4

    const/4 p5, 0x0

    invoke-static {p5, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {v1, p2}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    const p4, -0x703a29

    .line 151
    invoke-static {p4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p4

    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    const p4, -0x341007

    invoke-static {p4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p4

    invoke-virtual {v1, p4}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 152
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p5, 0x42240000    # 41.0f

    invoke-virtual {p0, p5}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result p5

    const/4 v2, -0x1

    invoke-direct {p4, v2, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object p1, p0

    .line 153
    new-instance p0, Lapp/soundatlas/mobile/Main$2;

    move p4, p3

    move-object p5, p6

    move-object p6, p7

    move-object p3, p2

    move-object p2, v0

    invoke-direct/range {p0 .. p6}, Lapp/soundatlas/mobile/Main$2;-><init>(Lapp/soundatlas/mobile/Main;Landroid/widget/TextView;Ljava/lang/String;ILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V

    invoke-virtual {v1, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method space(Landroid/widget/LinearLayout;I)V
    .locals 2

    .line 53
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result p0

    const/4 p2, 0x1

    invoke-direct {v1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 4

    .line 55
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method src(I)Lapp/soundatlas/mobile/Scene$Src;
    .locals 4

    const/16 v0, 0x64

    .line 44
    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Lapp/soundatlas/mobile/Scene;->groups:[Lapp/soundatlas/mobile/Scene$Src;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lapp/soundatlas/mobile/Scene;->layers:[Lapp/soundatlas/mobile/Scene$Src;

    :goto_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1
    if-lt v1, v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    aget-object v2, p0, v1

    iget v3, v2, Lapp/soundatlas/mobile/Scene$Src;->tag:I

    if-ne v3, p1, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 54
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method timer()V
    .locals 7

    const/16 v0, 0xb

    .line 146
    new-array v1, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0xf

    aput v3, v1, v2

    const/4 v2, 0x2

    const/16 v3, 0x1e

    aput v3, v1, v2

    const/4 v2, 0x3

    const/16 v3, 0x2d

    aput v3, v1, v2

    const/4 v2, 0x4

    const/16 v3, 0x3c

    aput v3, v1, v2

    const/4 v2, 0x5

    const/16 v3, 0x5a

    aput v3, v1, v2

    const/4 v2, 0x6

    const/16 v3, 0x78

    aput v3, v1, v2

    const/4 v2, 0x7

    const/16 v3, 0xb4

    aput v3, v1, v2

    const/16 v2, 0x8

    const/16 v3, 0xf0

    aput v3, v1, v2

    const/16 v2, 0x9

    const/16 v3, 0x168

    aput v3, v1, v2

    const/16 v2, 0xa

    const/16 v3, 0x1e0

    aput v3, v1, v2

    new-array v2, v0, [Ljava/lang/String;

    const/4 v3, -0x1

    const/4 v4, 0x0

    :goto_0
    if-lt v4, v0, :cond_0

    .line 147
    new-instance v0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda53;

    invoke-direct {v0, p0, v1}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda53;-><init>(Lapp/soundatlas/mobile/Main;[I)V

    const-string v1, "\u7761\u7720\u5b9a\u65f6"

    invoke-virtual {p0, v1, v2, v3, v0}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void

    .line 146
    :cond_0
    iget-object v5, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v5, v5, Lapp/soundatlas/mobile/Scene;->timer:I

    aget v6, v1, v4

    if-ne v5, v6, :cond_1

    move v3, v4

    :cond_1
    if-nez v6, :cond_2

    const-string v5, "\u4e0d\u9650\u65f6"

    goto :goto_1

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    aget v6, v1, v4

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " \u5206\u949f"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method title(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 1

    int-to-float p2, p2

    const v0, -0x170b08

    .line 46
    invoke-virtual {p0, p1, p2, v0}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p0

    const-string p1, "sans-serif-medium"

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object p0
.end method

.method toast(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    .line 103
    const-string p1, "\u64cd\u4f5c\u672a\u5b8c\u6210"

    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method toggle()V
    .locals 2

    .line 99
    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/soundatlas/mobile/Player;->engine:Lapp/soundatlas/mobile/Engine;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lapp/soundatlas/mobile/Engine;->running:Z

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->refresh()V

    return-void

    .line 100
    :cond_0
    const-string v0, ""

    iput-object v0, p0, Lapp/soundatlas/mobile/Main;->lastShownError:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lapp/soundatlas/mobile/Player;->lastError:Ljava/lang/String;

    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    sput-object v0, Lapp/soundatlas/mobile/Player;->next:Lapp/soundatlas/mobile/Scene;

    .line 101
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/soundatlas/mobile/Player;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "app.soundatlas.mobile.START"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method toggleRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    .line 212
    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x42400000    # 48.0f

    invoke-virtual {p0, v1}, Lapp/soundatlas/mobile/Main;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v1, 0x41600000    # 14.0f

    const v2, -0x170b08

    invoke-virtual {p0, p2, v1, v2}, Lapp/soundatlas/mobile/Main;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {p0, v0, v1, v2}, Lapp/soundatlas/mobile/Main;->spread(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v1, Landroid/widget/Switch;

    invoke-direct {v1, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p4}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-virtual {v1, p2}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance p2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda52;

    invoke-direct {p2, p0, p3}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda52;-><init>(Lapp/soundatlas/mobile/Main;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 p2, 0x6

    invoke-virtual {p0, p1, v0, p2}, Lapp/soundatlas/mobile/Main;->stack(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method undim()V
    .locals 3

    .line 165
    iget-boolean v0, p0, Lapp/soundatlas/mobile/Main;->dim:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Lapp/soundatlas/mobile/Main;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    :cond_1
    const/4 v0, 0x0

    .line 166
    iput-boolean v0, p0, Lapp/soundatlas/mobile/Main;->dim:Z

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v1, p0, Lapp/soundatlas/mobile/Main;->oldBrightness:F

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {p0}, Lapp/soundatlas/mobile/Main;->refresh()V

    invoke-static {}, Lapp/soundatlas/mobile/Waves;->wake()V

    return-void
.end method

.method waitPreview(II)V
    .locals 2

    .line 245
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->ui:Landroid/os/Handler;

    new-instance v1, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0, p1, p2}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda39;-><init>(Lapp/soundatlas/mobile/Main;II)V

    const-wide/16 p0, 0xc8

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method winName()Ljava/lang/String;
    .locals 2

    .line 121
    iget-object v0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v0, v0, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    const-string v1, "open"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u5f00\u7a97"

    return-object p0

    :cond_0
    iget-object p0, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object p0, p0, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    const-string v0, "tilt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "\u7559\u7f1d"

    return-object p0

    :cond_1
    const-string p0, "\u5173\u7a97"

    return-object p0
.end method

.method window()V
    .locals 4

    .line 123
    const-string v0, "\u7559\u7f1d \u00b7 \u6e17\u5165"

    const-string v1, "\u5f00\u7a97 \u00b7 \u66f4\u6e05\u6670"

    const-string v2, "\u5173\u7a97 \u00b7 \u8fdc\u6697"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v1, v1, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    const-string v2, "open"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget-object v1, v1, Lapp/soundatlas/mobile/Scene;->win:Ljava/lang/String;

    const-string v2, "tilt"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda25;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v3, "\u7a97\u6237"

    invoke-virtual {p0, v3, v0, v1, v2}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void
.end method

.method worldChooser()V
    .locals 4

    .line 125
    sget-object v0, Lapp/soundatlas/mobile/Scene;->WORLD:[Ljava/lang/String;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main;->scene:Lapp/soundatlas/mobile/Scene;

    iget v1, v1, Lapp/soundatlas/mobile/Scene;->world:I

    new-instance v2, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda48;

    invoke-direct {v2, p0}, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda48;-><init>(Lapp/soundatlas/mobile/Main;)V

    const-string v3, "\u53bb\u54ea\u91cc\u542c\uff1f"

    invoke-virtual {p0, v3, v0, v1, v2}, Lapp/soundatlas/mobile/Main;->choice(Ljava/lang/String;[Ljava/lang/String;ILapp/soundatlas/mobile/Main$Change;)V

    return-void
.end method
