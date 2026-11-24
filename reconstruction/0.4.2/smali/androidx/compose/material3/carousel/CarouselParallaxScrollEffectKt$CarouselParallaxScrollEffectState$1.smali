.class public final Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;
.super Ljava/lang/Object;
.source "CarouselParallaxScrollEffect.kt"

# interfaces
.implements Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt;->CarouselParallaxScrollEffectState(Landroidx/compose/foundation/lazy/LazyListState;)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCarouselParallaxScrollEffect.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CarouselParallaxScrollEffect.kt\nandroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1\n+ 2 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n+ 3 IntSize.kt\nandroidx/compose/ui/unit/IntSize\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n*L\n1#1,504:1\n118#2:505\n35#2,5:506\n119#2:511\n59#3:512\n54#3:514\n90#4:513\n85#4:515\n*S KotlinDebug\n*F\n+ 1 CarouselParallaxScrollEffect.kt\nandroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1\n*L\n322#1:505\n322#1:506,5\n322#1:511\n327#1:512\n329#1:514\n327#1:513\n329#1:515\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0003H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u00020\u000b8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u000e"
    }
    d2 = {
        "androidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1",
        "Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;",
        "cachedIndex",
        "",
        "cachedLayoutInfo",
        "Landroidx/compose/foundation/lazy/LazyListLayoutInfo;",
        "cachedItemInfo",
        "Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;",
        "calculateItemInfo",
        "index",
        "orientation",
        "Landroidx/compose/foundation/gestures/Orientation;",
        "getOrientation",
        "()Landroidx/compose/foundation/gestures/Orientation;",
        "androidx.compose.material3:material3"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $state:Landroidx/compose/foundation/lazy/LazyListState;

.field private cachedIndex:I

.field private cachedItemInfo:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

.field private cachedLayoutInfo:Landroidx/compose/foundation/lazy/LazyListLayoutInfo;


# direct methods
.method constructor <init>(Landroidx/compose/foundation/lazy/LazyListState;)V
    .locals 0

    iput-object p1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->$state:Landroidx/compose/foundation/lazy/LazyListState;

    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 312
    iput p1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->cachedIndex:I

    return-void
.end method


# virtual methods
.method public calculateItemInfo(I)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;
    .locals 12

    .line 317
    iget-object v0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->$state:Landroidx/compose/foundation/lazy/LazyListState;

    invoke-virtual {v0}, Landroidx/compose/foundation/lazy/LazyListState;->getLayoutInfo()Landroidx/compose/foundation/lazy/LazyListLayoutInfo;

    move-result-object v0

    .line 318
    iget v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->cachedIndex:I

    if-ne p1, v1, :cond_0

    iget-object v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->cachedLayoutInfo:Landroidx/compose/foundation/lazy/LazyListLayoutInfo;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->cachedItemInfo:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    if-eqz v1, :cond_0

    .line 319
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v1

    .line 322
    :cond_0
    invoke-interface {v0}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getVisibleItemsInfo()Ljava/util/List;

    move-result-object v1

    .line 506
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    .line 507
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 505
    move-object v6, v5

    check-cast v6, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    .line 322
    invoke-interface {v6}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v6

    if-eq v6, p1, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :cond_2
    check-cast v5, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    const/4 v1, 0x0

    if-eqz v5, :cond_3

    .line 324
    invoke-interface {v5}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getSize()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x1

    move v7, v2

    goto :goto_1

    :cond_3
    move v7, v1

    :goto_1
    move v6, v3

    .line 326
    invoke-virtual {p0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->getOrientation()Landroidx/compose/foundation/gestures/Orientation;

    move-result-object v2

    sget-object v3, Landroidx/compose/foundation/gestures/Orientation;->Horizontal:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v2, v3, :cond_4

    .line 327
    invoke-interface {v0}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getViewportSize-YbymL2g()J

    move-result-wide v2

    const-wide v8, 0xffffffffL

    and-long/2addr v2, v8

    goto :goto_2

    .line 329
    :cond_4
    invoke-interface {v0}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getViewportSize-YbymL2g()J

    move-result-wide v2

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    :goto_2
    long-to-int v2, v2

    int-to-float v2, v2

    move v8, v2

    if-eqz v5, :cond_5

    .line 331
    invoke-interface {v5}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getOffset()I

    move-result v1

    int-to-float v1, v1

    :cond_5
    move v9, v1

    .line 332
    invoke-interface {v0}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getViewportStartOffset()I

    move-result v1

    int-to-float v10, v1

    .line 333
    invoke-interface {v0}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getViewportEndOffset()I

    move-result v1

    int-to-float v11, v1

    .line 336
    invoke-static/range {v6 .. v11}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt;->access$calculateItemInfo(ZFFFFF)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    move-result-object v1

    .line 345
    iput p1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->cachedIndex:I

    .line 346
    iput-object v0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->cachedLayoutInfo:Landroidx/compose/foundation/lazy/LazyListLayoutInfo;

    .line 347
    iput-object v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->cachedItemInfo:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    return-object v1
.end method

.method public getOrientation()Landroidx/compose/foundation/gestures/Orientation;
    .locals 0

    .line 352
    iget-object p0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;->$state:Landroidx/compose/foundation/lazy/LazyListState;

    invoke-virtual {p0}, Landroidx/compose/foundation/lazy/LazyListState;->getLayoutInfo()Landroidx/compose/foundation/lazy/LazyListLayoutInfo;

    move-result-object p0

    invoke-interface {p0}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getOrientation()Landroidx/compose/foundation/gestures/Orientation;

    move-result-object p0

    return-object p0
.end method
