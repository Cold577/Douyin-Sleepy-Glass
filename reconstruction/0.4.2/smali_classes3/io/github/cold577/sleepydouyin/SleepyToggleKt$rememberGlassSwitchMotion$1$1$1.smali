.class final Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;
.super Ljava/lang/Object;
.source "SleepyToggle.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSleepyToggle.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SleepyToggle.kt\nio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,307:1\n1#2:308\n*E\n"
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

.field final synthetic $press$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lio/github/cold577/sleepydouyin/ParentSwitchPress;",
            ">;"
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


# direct methods
.method constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lio/github/cold577/sleepydouyin/ParentSwitchPress;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lio/github/cold577/sleepydouyin/ParentSwitchSelection;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$currentEnabled$delegate:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$press$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$currentChecked$delegate:Landroidx/compose/runtime/State;

    iput-object p6, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$selection$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Landroidx/compose/foundation/interaction/Interaction;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/interaction/Interaction;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 235
    iget-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$inputTimeNanos$delegate:Landroidx/compose/runtime/State;

    invoke-static {p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$8(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function0;

    move-result-object p2

    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    const-wide/32 v0, 0xf4240

    .line 238
    div-long v8, v3, v0

    .line 240
    instance-of p2, p1, Landroidx/compose/foundation/interaction/PressInteraction$Press;

    const/4 v10, 0x0

    if-eqz p2, :cond_2

    iget-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$currentEnabled$delegate:Landroidx/compose/runtime/State;

    invoke-static {p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$7(Landroidx/compose/runtime/State;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 241
    iget-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$press$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$1(Landroidx/compose/runtime/MutableState;)Lio/github/cold577/sleepydouyin/ParentSwitchPress;

    move-result-object p2

    if-eqz p2, :cond_0

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getEpoch()J

    move-result-wide v1

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->cancel$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;JJLjava/lang/Long;ILjava/lang/Object;)V

    .line 242
    :cond_0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    const/4 v1, 0x1

    const/4 v2, 0x0

    move-wide v5, v8

    invoke-virtual/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->begin(ZZJJ)Ljava/lang/Long;

    move-result-object p2

    .line 244
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$press$delegate:Landroidx/compose/runtime/MutableState;

    if-eqz p2, :cond_1

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$currentChecked$delegate:Landroidx/compose/runtime/State;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v10, Lio/github/cold577/sleepydouyin/ParentSwitchPress;

    check-cast p1, Landroidx/compose/foundation/interaction/PressInteraction$Press;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$6(Landroidx/compose/runtime/State;)Z

    move-result p0

    invoke-direct {v10, p1, v1, v2, p0}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;-><init>(Landroidx/compose/foundation/interaction/PressInteraction$Press;JZ)V

    :cond_1
    invoke-static {v0, v10}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$2(Landroidx/compose/runtime/MutableState;Lio/github/cold577/sleepydouyin/ParentSwitchPress;)V

    goto/16 :goto_1

    :cond_2
    move-wide v5, v8

    .line 246
    instance-of p2, p1, Landroidx/compose/foundation/interaction/PressInteraction$Release;

    if-eqz p2, :cond_7

    .line 247
    iget-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$press$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$1(Landroidx/compose/runtime/MutableState;)Lio/github/cold577/sleepydouyin/ParentSwitchPress;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getInteraction()Landroidx/compose/foundation/interaction/PressInteraction$Press;

    move-result-object v0

    check-cast p1, Landroidx/compose/foundation/interaction/PressInteraction$Release;

    invoke-virtual {p1}, Landroidx/compose/foundation/interaction/PressInteraction$Release;->getPress()Landroidx/compose/foundation/interaction/PressInteraction$Press;

    move-result-object p1

    if-eq v0, p1, :cond_3

    move-object p2, v10

    :cond_3
    if-eqz p2, :cond_6

    .line 248
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$press$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v10}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$2(Landroidx/compose/runtime/MutableState;Lio/github/cold577/sleepydouyin/ParentSwitchPress;)V

    .line 249
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$currentChecked$delegate:Landroidx/compose/runtime/State;

    invoke-static {p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$6(Landroidx/compose/runtime/State;)Z

    move-result p1

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getChecked()Z

    move-result v0

    if-eq p1, v0, :cond_4

    .line 250
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getEpoch()J

    move-result-wide v1

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->cancel$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;JJLjava/lang/Long;ILjava/lang/Object;)V

    goto :goto_1

    .line 252
    :cond_4
    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getChecked()Z

    move-result p1

    xor-int/lit8 v9, p1, 0x1

    .line 253
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getEpoch()J

    move-result-wide v1

    if-nez p1, :cond_5

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    :goto_0
    move-wide v7, v5

    move-wide v5, v3

    const/4 v4, 0x1

    move v3, p1

    invoke-virtual/range {v0 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->release(JFZJJ)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 258
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$selection$delegate:Landroidx/compose/runtime/MutableState;

    new-instance p1, Lio/github/cold577/sleepydouyin/ParentSwitchSelection;

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getEpoch()J

    move-result-wide v0

    invoke-direct {p1, v0, v1, v9}, Lio/github/cold577/sleepydouyin/ParentSwitchSelection;-><init>(JZ)V

    invoke-static {p0, p1}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$5(Landroidx/compose/runtime/MutableState;Lio/github/cold577/sleepydouyin/ParentSwitchSelection;)V

    goto :goto_1

    .line 247
    :cond_6
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 262
    :cond_7
    instance-of p2, p1, Landroidx/compose/foundation/interaction/PressInteraction$Cancel;

    if-eqz p2, :cond_a

    .line 263
    iget-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$press$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$1(Landroidx/compose/runtime/MutableState;)Lio/github/cold577/sleepydouyin/ParentSwitchPress;

    move-result-object p2

    if-eqz p2, :cond_9

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getInteraction()Landroidx/compose/foundation/interaction/PressInteraction$Press;

    move-result-object v0

    check-cast p1, Landroidx/compose/foundation/interaction/PressInteraction$Cancel;

    invoke-virtual {p1}, Landroidx/compose/foundation/interaction/PressInteraction$Cancel;->getPress()Landroidx/compose/foundation/interaction/PressInteraction$Press;

    move-result-object p1

    if-eq v0, p1, :cond_8

    move-object p2, v10

    :cond_8
    if-eqz p2, :cond_9

    .line 264
    iget-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$press$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v10}, Lio/github/cold577/sleepydouyin/SleepyToggleKt;->access$rememberGlassSwitchMotion$lambda$2(Landroidx/compose/runtime/MutableState;Lio/github/cold577/sleepydouyin/ParentSwitchPress;)V

    .line 265
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->$driver:Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;

    invoke-virtual {p2}, Lio/github/cold577/sleepydouyin/ParentSwitchPress;->getEpoch()J

    move-result-wide v1

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->cancel$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;JJLjava/lang/Long;ILjava/lang/Object;)V

    goto :goto_1

    .line 263
    :cond_9
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 268
    :cond_a
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 234
    check-cast p1, Landroidx/compose/foundation/interaction/Interaction;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/SleepyToggleKt$rememberGlassSwitchMotion$1$1$1;->emit(Landroidx/compose/foundation/interaction/Interaction;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
