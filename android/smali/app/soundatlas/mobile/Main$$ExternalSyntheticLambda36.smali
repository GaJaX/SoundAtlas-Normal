.class public final synthetic Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/soundatlas/mobile/Main;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Lapp/soundatlas/mobile/Scene$Src;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lapp/soundatlas/mobile/Main;Landroid/app/AlertDialog;Lapp/soundatlas/mobile/Scene$Src;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;->f$0:Lapp/soundatlas/mobile/Main;

    iput-object p2, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;->f$2:Lapp/soundatlas/mobile/Scene$Src;

    iput p4, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;->f$0:Lapp/soundatlas/mobile/Main;

    iget-object v1, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;->f$2:Lapp/soundatlas/mobile/Scene$Src;

    iget p0, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda36;->f$3:I

    invoke-virtual {v0, v1, v2, p0}, Lapp/soundatlas/mobile/Main;->lambda$53$app-soundatlas-mobile-Main(Landroid/app/AlertDialog;Lapp/soundatlas/mobile/Scene$Src;I)V

    return-void
.end method
