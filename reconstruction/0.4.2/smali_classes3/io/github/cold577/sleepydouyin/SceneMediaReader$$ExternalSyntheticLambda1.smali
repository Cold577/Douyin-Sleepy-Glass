.class public final synthetic Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

.field public final synthetic f$1:Lio/github/cold577/sleepydouyin/SceneMediaReader;

.field public final synthetic f$10:Ljava/util/ArrayList;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$4:Landroid/view/View;

.field public final synthetic f$5:Landroid/view/Surface;

.field public final synthetic f$6:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$7:Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

.field public final synthetic f$8:Ljava/util/List;

.field public final synthetic f$9:J


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;Lio/github/cold577/sleepydouyin/SceneMediaReader;Landroid/graphics/Bitmap;Lkotlin/jvm/functions/Function0;Landroid/view/View;Landroid/view/Surface;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;Ljava/util/List;JLjava/util/ArrayList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$1:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$3:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$4:Landroid/view/View;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$5:Landroid/view/Surface;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$6:Lkotlin/jvm/functions/Function1;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$7:Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

    iput-object p9, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$8:Ljava/util/List;

    iput-wide p10, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$9:J

    iput-object p12, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$10:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$0:Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$1:Lio/github/cold577/sleepydouyin/SceneMediaReader;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$3:Lkotlin/jvm/functions/Function0;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$4:Landroid/view/View;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$5:Landroid/view/Surface;

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$6:Lkotlin/jvm/functions/Function1;

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$7:Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;

    iget-object v8, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$8:Ljava/util/List;

    iget-wide v9, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$9:J

    iget-object v11, p0, Lio/github/cold577/sleepydouyin/SceneMediaReader$$ExternalSyntheticLambda1;->f$10:Ljava/util/ArrayList;

    invoke-static/range {v0 .. v11}, Lio/github/cold577/sleepydouyin/SceneMediaReader;->read$snapshot$lambda$5(Lio/github/cold577/sleepydouyin/VideoSurfaceResolver$LiveFrameReader;Lio/github/cold577/sleepydouyin/SceneMediaReader;Landroid/graphics/Bitmap;Lkotlin/jvm/functions/Function0;Landroid/view/View;Landroid/view/Surface;Lkotlin/jvm/functions/Function1;Lio/github/cold577/sleepydouyin/SceneMediaReader$Retry;Ljava/util/List;JLjava/util/ArrayList;)V

    return-void
.end method
