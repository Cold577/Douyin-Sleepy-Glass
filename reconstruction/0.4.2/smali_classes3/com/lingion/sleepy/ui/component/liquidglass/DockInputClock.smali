.class public final Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;
.super Ljava/lang/Object;
.source "DockInputClock.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Command:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDockInputClock.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DockInputClock.kt\ncom/lingion/sleepy/ui/component/liquidglass/DockInputClock\n+ 2 SnapshotIntState.kt\nandroidx/compose/runtime/SnapshotIntStateKt__SnapshotIntStateKt\n*L\n1#1,50:1\n78#2:51\n111#2,2:52\n*S KotlinDebug\n*F\n+ 1 DockInputClock.kt\ncom/lingion/sleepy/ui/component/liquidglass/DockInputClock\n*L\n22#1:51\n22#1:52,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u0000*\u0004\u0008\u0000\u0010\u00012\u00020\u0002:\u0001$B\u001b\u0012\u0012\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00050\u0004\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\'\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00028\u00002\u0006\u0010\u001a\u001a\u00020\u001b2\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001b\u00a2\u0006\u0002\u0010\u001dJ6\u0010\u001e\u001a\u00020\u00182\u0006\u0010\u001f\u001a\u00020 2\u0012\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\"\u0012\u0004\u0012\u00020\u00180\u00042\u0012\u0010#\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00180\u0004R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00028\u00000\n0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R+\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000b\u001a\u00020\u000c8B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0012\u0010\u0013\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0014\u001a\u00020\u00058F\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0016\u00ca\u0001\u000c\u0008&\u0012\u0008\u0008\'\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006%"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;",
        "Command",
        "",
        "establishesOrigin",
        "Lkotlin/Function1;",
        "",
        "<init>",
        "(Lkotlin/jvm/functions/Function1;)V",
        "pending",
        "Lkotlin/collections/ArrayDeque;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;",
        "<set-?>",
        "",
        "pendingCount",
        "getPendingCount",
        "()I",
        "setPendingCount",
        "(I)V",
        "pendingCount$delegate",
        "Landroidx/compose/runtime/MutableIntState;",
        "hasPending",
        "getHasPending",
        "()Z",
        "enqueue",
        "",
        "command",
        "receivedNanos",
        "",
        "sampleUptimeMillis",
        "(Ljava/lang/Object;JLjava/lang/Long;)V",
        "advance",
        "frame",
        "Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;",
        "integrate",
        "",
        "apply",
        "Pending",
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
.field private final establishesOrigin:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "TCommand;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final pending:Lkotlin/collections/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/collections/ArrayDeque<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending<",
            "TCommand;>;>;"
        }
    .end annotation
.end field

.field private final pendingCount$delegate:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-TCommand;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "establishesOrigin"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->establishesOrigin:Lkotlin/jvm/functions/Function1;

    .line 21
    new-instance p1, Lkotlin/collections/ArrayDeque;

    invoke-direct {p1}, Lkotlin/collections/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pending:Lkotlin/collections/ArrayDeque;

    const/4 p1, 0x0

    .line 22
    invoke-static {p1}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pendingCount$delegate:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method

.method public static synthetic enqueue$default(Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;Ljava/lang/Object;JLjava/lang/Long;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 25
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->enqueue(Ljava/lang/Object;JLjava/lang/Long;)V

    return-void
.end method

.method private final getPendingCount()I
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pendingCount$delegate:Landroidx/compose/runtime/MutableIntState;

    check-cast p0, Landroidx/compose/runtime/IntState;

    .line 51
    invoke-interface {p0}, Landroidx/compose/runtime/IntState;->getIntValue()I

    move-result p0

    return p0
.end method

.method private final setPendingCount(I)V
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pendingCount$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 52
    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    return-void
.end method


# virtual methods
.method public final advance(Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Double;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-TCommand;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "frame"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "integrate"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "apply"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;->getFrameTimeNanos()J

    move-result-wide v5

    .line 33
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/ActiveFrame;->getPreviousFrameTimeNanos()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    move-wide v0, v5

    :goto_0
    move-wide v3, v0

    .line 34
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pending:Lkotlin/collections/ArrayDeque;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    const-wide v7, 0x41cdcd6500000000L    # 1.0E9

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {p1}, Lkotlin/collections/ArrayDeque;->first()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;->getReceivedNanos()J

    move-result-wide v0

    cmp-long p1, v0, v5

    if-gtz p1, :cond_3

    .line 35
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {p1}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;

    .line 36
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v0}, Lkotlin/collections/ArrayDeque;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->setPendingCount(I)V

    .line 40
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->establishesOrigin:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;->getCommand()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    move-wide v0, v5

    goto :goto_1

    .line 41
    :cond_1
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;->getReceivedNanos()J

    move-result-wide v1

    invoke-static/range {v1 .. v6}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v0

    :goto_1
    cmp-long v2, v0, v3

    if-lez v2, :cond_2

    sub-long v2, v0, v3

    long-to-double v2, v2

    div-double/2addr v2, v7

    .line 42
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-interface {p2, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    :cond_2
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;->getCommand()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p3, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    cmp-long p0, v5, v3

    if-lez p0, :cond_4

    sub-long/2addr v5, v3

    long-to-double p0, v5

    div-double/2addr p0, v7

    .line 46
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-interface {p2, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_4
    const-wide/16 p0, 0x0

    .line 47
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-interface {p2, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final enqueue(Ljava/lang/Object;JLjava/lang/Long;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TCommand;J",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pending:Lkotlin/collections/ArrayDeque;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock$Pending;-><init>(Ljava/lang/Object;JLjava/lang/Long;)V

    invoke-virtual {v0, v1}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 27
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->pending:Lkotlin/collections/ArrayDeque;

    invoke-virtual {p1}, Lkotlin/collections/ArrayDeque;->size()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->setPendingCount(I)V

    return-void
.end method

.method public final getHasPending()Z
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClock;->getPendingCount()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
