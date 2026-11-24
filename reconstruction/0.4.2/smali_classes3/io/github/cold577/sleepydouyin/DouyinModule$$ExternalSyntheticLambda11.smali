.class public final synthetic Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda11;->f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    return-void
.end method


# virtual methods
.method public final intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda11;->f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->$r8$lambda$uxsZncGKG2S1W_Vb_q4ztwzRb80(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
