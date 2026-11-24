.class public final synthetic Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/RenderDiagnostics;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/RenderDiagnostics;Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;->f$0:Lio/github/cold577/sleepydouyin/RenderDiagnostics;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;->f$3:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;->f$0:Lio/github/cold577/sleepydouyin/RenderDiagnostics;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;->f$2:Lorg/json/JSONObject;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/RenderDiagnostics$$ExternalSyntheticLambda1;->f$3:Ljava/util/Map;

    invoke-static {v0, v1, v2, p0}, Lio/github/cold577/sleepydouyin/RenderDiagnostics;->write$lambda$0(Lio/github/cold577/sleepydouyin/RenderDiagnostics;Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/util/Map;)V

    return-void
.end method
