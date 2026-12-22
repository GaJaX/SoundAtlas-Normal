.class public final synthetic Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lapp/soundatlas/mobile/Main$Change;


# instance fields
.field public final synthetic f$0:Lapp/soundatlas/mobile/Main;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lapp/soundatlas/mobile/Main;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda15;->f$0:Lapp/soundatlas/mobile/Main;

    iput-object p2, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda15;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda15;->f$0:Lapp/soundatlas/mobile/Main;

    iget-object p0, p0, Lapp/soundatlas/mobile/Main$$ExternalSyntheticLambda15;->f$1:Lorg/json/JSONObject;

    invoke-virtual {v0, p0, p1}, Lapp/soundatlas/mobile/Main;->lambda$30$app-soundatlas-mobile-Main(Lorg/json/JSONObject;I)V

    return-void
.end method
