.class final Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "CustomizationScreens.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->OrderSettings(Landroidx/compose/foundation/layout/ColumnScope;Lio/github/cold577/sleepydouyin/ModuleAppState;Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V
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
    c = "io.github.cold577.sleepydouyin.CustomizationScreensKt$OrderSettings$2$1"
    f = "CustomizationScreens.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x277,
        0x279,
        0x282
    }
    m = "invokeSuspend"
    n = {
        "location",
        "location",
        "previous",
        "location",
        "previous",
        "now",
        "dt",
        "edge",
        "y",
        "speed"
    }
    nl = {
        0x278,
        0x27a,
        0x285
    }
    s = {
        "L$0",
        "L$0",
        "J$0",
        "L$0",
        "J$0",
        "J$1",
        "F$0",
        "F$1",
        "F$2",
        "F$3"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $distance$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $dragging$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $fingerY$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $haptics:Z

.field final synthetic $items$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $origin$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $rowHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $scroll:Landroidx/compose/foundation/ScrollState;

.field final synthetic $view:Landroid/view/View;

.field F$0:F

.field F$1:F

.field F$2:F

.field F$3:F

.field F$4:F

.field J$0:J

.field J$1:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/foundation/ScrollState;Landroid/view/View;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/ScrollState;",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$view:Landroid/view/View;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$fingerY$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$distance$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$origin$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$rowHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$items$delegate:Landroidx/compose/runtime/MutableState;

    iput-boolean p9, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$haptics:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$0(J)J
    .locals 0

    return-wide p0
.end method

.method static final invokeSuspend$lambda$1(J)J
    .locals 0

    return-wide p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$view:Landroid/view/View;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$fingerY$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$distance$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$origin$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$rowHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$items$delegate:Landroidx/compose/runtime/MutableState;

    iget-boolean v9, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$haptics:Z

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;-><init>(Landroidx/compose/foundation/ScrollState;Landroid/view/View;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;ZLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 628
    iget v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->label:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->F$4:F

    iget-wide v6, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->J$0:J

    iget-object v8, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$1:Ljava/lang/Object;

    check-cast v8, Landroidx/compose/runtime/MutableFloatState;

    iget-object v9, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$0:Ljava/lang/Object;

    check-cast v9, [I

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto/16 :goto_4

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-wide v6, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->J$0:J

    iget-object v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$0:Ljava/lang/Object;

    check-cast v2, [I

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    goto :goto_2

    :cond_2
    iget-object v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$0:Ljava/lang/Object;

    check-cast v2, [I

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v6, p1

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 629
    iget-object v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->access$OrderSettings$lambda$6(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9

    iget-object v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    if-eqz v2, :cond_9

    .line 630
    new-array v2, v4, [I

    iget-object v6, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$view:Landroid/view/View;

    invoke-virtual {v6, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 631
    new-instance v6, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1$$ExternalSyntheticLambda0;-><init>()V

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$0:Ljava/lang/Object;

    iput v5, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->label:I

    invoke-static {v6, v7}, Landroidx/compose/runtime/MonotonicFrameClockKt;->withFrameNanos(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-eq v6, v1, :cond_7

    :goto_0
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .line 632
    :goto_1
    iget-object v8, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v8}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->access$OrderSettings$lambda$6(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_9

    .line 633
    new-instance v8, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1$$ExternalSyntheticLambda1;

    invoke-direct {v8}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1$$ExternalSyntheticLambda1;-><init>()V

    move-object v9, v0

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$0:Ljava/lang/Object;

    const/4 v10, 0x0

    iput-object v10, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$1:Ljava/lang/Object;

    iput-wide v6, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->J$0:J

    iput v4, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->label:I

    invoke-static {v8, v9}, Landroidx/compose/runtime/MonotonicFrameClockKt;->withFrameNanos(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-eq v8, v1, :cond_7

    :goto_2
    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    sub-long v6, v8, v6

    long-to-float v6, v6

    const v7, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v6, v7

    const v7, 0x3d23d70a    # 0.04f

    .line 634
    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v6

    .line 635
    iget-object v7, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$view:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v10, 0x42b00000    # 88.0f

    mul-float/2addr v10, v7

    .line 636
    iget-object v7, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$fingerY$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v7}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->access$OrderSettings$lambda$18(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v7

    aget v11, v2, v5

    int-to-float v11, v11

    sub-float/2addr v7, v11

    cmpg-float v11, v7, v10

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    if-gez v11, :cond_4

    sub-float v11, v10, v7

    div-float/2addr v11, v10

    .line 638
    invoke-static {v11, v13, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v11

    neg-float v11, v11

    goto :goto_3

    .line 639
    :cond_4
    iget-object v11, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$view:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getHeight()I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v11, v10

    cmpl-float v11, v7, v11

    if-lez v11, :cond_5

    iget-object v11, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$view:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getHeight()I

    move-result v11

    int-to-float v11, v11

    sub-float v11, v7, v11

    add-float/2addr v11, v10

    div-float/2addr v11, v10

    invoke-static {v11, v13, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v11

    goto :goto_3

    :cond_5
    move v11, v13

    :goto_3
    cmpg-float v12, v11, v13

    if-nez v12, :cond_6

    move-wide v6, v8

    goto :goto_1

    .line 642
    :cond_6
    iget-object v12, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$distance$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v12}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->access$OrderSettings$lambda$9(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    iget-object v14, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    check-cast v14, Landroidx/compose/foundation/gestures/ScrollableState;

    const/high16 v15, 0x441b0000    # 620.0f

    mul-float/2addr v15, v11

    iget-object v4, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$view:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v15, v4

    mul-float/2addr v15, v6

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$0:Ljava/lang/Object;

    iput-object v12, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->L$1:Ljava/lang/Object;

    iput-wide v8, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->J$0:J

    iput-wide v8, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->J$1:J

    iput v6, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->F$0:F

    iput v10, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->F$1:F

    iput v7, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->F$2:F

    iput v11, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->F$3:F

    iput v13, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->F$4:F

    iput v3, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->label:I

    invoke-static {v14, v15, v4}, Landroidx/compose/foundation/gestures/ScrollExtensionsKt;->scrollBy(Landroidx/compose/foundation/gestures/ScrollableState;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_8

    :cond_7
    return-object v1

    :cond_8
    move-wide v6, v8

    move-object v8, v12

    move-object v9, v2

    move v2, v13

    :goto_4
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    add-float/2addr v2, v4

    invoke-static {v8, v2}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->access$OrderSettings$lambda$10(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v2, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$origin$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v8, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$distance$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v10, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$rowHeight$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v11, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$items$delegate:Landroidx/compose/runtime/MutableState;

    iget-boolean v12, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$haptics:Z

    iget-object v13, v0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$OrderSettings$2$1;->$view:Landroid/view/View;

    move-object/from16 v16, v2

    move-object/from16 v17, v4

    move-object/from16 v18, v8

    move-object/from16 v19, v10

    move-object/from16 v20, v11

    move/from16 v21, v12

    move-object/from16 v22, v13

    invoke-static/range {v16 .. v22}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->access$OrderSettings$move(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;ZLandroid/view/View;)V

    move-object v2, v9

    const/4 v4, 0x2

    goto/16 :goto_1

    .line 645
    :cond_9
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
