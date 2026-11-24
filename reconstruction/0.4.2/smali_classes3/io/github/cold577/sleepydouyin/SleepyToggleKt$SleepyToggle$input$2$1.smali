.class final Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;
.super Ljava/lang/Object;
.source "SleepyToggle.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/SleepyToggleKt;->SleepyToggle(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/SwitchColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V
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


# direct methods
.method constructor <init>(ZLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;ZFLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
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
            ">;>;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$enabled:Z

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iput-boolean p3, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$rtl:Z

    iput p4, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$travel:F

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$update$delegate:Landroidx/compose/runtime/State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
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

    .line 82
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$enabled:Z

    if-nez v0, :cond_0

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 83
    :cond_0
    new-instance v0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iget-boolean v2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$rtl:Z

    iget v3, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$travel:F

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1;->$update$delegate:Landroidx/compose/runtime/State;

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$SleepyToggle$input$2$1$1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;ZFLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {p1, v0, p2}, Landroidx/compose/foundation/gestures/ForEachGestureKt;->awaitEachGesture(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return-object p0

    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
