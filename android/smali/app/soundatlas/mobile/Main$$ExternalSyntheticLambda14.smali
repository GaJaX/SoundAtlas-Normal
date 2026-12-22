.class public final synthetic Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/soundatlas/mobile/Main;

.field public final synthetic f$1:Lapp/soundatlas/mobile/Scene$Src;


# direct methods
.method public synthetic constructor <init>(Lapp/soundatlas/mobile/Main;Lapp/soundatlas/mobile/Scene$Src;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda14;->f$0:Lapp/soundatlas/mobile/Main;

    iput-object p2, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda14;->f$1:Lapp/soundatlas/mobile/Scene$Src;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda14;->f$0:Lapp/soundatlas/mobile/Main;

    iget-object p0, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda14;->f$1:Lapp/soundatlas/mobile/Scene$Src;

    invoke-virtual {v0, p0}, Lapp/soundatlas/mobile/Main;->lambda$29$app-soundatlas-mobile-Main(Lapp/soundatlas/mobile/Scene$Src;)V

    return-void
.end method
