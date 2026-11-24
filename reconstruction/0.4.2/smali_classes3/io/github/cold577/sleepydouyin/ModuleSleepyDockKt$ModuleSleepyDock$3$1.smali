.class final Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ModuleSleepyDock.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->ModuleSleepyDock(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;FFFFFLio/github/cold577/sleepydouyin/DockForeground;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;FZZLandroidx/compose/runtime/Composer;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x530
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "io.github.cold577.sleepydouyin.ModuleSleepyDockKt$ModuleSleepyDock$3$1"
    f = "ModuleSleepyDock.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x10c
    }
    m = "invokeSuspend"
    n = {
        "$this$LaunchedEffect",
        "durationScale"
    }
    nl = {
        0x111
    }
    s = {
        "L$0",
        "L$1"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/ui/MotionDurationScale;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 269
    invoke-interface {p1}, Landroidx/compose/ui/MotionDurationScale;->getScaleFactor()F

    move-result p1

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->needsFrame(F)Z

    move-result p0

    return p0
.end method

.method static final invokeSuspend$lambda$1(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/ui/MotionDurationScale;Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;)Lkotlin/Unit;
    .locals 0

    if-eqz p1, :cond_0

    .line 271
    invoke-interface {p1}, Landroidx/compose/ui/MotionDurationScale;->getScaleFactor()F

    move-result p1

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p0, p2, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;->advanceFrame(Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;F)V

    .line 272
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    invoke-direct {v0, p0, p2}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 266
    iget v2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->L$1:Ljava/lang/Object;

    check-cast p0, Landroidx/compose/ui/MotionDurationScale;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 267
    invoke-interface {v0}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object p1

    sget-object v2, Landroidx/compose/ui/MotionDurationScale;->Key:Landroidx/compose/ui/MotionDurationScale$Key;

    check-cast v2, Lkotlin/coroutines/CoroutineContext$Key;

    invoke-interface {p1, v2}, Lkotlin/coroutines/CoroutineContext;->get(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object p1

    check-cast p1, Landroidx/compose/ui/MotionDurationScale;

    .line 268
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    new-instance v4, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, p1}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda0;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/ui/MotionDurationScale;)V

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    new-instance v5, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda1;

    invoke-direct {v5, v2, p1}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1$$ExternalSyntheticLambda1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/ui/MotionDurationScale;)V

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$3$1;->label:I

    invoke-static {v4, v5, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrameLoopKt;->runTimestampedActiveFrameLoop(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_2

    return-object v1

    .line 273
    :cond_2
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
