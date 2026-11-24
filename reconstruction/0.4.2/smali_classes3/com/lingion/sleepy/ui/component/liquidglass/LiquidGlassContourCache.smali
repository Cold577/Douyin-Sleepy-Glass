.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache;
.super Ljava/lang/Object;
.source "LiquidGlassExactContour.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache$Key;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassExactContour.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassExactContour.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,256:1\n296#2,2:257\n296#2,2:260\n1#3:259\n*S KotlinDebug\n*F\n+ 1 LiquidGlassExactContour.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache\n*L\n245#1:257,2\n254#1:260,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001:\u0001\u0013B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rJ\u0016\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f2\u0006\u0010\u0011\u001a\u00020\u0012R \u0010\u0004\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00080\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008\u0015\u0012\u0008\u0008\u0016\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache;",
        "",
        "<init>",
        "()V",
        "entries",
        "",
        "Lkotlin/Pair;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache$Key;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;",
        "obtain",
        "bounds",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;",
        "radii",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;",
        "exactContoursFor",
        "",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
        "outline",
        "Landroidx/compose/ui/graphics/Outline;",
        "Key",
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
.field private final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache$Key;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 240
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache;->entries:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final declared-synchronized exactContoursFor(Landroidx/compose/ui/graphics/Outline;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/Outline;",
            ")",
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "outline"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 254
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache;->entries:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 260
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlin/Pair;

    .line 254
    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;

    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->getOutline()Landroidx/compose/ui/graphics/Outline$Generic;

    move-result-object v3

    if-ne v3, p1, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    check-cast v1, Lkotlin/Pair;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->getExact()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-object v2

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_1
.end method

.method public final declared-synchronized obtain(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "bounds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "radii"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache$Key;

    invoke-direct {v0, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache$Key;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)V

    .line 245
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache;->entries:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 257
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lkotlin/Pair;

    .line 245
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    check-cast v2, Lkotlin/Pair;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 246
    :cond_2
    :try_start_1
    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;

    sget-object v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;

    invoke-virtual {v2, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse;->buildPath(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;-><init>(Ljava/util/List;)V

    .line 247
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache;->entries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x4

    if-ne p1, p2, :cond_3

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache;->entries:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 248
    :cond_3
    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourCache;->entries:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 249
    monitor-exit p0

    return-object v1

    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_1
.end method
