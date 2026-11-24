.class public final Lio/github/cold577/sleepydouyin/HostFrameMetrics;
.super Ljava/lang/Object;
.source "HostFrameMetrics.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHostFrameMetrics.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HostFrameMetrics.kt\nio/github/cold577/sleepydouyin/HostFrameMetrics\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,61:1\n1#2:62\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u0016\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0017\u001a\u00020\u0018J\u0006\u0010\u0019\u001a\u00020\u0018J\u0006\u0010\u001a\u001a\u00020\u001bJ\u0006\u0010\u001c\u001a\u00020\u0018R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008\u001e\u0012\u0008\u0008\u001f\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/HostFrameMetrics;",
        "",
        "window",
        "Landroid/view/Window;",
        "<init>",
        "(Landroid/view/Window;)V",
        "thread",
        "Landroid/os/HandlerThread;",
        "handler",
        "Landroid/os/Handler;",
        "lock",
        "running",
        "",
        "count",
        "",
        "overDeadline",
        "totalNs",
        "maxNs",
        "missingReports",
        "histogram",
        "",
        "listener",
        "Landroid/view/Window$OnFrameMetricsAvailableListener;",
        "resume",
        "",
        "pause",
        "describe",
        "Lorg/json/JSONObject;",
        "close",
        "douyin-module",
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
.field private count:J

.field private final handler:Landroid/os/Handler;

.field private final histogram:[J

.field private final listener:Landroid/view/Window$OnFrameMetricsAvailableListener;

.field private final lock:Ljava/lang/Object;

.field private maxNs:J

.field private missingReports:J

.field private overDeadline:J

.field private running:Z

.field private final thread:Landroid/os/HandlerThread;

.field private totalNs:J

.field private final window:Landroid/view/Window;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/view/Window;)V
    .locals 1

    const-string/jumbo v0, "window"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->window:Landroid/view/Window;

    .line 12
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "SleepyFrameMetrics"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->thread:Landroid/os/HandlerThread;

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->handler:Landroid/os/Handler;

    .line 14
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->lock:Ljava/lang/Object;

    const/16 p1, 0x65

    .line 21
    new-array p1, p1, [J

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->histogram:[J

    .line 22
    new-instance p1, Lio/github/cold577/sleepydouyin/HostFrameMetrics$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lio/github/cold577/sleepydouyin/HostFrameMetrics$$ExternalSyntheticLambda0;-><init>(Lio/github/cold577/sleepydouyin/HostFrameMetrics;)V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->listener:Landroid/view/Window$OnFrameMetricsAvailableListener;

    return-void
.end method

.method private static final describe$lambda$0$percentile(Lio/github/cold577/sleepydouyin/HostFrameMetrics;D)I
    .locals 11

    .line 49
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->histogram:[J

    array-length v0, v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v5, v1

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_1

    iget-object v7, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->histogram:[J

    aget-wide v7, v7, v4

    add-long/2addr v5, v7

    iget-wide v7, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->count:J

    cmp-long v9, v7, v1

    if-lez v9, :cond_0

    long-to-double v9, v5

    long-to-double v7, v7

    mul-double/2addr v7, p1

    cmpl-double v7, v9, v7

    if-ltz v7, :cond_0

    return v4

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method static final listener$lambda$0(Lio/github/cold577/sleepydouyin/HostFrameMetrics;Landroid/view/Window;Landroid/view/FrameMetrics;I)V
    .locals 7

    const/16 p1, 0x8

    .line 23
    invoke-virtual {p2, p1}, Landroid/view/FrameMetrics;->getMetric(I)J

    move-result-wide v0

    const/16 p1, 0xd

    .line 24
    invoke-virtual {p2, p1}, Landroid/view/FrameMetrics;->getMetric(I)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p2, v2, v4

    if-gtz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    goto :goto_0

    :cond_1
    const-wide/32 p1, 0xfe502b

    :goto_0
    cmp-long v2, v0, v4

    if-lez v2, :cond_3

    .line 25
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 26
    :try_start_0
    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->count:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->count:J

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->totalNs:J

    add-long/2addr v3, v0

    iput-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->totalNs:J

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->maxNs:J

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->maxNs:J

    cmp-long p1, v0, p1

    if-lez p1, :cond_2

    .line 27
    iget-wide p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->overDeadline:J

    add-long/2addr p1, v5

    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->overDeadline:J

    .line 28
    :cond_2
    iget-wide p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->missingReports:J

    int-to-long v3, p3

    add-long/2addr p1, v3

    iput-wide p1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->missingReports:J

    .line 29
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->histogram:[J

    const-wide/32 p1, 0xf4240

    div-long/2addr v0, p1

    long-to-int p1, v0

    const/4 p2, 0x0

    const/16 p3, 0x64

    invoke-static {p1, p2, p3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    aget-wide p2, p0, p1

    add-long/2addr p2, v5

    aput-wide p2, p0, p1

    .line 30
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    monitor-exit v2

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0

    :cond_3
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 0

    .line 59
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->pause()V

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void
.end method

.method public final describe()Lorg/json/JSONObject;
    .locals 11

    .line 46
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 52
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "frames"

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->count:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "overNativeDeadline"

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->overDeadline:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    .line 53
    const-string v2, "meanMs"

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->totalNs:J

    long-to-double v3, v3

    const-wide v5, 0x412e848000000000L    # 1000000.0

    div-double/2addr v3, v5

    iget-wide v7, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->count:J

    const-wide/16 v9, 0x1

    invoke-static {v7, v8, v9, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v7

    long-to-double v7, v7

    div-double/2addr v3, v7

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v1

    .line 54
    const-string v2, "p50MsBucket"

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    invoke-static {p0, v3, v4}, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->describe$lambda$0$percentile(Lio/github/cold577/sleepydouyin/HostFrameMetrics;D)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "p90MsBucket"

    const-wide v3, 0x3feccccccccccccdL    # 0.9

    invoke-static {p0, v3, v4}, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->describe$lambda$0$percentile(Lio/github/cold577/sleepydouyin/HostFrameMetrics;D)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 55
    const-string v2, "maxMs"

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->maxNs:J

    long-to-double v3, v3

    div-double/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "missingMetricReports"

    iget-wide v3, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->missingReports:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p0

    .line 56
    const-string v1, "scope"

    const-string v2, "focused host activity window since resume; not display FPS or comment-dialog frames"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    monitor-exit v0

    const-string/jumbo v0, "synchronized(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final pause()V
    .locals 2

    .line 41
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 42
    :cond_0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->window:Landroid/view/Window;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->listener:Landroid/view/Window$OnFrameMetricsAvailableListener;

    invoke-virtual {v0, v1}, Landroid/view/Window;->removeOnFrameMetricsAvailableListener(Landroid/view/Window$OnFrameMetricsAvailableListener;)V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->running:Z

    return-void
.end method

.method public final resume()V
    .locals 11

    .line 34
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 35
    :cond_0
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->lock:Ljava/lang/Object;

    monitor-enter v1

    const-wide/16 v2, 0x0

    :try_start_0
    iput-wide v2, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->count:J

    iput-wide v2, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->overDeadline:J

    iput-wide v2, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->totalNs:J

    iput-wide v2, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->maxNs:J

    iput-wide v2, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->missingReports:J

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->histogram:[J

    const/4 v9, 0x6

    const/4 v10, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lkotlin/collections/ArraysKt;->fill$default([JJIIILjava/lang/Object;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 36
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->window:Landroid/view/Window;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->listener:Landroid/view/Window$OnFrameMetricsAvailableListener;

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->addOnFrameMetricsAvailableListener(Landroid/view/Window$OnFrameMetricsAvailableListener;Landroid/os/Handler;)V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/HostFrameMetrics;->running:Z

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 35
    monitor-exit v1

    throw p0
.end method
