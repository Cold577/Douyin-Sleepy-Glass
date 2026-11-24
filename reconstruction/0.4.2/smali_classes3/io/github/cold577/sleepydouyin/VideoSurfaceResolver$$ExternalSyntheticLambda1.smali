.class public final synthetic Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

.field public final synthetic f$1:Landroid/view/SurfaceView;

.field public final synthetic f$2:Ljava/lang/Object;

.field public final synthetic f$3:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Landroid/view/SurfaceView;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;->f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;->f$1:Landroid/view/SurfaceView;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;->f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;->f$1:Landroid/view/SurfaceView;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    invoke-static {v0, v1, v2, p0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveFrameReader$lambda$0(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Landroid/view/SurfaceView;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
