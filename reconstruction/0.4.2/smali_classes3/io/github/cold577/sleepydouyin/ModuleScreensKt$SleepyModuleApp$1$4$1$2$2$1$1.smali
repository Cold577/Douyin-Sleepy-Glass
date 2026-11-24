.class final Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ModuleScreens.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleScreensKt;->SleepyModuleApp(Landroidx/compose/runtime/Composer;I)V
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
    c = "io.github.cold577.sleepydouyin.ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1"
    f = "ModuleScreens.kt"
    i = {}
    l = {
        0x75
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0x76
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $pageEntrance:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pageScroll:Landroidx/compose/foundation/ScrollState;

.field final synthetic $sceneSignal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/foundation/ScrollState;Landroidx/compose/animation/core/Animatable;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/ScrollState;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$pageScroll:Landroidx/compose/foundation/ScrollState;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$pageEntrance:Landroidx/compose/animation/core/Animatable;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$sceneSignal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$0(Landroidx/compose/foundation/ScrollState;Landroidx/compose/animation/core/Animatable;)Lkotlin/Triple;
    .locals 2

    .line 116
    new-instance v0, Lkotlin/Triple;

    invoke-virtual {p0}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Landroidx/compose/foundation/ScrollState;->getMaxValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-direct {v0, v1, p0, p1}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$pageScroll:Landroidx/compose/foundation/ScrollState;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$pageEntrance:Landroidx/compose/animation/core/Animatable;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$sceneSignal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-direct {p1, v0, v1, p0, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;-><init>(Landroidx/compose/foundation/ScrollState;Landroidx/compose/animation/core/Animatable;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 115
    iget v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 116
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$pageScroll:Landroidx/compose/foundation/ScrollState;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$pageEntrance:Landroidx/compose/animation/core/Animatable;

    new-instance v3, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, p1, v1}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/foundation/ScrollState;Landroidx/compose/animation/core/Animatable;)V

    invoke-static {v3}, Landroidx/compose/runtime/SnapshotStateKt;->snapshotFlow(Lkotlin/jvm/functions/Function0;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    .line 117
    new-instance v1, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1$2;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->$sceneSignal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-direct {v1, v3}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1$2;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->label:I

    invoke-interface {p1, v1, v3}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    .line 118
    :cond_2
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
