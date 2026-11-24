.class public final Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;
.super Ljava/lang/Object;
.source "ChannelDrawer.kt"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ChannelDrawer;-><init>(Landroid/app/Activity;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "io/github/cold577/sleepydouyin/ChannelDrawer$frame$1",
        "Landroid/view/Choreographer$FrameCallback;",
        "doFrame",
        "",
        "time",
        "",
        "douyin-module"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;


# direct methods
.method constructor <init>(Lio/github/cold577/sleepydouyin/ChannelDrawer;)V
    .locals 0

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 18

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    .line 32
    iget-object v3, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    invoke-static {v3}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getDurationScale$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    .line 34
    iget-object v6, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    const/high16 v7, 0x3f800000    # 1.0f

    if-gtz v5, :cond_1

    .line 33
    invoke-static {v6}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getReveal$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    move-result-object v3

    iget-object v5, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    invoke-static {v5}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getClosing$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v7

    :goto_0
    invoke-virtual {v3, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    goto :goto_2

    .line 34
    :cond_1
    invoke-static {v6}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getReveal$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    move-result-object v5

    iget-object v6, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    invoke-static {v6}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getLastFrame$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v6, v8, v10

    if-nez v6, :cond_2

    const-wide v8, 0x3f91111111111111L    # 0.016666666666666666

    goto :goto_1

    :cond_2
    iget-object v6, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    invoke-static {v6}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getLastFrame$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)J

    move-result-wide v8

    sub-long v8, v1, v8

    long-to-double v8, v8

    const-wide v10, 0x41cdcd6500000000L    # 1.0E9

    div-double v12, v8, v10

    const-wide/16 v14, 0x0

    const-wide v16, 0x3fa0624dd2f1a9fcL    # 0.032

    invoke-static/range {v12 .. v17}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v8

    float-to-double v10, v3

    div-double/2addr v8, v10

    :goto_1
    invoke-virtual {v5, v8, v9}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    .line 35
    :goto_2
    iget-object v3, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    invoke-static {v3, v1, v2}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$setLastFrame$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;J)V

    .line 36
    iget-object v1, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    invoke-static {v1}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getPanel$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Landroid/widget/FrameLayout;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v2, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    .line 37
    invoke-static {v2}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getReveal$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result v3

    invoke-static {v3, v4, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 38
    invoke-static {v2}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getReveal$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result v3

    const v4, 0x3d75c28f    # 0.06f

    mul-float/2addr v3, v4

    const v4, 0x3f70a3d7    # 0.94f

    add-float/2addr v3, v4

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setScaleX(F)V

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getScaleX()F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setScaleY(F)V

    .line 39
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, -0x3f000000    # -8.0f

    mul-float/2addr v3, v4

    invoke-static {v2}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getReveal$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getValue()F

    move-result v2

    sub-float/2addr v7, v2

    mul-float/2addr v3, v7

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 41
    :cond_3
    iget-object v1, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    invoke-static {v1}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getReveal$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result v1

    .line 42
    iget-object v2, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    if-eqz v1, :cond_4

    .line 41
    invoke-static {v2}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getChoreographer$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Landroid/view/Choreographer;

    move-result-object v1

    check-cast v0, Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v1, v0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void

    .line 42
    :cond_4
    invoke-static {v2}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->access$getClosing$p(Lio/github/cold577/sleepydouyin/ChannelDrawer;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v0, v0, Lio/github/cold577/sleepydouyin/ChannelDrawer$frame$1;->this$0:Lio/github/cold577/sleepydouyin/ChannelDrawer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/github/cold577/sleepydouyin/ChannelDrawer;->close(Z)V

    :cond_5
    return-void
.end method
