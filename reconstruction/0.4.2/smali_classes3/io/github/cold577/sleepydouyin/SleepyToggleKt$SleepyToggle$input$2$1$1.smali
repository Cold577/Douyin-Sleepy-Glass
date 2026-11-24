.class final Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;
.super Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;
.source "SleepyToggle.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSleepyToggle.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SleepyToggle.kt\nio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,307:1\n296#2,2:308\n65#3:310\n60#4:311\n23#5:312\n*S KotlinDebug\n*F\n+ 1 SleepyToggle.kt\nio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1\n*L\n101#1:308,2\n114#1:310\n114#1:311\n114#1:312\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;"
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
    c = "io.github.cold577.sleepydouyin.SleepyToggleKt$SleepyToggle$input$2$1$1"
    f = "SleepyToggle.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x54,
        0x63
    }
    m = "invokeSuspend"
    n = {
        "$this$awaitEachGesture",
        "$this$awaitEachGesture",
        "down",
        "downReceipt",
        "checkedAtStart",
        "start",
        "epoch",
        "position",
        "moved",
        "released"
    }
    nl = {
        0x55,
        0x64
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "J$0",
        "I$0",
        "F$0",
        "J$1",
        "F$1",
        "I$1",
        "I$2"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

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

.field final synthetic $rtl:Z

.field final synthetic $travel:F

.field final synthetic $update$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field F$0:F

.field F$1:F

.field I$0:I

.field I$1:I

.field I$2:I

.field J$0:J

.field J$1:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;ZFLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;",
            "ZF",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$rtl:Z

    iput p3, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$travel:F

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$update$delegate:Landroidx/compose/runtime/State;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iget-boolean v2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$rtl:Z

    iget v3, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$travel:F

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$update$delegate:Landroidx/compose/runtime/State;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;ZFLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->invoke(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v1, p0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 83
    iget v3, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->label:I

    const/4 v5, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v9, :cond_1

    if-ne v3, v5, :cond_0

    iget v3, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->I$2:I

    iget v11, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->I$1:I

    iget v12, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->F$1:F

    iget-wide v13, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->J$1:J

    iget v15, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->F$0:F

    const/high16 v16, 0x3f000000    # 0.5f

    iget v4, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->I$0:I

    move/from16 v17, v11

    iget-wide v10, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->J$0:J

    iget-object v6, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->L$1:Ljava/lang/Object;

    check-cast v6, Landroidx/compose/ui/input/pointer/PointerInputChange;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v7, p1

    move v8, v15

    move-wide v14, v13

    move v13, v12

    move/from16 v12, v17

    goto/16 :goto_5

    :catchall_0
    move-exception v0

    move-wide v5, v13

    :goto_0
    const/4 v9, 0x0

    const/4 v10, 0x0

    goto/16 :goto_10

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/high16 v16, 0x3f000000    # 0.5f

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    goto :goto_1

    :cond_2
    const/high16 v16, 0x3f000000    # 0.5f

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 84
    sget-object v3, Landroidx/compose/ui/input/pointer/PointerEventPass;->Initial:Landroidx/compose/ui/input/pointer/PointerEventPass;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v0, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->L$0:Ljava/lang/Object;

    iput v9, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->label:I

    invoke-static {v0, v8, v3, v4}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->awaitFirstDown(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;ZLandroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v2, :cond_5

    .line 83
    :goto_1
    check-cast v3, Landroidx/compose/ui/input/pointer/PointerInputChange;

    .line 85
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    invoke-static {v4}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$SleepyToggle$lambda$3(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function0;

    move-result-object v4

    invoke-interface {v4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v21

    .line 86
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestedPosition()F

    move-result v4

    cmpl-float v4, v4, v16

    if-ltz v4, :cond_3

    move v4, v9

    goto :goto_2

    :cond_3
    move v4, v8

    :goto_2
    if-eqz v4, :cond_4

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_4
    const/4 v6, 0x0

    .line 88
    :goto_3
    iget-object v10, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    const/16 v20, 0x1

    .line 89
    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v23

    const/16 v19, 0x1

    move-object/from16 v18, v10

    .line 88
    invoke-virtual/range {v18 .. v24}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->begin(ZZJJ)Ljava/lang/Long;

    move-result-object v10

    if-eqz v10, :cond_16

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    .line 91
    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    move v13, v6

    move v12, v8

    move-wide v14, v10

    move-wide/from16 v10, v21

    move-object v6, v3

    move v8, v13

    move v3, v12

    .line 99
    :goto_4
    :try_start_1
    sget-object v9, Landroidx/compose/ui/input/pointer/PointerEventPass;->Initial:Landroidx/compose/ui/input/pointer/PointerEventPass;

    move-object v7, v1

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v0, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->L$0:Ljava/lang/Object;

    iput-object v6, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->L$1:Ljava/lang/Object;

    iput-wide v10, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->J$0:J

    iput v4, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->I$0:I

    iput v8, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->F$0:F

    iput-wide v14, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->J$1:J

    iput v13, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->F$1:F

    iput v12, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->I$1:I

    iput v3, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->I$2:I

    iput v5, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->label:I

    invoke-interface {v0, v9, v7}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->awaitPointerEvent(Landroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    if-ne v7, v2, :cond_6

    :cond_5
    return-object v2

    .line 83
    :cond_6
    :goto_5
    :try_start_2
    check-cast v7, Landroidx/compose/ui/input/pointer/PointerEvent;

    .line 100
    iget-object v9, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    invoke-static {v9}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$SleepyToggle$lambda$3(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function0;

    move-result-object v9

    invoke-interface {v9}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v25

    .line 101
    invoke-virtual {v7}, Landroidx/compose/ui/input/pointer/PointerEvent;->getChanges()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .line 308
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    if-eqz v9, :cond_7

    :try_start_3
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v20, v9

    check-cast v20, Landroidx/compose/ui/input/pointer/PointerInputChange;

    move-object/from16 p1, v6

    .line 101
    invoke-virtual/range {v20 .. v20}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    move-object/from16 v29, v2

    move/from16 v30, v3

    :try_start_4
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v2

    invoke-static {v5, v6, v2, v3}, Landroidx/compose/ui/input/pointer/PointerId;->equals-impl0(JJ)Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-nez v2, :cond_8

    move-object/from16 v6, p1

    move-object/from16 v2, v29

    move/from16 v3, v30

    goto :goto_6

    :catchall_1
    move-exception v0

    move-wide v5, v14

    goto/16 :goto_f

    :cond_7
    move-object/from16 v29, v2

    move/from16 v30, v3

    move-object/from16 p1, v6

    const/4 v9, 0x0

    :cond_8
    :try_start_5
    check-cast v9, Landroidx/compose/ui/input/pointer/PointerInputChange;

    .line 102
    invoke-static/range {v25 .. v26}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-eqz v9, :cond_9

    .line 103
    :try_start_6
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v10, v2

    move-wide v5, v14

    move/from16 v3, v30

    const/4 v9, 0x0

    goto/16 :goto_10

    :cond_9
    const/4 v3, 0x0

    :goto_7
    if-eqz v9, :cond_12

    .line 104
    :try_start_7
    iget-object v5, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    invoke-virtual {v5, v14, v15}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->isCurrent(J)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 105
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPressed()Z

    move-result v5

    if-nez v5, :cond_e

    .line 106
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_12

    .line 107
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    if-eqz v12, :cond_a

    cmpl-float v0, v13, v16

    if-ltz v0, :cond_b

    goto :goto_8

    :cond_a
    if-nez v4, :cond_b

    :goto_8
    const/4 v8, 0x1

    goto :goto_9

    :cond_b
    const/4 v8, 0x0

    .line 109
    :goto_9
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    if-eqz v8, :cond_c

    const/high16 v23, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_c
    const/16 v23, 0x0

    .line 110
    :goto_a
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v27
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    const/16 v24, 0x1

    move-object/from16 v20, v0

    move-wide/from16 v21, v14

    .line 109
    :try_start_8
    invoke-virtual/range {v20 .. v28}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->release(JFZJJ)Z

    move-result v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    if-eqz v5, :cond_d

    if-eq v8, v4, :cond_d

    .line 111
    :try_start_9
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$update$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$SleepyToggle$lambda$2(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v0, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_b

    :catchall_3
    move-exception v0

    move-object v10, v2

    move-object v9, v3

    move v3, v5

    move-wide/from16 v5, v21

    goto/16 :goto_10

    :cond_d
    :goto_b
    move/from16 v30, v5

    goto/16 :goto_e

    :cond_e
    move-wide/from16 v21, v14

    .line 114
    :try_start_a
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v5

    const/16 v7, 0x20

    shr-long/2addr v5, v7

    long-to-int v5, v5

    .line 312
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 114
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v14

    shr-long/2addr v14, v7

    long-to-int v6, v14

    .line 312
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    sub-float/2addr v5, v6

    .line 115
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-interface {v0}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->getViewConfiguration()Landroidx/compose/ui/platform/ViewConfiguration;

    move-result-object v7

    invoke-interface {v7}, Landroidx/compose/ui/platform/ViewConfiguration;->getTouchSlop()F

    move-result v7

    cmpl-float v6, v6, v7

    if-lez v6, :cond_f

    const/4 v12, 0x1

    :cond_f
    if-eqz v12, :cond_11

    .line 117
    iget-boolean v6, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$rtl:Z

    if-eqz v6, :cond_10

    const/high16 v6, -0x40800000    # -1.0f

    goto :goto_c

    :cond_10
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_c
    mul-float/2addr v5, v6

    iget v6, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$travel:F

    div-float/2addr v5, v6

    add-float/2addr v5, v8

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v5, v6, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v13

    :cond_11
    move/from16 v23, v13

    .line 119
    iget-object v5, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    .line 120
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getUptimeMillis()J

    move-result-wide v27

    const/16 v24, 0x1

    move-object/from16 v20, v5

    .line 119
    invoke-virtual/range {v20 .. v28}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->move(JFZJJ)V

    .line 121
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    move-object/from16 v6, p1

    move-wide/from16 v14, v21

    move/from16 v13, v23

    move-object/from16 v2, v29

    move/from16 v3, v30

    const/4 v5, 0x2

    goto/16 :goto_4

    :catchall_4
    move-exception v0

    goto :goto_d

    :catchall_5
    move-exception v0

    move-wide/from16 v21, v14

    :goto_d
    move-object v10, v2

    move-object v9, v3

    move-wide/from16 v5, v21

    move/from16 v3, v30

    goto :goto_10

    :cond_12
    move-wide/from16 v21, v14

    :goto_e
    if-nez v30, :cond_13

    .line 127
    iget-object v0, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v23

    move-object/from16 v20, v0

    move-object/from16 v25, v3

    invoke-virtual/range {v20 .. v25}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->cancel(JJLjava/lang/Long;)V

    .line 129
    :cond_13
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catchall_6
    move-exception v0

    move-wide/from16 v21, v14

    move-wide/from16 v5, v21

    :goto_f
    move/from16 v3, v30

    goto/16 :goto_0

    :catchall_7
    move-exception v0

    move-wide/from16 v21, v14

    move-wide/from16 v5, v21

    goto/16 :goto_0

    :catchall_8
    move-exception v0

    move-wide v5, v14

    goto/16 :goto_0

    :goto_10
    if-nez v3, :cond_15

    .line 127
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    if-eqz v10, :cond_14

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_11

    :cond_14
    iget-object v1, v1, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$SleepyToggle$lambda$3(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function0;

    move-result-object v1

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    :goto_11
    move-wide v7, v1

    invoke-virtual/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->cancel(JJLjava/lang/Long;)V

    :cond_15
    throw v0

    .line 90
    :cond_16
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
