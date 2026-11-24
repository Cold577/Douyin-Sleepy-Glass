.class final Landroidx/compose/material3/carousel/MaskShape;
.super Ljava/lang/Object;
.source "CarouselParallaxScrollEffect.kt"

# interfaces
.implements Landroidx/compose/ui/graphics/Shape;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCarouselParallaxScrollEffect.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CarouselParallaxScrollEffect.kt\nandroidx/compose/material3/carousel/MaskShape\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n*L\n1#1,504:1\n30#2:505\n53#3,3:506\n*S KotlinDebug\n*F\n+ 1 CarouselParallaxScrollEffect.kt\nandroidx/compose/material3/carousel/MaskShape\n*L\n207#1:505\n207#1:506,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0001\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\'\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001eH\u0016\u00a2\u0006\u0004\u0008\u001f\u0010 R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0006\u001a\u00020\u0001X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Landroidx/compose/material3/carousel/MaskShape;",
        "Landroidx/compose/ui/graphics/Shape;",
        "index",
        "",
        "state",
        "Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;",
        "shape",
        "<init>",
        "(ILandroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;Landroidx/compose/ui/graphics/Shape;)V",
        "getIndex",
        "()I",
        "setIndex",
        "(I)V",
        "getState",
        "()Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;",
        "setState",
        "(Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;)V",
        "getShape",
        "()Landroidx/compose/ui/graphics/Shape;",
        "setShape",
        "(Landroidx/compose/ui/graphics/Shape;)V",
        "path",
        "Landroidx/compose/ui/graphics/Path;",
        "createOutline",
        "Landroidx/compose/ui/graphics/Outline;",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "createOutline-Pq9zytI",
        "(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;",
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
.field private index:I

.field private final path:Landroidx/compose/ui/graphics/Path;

.field private shape:Landroidx/compose/ui/graphics/Shape;

.field private state:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;


# direct methods
.method public constructor <init>(ILandroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;Landroidx/compose/ui/graphics/Shape;)V
    .locals 0

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    iput p1, p0, Landroidx/compose/material3/carousel/MaskShape;->index:I

    .line 173
    iput-object p2, p0, Landroidx/compose/material3/carousel/MaskShape;->state:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;

    .line 174
    iput-object p3, p0, Landroidx/compose/material3/carousel/MaskShape;->shape:Landroidx/compose/ui/graphics/Shape;

    .line 177
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/carousel/MaskShape;->path:Landroidx/compose/ui/graphics/Path;

    return-void
.end method


# virtual methods
.method public createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;
    .locals 6

    .line 184
    iget-object v0, p0, Landroidx/compose/material3/carousel/MaskShape;->state:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;

    iget v1, p0, Landroidx/compose/material3/carousel/MaskShape;->index:I

    invoke-interface {v0, v1}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;->calculateItemInfo(I)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    move-result-object v0

    .line 185
    iget-object v1, p0, Landroidx/compose/material3/carousel/MaskShape;->path:Landroidx/compose/ui/graphics/Path;

    .line 186
    invoke-interface {v1}, Landroidx/compose/ui/graphics/Path;->reset()V

    .line 187
    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/SizeKt;->toRect-uvyYCjk(J)Landroidx/compose/ui/geometry/Rect;

    move-result-object v2

    .line 189
    invoke-virtual {v0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->getSize()F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-eqz v3, :cond_1

    .line 191
    iget-object v3, p0, Landroidx/compose/material3/carousel/MaskShape;->state:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;

    invoke-interface {v3}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;->getOrientation()Landroidx/compose/foundation/gestures/Orientation;

    move-result-object v3

    sget-object v4, Landroidx/compose/foundation/gestures/Orientation;->Horizontal:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v3, v4, :cond_0

    .line 192
    new-instance v3, Landroidx/compose/ui/geometry/Rect;

    .line 193
    invoke-virtual {v0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->getMaskStart()F

    move-result v4

    .line 194
    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v5

    .line 195
    invoke-virtual {v0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->getMaskEnd()F

    move-result v0

    .line 196
    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v2

    .line 192
    invoke-direct {v3, v4, v5, v0, v2}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    goto :goto_0

    .line 199
    :cond_0
    new-instance v3, Landroidx/compose/ui/geometry/Rect;

    .line 200
    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v4

    .line 201
    invoke-virtual {v0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->getMaskStart()F

    move-result v5

    .line 202
    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v2

    .line 203
    invoke-virtual {v0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->getMaskEnd()F

    move-result v0

    .line 199
    invoke-direct {v3, v4, v5, v2, v0}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    :goto_0
    move-object v2, v3

    .line 206
    :cond_1
    iget-object v0, p0, Landroidx/compose/material3/carousel/MaskShape;->shape:Landroidx/compose/ui/graphics/Shape;

    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getSize-NH-jbRc()J

    move-result-wide v3

    invoke-interface {v0, v3, v4, p3, p4}, Landroidx/compose/ui/graphics/Shape;->createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;

    move-result-object p3

    invoke-static {v1, p3}, Landroidx/compose/ui/graphics/OutlineKt;->addOutline(Landroidx/compose/ui/graphics/Path;Landroidx/compose/ui/graphics/Outline;)V

    .line 207
    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result p3

    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result p4

    .line 506
    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p3

    int-to-long v2, p3

    .line 507
    invoke-static {p4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p3

    int-to-long p3, p3

    const/16 v0, 0x20

    shl-long/2addr v2, v0

    const-wide v4, 0xffffffffL

    and-long/2addr p3, v4

    or-long/2addr v2, p3

    .line 505
    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide p3

    .line 207
    invoke-interface {v1, p3, p4}, Landroidx/compose/ui/graphics/Path;->translate-k-4lQ0M(J)V

    .line 208
    invoke-interface {v1}, Landroidx/compose/ui/graphics/Path;->close()V

    .line 211
    iget-object p3, p0, Landroidx/compose/material3/carousel/MaskShape;->path:Landroidx/compose/ui/graphics/Path;

    invoke-interface {p3}, Landroidx/compose/ui/graphics/Path;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_2

    new-instance p0, Landroidx/compose/ui/graphics/Outline$Rectangle;

    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/SizeKt;->toRect-uvyYCjk(J)Landroidx/compose/ui/geometry/Rect;

    move-result-object p1

    invoke-direct {p0, p1}, Landroidx/compose/ui/graphics/Outline$Rectangle;-><init>(Landroidx/compose/ui/geometry/Rect;)V

    check-cast p0, Landroidx/compose/ui/graphics/Outline;

    return-object p0

    :cond_2
    new-instance p1, Landroidx/compose/ui/graphics/Outline$Generic;

    iget-object p0, p0, Landroidx/compose/material3/carousel/MaskShape;->path:Landroidx/compose/ui/graphics/Path;

    invoke-direct {p1, p0}, Landroidx/compose/ui/graphics/Outline$Generic;-><init>(Landroidx/compose/ui/graphics/Path;)V

    check-cast p1, Landroidx/compose/ui/graphics/Outline;

    return-object p1
.end method

.method public final getIndex()I
    .locals 0

    .line 172
    iget p0, p0, Landroidx/compose/material3/carousel/MaskShape;->index:I

    return p0
.end method

.method public final getShape()Landroidx/compose/ui/graphics/Shape;
    .locals 0

    .line 174
    iget-object p0, p0, Landroidx/compose/material3/carousel/MaskShape;->shape:Landroidx/compose/ui/graphics/Shape;

    return-object p0
.end method

.method public final getState()Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;
    .locals 0

    .line 173
    iget-object p0, p0, Landroidx/compose/material3/carousel/MaskShape;->state:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;

    return-object p0
.end method

.method public final setIndex(I)V
    .locals 0

    .line 172
    iput p1, p0, Landroidx/compose/material3/carousel/MaskShape;->index:I

    return-void
.end method

.method public final setShape(Landroidx/compose/ui/graphics/Shape;)V
    .locals 0

    .line 174
    iput-object p1, p0, Landroidx/compose/material3/carousel/MaskShape;->shape:Landroidx/compose/ui/graphics/Shape;

    return-void
.end method

.method public final setState(Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;)V
    .locals 0

    .line 173
    iput-object p1, p0, Landroidx/compose/material3/carousel/MaskShape;->state:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;

    return-void
.end method
