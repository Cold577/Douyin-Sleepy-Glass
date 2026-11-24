.class public final Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt;
.super Ljava/lang/Object;
.source "CarouselParallaxScrollEffect.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCarouselParallaxScrollEffect.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CarouselParallaxScrollEffect.kt\nandroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,504:1\n1047#2,6:505\n*S KotlinDebug\n*F\n+ 1 CarouselParallaxScrollEffect.kt\nandroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt\n*L\n87#1:505,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\t\u001a5\u0010\u0000\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0007\u00a2\u0006\u0002\u0010\n\u001a\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0004\u001a\u00020\u000cH\u0007\u001a\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0004\u001a\u00020\rH\u0007\u001a8\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u0013H\u0002\u001a\u0018\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0013H\u0002\"\u0014\u0010\u0018\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0008\n\u0000\u0012\u0004\u0008\u0019\u0010\u001a\u00a8\u0006\u001c"
    }
    d2 = {
        "carouselParallaxScrollEffect",
        "Landroidx/compose/ui/Modifier;",
        "index",
        "",
        "state",
        "Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;",
        "shape",
        "Landroidx/compose/ui/graphics/Shape;",
        "border",
        "Landroidx/compose/foundation/BorderStroke;",
        "(Landroidx/compose/ui/Modifier;ILandroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/runtime/Composer;II)Landroidx/compose/ui/Modifier;",
        "CarouselParallaxScrollEffectState",
        "Landroidx/compose/foundation/lazy/LazyListState;",
        "Landroidx/compose/foundation/lazy/grid/LazyGridState;",
        "calculateItemInfo",
        "Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;",
        "isItemVisible",
        "",
        "itemMainAxisSize",
        "",
        "itemCrossAxisSize",
        "itemOffset",
        "viewportStartOffset",
        "viewportEndOffset",
        "EmptyCarouselParallaxScrollEffectItemInfo",
        "getEmptyCarouselParallaxScrollEffectItemInfo$annotations",
        "()V",
        "getMaskIntensity",
        "androidx.compose.material3:material3"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final EmptyCarouselParallaxScrollEffectItemInfo:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 473
    new-instance v0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;-><init>(FFFF)V

    sput-object v0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt;->EmptyCarouselParallaxScrollEffectItemInfo:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    return-void
.end method

.method public static final CarouselParallaxScrollEffectState(Landroidx/compose/foundation/lazy/LazyListState;)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;
    .locals 1

    .line 311
    new-instance v0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;

    invoke-direct {v0, p0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$1;-><init>(Landroidx/compose/foundation/lazy/LazyListState;)V

    check-cast v0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;

    return-object v0
.end method

.method public static final CarouselParallaxScrollEffectState(Landroidx/compose/foundation/lazy/grid/LazyGridState;)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;
    .locals 1

    .line 372
    new-instance v0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$2;

    invoke-direct {v0, p0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt$CarouselParallaxScrollEffectState$2;-><init>(Landroidx/compose/foundation/lazy/grid/LazyGridState;)V

    check-cast v0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;

    return-object v0
.end method

.method public static final synthetic access$calculateItemInfo(ZFFFFF)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;
    .locals 0

    .line 1
    invoke-static/range {p0 .. p5}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt;->calculateItemInfo(ZFFFFF)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    move-result-object p0

    return-object p0
.end method

.method private static final calculateItemInfo(ZFFFFF)Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;
    .locals 3

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-eqz v0, :cond_2

    .line 436
    invoke-static {p1, p2}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt;->getMaskIntensity(FF)F

    move-result p2

    mul-float v0, p1, p2

    cmpg-float v1, p3, p4

    const/high16 v2, 0x3f800000    # 1.0f

    if-gez v1, :cond_0

    sub-float/2addr p4, p3

    div-float/2addr p4, p1

    .line 442
    invoke-static {p4, p0, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p3

    .line 443
    new-instance p4, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    sub-float/2addr v2, p2

    mul-float/2addr v2, p1

    .line 444
    invoke-static {p0, v2, p3}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result p2

    .line 446
    invoke-static {p0, v0, p3}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result p0

    .line 443
    invoke-direct {p4, p2, p1, p0, p3}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;-><init>(FFFF)V

    return-object p4

    :cond_0
    sub-float p2, p5, p1

    cmpl-float p2, p3, p2

    if-lez p2, :cond_1

    sub-float/2addr p5, p3

    sub-float/2addr p5, p1

    neg-float p2, p5

    div-float/2addr p2, p1

    .line 454
    invoke-static {p2, p0, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    .line 455
    new-instance p3, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    .line 457
    invoke-static {p1, v0, p2}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result p1

    .line 458
    invoke-static {p0, v0, p2}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result p4

    neg-float p4, p4

    .line 455
    invoke-direct {p3, p0, p1, p4, p2}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;-><init>(FFFF)V

    return-object p3

    .line 463
    :cond_1
    new-instance p2, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    invoke-direct {p2, p0, p1, p0, p0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;-><init>(FFFF)V

    return-object p2

    .line 433
    :cond_2
    sget-object p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectKt;->EmptyCarouselParallaxScrollEffectItemInfo:Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    return-object p0
.end method

.method public static final carouselParallaxScrollEffect(Landroidx/compose/ui/Modifier;ILandroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/runtime/Composer;II)Landroidx/compose/ui/Modifier;
    .locals 4

    const v0, 0x4b951473    # 1.9540198E7f

    .line 82
    invoke-interface {p5, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "C(carouselParallaxScrollEffect)N(index,state,shape,border):CarouselParallaxScrollEffect.kt#dcf9yb"

    invoke-static {p5, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 p7, p7, 0x8

    if-eqz p7, :cond_0

    const/4 p4, 0x0

    .line 81
    :cond_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p7

    if-eqz p7, :cond_1

    const/4 p7, -0x1

    const-string v1, "androidx.compose.material3.carousel.carouselParallaxScrollEffect (CarouselParallaxScrollEffect.kt:81)"

    invoke-static {v0, p6, p7, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_1
    if-eqz p4, :cond_d

    const p7, -0x6664dc5e

    .line 84
    invoke-interface {p5, p7}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string p7, "86@3936L116"

    invoke-static {p5, p7}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const p7, -0x455e1079

    .line 86
    const-string v0, "CC(remember):CarouselParallaxScrollEffect.kt#9igjgp"

    .line 87
    invoke-static {p5, p7, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 p7, p6, 0x70

    xor-int/lit8 p7, p7, 0x30

    const/16 v0, 0x20

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le p7, v0, :cond_2

    invoke-interface {p5, p1}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result p7

    if-nez p7, :cond_3

    :cond_2
    and-int/lit8 p7, p6, 0x30

    if-ne p7, v0, :cond_4

    :cond_3
    move p7, v2

    goto :goto_0

    :cond_4
    move p7, v1

    :goto_0
    and-int/lit16 v0, p6, 0x380

    xor-int/lit16 v0, v0, 0x180

    const/16 v3, 0x100

    if-le v0, v3, :cond_5

    invoke-interface {p5, p2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    :cond_5
    and-int/lit16 v0, p6, 0x180

    if-ne v0, v3, :cond_7

    :cond_6
    move v0, v2

    goto :goto_1

    :cond_7
    move v0, v1

    :goto_1
    or-int/2addr p7, v0

    and-int/lit16 v0, p6, 0x1c00

    xor-int/lit16 v0, v0, 0xc00

    const/16 v3, 0x800

    if-le v0, v3, :cond_8

    invoke-interface {p5, p3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    :cond_8
    and-int/lit16 p6, p6, 0xc00

    if-ne p6, v3, :cond_a

    :cond_9
    move v1, v2

    :cond_a
    or-int/2addr p7, v1

    .line 505
    invoke-interface {p5}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p6

    if-nez p7, :cond_b

    .line 506
    sget-object p7, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p7}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p7

    if-ne p6, p7, :cond_c

    .line 88
    :cond_b
    new-instance p6, Landroidx/compose/material3/carousel/MaskShape;

    invoke-direct {p6, p1, p2, p3}, Landroidx/compose/material3/carousel/MaskShape;-><init>(ILandroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;Landroidx/compose/ui/graphics/Shape;)V

    .line 508
    invoke-interface {p5, p6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 87
    :cond_c
    check-cast p6, Landroidx/compose/material3/carousel/MaskShape;

    invoke-static {p5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    check-cast p6, Landroidx/compose/ui/graphics/Shape;

    .line 85
    invoke-static {p0, p4, p6}, Landroidx/compose/foundation/BorderKt;->border(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    .line 90
    new-instance p4, Landroidx/compose/material3/carousel/MaskParallaxNodeElement;

    invoke-direct {p4, p1, p2, p3}, Landroidx/compose/material3/carousel/MaskParallaxNodeElement;-><init>(ILandroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;Landroidx/compose/ui/graphics/Shape;)V

    check-cast p4, Landroidx/compose/ui/Modifier;

    .line 85
    invoke-interface {p0, p4}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    invoke-interface {p5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_2

    :cond_d
    const p4, -0x6660ea91

    .line 91
    invoke-interface {p5, p4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {p5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 92
    new-instance p4, Landroidx/compose/material3/carousel/MaskParallaxNodeElement;

    invoke-direct {p4, p1, p2, p3}, Landroidx/compose/material3/carousel/MaskParallaxNodeElement;-><init>(ILandroidx/compose/material3/carousel/CarouselParallaxScrollEffectState;Landroidx/compose/ui/graphics/Shape;)V

    check-cast p4, Landroidx/compose/ui/Modifier;

    invoke-interface {p0, p4}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 93
    :cond_e
    :goto_2
    invoke-interface {p5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    return-object p0
.end method

.method private static synthetic getEmptyCarouselParallaxScrollEffectItemInfo$annotations()V
    .locals 0

    return-void
.end method

.method private static final getMaskIntensity(FF)F
    .locals 4

    div-float/2addr p0, p1

    const p1, 0x3fe38e39

    cmpl-float v0, p0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    if-lez v0, :cond_0

    return v1

    :cond_0
    cmpg-float v0, p0, p1

    const v2, 0x3eaaaaab

    const/high16 v3, 0x3f800000    # 1.0f

    if-gez v0, :cond_1

    cmpl-float v0, p0, v3

    if-lez v0, :cond_1

    .line 486
    invoke-static {v2, v1, v3, p1, p0}, Landroidx/compose/material3/carousel/StrategyKt;->lerp(FFFFF)F

    move-result p0

    return p0

    :cond_1
    cmpg-float p1, p0, v3

    const/high16 v0, 0x3e800000    # 0.25f

    if-gez p1, :cond_2

    const/high16 p1, 0x3f100000    # 0.5625f

    cmpl-float v1, p0, p1

    if-lez v1, :cond_2

    .line 494
    invoke-static {v0, v2, p1, v3, p0}, Landroidx/compose/material3/carousel/StrategyKt;->lerp(FFFFF)F

    move-result p0

    return p0

    :cond_2
    return v0
.end method
