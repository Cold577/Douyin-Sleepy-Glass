.class public final synthetic Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/VideoSampler;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:J

.field public final synthetic f$4:J

.field public final synthetic f$5:Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

.field public final synthetic f$6:I

.field public final synthetic f$7:J


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/VideoSampler;Landroid/view/View;Landroid/view/View;JJLio/github/cold577/sleepydouyin/SceneMediaReader$Slot;IJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$0:Lio/github/cold577/sleepydouyin/VideoSampler;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$1:Landroid/view/View;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$2:Landroid/view/View;

    iput-wide p4, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$3:J

    iput-wide p6, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$4:J

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$5:Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    iput p9, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$6:I

    iput-wide p10, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$7:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$0:Lio/github/cold577/sleepydouyin/VideoSampler;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$1:Landroid/view/View;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$2:Landroid/view/View;

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$3:J

    iget-wide v5, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$4:J

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$5:Lio/github/cold577/sleepydouyin/SceneMediaReader$Slot;

    iget v8, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$6:I

    iget-wide v9, p0, Lio/github/cold577/sleepydouyin/VideoSampler$$ExternalSyntheticLambda5;->f$7:J

    move-object v11, p1

    check-cast v11, Lio/github/cold577/sleepydouyin/SceneMediaReader$Result;

    invoke-static/range {v0 .. v11}, Lio/github/cold577/sleepydouyin/VideoSampler;->capture$lambda$11(Lio/github/cold577/sleepydouyin/VideoSampler;Landroid/view/View;Landroid/view/View;JJLio/github/cold577/sleepydouyin/SceneMediaReader$Slot;IJLio/github/cold577/sleepydouyin/SceneMediaReader$Result;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
