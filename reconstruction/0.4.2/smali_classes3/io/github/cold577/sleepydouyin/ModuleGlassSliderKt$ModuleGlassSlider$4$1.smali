.class final Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;
.super Ljava/lang/Object;
.source "ModuleGlassSlider.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt;->ModuleGlassSlider(FLkotlin/jvm/functions/Function1;Lkotlin/ranges/ClosedFloatingPointRange;ILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Ljava/lang/Float;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModuleGlassSlider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleGlassSlider.kt\nio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,258:1\n123#2:259\n*S KotlinDebug\n*F\n+ 1 ModuleGlassSlider.kt\nio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1\n*L\n117#1:259\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x530
.end annotation


# instance fields
.field final synthetic $clock$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $currentValue$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

.field final synthetic $finish$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $haptics$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $lastTick$delegate:Landroidx/compose/runtime/MutableLongState;

.field final synthetic $range:Lkotlin/ranges/ClosedFloatingPointRange;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/ranges/ClosedFloatingPointRange<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rtl:Z

.field final synthetic $span:F

.field final synthetic $steps:I

.field final synthetic $update$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;Lkotlin/ranges/ClosedFloatingPointRange;FIZLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroid/view/View;Landroid/content/Context;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;",
            "Lkotlin/ranges/ClosedFloatingPointRange<",
            "Ljava/lang/Float;",
            ">;FIZ",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;>;",
            "Landroid/view/View;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableLongState;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$range:Lkotlin/ranges/ClosedFloatingPointRange;

    iput p3, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$span:F

    iput p4, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$steps:I

    iput-boolean p5, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$rtl:Z

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$clock$delegate:Landroidx/compose/runtime/State;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$currentValue$delegate:Landroidx/compose/runtime/State;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$update$delegate:Landroidx/compose/runtime/State;

    iput-object p9, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$view:Landroid/view/View;

    iput-object p10, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$context:Landroid/content/Context;

    iput-object p11, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$haptics$delegate:Landroidx/compose/runtime/State;

    iput-object p12, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$lastTick$delegate:Landroidx/compose/runtime/MutableLongState;

    iput-object p13, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$finish$delegate:Landroidx/compose/runtime/State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 116
    invoke-interface {v1}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getDensity()F

    move-result v10

    const/high16 v2, 0x41940000    # 18.5f

    .line 259
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 117
    invoke-interface {v1, v2}, Landroidx/compose/ui/input/pointer/PointerInputScope;->toPx-0680j_4(F)F

    move-result v9

    .line 118
    new-instance v2, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1$1;

    iget-object v3, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iget-object v4, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$range:Lkotlin/ranges/ClosedFloatingPointRange;

    iget v5, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$span:F

    iget v6, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$steps:I

    iget-boolean v7, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$rtl:Z

    iget-object v8, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$clock$delegate:Landroidx/compose/runtime/State;

    iget-object v11, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$currentValue$delegate:Landroidx/compose/runtime/State;

    iget-object v12, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$update$delegate:Landroidx/compose/runtime/State;

    iget-object v13, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$view:Landroid/view/View;

    iget-object v14, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$context:Landroid/content/Context;

    iget-object v15, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$haptics$delegate:Landroidx/compose/runtime/State;

    move-object/from16 v16, v2

    iget-object v2, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$lastTick$delegate:Landroidx/compose/runtime/MutableLongState;

    iget-object v0, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1;->$finish$delegate:Landroidx/compose/runtime/State;

    const/16 v18, 0x0

    move-object/from16 v17, v16

    move-object/from16 v16, v2

    move-object/from16 v2, v17

    move-object/from16 v17, v0

    invoke-direct/range {v2 .. v18}, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$4$1$1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;Lkotlin/ranges/ClosedFloatingPointRange;FIZLandroidx/compose/runtime/State;FFLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroid/view/View;Landroid/content/Context;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v16, v2

    move-object/from16 v2, v16

    check-cast v2, Lkotlin/jvm/functions/Function2;

    move-object/from16 v0, p2

    invoke-static {v1, v2, v0}, Landroidx/compose/foundation/gestures/ForEachGestureKt;->awaitEachGesture(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
