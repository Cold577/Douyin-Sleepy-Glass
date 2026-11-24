.class final synthetic Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "ModuleSleepyDock.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->ModuleSleepyDock(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;FFFFFLio/github/cold577/sleepydouyin/DockForeground;ZLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;FZZLandroidx/compose/runtime/Composer;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1018
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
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

.field final synthetic $dragging$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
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

.field final synthetic $pointerId$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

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


# direct methods
.method constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Lio/github/cold577/sleepydouyin/DockInputState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;",
            "Lio/github/cold577/sleepydouyin/DockInputState;",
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

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$pointerId$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$pressedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$inputState:Lio/github/cold577/sleepydouyin/DockInputState;

    iput-object p7, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$selectionRequest$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p8, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$currentOnSelect$delegate:Landroidx/compose/runtime/State;

    const-class p2, Lkotlin/jvm/internal/Intrinsics$Kotlin;

    const-string p4, "ModuleSleepyDock$activateDestination(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Lio/github/cold577/sleepydouyin/DockInputState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/State;I)V"

    const/4 p5, 0x0

    const/4 p1, 0x1

    const-string p3, "activateDestination"

    invoke-direct/range {p0 .. p5}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 754
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->invoke(I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(I)V
    .locals 9

    .line 754
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$pointerId$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$pressedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$dragging$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$inputState:Lio/github/cold577/sleepydouyin/DockInputState;

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$selectionRequest$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt$ModuleSleepyDock$8$2$8$1$1$1;->$currentOnSelect$delegate:Landroidx/compose/runtime/State;

    move v8, p1

    invoke-static/range {v0 .. v8}, Lio/github/cold577/sleepydouyin/ModuleSleepyDockKt;->access$ModuleSleepyDock$activateDestination(Lcom/lingion/sleepy/ui/component/liquidglass/GlassDockMotion;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Lio/github/cold577/sleepydouyin/DockInputState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/State;I)V

    return-void
.end method
