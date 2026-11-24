.class public final synthetic Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$1:Lio/github/cold577/sleepydouyin/SceneMediaReader;

.field public final synthetic f$10:Ljava/util/List;

.field public final synthetic f$11:Landroid/graphics/Bitmap;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$5:Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

.field public final synthetic f$6:Ljava/util/ArrayList;

.field public final synthetic f$7:I

.field public final synthetic f$8:Ljava/util/List;

.field public final synthetic f$9:Z


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function0;Lio/github/cold577/sleepydouyin/SceneMediaReader;Landroid/view/View;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;Ljava/util/ArrayList;ILjava/util/List;ZLjava/util/List;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$0:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$1:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$2:Landroid/view/View;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$3:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$4:Lkotlin/jvm/functions/Function1;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$5:Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$6:Ljava/util/ArrayList;

    iput p8, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$7:I

    iput-object p9, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$8:Ljava/util/List;

    iput-boolean p10, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$9:Z

    iput-object p11, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$10:Ljava/util/List;

    iput-object p12, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$11:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final onPixelCopyFinished(I)V
    .locals 13

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$0:Lkotlin/jvm/functions/Function0;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$1:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$2:Landroid/view/View;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$3:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$4:Lkotlin/jvm/functions/Function1;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$5:Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$6:Ljava/util/ArrayList;

    iget v7, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$7:I

    iget-object v8, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$8:Ljava/util/List;

    iget-boolean v9, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$9:Z

    iget-object v10, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$10:Ljava/util/List;

    iget-object v11, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda4;->f$11:Landroid/graphics/Bitmap;

    move v12, p1

    invoke-static/range {v0 .. v12}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->read$copy$lambda$6(Lkotlin/jvm/functions/Function0;Lio/github/cold577/sleepydouyin/SceneMediaReader;Landroid/view/View;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$Candidate;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;Ljava/util/ArrayList;ILjava/util/List;ZLjava/util/List;Landroid/graphics/Bitmap;I)V

    return-void
.end method
