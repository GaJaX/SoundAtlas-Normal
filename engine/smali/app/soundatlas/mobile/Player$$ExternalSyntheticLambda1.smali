.class public final synthetic Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/soundatlas/mobile/Player;

.field public final synthetic f$1:Lapp/soundatlas/mobile/Engine;


# direct methods
.method public synthetic constructor <init>(Lapp/soundatlas/mobile/Player;Lapp/soundatlas/mobile/Engine;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda1;->f$0:Lapp/soundatlas/mobile/Player;

    iput-object p2, p0, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda1;->f$1:Lapp/soundatlas/mobile/Engine;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda1;->f$0:Lapp/soundatlas/mobile/Player;

    iget-object p0, p0, Lapp/soundatlas/mobile/Player$$ExternalSyntheticLambda1;->f$1:Lapp/soundatlas/mobile/Engine;

    invoke-virtual {v0, p0}, Lapp/soundatlas/mobile/Player;->lambda$1$app-soundatlas-mobile-Player(Lapp/soundatlas/mobile/Engine;)V

    return-void
.end method
