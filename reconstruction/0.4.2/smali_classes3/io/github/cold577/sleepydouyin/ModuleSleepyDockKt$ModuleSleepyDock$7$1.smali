.class final Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;
.super Ljava/lang/Object;
.source "ModuleSleepyDock.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->ModuleSleepyDock(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;FFFFFLio/github/cold577/sleepydouyin/DockForeground;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;FZZLandroidx/compose/runtime/Composer;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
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
.field final synthetic $allowVerticalScroll:Z

.field final synthetic $barHeightPx$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $barWidthPx$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $count:I

.field final synthetic $currentDensity$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $currentHaptics$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $currentIsLtr$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $currentLastIndex$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $currentLayout$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $currentOnSelect$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $currentSelected$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dragging$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $inputCoordinates$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/layout/LayoutCoordinates;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $inputState:Lio/github/cold577/sleepydouyin/DockInputState;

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

.field final synthetic $motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

.field final synthetic $pointerEpoch$delegate:Landroidx/compose/runtime/MutableLongState;

.field final synthetic $pointerId$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pressX$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $pressY$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $pressedIndex$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $selectionRequest$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $velocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroidx/compose/ui/input/pointer/util/VelocityTracker;Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DockInputState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;ILandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/util/VelocityTracker;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;",
            "Z",
            "Landroid/view/View;",
            "Lio/github/cold577/sleepydouyin/DockInputState;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/FlClashDockPhysics$DockLayout;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;I",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/layout/LayoutCoordinates;",
            ">;",
            "Landroidx/compose/runtime/MutableLongState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$velocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iput-boolean p3, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$allowVerticalScroll:Z

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$view:Landroid/view/View;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$inputState:Lio/github/cold577/sleepydouyin/DockInputState;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pointerId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentDensity$delegate:Landroidx/compose/runtime/State;

    iput-object p9, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$barWidthPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p10, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentIsLtr$delegate:Landroidx/compose/runtime/State;

    iput-object p11, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentLayout$delegate:Landroidx/compose/runtime/State;

    iput-object p12, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentLastIndex$delegate:Landroidx/compose/runtime/State;

    iput-object p13, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pressedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p14, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pressX$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p15, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pressY$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 p1, p16

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    move/from16 p1, p17

    iput p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$count:I

    move-object/from16 p1, p18

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$inputCoordinates$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 p1, p19

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pointerEpoch$delegate:Landroidx/compose/runtime/MutableLongState;

    move-object/from16 p1, p20

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentSelected$delegate:Landroidx/compose/runtime/State;

    move-object/from16 p1, p21

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$barHeightPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 p1, p22

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentHaptics$delegate:Landroidx/compose/runtime/State;

    move-object/from16 p1, p23

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$selectionRequest$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 p1, p24

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentOnSelect$delegate:Landroidx/compose/runtime/State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 33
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

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    instance-of v2, v0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;

    iget v3, v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    iget v0, v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;->label:I

    sub-int/2addr v0, v4

    iput v0, v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;

    invoke-direct {v2, v1, v0}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;-><init>(Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 460
    iget v4, v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;->label:I

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v5, :cond_1

    iget-object v2, v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;->L$0:Ljava/lang/Object;

    check-cast v2, Landroidx/compose/ui/input/pointer/PointerInputScope;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 462
    :try_start_1
    new-instance v6, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$1;

    iget-object v7, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$velocityTracker:Landroidx/compose/ui/input/pointer/util/VelocityTracker;

    iget-object v8, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iget-boolean v9, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$allowVerticalScroll:Z

    iget-object v10, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$view:Landroid/view/View;

    iget-object v11, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$inputState:Lio/github/cold577/sleepydouyin/DockInputState;

    iget-object v12, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iget-object v13, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pointerId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentDensity$delegate:Landroidx/compose/runtime/State;

    iget-object v15, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$barWidthPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentIsLtr$delegate:Landroidx/compose/runtime/State;

    iget-object v4, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentLayout$delegate:Landroidx/compose/runtime/State;

    iget-object v5, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentLastIndex$delegate:Landroidx/compose/runtime/State;

    move-object/from16 v16, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pressedIndex$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v19, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pressX$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v20, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pressY$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v21, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v22, v0

    iget v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$count:I

    move/from16 v23, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$inputCoordinates$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v24, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pointerEpoch$delegate:Landroidx/compose/runtime/MutableLongState;

    move-object/from16 v25, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentSelected$delegate:Landroidx/compose/runtime/State;

    move-object/from16 v26, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$barHeightPx$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v27, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentHaptics$delegate:Landroidx/compose/runtime/State;

    move-object/from16 v28, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$selectionRequest$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v29, v0

    iget-object v0, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentOnSelect$delegate:Landroidx/compose/runtime/State;

    const/16 v31, 0x0

    move-object/from16 v30, v0

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    invoke-direct/range {v6 .. v31}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$1;-><init>(Landroidx/compose/ui/input/pointer/util/VelocityTracker;Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;ZLandroid/view/View;Lio/github/cold577/sleepydouyin/DockInputState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;ILandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableLongState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;->L$0:Ljava/lang/Object;

    const/4 v0, 0x1

    iput v0, v2, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1$invoke$1;->label:I

    move-object/from16 v0, p1

    invoke-interface {v0, v6, v2}, Landroidx/compose/ui/input/pointer/PointerInputScope;->awaitPointerEventScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v0, v3, :cond_3

    return-object v3

    .line 569
    :cond_3
    :goto_1
    iget-object v4, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iget-object v5, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iget-object v6, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pointerId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pressedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentSelected$delegate:Landroidx/compose/runtime/State;

    const/16 v13, 0xc0

    const/4 v14, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    invoke-static/range {v4 .. v14}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->ModuleSleepyDock$cancelInteraction$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;JLjava/lang/Long;ILjava/lang/Object;)V

    .line 571
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catchall_0
    move-exception v0

    .line 569
    iget-object v2, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    move-object v3, v2

    iget-object v2, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    move-object v4, v3

    iget-object v3, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pointerId$delegate:Landroidx/compose/runtime/MutableState;

    move-object v5, v4

    iget-object v4, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$pressedIndex$delegate:Landroidx/compose/runtime/MutableState;

    move-object v6, v5

    iget-object v5, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, v1, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$7$1;->$currentSelected$delegate:Landroidx/compose/runtime/State;

    const/16 v10, 0xc0

    const/4 v11, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    move-object/from16 v32, v6

    move-object v6, v1

    move-object/from16 v1, v32

    invoke-static/range {v1 .. v11}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->ModuleSleepyDock$cancelInteraction$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;JLjava/lang/Long;ILjava/lang/Object;)V

    throw v0
.end method
