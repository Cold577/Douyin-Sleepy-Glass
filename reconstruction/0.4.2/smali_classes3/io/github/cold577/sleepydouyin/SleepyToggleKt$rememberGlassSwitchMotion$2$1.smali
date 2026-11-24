.class final Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SleepyToggle.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/SleepyToggleKt;->rememberGlassSwitchMotion(ZZLandroidx/compose/foundation/interaction/MutableInteractionSource;ZFLandroidx/compose/runtime/Composer;I)Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;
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
    c = "io.github.cold577.sleepydouyin.SleepyToggleKt$rememberGlassSwitchMotion$2$1"
    f = "SleepyToggle.kt"
    i = {
        0x0
    }
    l = {
        0x117
    }
    m = "invokeSuspend"
    n = {
        "accepted"
    }
    nl = {
        0x118
    }
    s = {
        "L$0"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $currentChecked$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $currentEnabled$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

.field final synthetic $enabled:Z

.field final synthetic $inputTimeNanos$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $selection$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lio/github/cold577/sleepydouyin/ParentSwitchSelection;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;",
            "Landroidx/compose/runtime/MutableState<",
            "Lio/github/cold577/sleepydouyin/ParentSwitchSelection;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$enabled:Z

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$selection$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$currentEnabled$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$currentChecked$delegate:Landroidx/compose/runtime/State;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$0(J)Lkotlin/Unit;
    .locals 0

    .line 279
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$enabled:Z

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$selection$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$currentEnabled$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$currentChecked$delegate:Landroidx/compose/runtime/State;

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;-><init>(ZLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 274
    iget v1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lio/github/cold577/sleepydouyin/ParentSwitchSelection;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 275
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$selection$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$4(Landroidx/compose/runtime/MutableState;)Lio/github/cold577/sleepydouyin/ParentSwitchSelection;

    move-result-object p1

    if-nez p1, :cond_2

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 276
    :cond_2
    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$enabled:Z

    if-nez v1, :cond_3

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 279
    :cond_3
    new-instance v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1$$ExternalSyntheticLambda0;-><init>()V

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->label:I

    invoke-static {v1, v3}, Landroidx/compose/runtime/MonotonicFrameClockKt;->withFrameNanos(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v0, p1

    .line 280
    :goto_0
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$selection$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$4(Landroidx/compose/runtime/MutableState;)Lio/github/cold577/sleepydouyin/ParentSwitchSelection;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$currentEnabled$delegate:Landroidx/compose/runtime/State;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$7(Landroidx/compose/runtime/State;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 281
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$currentChecked$delegate:Landroidx/compose/runtime/State;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$6(Landroidx/compose/runtime/State;)Z

    move-result p1

    invoke-virtual {v0}, Lio/github/cold577/sleepydouyin/ParentSwitchSelection;->getChecked()Z

    move-result v0

    if-eq p1, v0, :cond_6

    .line 283
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$currentChecked$delegate:Landroidx/compose/runtime/State;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$6(Landroidx/compose/runtime/State;)Z

    move-result p1

    if-eqz p1, :cond_5

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    :goto_1
    move v2, p1

    .line 284
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$8(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function0;

    move-result-object p1

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v3, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 283
    invoke-static/range {v1 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->synchronize$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;FZJIZILjava/lang/Object;)V

    .line 286
    :cond_6
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$2$1;->$selection$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$5(Landroidx/compose/runtime/MutableState;Lio/github/cold577/sleepydouyin/ParentSwitchSelection;)V

    .line 287
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 280
    :cond_7
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
