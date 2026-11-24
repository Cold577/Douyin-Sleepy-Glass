.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;
.super Ljava/lang/Object;
.source "LiquidGlassSuperellipse.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u000e\u0010\u0008\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\t\u001a\u00020\u0005J\u0010\u0010\u000e\u001a\u00020\n2\u0006\u0010\t\u001a\u00020\nH\u0002J(\u0010\u000f\u001a\u00020\u00072\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010\u0011\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u0007H\u0002\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;",
        "",
        "<init>",
        "()V",
        "makeRadius",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;",
        "radius",
        "",
        "makeRadii",
        "radii",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;",
        "scaled",
        "bounds",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;",
        "normalizeEmptyToZero",
        "adjustScale",
        "radius1",
        "radius2",
        "dimension",
        "scale",
        "SleepyDYYT:runtime"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 415
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;-><init>()V

    return-void
.end method

.method private final adjustScale(FFFF)F
    .locals 0

    add-float/2addr p1, p2

    cmpl-float p0, p1, p3

    if-lez p0, :cond_0

    div-float/2addr p3, p1

    .line 457
    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    :cond_0
    return p4
.end method

.method private final normalizeEmptyToZero(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;
    .locals 0

    .line 453
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    return-object p0

    :cond_0
    return-object p1
.end method


# virtual methods
.method public final makeRadii(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;
    .locals 0

    const-string p0, "radii"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 423
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;

    invoke-direct {p0, p1, p1, p1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)V

    return-object p0
.end method

.method public final makeRadius(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;
    .locals 4

    .line 416
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;

    .line 417
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    invoke-direct {v0, p1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    .line 418
    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    invoke-direct {v1, p1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    .line 419
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    invoke-direct {v2, p1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    .line 420
    new-instance v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    invoke-direct {v3, p1, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    .line 416
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)V

    return-object p0
.end method

.method public final scaled(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;
    .locals 5

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "radii"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 430
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->getPositive()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;

    move-result-object p1

    .line 431
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->areAllCornersEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->isFinite()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 434
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;

    .line 435
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->normalizeEmptyToZero(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v1

    .line 436
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->normalizeEmptyToZero(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v2

    .line 437
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->normalizeEmptyToZero(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v3

    .line 438
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->normalizeEmptyToZero(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object p2

    .line 434
    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)V

    .line 440
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Rect2;->size()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object p1

    .line 442
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result p2

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v1

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, p2, v1, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->adjustScale(FFFF)F

    move-result p2

    .line 443
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getWidth()F

    move-result v4

    invoke-direct {p0, v1, v2, v4, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->adjustScale(FFFF)F

    move-result p2

    .line 444
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomLeft()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v4

    invoke-direct {p0, v1, v2, v4, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->adjustScale(FFFF)F

    move-result p2

    .line 445
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getTopRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->getBottomRight()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result v2

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;->getHeight()F

    move-result p1

    invoke-direct {p0, v1, v2, p1, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii$Companion;->adjustScale(FFFF)F

    move-result p0

    cmpg-float p1, p0, v3

    if-gez p1, :cond_0

    .line 447
    invoke-virtual {v0, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;->times(F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0

    .line 432
    :cond_1
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;

    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    invoke-direct {v0, p2, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    invoke-direct {v1, p2, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;

    invoke-direct {v2, p2, p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;-><init>(FF)V

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Radii;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Size2;)V

    return-object p0
.end method
