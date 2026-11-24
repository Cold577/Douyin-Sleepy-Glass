.class public final synthetic Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lio/github/libxposed/service/XposedService;


# direct methods
.method public synthetic constructor <init>(Lio/github/libxposed/service/XposedService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda5;->f$0:Lio/github/libxposed/service/XposedService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher$$ExternalSyntheticLambda5;->f$0:Lio/github/libxposed/service/XposedService;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/FrameworkSettingsPublisher;->onServiceBind$lambda$0(Lio/github/libxposed/service/XposedService;)V

    return-void
.end method
