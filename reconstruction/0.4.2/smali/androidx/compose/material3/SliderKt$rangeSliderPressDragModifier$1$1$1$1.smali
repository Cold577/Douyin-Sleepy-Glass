.class final Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;
.super Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;
.source "Slider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nSlider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Slider.kt\nandroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,3937:1\n65#2:3938\n65#2:3942\n69#2:3945\n65#2:3947\n65#2:3950\n65#2:3953\n60#3:3939\n60#3:3943\n70#3:3946\n60#3:3948\n60#3:3951\n60#3:3954\n23#4:3940\n23#4:3944\n23#4:3949\n23#4:3952\n23#4:3955\n1#5:3941\n*S KotlinDebug\n*F\n+ 1 Slider.kt\nandroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1\n*L\n3068#1:3938\n3092#1:3942\n3092#1:3945\n3108#1:3947\n3122#1:3950\n3129#1:3953\n3068#1:3939\n3092#1:3943\n3092#1:3946\n3108#1:3948\n3122#1:3951\n3129#1:3954\n3068#1:3940\n3092#1:3944\n3108#1:3949\n3122#1:3952\n3129#1:3955\n*E\n"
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
        0x2,
        0x0
    }
    xi = 0x530
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "androidx.compose.material3.SliderKt$rangeSliderPressDragModifier$1$1$1$1"
    f = "Slider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0xbf8,
        0xc0a,
        0xc38
    }
    m = "invokeSuspend"
    n = {
        "$this$awaitEachGesture",
        "draggingStart",
        "$this$awaitEachGesture",
        "draggingStart",
        "press",
        "down",
        "interactionSource",
        "drag",
        "posX",
        "compare",
        "overSlop",
        "pointerSlop",
        "$this$awaitEachGesture",
        "activeDragInteraction",
        "draggingStart",
        "down",
        "interactionSource",
        "drag",
        "dragInteractionSource",
        "interaction",
        "posX",
        "compare",
        "overSlop",
        "pointerSlop",
        "shouldUpdateCapturedThumb",
        "initialOffset",
        "totalDragOffset"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "F$0",
        "I$0",
        "J$0",
        "F$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "F$0",
        "I$0",
        "J$0",
        "F$1",
        "I$1",
        "F$2",
        "F$3"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $currentOnValueChange:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/material3/SliderRange;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $currentOnValueChangeFinished:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $rangeSliderLogic:Landroidx/compose/material3/RangeSliderLogic;

.field final synthetic $state:Landroidx/compose/material3/RangeSliderState;

.field F$0:F

.field F$1:F

.field F$2:F

.field F$3:F

.field I$0:I

.field I$1:I

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/material3/RangeSliderState;Landroidx/compose/material3/RangeSliderLogic;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/material3/RangeSliderState;",
            "Landroidx/compose/material3/RangeSliderLogic;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/material3/SliderRange;",
            "Lkotlin/Unit;",
            ">;>;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    iput-object p2, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$rangeSliderLogic:Landroidx/compose/material3/RangeSliderLogic;

    iput-object p3, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChange:Landroidx/compose/runtime/State;

    iput-object p5, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChangeFinished:Landroidx/compose/runtime/State;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$2(Landroidx/compose/material3/RangeSliderState;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/runtime/State;Landroidx/compose/ui/input/pointer/PointerInputChange;)Lkotlin/Unit;
    .locals 3

    .line 3129
    invoke-static {p3}, Landroidx/compose/ui/input/pointer/PointerEventKt;->positionChange(Landroidx/compose/ui/input/pointer/PointerInputChange;)J

    move-result-wide v0

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    .line 3955
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 3131
    iget-boolean p1, p1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 3132
    invoke-virtual {p0}, Landroidx/compose/material3/RangeSliderState;->isRtl$androidx_compose_material3_material3()Z

    move-result v1

    if-eqz v1, :cond_0

    neg-float v0, v0

    .line 3133
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lkotlin/jvm/functions/Function1;

    .line 3130
    invoke-virtual {p0, p1, v0, p2}, Landroidx/compose/material3/RangeSliderState;->onDrag$androidx_compose_material3_material3(ZFLkotlin/jvm/functions/Function1;)V

    .line 3135
    invoke-virtual {p3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    .line 3136
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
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

    new-instance v0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;

    iget-object v1, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    iget-object v2, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$rangeSliderLogic:Landroidx/compose/material3/RangeSliderLogic;

    iget-object v3, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChange:Landroidx/compose/runtime/State;

    iget-object v5, p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChangeFinished:Landroidx/compose/runtime/State;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;-><init>(Landroidx/compose/material3/RangeSliderState;Landroidx/compose/material3/RangeSliderLogic;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->invoke(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v1, p0

    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$0:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 3058
    iget v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->label:I

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v3, :cond_3

    if-eq v3, v12, :cond_2

    if-eq v3, v9, :cond_1

    if-ne v3, v8, :cond_0

    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$7:Ljava/lang/Object;

    check-cast v0, Landroidx/compose/foundation/interaction/DragInteraction$Start;

    iget-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$6:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/foundation/interaction/MutableInteractionSource;

    iget-object v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$5:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/ui/input/pointer/PointerInputChange;

    iget-object v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$4:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/foundation/interaction/MutableInteractionSource;

    iget-object v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$3:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/ui/input/pointer/PointerInputChange;

    iget-object v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$2:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$1:Ljava/lang/Object;

    check-cast v4, Landroidx/compose/foundation/interaction/DragInteraction$Start;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v12, v0

    move-object/from16 v0, p1

    goto/16 :goto_e

    :catchall_0
    move-exception v0

    move-object v10, v13

    goto/16 :goto_16

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->F$1:F

    iget-wide v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->J$0:J

    iget v6, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->I$0:I

    iget v7, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->F$0:F

    iget-object v14, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$5:Ljava/lang/Object;

    check-cast v14, Landroidx/compose/ui/input/pointer/PointerInputChange;

    iget-object v14, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$4:Ljava/lang/Object;

    check-cast v14, Landroidx/compose/foundation/interaction/MutableInteractionSource;

    iget-object v15, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$3:Ljava/lang/Object;

    check-cast v15, Landroidx/compose/ui/input/pointer/PointerInputChange;

    const/16 v16, 0x20

    iget-object v10, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$2:Ljava/lang/Object;

    check-cast v10, Landroidx/compose/foundation/interaction/PressInteraction$Press;

    iget-object v11, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$1:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/Ref$BooleanRef;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v12, p1

    move v8, v3

    move-object v3, v11

    move-object v11, v10

    move v10, v7

    move v7, v6

    move-object v6, v13

    goto/16 :goto_6

    :catchall_1
    move-exception v0

    move-object v3, v11

    move-object v4, v13

    goto/16 :goto_16

    :cond_2
    const/16 v16, 0x20

    iget-object v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$BooleanRef;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v10, v3

    move-object/from16 v3, p1

    goto :goto_1

    :catchall_2
    move-exception v0

    :goto_0
    move-object v4, v13

    move-object v10, v4

    goto/16 :goto_16

    :cond_3
    const/16 v16, 0x20

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3060
    new-instance v10, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v10}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 3064
    :try_start_3
    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$0:Ljava/lang/Object;

    iput-object v10, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$1:Ljava/lang/Object;

    iput v12, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->awaitFirstDown$default(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;ZLandroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v0, :cond_7

    .line 3058
    :goto_1
    check-cast v3, Landroidx/compose/ui/input/pointer/PointerInputChange;

    .line 3065
    iget-object v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v4}, Landroidx/compose/material3/RangeSliderState;->updateMinMaxPx$androidx_compose_material3_material3()V

    .line 3068
    iget-object v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v4}, Landroidx/compose/material3/RangeSliderState;->isRtl$androidx_compose_material3_material3()Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    if-eqz v4, :cond_4

    :try_start_4
    iget-object v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v4}, Landroidx/compose/material3/RangeSliderState;->getTotalWidth$androidx_compose_material3_material3()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v5

    shr-long v5, v5, v16

    long-to-int v5, v5

    .line 3940
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    sub-float/2addr v4, v5

    goto :goto_2

    :catchall_3
    move-exception v0

    move-object v3, v10

    goto :goto_0

    .line 3068
    :cond_4
    :try_start_5
    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v4

    shr-long v4, v4, v16

    long-to-int v4, v4

    .line 3940
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 3069
    :goto_2
    iget-object v5, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$rangeSliderLogic:Landroidx/compose/material3/RangeSliderLogic;

    invoke-virtual {v5, v4}, Landroidx/compose/material3/RangeSliderLogic;->compareOffsets(F)I

    move-result v5

    if-eqz v5, :cond_5

    if-gez v5, :cond_6

    goto :goto_3

    .line 3071
    :cond_5
    iget-object v6, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v6}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetStart$androidx_compose_material3_material3()F

    move-result v6

    cmpl-float v6, v6, v4

    if-lez v6, :cond_6

    :goto_3
    move v6, v12

    goto :goto_4

    :cond_6
    const/4 v6, 0x0

    :goto_4
    iput-boolean v6, v10, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 3073
    iget-object v6, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$rangeSliderLogic:Landroidx/compose/material3/RangeSliderLogic;

    iget-boolean v7, v10, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    invoke-virtual {v6, v7}, Landroidx/compose/material3/RangeSliderLogic;->activeInteraction(Z)Landroidx/compose/foundation/interaction/MutableInteractionSource;

    move-result-object v6

    .line 3074
    new-instance v7, Landroidx/compose/foundation/interaction/PressInteraction$Press;

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v14

    invoke-direct {v7, v14, v15, v13}, Landroidx/compose/foundation/interaction/PressInteraction$Press;-><init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    .line 3075
    :try_start_6
    iget-object v11, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v14, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$1$1;

    invoke-direct {v14, v6, v7, v13}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$1$1;-><init>(Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/interaction/PressInteraction$Press;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v20, v14

    check-cast v20, Lkotlin/jvm/functions/Function2;

    const/16 v21, 0x3

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, v11

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 3078
    sget-object v11, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v11}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v14

    .line 3079
    invoke-interface {v2}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->getViewConfiguration()Landroidx/compose/ui/platform/ViewConfiguration;

    move-result-object v11

    invoke-virtual {v3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getType-T8wyACA()I

    move-result v8

    invoke-static {v11, v8}, Landroidx/compose/material3/internal/DragGestureDetectorCopyKt;->pointerSlop-E8SPZFQ(Landroidx/compose/ui/platform/ViewConfiguration;I)F

    move-result v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    move-object v11, v7

    move-object/from16 v18, v13

    move v7, v5

    move-wide/from16 v27, v14

    move-object v15, v3

    move-object v14, v6

    move-object v3, v10

    move-object/from16 v6, v18

    move v10, v4

    move-wide/from16 v4, v27

    .line 3082
    :goto_5
    :try_start_7
    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$1:Ljava/lang/Object;

    iput-object v11, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$2:Ljava/lang/Object;

    iput-object v15, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$3:Ljava/lang/Object;

    iput-object v14, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$4:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$5:Ljava/lang/Object;

    iput v10, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->F$0:F

    iput v7, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->I$0:I

    iput-wide v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->J$0:J

    iput v8, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->F$1:F

    iput v9, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->label:I

    const/4 v9, 0x0

    const/4 v13, 0x1

    invoke-static {v2, v9, v12, v13, v9}, Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;->awaitPointerEvent$default(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;Landroidx/compose/ui/input/pointer/PointerEventPass;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v12
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    if-ne v12, v0, :cond_8

    :cond_7
    move-object v2, v0

    goto/16 :goto_d

    :cond_8
    :goto_6
    :try_start_8
    check-cast v12, Landroidx/compose/ui/input/pointer/PointerEvent;

    invoke-virtual {v12}, Landroidx/compose/ui/input/pointer/PointerEvent;->getChanges()Ljava/util/List;

    move-result-object v9

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/compose/ui/input/pointer/PointerInputChange;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    if-eqz v9, :cond_9

    .line 3084
    :try_start_9
    invoke-static {v9}, Landroidx/compose/ui/input/pointer/PointerEventKt;->positionChange(Landroidx/compose/ui/input/pointer/PointerInputChange;)J

    move-result-wide v12

    invoke-static {v4, v5, v12, v13}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v4

    :cond_9
    if-eqz v9, :cond_a

    .line 3088
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPressed()Z

    move-result v12

    if-eqz v12, :cond_a

    .line 3089
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->getDistanceSquared-impl(J)F

    move-result v12
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    mul-float v13, v8, v8

    cmpg-float v12, v12, v13

    if-gez v12, :cond_a

    move-object/from16 v18, v9

    const/4 v9, 0x2

    goto :goto_5

    :cond_a
    if-eqz v9, :cond_19

    shr-long v12, v4, v16

    long-to-int v12, v12

    .line 3944
    :try_start_a
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    .line 3092
    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const-wide v21, 0xffffffffL

    move/from16 v16, v12

    move/from16 p1, v13

    and-long v12, v4, v21

    long-to-int v12, v12

    .line 3944
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 3092
    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpl-float v12, p1, v12

    if-lez v12, :cond_15

    .line 3095
    invoke-virtual {v9}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    if-eqz v11, :cond_b

    .line 3098
    iget-object v12, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    .line 3099
    new-instance v13, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$2$1;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    move-object/from16 p1, v6

    const/4 v6, 0x0

    :try_start_b
    invoke-direct {v13, v14, v11, v6}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$2$1;-><init>(Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/interaction/PressInteraction$Press;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v24, v13

    check-cast v24, Lkotlin/jvm/functions/Function2;

    const/16 v25, 0x3

    const/16 v26, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v21, v12

    invoke-static/range {v21 .. v26}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_7

    :cond_b
    move-object/from16 p1, v6

    .line 3105
    :goto_7
    :try_start_c
    iget-object v6, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v6}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetEnd$androidx_compose_material3_material3()F

    move-result v6

    sub-float/2addr v6, v10

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v8

    if-gez v6, :cond_c

    .line 3106
    iget-object v6, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v6}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetStart$androidx_compose_material3_material3()F

    move-result v6

    sub-float/2addr v6, v10

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v8

    if-gez v6, :cond_c

    const/4 v6, 0x1

    goto :goto_8

    :cond_c
    const/4 v6, 0x0

    :goto_8
    if-eqz v6, :cond_f

    .line 3949
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 3109
    iget-object v12, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v12}, Landroidx/compose/material3/RangeSliderState;->isRtl$androidx_compose_material3_material3()Z

    move-result v12

    const/4 v13, 0x0

    if-eqz v12, :cond_d

    cmpl-float v11, v11, v13

    if-ltz v11, :cond_e

    goto :goto_9

    :cond_d
    cmpg-float v11, v11, v13

    if-gez v11, :cond_e

    :goto_9
    const/4 v11, 0x1

    goto :goto_a

    :cond_e
    const/4 v11, 0x0

    :goto_a
    iput-boolean v11, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 3113
    :cond_f
    iget-object v11, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$rangeSliderLogic:Landroidx/compose/material3/RangeSliderLogic;

    iget-boolean v12, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    invoke-virtual {v11, v12}, Landroidx/compose/material3/RangeSliderLogic;->activeInteraction(Z)Landroidx/compose/foundation/interaction/MutableInteractionSource;

    move-result-object v11

    .line 3114
    new-instance v12, Landroidx/compose/foundation/interaction/DragInteraction$Start;

    invoke-direct {v12}, Landroidx/compose/foundation/interaction/DragInteraction$Start;-><init>()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 3116
    :try_start_d
    iget-object v13, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v18, v9

    new-instance v9, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$3;

    move-object/from16 v21, v13

    const/4 v13, 0x0

    invoke-direct {v9, v11, v12, v13}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$3;-><init>(Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/interaction/DragInteraction$Start;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v24, v9

    check-cast v24, Lkotlin/jvm/functions/Function2;

    const/16 v25, 0x3

    const/16 v26, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v21 .. v26}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 3120
    iget-boolean v9, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    iget-object v13, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    if-eqz v9, :cond_10

    invoke-virtual {v13}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetStart$androidx_compose_material3_material3()F

    move-result v9

    goto :goto_b

    :cond_10
    invoke-virtual {v13}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetEnd$androidx_compose_material3_material3()F

    move-result v9

    :goto_b
    sub-float v9, v10, v9

    .line 3122
    iget-object v13, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v13}, Landroidx/compose/material3/RangeSliderState;->isRtl$androidx_compose_material3_material3()Z

    move-result v13

    if-eqz v13, :cond_11

    .line 3952
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    neg-float v13, v13

    goto :goto_c

    :cond_11
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    :goto_c
    add-float/2addr v13, v9

    move-object/from16 v16, v15

    .line 3123
    iget-object v15, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    move-object/from16 v21, v14

    iget-boolean v14, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    move-object/from16 v22, v0

    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChange:Landroidx/compose/runtime/State;

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v15, v14, v13, v0}, Landroidx/compose/material3/RangeSliderState;->onDrag$androidx_compose_material3_material3(ZFLkotlin/jvm/functions/Function1;)V

    .line 3126
    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    const/4 v14, 0x1

    invoke-virtual {v0, v14}, Landroidx/compose/material3/RangeSliderState;->setDragging$androidx_compose_material3_material3(Z)V

    .line 3128
    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getId-J3iCeTQ()J

    move-result-wide v14

    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    move-object/from16 v19, v2

    iget-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChange:Landroidx/compose/runtime/State;

    move-wide/from16 v23, v14

    new-instance v14, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v14, v0, v3, v2}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/material3/RangeSliderState;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/runtime/State;)V

    move-object v0, v1

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$0:Ljava/lang/Object;

    iput-object v12, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$1:Ljava/lang/Object;

    iput-object v3, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$4:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$5:Ljava/lang/Object;

    iput-object v11, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$6:Ljava/lang/Object;

    iput-object v12, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->L$7:Ljava/lang/Object;

    iput v10, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->F$0:F

    iput v7, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->I$0:I

    iput-wide v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->J$0:J

    iput v8, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->F$1:F

    iput v6, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->I$1:I

    iput v9, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->F$2:F

    iput v13, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->F$3:F

    const/4 v2, 0x3

    iput v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->label:I

    move-object/from16 v2, v19

    move-wide/from16 v4, v23

    invoke-static {v2, v4, v5, v14, v0}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->horizontalDrag-jO51t88(Landroidx/compose/ui/input/pointer/AwaitPointerEventScope;JLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    move-object/from16 v2, v22

    if-ne v0, v2, :cond_12

    :goto_d
    return-object v2

    :cond_12
    move-object v2, v11

    move-object v4, v12

    :goto_e
    :try_start_e
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 3138
    iget-object v5, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroidx/compose/material3/RangeSliderState;->setDragging$androidx_compose_material3_material3(Z)V

    if-eqz v0, :cond_13

    .line 3142
    new-instance v0, Landroidx/compose/foundation/interaction/DragInteraction$Stop;

    invoke-direct {v0, v12}, Landroidx/compose/foundation/interaction/DragInteraction$Stop;-><init>(Landroidx/compose/foundation/interaction/DragInteraction$Start;)V

    check-cast v0, Landroidx/compose/foundation/interaction/DragInteraction;

    goto :goto_f

    .line 3144
    :cond_13
    new-instance v0, Landroidx/compose/foundation/interaction/DragInteraction$Cancel;

    invoke-direct {v0, v12}, Landroidx/compose/foundation/interaction/DragInteraction$Cancel;-><init>(Landroidx/compose/foundation/interaction/DragInteraction$Start;)V

    check-cast v0, Landroidx/compose/foundation/interaction/DragInteraction;

    .line 3146
    :goto_f
    iget-object v5, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChangeFinished:Landroidx/compose/runtime/State;

    invoke-interface {v5}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlin/jvm/functions/Function0;

    if-eqz v5, :cond_14

    invoke-interface {v5}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 3147
    :cond_14
    iget-object v5, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$4;

    const/4 v9, 0x0

    invoke-direct {v6, v2, v0, v9}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$4;-><init>(Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/interaction/DragInteraction;Lkotlin/coroutines/Continuation;)V

    move-object v8, v6

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    goto/16 :goto_12

    :catchall_4
    move-exception v0

    goto/16 :goto_15

    :catchall_5
    move-exception v0

    move-object v4, v12

    goto/16 :goto_15

    :cond_15
    move-object/from16 p1, v6

    move-object/from16 v18, v9

    move-object/from16 v21, v14

    .line 3149
    :try_start_f
    invoke-virtual/range {v18 .. v18}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPressed()Z

    move-result v0

    if-nez v0, :cond_18

    if-eqz v11, :cond_16

    .line 3151
    iget-object v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    .line 3152
    new-instance v0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$5$1;

    move-object/from16 v14, v21

    const/4 v9, 0x0

    invoke-direct {v0, v14, v11, v9}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$5$1;-><init>(Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/interaction/PressInteraction$Press;Lkotlin/coroutines/Continuation;)V

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    .line 3159
    :cond_16
    :try_start_10
    iget-boolean v0, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    iget-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    if-eqz v0, :cond_17

    invoke-virtual {v2}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetStart$androidx_compose_material3_material3()F

    move-result v0

    goto :goto_10

    :cond_17
    invoke-virtual {v2}, Landroidx/compose/material3/RangeSliderState;->getRawOffsetEnd$androidx_compose_material3_material3()F

    move-result v0

    :goto_10
    sub-float/2addr v10, v0

    .line 3160
    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    iget-boolean v2, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    iget-object v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChange:Landroidx/compose/runtime/State;

    invoke-interface {v4}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v2, v10, v4}, Landroidx/compose/material3/RangeSliderState;->onDrag$androidx_compose_material3_material3(ZFLkotlin/jvm/functions/Function1;)V

    .line 3161
    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChangeFinished:Landroidx/compose/runtime/State;

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_1a

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    goto :goto_12

    :catchall_6
    move-exception v0

    move-object/from16 v4, p1

    goto :goto_15

    :cond_18
    move-object/from16 v14, v21

    goto :goto_11

    :cond_19
    move-object/from16 p1, v6

    :goto_11
    if-eqz v11, :cond_1a

    .line 3166
    :try_start_11
    iget-object v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    .line 3167
    new-instance v0, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$6$1;

    const/4 v9, 0x0

    invoke-direct {v0, v14, v11, v9}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$6$1;-><init>(Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/interaction/PressInteraction$Press;Lkotlin/coroutines/Continuation;)V

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    goto :goto_12

    :catchall_7
    move-exception v0

    goto :goto_13

    .line 3172
    :cond_1a
    :goto_12
    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v0}, Landroidx/compose/material3/RangeSliderState;->isDragging$androidx_compose_material3_material3()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 3179
    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChangeFinished:Landroidx/compose/runtime/State;

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 3180
    :cond_1b
    iget-object v0, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroidx/compose/material3/RangeSliderState;->setDragging$androidx_compose_material3_material3(Z)V

    .line 3188
    :cond_1c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catchall_8
    move-exception v0

    move-object/from16 p1, v6

    :goto_13
    move-object/from16 v4, p1

    :goto_14
    move-object v10, v11

    goto :goto_16

    :catchall_9
    move-exception v0

    move-object v4, v6

    goto :goto_14

    :catchall_a
    move-exception v0

    move-object v3, v10

    const/4 v4, 0x0

    move-object v10, v7

    goto :goto_16

    :catchall_b
    move-exception v0

    move-object v3, v10

    const/4 v4, 0x0

    :goto_15
    const/4 v10, 0x0

    .line 3172
    :goto_16
    iget-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    invoke-virtual {v2}, Landroidx/compose/material3/RangeSliderState;->isDragging$androidx_compose_material3_material3()Z

    move-result v2

    if-eqz v2, :cond_1f

    if-eqz v4, :cond_1d

    .line 3174
    iget-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$rangeSliderLogic:Landroidx/compose/material3/RangeSliderLogic;

    iget-object v11, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    .line 3176
    iget-boolean v5, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    invoke-virtual {v2, v5}, Landroidx/compose/material3/RangeSliderLogic;->activeInteraction(Z)Landroidx/compose/foundation/interaction/MutableInteractionSource;

    move-result-object v2

    .line 3177
    new-instance v5, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$7$1;

    const/4 v9, 0x0

    invoke-direct {v5, v2, v4, v9}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$7$1;-><init>(Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/interaction/DragInteraction$Start;Lkotlin/coroutines/Continuation;)V

    move-object v14, v5

    check-cast v14, Lkotlin/jvm/functions/Function2;

    const/4 v15, 0x3

    const/16 v16, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 3179
    :cond_1d
    iget-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$currentOnValueChangeFinished:Landroidx/compose/runtime/State;

    invoke-interface {v2}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/jvm/functions/Function0;

    if-eqz v2, :cond_1e

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 3180
    :cond_1e
    iget-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$state:Landroidx/compose/material3/RangeSliderState;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroidx/compose/material3/RangeSliderState;->setDragging$androidx_compose_material3_material3(Z)V

    :cond_1f
    if-eqz v10, :cond_20

    .line 3183
    iget-object v2, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$rangeSliderLogic:Landroidx/compose/material3/RangeSliderLogic;

    iget-object v4, v1, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1;->$$this$coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    .line 3184
    iget-boolean v1, v3, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    invoke-virtual {v2, v1}, Landroidx/compose/material3/RangeSliderLogic;->activeInteraction(Z)Landroidx/compose/foundation/interaction/MutableInteractionSource;

    move-result-object v1

    .line 3185
    new-instance v2, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$8$1;

    const/4 v9, 0x0

    invoke-direct {v2, v1, v10, v9}, Landroidx/compose/material3/SliderKt$rangeSliderPressDragModifier$1$1$1$1$8$1;-><init>(Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/interaction/PressInteraction$Press;Lkotlin/coroutines/Continuation;)V

    move-object v7, v2

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 3183
    :cond_20
    throw v0
.end method
