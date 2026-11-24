.class public final synthetic Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:J

.field public final synthetic f$2:Lio/github/cold577/sleepydouyin/VideoSampler;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(ZJLio/github/cold577/sleepydouyin/VideoSampler;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;->f$0:Z

    iput-wide p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;->f$1:J

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;->f$2:Lio/github/cold577/sleepydouyin/VideoSampler;

    iput p5, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    .line 0
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;->f$0:Z

    iget-wide v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;->f$1:J

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;->f$2:Lio/github/cold577/sleepydouyin/VideoSampler;

    iget p0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda4;->f$3:I

    invoke-static {v0, v1, v2, v3, p0}, Lio/github/cold577/sleepydouyin/VideoSampler;->capture$lambda$10(ZJLio/github/cold577/sleepydouyin/VideoSampler;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
