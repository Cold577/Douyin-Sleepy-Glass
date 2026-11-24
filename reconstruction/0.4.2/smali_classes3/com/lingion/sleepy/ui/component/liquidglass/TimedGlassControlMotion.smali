.class public final Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;
.super Ljava/lang/Object;
.source "GlassControlMotion.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGlassControlMotion.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GlassControlMotion.kt\ncom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion\n+ 2 SnapshotFloatState.kt\nandroidx/compose/runtime/PrimitiveSnapshotStateKt__SnapshotFloatStateKt\n+ 3 SnapshotIntState.kt\nandroidx/compose/runtime/SnapshotIntStateKt__SnapshotIntStateKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,427:1\n80#2:428\n113#2,2:429\n78#3:431\n111#3,2:432\n1#4:434\n*S KotlinDebug\n*F\n+ 1 GlassControlMotion.kt\ncom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion\n*L\n236#1:428\n236#1:429,2\n238#1:431\n238#1:432,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u001d\n\u0002\u0010\u0002\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001:\u0001KB5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u000e\u0010/\u001a\u00020\u00082\u0006\u00100\u001a\u00020\u0014J-\u00101\u001a\u0004\u0018\u00010\u00142\u0006\u00102\u001a\u00020\u00082\u0006\u00103\u001a\u00020\u00082\u0006\u00104\u001a\u00020\u00142\u0006\u00105\u001a\u00020\u0014\u00a2\u0006\u0002\u00106J.\u00107\u001a\u0002082\u0006\u00100\u001a\u00020\u00142\u0006\u00109\u001a\u00020\u00032\u0006\u00103\u001a\u00020\u00082\u0006\u00104\u001a\u00020\u00142\u0006\u00105\u001a\u00020\u0014J0\u0010:\u001a\u00020\u00082\u0006\u00100\u001a\u00020\u00142\u0006\u00109\u001a\u00020\u00032\u0006\u00104\u001a\u00020\u00142\u0006\u00105\u001a\u00020\u00142\u0008\u0008\u0002\u0010;\u001a\u00020\u0003J.\u0010<\u001a\u00020\u00082\u0006\u00100\u001a\u00020\u00142\u0006\u00109\u001a\u00020\u00032\u0006\u0010=\u001a\u00020\u00082\u0006\u00104\u001a\u00020\u00142\u0006\u00105\u001a\u00020\u0014J\'\u0010>\u001a\u0002082\u0006\u00100\u001a\u00020\u00142\u0006\u00104\u001a\u00020\u00142\n\u0008\u0002\u00105\u001a\u0004\u0018\u00010\u0014\u00a2\u0006\u0002\u0010?J\u000e\u0010@\u001a\u0002082\u0006\u00104\u001a\u00020\u0014J\u0016\u0010A\u001a\u00020\u00082\u0006\u00109\u001a\u00020\u00032\u0006\u00104\u001a\u00020\u0014J2\u0010B\u001a\u0002082\u0006\u00109\u001a\u00020\u00032\u0006\u0010C\u001a\u00020\u00082\u0006\u00104\u001a\u00020\u00142\u0008\u0008\u0002\u0010D\u001a\u00020\u001a2\u0008\u0008\u0002\u0010E\u001a\u00020\u0008J\u0006\u0010F\u001a\u00020\u0008J\u0016\u0010G\u001a\u0002082\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u0003R\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0014\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0015\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u000e\u0010\u0018\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R+\u0010\u001e\u001a\u00020\u00032\u0006\u0010\u001d\u001a\u00020\u00038F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008#\u0010$\u001a\u0004\u0008\u001f\u0010 \"\u0004\u0008!\u0010\"R+\u0010%\u001a\u00020\u001a2\u0006\u0010\u001d\u001a\u00020\u001a8F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008*\u0010+\u001a\u0004\u0008&\u0010\'\"\u0004\u0008(\u0010)R\u0013\u0010,\u001a\u0004\u0018\u00010\u00148F\u00a2\u0006\u0006\u001a\u0004\u0008-\u0010.\u00ca\u0001\u000c\u0008M\u0012\u0008\u0008N\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006L"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;",
        "",
        "initialPosition",
        "",
        "spec",
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionSpec;",
        "travelDistanceDp",
        "initiallyEnabled",
        "",
        "directDragPosition",
        "<init>",
        "(FLcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionSpec;FZZ)V",
        "motion",
        "Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;",
        "getMotion",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;",
        "clock",
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;",
        "nextEpoch",
        "",
        "requestedEpoch",
        "Ljava/lang/Long;",
        "activeEpoch",
        "held",
        "activation",
        "",
        "inputEnabled",
        "appliedEnabled",
        "<set-?>",
        "requestedPosition",
        "getRequestedPosition",
        "()F",
        "setRequestedPosition",
        "(F)V",
        "requestedPosition$delegate",
        "Landroidx/compose/runtime/MutableFloatState;",
        "requestRevision",
        "getRequestRevision",
        "()I",
        "setRequestRevision",
        "(I)V",
        "requestRevision$delegate",
        "Landroidx/compose/runtime/MutableIntState;",
        "appliedPressEpoch",
        "getAppliedPressEpoch",
        "()Ljava/lang/Long;",
        "isCurrent",
        "epoch",
        "begin",
        "pressed",
        "dragging",
        "receivedNanos",
        "sampleUptimeMillis",
        "(ZZJJ)Ljava/lang/Long;",
        "move",
        "",
        "target",
        "moveContinuously",
        "visualTarget",
        "release",
        "activate",
        "cancel",
        "(JJLjava/lang/Long;)V",
        "cancelPointerInput",
        "select",
        "synchronize",
        "enabled",
        "observedRevision",
        "animateSelection",
        "needsFrame",
        "advanceFrame",
        "frame",
        "Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;",
        "scaleFactor",
        "Input",
        "SleepyDYYT:runtime",
        "Landroidx/compose/runtime/internal/StabilityInferred;",
        "parameters"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private activation:I

.field private activeEpoch:Ljava/lang/Long;

.field private appliedEnabled:Z

.field private final clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;",
            ">;"
        }
    .end annotation
.end field

.field private held:Z

.field private inputEnabled:Z

.field private final motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

.field private nextEpoch:J

.field private final requestRevision$delegate:Landroidx/compose/runtime/MutableIntState;

.field private requestedEpoch:Ljava/lang/Long;

.field private final requestedPosition$delegate:Landroidx/compose/runtime/MutableFloatState;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(FLcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionSpec;FZZ)V
    .locals 1

    const-string/jumbo v0, "spec"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-direct {v0, p1, p2, p3, p5}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;-><init>(FLcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionSpec;FZ)V

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    .line 228
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance p3, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda2;

    invoke-direct {p3}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;-><init>(Lkotlin/jvm/functions/Function1;)V

    iput-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    .line 234
    iput-boolean p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->inputEnabled:Z

    .line 235
    iput-boolean p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->appliedEnabled:Z

    .line 236
    invoke-static {p1}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedPosition$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 p1, 0x0

    .line 238
    invoke-static {p1}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestRevision$delegate:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method

.method public synthetic constructor <init>(FLcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionSpec;FZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_0

    const/4 p3, 0x0

    :cond_0
    move v3, p3

    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_1

    const/4 p4, 0x1

    :cond_1
    move v4, p4

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_2

    const/4 p5, 0x0

    :cond_2
    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v5, p5

    .line 212
    invoke-direct/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;-><init>(FLcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotionSpec;FZZ)V

    return-void
.end method

.method static final advanceFrame$lambda$0(FLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;D)Lkotlin/Unit;
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-lez v0, :cond_0

    .line 319
    iget-boolean v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->appliedEnabled:Z

    if-eqz v0, :cond_0

    .line 320
    iget-object p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    float-to-double v0, p0

    div-double/2addr p2, v0

    invoke-virtual {p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->tick(D)V

    goto :goto_0

    .line 319
    :cond_0
    iget-object p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->finish()V

    .line 321
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final advanceFrame$lambda$1(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;FLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;)Lkotlin/Unit;
    .locals 9

    const-string v0, "input"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 324
    instance-of v0, p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;

    if-eqz v0, :cond_0

    .line 325
    check-cast p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;->getEpoch()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activeEpoch:Ljava/lang/Long;

    .line 326
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;->getPressed()Z

    move-result v0

    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->held:Z

    .line 327
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;->getTarget()F

    move-result v2

    iget-boolean v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->held:Z

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;->getDragging()Z

    move-result v4

    iget v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->update$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;FZZIFILjava/lang/Object;)V

    goto/16 :goto_0

    .line 329
    :cond_0
    instance-of v0, p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activeEpoch:Ljava/lang/Long;

    check-cast p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->getEpoch()J

    move-result-wide v1

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_6

    .line 330
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->getTarget()F

    move-result v2

    iget-boolean v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->held:Z

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->getDragging()Z

    move-result v4

    iget v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;->getVisualTarget()F

    move-result v6

    invoke-virtual/range {v1 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->update(FZZIF)V

    goto/16 :goto_0

    .line 332
    :cond_1
    instance-of v0, p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activeEpoch:Ljava/lang/Long;

    check-cast p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->getEpoch()J

    move-result-wide v3

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v0, v5, v3

    if-nez v0, :cond_6

    .line 333
    iput-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activeEpoch:Ljava/lang/Long;

    .line 334
    iput-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->held:Z

    .line 335
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->getActivate()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    .line 336
    :cond_2
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;->getTarget()F

    move-result v2

    iget v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->update$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;FZZIFILjava/lang/Object;)V

    goto :goto_0

    .line 338
    :cond_3
    instance-of v0, p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activeEpoch:Ljava/lang/Long;

    check-cast p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->getEpoch()J

    move-result-wide v3

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v0, v5, v3

    if-nez v0, :cond_6

    .line 339
    iput-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activeEpoch:Ljava/lang/Long;

    .line 340
    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->held:Z

    .line 341
    iput-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->held:Z

    if-eqz v0, :cond_4

    .line 344
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->getTarget()F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->cancel(F)V

    goto :goto_0

    .line 345
    :cond_4
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;->getTarget()F

    move-result v2

    iget v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->update$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;FZZIFILjava/lang/Object;)V

    goto :goto_0

    .line 347
    :cond_5
    instance-of v0, p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;

    if-eqz v0, :cond_9

    .line 348
    iput-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activeEpoch:Ljava/lang/Long;

    .line 349
    iput-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->held:Z

    .line 350
    check-cast p2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->getEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->appliedEnabled:Z

    .line 351
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->getTarget()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->cancel(F)V

    .line 352
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->getActivate()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 353
    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    .line 354
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;->getTarget()F

    move-result v2

    iget v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activation:I

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->update$default(Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;FZZIFILjava/lang/Object;)V

    :cond_6
    :goto_0
    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    if-lez p1, :cond_7

    .line 360
    iget-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->appliedEnabled:Z

    if-nez p1, :cond_8

    :cond_7
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->finish()V

    .line 361
    :cond_8
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 323
    :cond_9
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
.end method

.method public static synthetic cancel$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;JJLjava/lang/Long;ILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p6, p6, 0x4

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    .line 280
    invoke-virtual/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->cancel(JJLjava/lang/Long;)V

    return-void
.end method

.method static final clock$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    instance-of p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;

    return p0
.end method

.method public static synthetic moveContinuously$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;JFJJFILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p9, p9, 0x10

    if-eqz p9, :cond_0

    move p8, p3

    .line 261
    :cond_0
    invoke-virtual/range {p0 .. p8}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->moveContinuously(JFJJF)Z

    move-result p0

    return p0
.end method

.method private final setRequestRevision(I)V
    .locals 0

    .line 238
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestRevision$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 432
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    return-void
.end method

.method private final setRequestedPosition(F)V
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedPosition$delegate:Landroidx/compose/runtime/MutableFloatState;

    .line 429
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V

    return-void
.end method

.method public static synthetic synchronize$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;FZJIZILjava/lang/Object;)V
    .locals 7

    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_0

    .line 303
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestRevision()I

    move-result p5

    :cond_0
    move v5, p5

    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_1

    const/4 p6, 0x0

    :cond_1
    move-object v0, p0

    move v1, p1

    move v2, p2

    move-wide v3, p3

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->synchronize(FZJIZ)V

    return-void
.end method


# virtual methods
.method public final advanceFrame(Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;F)V
    .locals 3

    const-string v0, "frame"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 317
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda0;-><init>(FLcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;)V

    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$$ExternalSyntheticLambda1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;F)V

    invoke-virtual {v0, p1, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->advance(Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final begin(ZZJJ)Ljava/lang/Long;
    .locals 10

    .line 245
    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->inputEnabled:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 246
    :cond_0
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->nextEpoch:J

    const-wide/16 v2, 0x1

    add-long v5, v0, v2

    iput-wide v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->nextEpoch:J

    .line 247
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    .line 248
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestedPosition()F

    move-result v7

    move v8, p1

    move v9, p2

    invoke-direct/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Begin;-><init>(JFZZ)V

    invoke-static/range {p5 .. p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, v4, p3, p4, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    .line 249
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public final cancel(JJLjava/lang/Long;)V
    .locals 2

    .line 281
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 282
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    .line 283
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestedPosition()F

    move-result p0

    invoke-direct {v1, p1, p2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Cancel;-><init>(JF)V

    invoke-virtual {v0, v1, p3, p4, p5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    return-void
.end method

.method public final cancelPointerInput(J)V
    .locals 9

    .line 288
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-wide v4, p1

    invoke-static/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->cancel$default(Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;JJLjava/lang/Long;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final getAppliedPressEpoch()Ljava/lang/Long;
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->activeEpoch:Ljava/lang/Long;

    return-object p0
.end method

.method public final getMotion()Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;
    .locals 0

    .line 219
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    return-object p0
.end method

.method public final getRequestRevision()I
    .locals 0

    .line 238
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestRevision$delegate:Landroidx/compose/runtime/MutableIntState;

    check-cast p0, Landroidx/compose/runtime/IntState;

    .line 431
    invoke-interface {p0}, Landroidx/compose/runtime/IntState;->getIntValue()I

    move-result p0

    return p0
.end method

.method public final getRequestedPosition()F
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedPosition$delegate:Landroidx/compose/runtime/MutableFloatState;

    check-cast p0, Landroidx/compose/runtime/FloatState;

    .line 428
    invoke-interface {p0}, Landroidx/compose/runtime/FloatState;->getFloatValue()F

    move-result p0

    return p0
.end method

.method public final isCurrent(J)Z
    .locals 2

    .line 242
    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->inputEnabled:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final move(JFZJJ)V
    .locals 8

    .line 253
    invoke-virtual/range {p0 .. p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->isCurrent(J)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;-><init>(JFZFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static/range {p7 .. p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v0, p5, p6, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    :cond_0
    return-void
.end method

.method public final moveContinuously(JFJJF)Z
    .locals 8

    .line 262
    invoke-virtual/range {p0 .. p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->isCurrent(J)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 263
    :cond_0
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestedPosition()F

    move-result v0

    cmpg-float v0, v0, p3

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 264
    invoke-direct {p0, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->setRequestedPosition(F)V

    .line 265
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestRevision()I

    move-result v0

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->setRequestRevision(I)V

    .line 267
    :cond_1
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;

    const/4 v6, 0x1

    move-wide v3, p1

    move v5, p3

    move/from16 v7, p8

    invoke-direct/range {v2 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Move;-><init>(JFZF)V

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v2, p4, p5, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    return v1
.end method

.method public final needsFrame()Z
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->getHasPending()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->motion:Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/GlassControlMotion;->isRunning()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final release(JFZJJ)Z
    .locals 2

    .line 272
    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->isCurrent(J)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x0

    .line 273
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    .line 274
    invoke-direct {p0, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->setRequestedPosition(F)V

    .line 275
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestRevision()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->setRequestRevision(I)V

    .line 276
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Release;-><init>(JFZ)V

    invoke-static {p7, p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v0, p5, p6, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    return v1
.end method

.method public final select(FJ)Z
    .locals 10

    .line 293
    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->inputEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 294
    :cond_0
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestedPosition()F

    move-result v0

    cmpg-float v0, p1, v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    move v1, v2

    :cond_1
    xor-int/2addr v1, v2

    const/4 v0, 0x0

    .line 295
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    .line 296
    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->setRequestedPosition(F)V

    .line 297
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestRevision()I

    move-result v0

    add-int/2addr v0, v2

    invoke-direct {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->setRequestRevision(I)V

    .line 298
    iget-object v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;

    invoke-direct {v4, p1, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;-><init>(FZZ)V

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-wide v5, p2

    invoke-static/range {v3 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue$default(Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;Ljava/lang/Object;JLjava/lang/Long;ILjava/lang/Object;)V

    return v1
.end method

.method public final synchronize(FZJIZ)V
    .locals 7

    .line 305
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestRevision()I

    move-result v0

    if-ne p5, v0, :cond_0

    .line 306
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestedPosition()F

    move-result p5

    cmpg-float p5, p1, p5

    if-nez p5, :cond_1

    iget-boolean p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->inputEnabled:Z

    if-ne p2, p5, :cond_1

    :cond_0
    return-void

    :cond_1
    if-eqz p6, :cond_2

    .line 307
    iget-boolean p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->inputEnabled:Z

    if-eqz p5, :cond_2

    if-eqz p2, :cond_2

    iget-object p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    if-nez p5, :cond_2

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->getRequestedPosition()F

    move-result p5

    cmpg-float p5, p1, p5

    if-eqz p5, :cond_2

    const/4 p5, 0x1

    goto :goto_0

    :cond_2
    const/4 p5, 0x0

    :goto_0
    const/4 p6, 0x0

    .line 308
    iput-object p6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->requestedEpoch:Ljava/lang/Long;

    .line 309
    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->setRequestedPosition(F)V

    .line 310
    iput-boolean p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->inputEnabled:Z

    .line 311
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion;->clock:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;

    invoke-direct {v1, p1, p5, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/TimedGlassControlMotion$Input$Selection;-><init>(FZZ)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-wide v2, p3

    invoke-static/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue$default(Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;Ljava/lang/Object;JLjava/lang/Long;ILjava/lang/Object;)V

    return-void
.end method
