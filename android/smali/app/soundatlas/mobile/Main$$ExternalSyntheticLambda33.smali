.class public final synthetic Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/soundatlas/mobile/Main;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda33;->f$0:Lapp/soundatlas/mobile/Main;

    iput-object p2, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda33;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda33;->f$0:Lapp/soundatlas/mobile/Main;

    iget-object p0, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda33;->f$1:Lorg/json/JSONObject;

    invoke-virtual {v0, p0}, Lapp/soundatlas/mobile/Main;->lambda$48$app-soundatlas-mobile-Main(Lorg/json/JSONObject;)V

    return-void
.end method
