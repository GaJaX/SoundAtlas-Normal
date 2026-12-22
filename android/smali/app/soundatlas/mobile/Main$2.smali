.class Lapp/soundatlas/mobile/Main$2;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/soundatlas/mobile/Main;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field drag:Z

.field final synthetic this$0:Lapp/soundatlas/mobile/Main;

.field private final synthetic val$change:Lapp/soundatlas/mobile/Main$Change;

.field private final synthetic val$lo:I

.field private final synthetic val$s:Ljava/lang/String;

.field private final synthetic val$t:Landroid/widget/TextView;

.field private final synthetic val$unit:Ljava/lang/String;


# direct methods
.method constructor <init>(Lapp/soundatlas/mobile/Main;Landroid/widget/TextView;Ljava/lang/String;ILjava/lang/String;Lapp/soundatlas/mobile/Main$Change;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lapp/soundatlas/mobile/Main$2;->this$0:Lapp/soundatlas/mobile/Main;

    iput-object p2, p0, Lapp/soundatlas/mobile/Main$2;->val$t:Landroid/widget/TextView;

    iput-object p3, p0, Lapp/soundatlas/mobile/Main$2;->val$s:Ljava/lang/String;

    iput p4, p0, Lapp/soundatlas/mobile/Main$2;->val$lo:I

    iput-object p5, p0, Lapp/soundatlas/mobile/Main$2;->val$unit:Ljava/lang/String;

    iput-object p6, p0, Lapp/soundatlas/mobile/Main$2;->val$change:Lapp/soundatlas/mobile/Main$Change;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lapp/soundatlas/mobile/Main$2;->drag:Z

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 154
    iget-object p1, p0, Lapp/soundatlas/mobile/Main$2;->val$t:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main$2;->val$s:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lapp/soundatlas/mobile/Main$2;->val$lo:I

    add-int/2addr v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main$2;->val$unit:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_0

    iget-boolean p1, p0, Lapp/soundatlas/mobile/Main$2;->drag:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lapp/soundatlas/mobile/Main$2;->val$change:Lapp/soundatlas/mobile/Main$Change;

    iget p0, p0, Lapp/soundatlas/mobile/Main$2;->val$lo:I

    add-int/2addr p2, p0

    invoke-interface {p1, p2}, Lapp/soundatlas/mobile/Main$Change;->accept(I)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    const/4 p1, 0x1

    .line 155
    iput-boolean p1, p0, Lapp/soundatlas/mobile/Main$2;->drag:Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    const/4 v0, 0x0

    .line 155
    iput-boolean v0, p0, Lapp/soundatlas/mobile/Main$2;->drag:Z

    iget-object v0, p0, Lapp/soundatlas/mobile/Main$2;->val$change:Lapp/soundatlas/mobile/Main$Change;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    iget p0, p0, Lapp/soundatlas/mobile/Main$2;->val$lo:I

    add-int/2addr p1, p0

    invoke-interface {v0, p1}, Lapp/soundatlas/mobile/Main$Change;->accept(I)V

    return-void
.end method
