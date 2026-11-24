.class public final Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt;
.super Ljava/lang/Object;
.source "ActiveFrameLoop.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActiveFrameLoop.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActiveFrameLoop.kt\ncom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt\n+ 2 CoroutineScope.kt\nkotlinx/coroutines/CoroutineScopeKt\n*L\n1#1,41:1\n1307#2:42\n*S KotlinDebug\n*F\n+ 1 ActiveFrameLoop.kt\ncom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt\n*L\n29#1:42\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u001a0\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00010\u0006H\u0086@\u00a2\u0006\u0002\u0010\u0008\u001a0\u0010\t\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u00010\u0006H\u0086@\u00a2\u0006\u0002\u0010\u0008\u00a8\u0006\u000b"
    }
    d2 = {
        "runActiveFrameLoop",
        "",
        "needsFrame",
        "Lkotlin/Function0;",
        "",
        "onFrame",
        "Lkotlin/Function1;",
        "",
        "(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "runTimestampedActiveFrameLoop",
        "Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;",
        "SleepyDYYT:runtime"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final runActiveFrameLoop(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Double;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 12
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-static {p0, v0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt;->runTimestampedActiveFrameLoop(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final runActiveFrameLoop$lambda$0(Lkotlin/jvm/functions/Function1;Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;)Lkotlin/Unit;
    .locals 10

    const-string v0, "frame"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;->getPreviousFrameTimeNanos()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    .line 16
    :cond_0
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;->getFrameTimeNanos()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-double v0, v1

    const-wide v2, 0x41cdcd6500000000L    # 1.0E9

    div-double v4, v0, v2

    const-wide v6, 0x3f50624dd2f1a9fcL    # 0.001

    const-wide v8, 0x3fa999999999999aL    # 0.05

    invoke-static/range {v4 .. v9}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v0

    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 15
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final runTimestampedActiveFrameLoop(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;

    iget v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;

    invoke-direct {v0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 24
    iget v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v4, :cond_3

    if-ne v2, v3, :cond_2

    iget-object p0, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$2:Ljava/lang/Object;

    check-cast p0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$1:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function1;

    iget-object v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    :cond_1
    move-object p2, p0

    move-object p0, v2

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    iget-object p0, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$2:Ljava/lang/Object;

    check-cast p0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$1:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/functions/Function1;

    iget-object v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 28
    new-instance p2, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {p2}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 42
    :goto_1
    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v2

    .line 29
    invoke-static {v2}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 30
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_5

    const/4 v2, 0x0

    .line 31
    iput-object v2, p2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 32
    invoke-static {p0}, Landroidx/compose/runtime/SnapshotStateKt;->snapshotFlow(Lkotlin/jvm/functions/Function0;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v5

    new-instance v6, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$2;

    invoke-direct {v6, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$2;-><init>(Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    iput-object p0, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$1:Ljava/lang/Object;

    iput-object p2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$2:Ljava/lang/Object;

    iput v4, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->label:I

    invoke-static {v5, v6, v0}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v1, :cond_6

    :cond_5
    move-object v2, p0

    move-object p0, p2

    .line 34
    :goto_2
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function1;)V

    iput-object v2, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$1:Ljava/lang/Object;

    iput-object p0, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->L$2:Ljava/lang/Object;

    iput v3, v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt$runTimestampedActiveFrameLoop$1;->label:I

    invoke-static {p2, v0}, Landroidx/compose/runtime/MonotonicFrameClockKt;->withFrameNanos(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_1

    :cond_6
    return-object v1

    .line 40
    :cond_7
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final runTimestampedActiveFrameLoop$lambda$0(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function1;J)Lkotlin/Unit;
    .locals 2

    .line 35
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;

    iget-object v1, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-direct {v0, p2, p3, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;-><init>(JLjava/lang/Long;)V

    .line 36
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    iput-object p2, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 37
    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
