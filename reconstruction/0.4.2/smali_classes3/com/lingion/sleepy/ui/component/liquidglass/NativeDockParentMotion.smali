.class public final Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;
.super Ljava/lang/Object;
.source "NativeDockParentMotion.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Companion;,
        Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;,
        Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNativeDockParentMotion.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NativeDockParentMotion.kt\ncom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion\n+ 2 SnapshotIntState.kt\nandroidx/compose/runtime/SnapshotIntStateKt__SnapshotIntStateKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,124:1\n78#2:125\n111#2,2:126\n1#3:128\n*S KotlinDebug\n*F\n+ 1 NativeDockParentMotion.kt\ncom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion\n*L\n29#1:125\n29#1:126,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000d\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0006\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u0000 42\u00020\u0001:\u0003234B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J%\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u00152\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001f\u001a\u00020\u0015\u00a2\u0006\u0002\u0010 J%\u0010!\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u00152\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001f\u001a\u00020\u0015\u00a2\u0006\u0002\u0010 J\u0016\u0010\"\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u00152\u0006\u0010\u001f\u001a\u00020\u0015J\u000e\u0010#\u001a\u00020\u001c2\u0006\u0010\u001f\u001a\u00020\u0015J\u0006\u0010$\u001a\u00020%J\u0018\u0010&\u001a\u00020\u001c2\u0006\u0010\'\u001a\u00020(2\u0006\u0010\u001f\u001a\u00020\u0015H\u0002J\u0016\u0010)\u001a\u00020\u001c2\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020\u0019J\u0010\u0010-\u001a\u00020\u001c2\u0006\u0010\'\u001a\u00020(H\u0002J\u0008\u0010.\u001a\u00020\u001cH\u0002J\u0018\u0010/\u001a\u00020\u001c2\u0006\u00100\u001a\u0002012\u0006\u0010,\u001a\u00020\u0019H\u0002R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\n0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R+\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000b\u001a\u00020\u000c8B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0012\u0010\u0013\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u0012\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u001a\u00ca\u0001\u000c\u00086\u0012\u0008\u00087\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u00065"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;",
        "",
        "<init>",
        "()V",
        "translation",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;",
        "getTranslation",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;",
        "pending",
        "Lkotlin/collections/ArrayDeque;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;",
        "<set-?>",
        "",
        "pendingCount",
        "getPendingCount",
        "()I",
        "setPendingCount",
        "(I)V",
        "pendingCount$delegate",
        "Landroidx/compose/runtime/MutableIntState;",
        "requestedEpoch",
        "",
        "Ljava/lang/Long;",
        "activeEpoch",
        "downXDp",
        "",
        "Ljava/lang/Float;",
        "press",
        "",
        "epoch",
        "fingerXDp",
        "receivedNanos",
        "(JLjava/lang/Float;J)V",
        "move",
        "release",
        "cancel",
        "needsFrame",
        "",
        "enqueue",
        "input",
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;",
        "advanceFrame",
        "frame",
        "Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;",
        "scaleFactor",
        "apply",
        "endInteraction",
        "advance",
        "seconds",
        "",
        "Input",
        "Pending",
        "Companion",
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
.field public static final $stable:I

.field private static final Companion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Companion;

.field private static final FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field public static final GAIN:D = 0.010287932530511721
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private activeEpoch:Ljava/lang/Long;

.field private downXDp:Ljava/lang/Float;

.field private final pending:Lkotlin/collections/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/collections/ArrayDeque<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;",
            ">;"
        }
    .end annotation
.end field

.field private final pendingCount$delegate:Landroidx/compose/runtime/MutableIntState;

.field private requestedEpoch:Ljava/lang/Long;

.field private final translation:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->$stable:I

    .line 117
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide v4, 0x405681c2d977b4a3L    # 90.0275176686287

    const-wide v6, 0x3fe384e41889c57eL    # 0.6099720458279732

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 v1, 0x0

    const-wide v2, 0x3e112e0be826d695L    # 1.0E-9

    invoke-direct {v0, v1, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;-><init>(FD)V

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->translation:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    .line 28
    new-instance v0, Lkotlin/collections/ArrayDeque;

    invoke-direct {v0}, Lkotlin/collections/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pending:Lkotlin/collections/ArrayDeque;

    const/4 v0, 0x0

    .line 29
    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object v0

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pendingCount$delegate:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method

.method public static final synthetic access$getFollowSpring$cp()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 1

    .line 15
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object v0
.end method

.method private final advance(DF)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    .line 112
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->translation:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    if-gtz v0, :cond_0

    .line 111
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->getTarget()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->jumpTo(F)V

    return-void

    :cond_0
    float-to-double v0, p3

    div-double/2addr p1, v0

    .line 112
    invoke-virtual {p0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->tickDelta(D)Z

    return-void
.end method

.method private final apply(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;)V
    .locals 5

    .line 83
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Press;

    if-eqz v0, :cond_0

    .line 84
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Press;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Press;->getEpoch()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->activeEpoch:Ljava/lang/Long;

    .line 85
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Press;->getFingerXDp()Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->downXDp:Ljava/lang/Float;

    .line 88
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->translation:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    const/4 p1, 0x0

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    invoke-virtual {p0, p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    return-void

    .line 90
    :cond_0
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Move;

    if-eqz v0, :cond_1

    .line 91
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->activeEpoch:Ljava/lang/Long;

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Move;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Move;->getEpoch()J

    move-result-wide v1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_2

    .line 92
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->downXDp:Ljava/lang/Float;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 93
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Move;->getFingerXDp()Ljava/lang/Float;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 94
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->translation:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sub-float/2addr p1, v0

    float-to-double v0, p1

    const-wide v2, 0x3f8511d6ee1894b2L    # 0.010287932530511721

    mul-double/2addr v0, v2

    double-to-float p1, v0

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    invoke-virtual {p0, p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    return-void

    .line 96
    :cond_1
    instance-of v0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;

    if-eqz v0, :cond_4

    .line 97
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->activeEpoch:Ljava/lang/Long;

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;->getEpoch()J

    move-result-wide v1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long p1, v3, v1

    if-eqz p1, :cond_3

    :cond_2
    return-void

    .line 98
    :cond_3
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->endInteraction()V

    return-void

    .line 100
    :cond_4
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Cancel;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Cancel;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->endInteraction()V

    return-void

    .line 82
    :cond_5
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
.end method

.method private final endInteraction()V
    .locals 2

    const/4 v0, 0x0

    .line 105
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->activeEpoch:Ljava/lang/Long;

    .line 106
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->downXDp:Ljava/lang/Float;

    .line 107
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->translation:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->getPressSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->springTo(FLcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;)V

    return-void
.end method

.method private final enqueue(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;J)V
    .locals 2

    .line 58
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pending:Lkotlin/collections/ArrayDeque;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;

    invoke-direct {v1, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;J)V

    invoke-virtual {v0, v1}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 59
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {p1}, Lkotlin/collections/ArrayDeque;->size()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->setPendingCount(I)V

    return-void
.end method

.method private final getPendingCount()I
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pendingCount$delegate:Landroidx/compose/runtime/MutableIntState;

    check-cast p0, Landroidx/compose/runtime/IntState;

    .line 125
    invoke-interface {p0}, Landroidx/compose/runtime/IntState;->getIntValue()I

    move-result p0

    return p0
.end method

.method private final setPendingCount(I)V
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pendingCount$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 126
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    return-void
.end method


# virtual methods
.method public final advanceFrame(Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;F)V
    .locals 9

    const-string v0, "frame"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;->getFrameTimeNanos()J

    move-result-wide v5

    .line 67
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;->getPreviousFrameTimeNanos()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v0

    goto :goto_0

    .line 68
    :cond_0
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {p1}, Lkotlin/collections/ArrayDeque;->firstOrNull()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;->getReceivedNanos()J

    move-result-wide v0

    invoke-static {v0, v1, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_1
    move-wide v0, v5

    :goto_0
    move-wide v3, v0

    .line 69
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pending:Lkotlin/collections/ArrayDeque;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    const-wide v7, 0x41cdcd6500000000L    # 1.0E9

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {p1}, Lkotlin/collections/ArrayDeque;->first()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;->getReceivedNanos()J

    move-result-wide v0

    cmp-long p1, v0, v5

    if-gtz p1, :cond_2

    .line 70
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {p1}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;

    .line 71
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v0}, Lkotlin/collections/ArrayDeque;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->setPendingCount(I)V

    .line 72
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;->getReceivedNanos()J

    move-result-wide v1

    invoke-static/range {v1 .. v6}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v0

    sub-long v2, v0, v3

    long-to-double v2, v2

    div-double/2addr v2, v7

    .line 73
    invoke-direct {p0, v2, v3, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->advance(DF)V

    .line 75
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Pending;->getInput()Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->apply(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;)V

    const-wide/16 v2, 0x0

    .line 76
    invoke-direct {p0, v2, v3, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->advance(DF)V

    goto :goto_0

    :cond_2
    sub-long/2addr v5, v3

    long-to-double v0, v5

    div-double/2addr v0, v7

    .line 78
    invoke-direct {p0, v0, v1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->advance(DF)V

    return-void
.end method

.method public final cancel(J)V
    .locals 1

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->requestedEpoch:Ljava/lang/Long;

    .line 52
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Cancel;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Cancel;

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;

    invoke-direct {p0, v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->enqueue(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;J)V

    return-void
.end method

.method public final getTranslation()Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->translation:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    return-object p0
.end method

.method public final move(JLjava/lang/Float;J)V
    .locals 3

    .line 40
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->requestedEpoch:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    if-eqz p3, :cond_2

    .line 41
    move-object v1, p3

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v1, v1, v2

    if-lez v1, :cond_3

    :cond_2
    move-object p3, v0

    :cond_3
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Move;

    invoke-direct {v0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Move;-><init>(JLjava/lang/Float;)V

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;

    invoke-direct {p0, v0, p4, p5}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->enqueue(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;J)V

    return-void
.end method

.method public final needsFrame()Z
    .locals 1

    .line 55
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->getPendingCount()I

    move-result v0

    if-gtz v0, :cond_0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->translation:Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringState;->isRunning()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final press(JLjava/lang/Float;J)V
    .locals 3

    .line 35
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->requestedEpoch:Ljava/lang/Long;

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    .line 36
    move-object v1, p3

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v1, v1, v2

    if-lez v1, :cond_1

    :cond_0
    move-object p3, v0

    :cond_1
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Press;

    invoke-direct {v0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Press;-><init>(JLjava/lang/Float;)V

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;

    invoke-direct {p0, v0, p4, p5}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->enqueue(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;J)V

    return-void
.end method

.method public final release(JJ)V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->requestedEpoch:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->requestedEpoch:Ljava/lang/Long;

    .line 47
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;

    invoke-direct {v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input$Release;-><init>(J)V

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;

    invoke-direct {p0, v0, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion;->enqueue(Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockParentMotion$Input;J)V

    return-void
.end method
