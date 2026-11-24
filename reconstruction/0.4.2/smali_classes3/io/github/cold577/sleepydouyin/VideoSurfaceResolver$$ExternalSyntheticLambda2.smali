.class public final synthetic Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

.field public final synthetic f$1:Ljava/lang/reflect/Method;

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;->f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;->f$1:Ljava/lang/reflect/Method;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;->f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;->f$1:Ljava/lang/reflect/Method;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    invoke-static {v0, v1, p0}, Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;->liveFrameReader$lambda$1(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Ljava/lang/reflect/Method;Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method
