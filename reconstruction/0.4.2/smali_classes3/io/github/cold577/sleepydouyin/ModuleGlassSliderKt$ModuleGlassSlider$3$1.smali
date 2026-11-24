.class final Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;
.super Ljava/lang/Object;
.source "ModuleGlassSlider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt;->ModuleGlassSlider(FLkotlin/jvm/functions/Function1;Lkotlin/ranges/ClosedFloatingPointRange;ILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Ljava/lang/Float;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/input/key/KeyEvent;",
        "Ljava/lang/Boolean;",
        ">;"
    }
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
.method constructor <init>(ZFILandroidx/compose/runtime/State;Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;Lkotlin/ranges/ClosedFloatingPointRange;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroid/view/View;Landroid/content/Context;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableLongState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZFI",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;",
            "Lkotlin/ranges/ClosedFloatingPointRange<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;>;",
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
            ")V"
        }
    .end annotation

    iput-boolean p1, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$rtl:Z

    iput p2, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$span:F

    iput p3, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$steps:I

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$currentValue$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$range:Lkotlin/ranges/ClosedFloatingPointRange;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$clock$delegate:Landroidx/compose/runtime/State;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$update$delegate:Landroidx/compose/runtime/State;

    iput-object p9, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$finish$delegate:Landroidx/compose/runtime/State;

    iput-object p10, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$view:Landroid/view/View;

    iput-object p11, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$context:Landroid/content/Context;

    iput-object p12, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$haptics$delegate:Landroidx/compose/runtime/State;

    iput-object p13, p0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$lastTick$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 102
    check-cast p1, Landroidx/compose/ui/input/key/KeyEvent;

    invoke-virtual {p1}, Landroidx/compose/ui/input/key/KeyEvent;->unbox-impl()Landroid/view/KeyEvent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->invoke-ZmokQxo(Landroid/view/KeyEvent;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final invoke-ZmokQxo(Landroid/view/KeyEvent;)Ljava/lang/Boolean;
    .locals 20

    move-object/from16 v0, p0

    const-string v1, "event"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    invoke-static {v2}, Landroidx/compose/ui/input/key/KeyEvent_androidKt;->getType-ZmokQxo(Landroid/view/KeyEvent;)I

    move-result v1

    sget-object v3, Landroidx/compose/ui/input/key/KeyEventType;->Companion:Landroidx/compose/ui/input/key/KeyEventType$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/input/key/KeyEventType$Companion;->getKeyDown-CS__XNY()I

    move-result v3

    invoke-static {v1, v3}, Landroidx/compose/ui/input/key/KeyEventType;->equals-impl0(II)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    .line 104
    invoke-static {v2}, Landroidx/compose/ui/input/key/KeyEvent_androidKt;->getKey-ZmokQxo(Landroid/view/KeyEvent;)J

    move-result-wide v1

    .line 105
    sget-object v4, Landroidx/compose/ui/input/key/Key;->Companion:Landroidx/compose/ui/input/key/Key$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/input/key/Key$Companion;->getDirectionLeft-EK5gGoQ()J

    move-result-wide v4

    invoke-static {v1, v2, v4, v5}, Landroidx/compose/ui/input/key/Key;->equals-impl0(JJ)Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_0

    iget-boolean v1, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$rtl:Z

    if-eqz v1, :cond_4

    goto :goto_0

    .line 106
    :cond_0
    sget-object v4, Landroidx/compose/ui/input/key/Key;->Companion:Landroidx/compose/ui/input/key/Key$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/input/key/Key$Companion;->getDirectionRight-EK5gGoQ()J

    move-result-wide v7

    invoke-static {v1, v2, v7, v8}, Landroidx/compose/ui/input/key/Key;->equals-impl0(JJ)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-boolean v1, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$rtl:Z

    if-eqz v1, :cond_2

    goto :goto_1

    .line 107
    :cond_1
    sget-object v4, Landroidx/compose/ui/input/key/Key;->Companion:Landroidx/compose/ui/input/key/Key$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/input/key/Key$Companion;->getDirectionUp-EK5gGoQ()J

    move-result-wide v7

    invoke-static {v1, v2, v7, v8}, Landroidx/compose/ui/input/key/Key;->equals-impl0(JJ)Z

    move-result v4

    if-eqz v4, :cond_3

    :cond_2
    :goto_0
    const/4 v5, 0x1

    goto :goto_1

    .line 108
    :cond_3
    sget-object v4, Landroidx/compose/ui/input/key/Key;->Companion:Landroidx/compose/ui/input/key/Key$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/input/key/Key$Companion;->getDirectionDown-EK5gGoQ()J

    move-result-wide v7

    invoke-static {v1, v2, v7, v8}, Landroidx/compose/ui/input/key/Key;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_4

    move v5, v3

    :cond_4
    :goto_1
    if-eqz v5, :cond_6

    .line 112
    iget-object v7, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iget-object v8, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$range:Lkotlin/ranges/ClosedFloatingPointRange;

    iget v9, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$steps:I

    iget v10, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$span:F

    iget-object v11, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$currentValue$delegate:Landroidx/compose/runtime/State;

    iget-object v12, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$clock$delegate:Landroidx/compose/runtime/State;

    iget-object v13, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$update$delegate:Landroidx/compose/runtime/State;

    iget-object v14, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$finish$delegate:Landroidx/compose/runtime/State;

    iget-object v15, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$view:Landroid/view/View;

    iget-object v1, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$context:Landroid/content/Context;

    iget-object v2, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$haptics$delegate:Landroidx/compose/runtime/State;

    iget-object v3, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$lastTick$delegate:Landroidx/compose/runtime/MutableLongState;

    invoke-static {v11}, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt;->access$ModuleGlassSlider$lambda$5(Landroidx/compose/runtime/State;)F

    move-result v4

    int-to-float v5, v5

    const/16 p1, 0x1

    iget v6, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$span:F

    mul-float/2addr v5, v6

    iget v0, v0, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt$ModuleGlassSlider$3$1;->$steps:I

    if-lez v0, :cond_5

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_5
    const/16 v0, 0x64

    :goto_2
    int-to-float v0, v0

    div-float/2addr v5, v0

    add-float v19, v4, v5

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    invoke-static/range {v7 .. v19}, Lio/github/cold577/sleepydouyin/ModuleGlassSliderKt;->access$ModuleGlassSlider$select(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;Lkotlin/ranges/ClosedFloatingPointRange;IFLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroid/view/View;Landroid/content/Context;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableLongState;F)Z

    move/from16 v3, p1

    :cond_6
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
