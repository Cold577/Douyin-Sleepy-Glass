.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipseKt;
.super Ljava/lang/Object;
.source "LiquidGlassSuperellipse.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0018\u0010\u0000\u001a\u00020\u0001*\u0008\u0012\u0004\u0012\u00020\u00030\u00022\u0006\u0010\u0004\u001a\u00020\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "toAndroidPath",
        "",
        "",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
        "path",
        "Landroid/graphics/Path;",
        "SleepyDYYT:runtime"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final toAndroidPath(Ljava/util/List;Landroid/graphics/Path;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;",
            "Landroid/graphics/Path;",
            ")V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 937
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;

    .line 939
    instance-of v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Move;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Move;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Move;->getX()F

    move-result v1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Move;->getY()F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_0

    .line 940
    :cond_0
    instance-of v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;->getX()F

    move-result v1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Line;->getY()F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    .line 941
    :cond_1
    instance-of v1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;->getC1x()F

    move-result v2

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;->getC1y()F

    move-result v3

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;->getC2x()F

    move-result v4

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;->getC2y()F

    move-result v5

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;->getX()F

    move-result v6

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Cubic;->getY()F

    move-result v7

    move-object v1, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto :goto_0

    :cond_2
    move-object v1, p1

    .line 942
    instance-of p1, v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp$Close;

    if-eqz p1, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    move-object p1, v1

    goto :goto_0

    .line 938
    :cond_3
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    :cond_4
    return-void
.end method
