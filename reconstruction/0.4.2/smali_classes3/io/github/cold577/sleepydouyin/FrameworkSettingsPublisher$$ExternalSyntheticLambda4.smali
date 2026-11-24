.class public final synthetic Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lio/github/libxposed/service/XposedService;


# direct methods
.method public synthetic constructor <init>(Lio/github/libxposed/service/XposedService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda4;->f$0:Lio/github/libxposed/service/XposedService;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda4;->f$0:Lio/github/libxposed/service/XposedService;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->diagnostics$lambda$0(Lio/github/libxposed/service/XposedService;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method
