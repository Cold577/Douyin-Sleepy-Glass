.class public final Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;
.super Ljava/lang/Object;
.source "TopBarLayout.kt"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/TopBarLayout;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTopBarLayout.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TopBarLayout.kt\nio/github/cold577/sleepydouyin/TopBarLayout$frame$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,274:1\n2199#2,2:275\n2091#2,3:279\n221#3,2:277\n*S KotlinDebug\n*F\n+ 1 TopBarLayout.kt\nio/github/cold577/sleepydouyin/TopBarLayout$frame$1\n*L\n51#1:275,2\n53#1:279,3\n52#1:277,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "io/github/cold577/sleepydouyin/TopBarLayout$frame$1",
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
.field final synthetic this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;


# direct methods
.method constructor <init>(Lio/github/cold577/sleepydouyin/TopBarLayout;)V
    .locals 0

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 12

    .line 47
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$setFramePending$p(Lio/github/cold577/sleepydouyin/TopBarLayout;Z)V

    .line 48
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    invoke-static {v0}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$getFrameTime$p(Lio/github/cold577/sleepydouyin/TopBarLayout;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide v0, 0x3f81111111111111L    # 0.008333333333333333

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    invoke-static {v0}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$getFrameTime$p(Lio/github/cold577/sleepydouyin/TopBarLayout;)J

    move-result-wide v0

    sub-long v0, p1, v0

    long-to-double v0, v0

    const-wide v4, 0x41cdcd6500000000L    # 1.0E9

    div-double v6, v0, v4

    const-wide/16 v8, 0x0

    const-wide v10, 0x3fa0624dd2f1a9fcL    # 0.032

    invoke-static/range {v6 .. v11}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v0

    .line 49
    :goto_0
    iget-object v4, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    invoke-static {v4, p1, p2}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$setFrameTime$p(Lio/github/cold577/sleepydouyin/TopBarLayout;J)V

    .line 50
    invoke-static {}, Landroid/animation/ValueAnimator;->getDurationScale()F

    move-result p1

    .line 51
    iget-object p2, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    invoke-static {p2}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$getPresses$p(Lio/github/cold577/sleepydouyin/TopBarLayout;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    .line 275
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;

    const/4 v5, 0x0

    cmpg-float v5, p1, v5

    if-gtz v5, :cond_1

    .line 51
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->finish()V

    goto :goto_1

    :cond_1
    float-to-double v5, p1

    div-double v5, v0, v5

    invoke-virtual {v4, v5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->tick(D)V

    goto :goto_1

    .line 52
    :cond_2
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$getPressIcons$p(Lio/github/cold577/sleepydouyin/TopBarLayout;)Ljava/util/HashMap;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iget-object p2, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    .line 277
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 52
    invoke-static {p2, v1, v0}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$applyPressScale(Lio/github/cold577/sleepydouyin/TopBarLayout;Ljava/lang/String;Landroid/view/View;)V

    goto :goto_2

    .line 53
    :cond_3
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$getPresses$p(Lio/github/cold577/sleepydouyin/TopBarLayout;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 279
    instance-of p2, p1, Ljava/util/Collection;

    if-eqz p2, :cond_4

    move-object p2, p1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6

    .line 280
    :cond_4
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;

    .line 53
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassPressMotion;->isRunning()Z

    move-result p2

    if-eqz p2, :cond_5

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$requestFrame(Lio/github/cold577/sleepydouyin/TopBarLayout;)V

    return-void

    :cond_6
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/TopBarLayout$frame$1;->this$0:Lio/github/cold577/sleepydouyin/TopBarLayout;

    invoke-static {p0, v2, v3}, Lio/github/cold577/sleepydouyin/TopBarLayout;->access$setFrameTime$p(Lio/github/cold577/sleepydouyin/TopBarLayout;J)V

    return-void
.end method
