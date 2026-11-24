.class public final Lcom/kyant/backdrop/effects/BlurKt;
.super Ljava/lang/Object;
.source "Blur.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001a:\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u001d\u0008\u0001\u0010\u0003\u001a\u00020\u0004:\u0013\u0008\u0005\u0012\u000f\u0008\u0006\u0012\u000b\u0008\u0006!\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u00002\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\n\u00a8\u0006\u000b"
    }
    d2 = {
        "blur",
        "",
        "Lcom/kyant/backdrop/BackdropEffectScope;",
        "radius",
        "",
        "Landroidx/annotation/FloatRange;",
        "from",
        "edgeTreatment",
        "Landroidx/compose/ui/graphics/TileMode;",
        "blur-3YTHUZs",
        "(Lcom/kyant/backdrop/BackdropEffectScope;FI)V",
        "SleepyDYYT:backdrop"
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
.method public static final blur-3YTHUZs(Lcom/kyant/backdrop/BackdropEffectScope;FI)V
    .locals 7

    const-string v0, "$this$blur"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-static {}, Lcom/kyant/backdrop/PlatformKt;->isRenderEffectSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_1

    :cond_0
    return-void

    .line 16
    :cond_1
    sget-object v0, Landroidx/compose/ui/graphics/TileMode;->Companion:Landroidx/compose/ui/graphics/TileMode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/TileMode$Companion;->getClamp-3opZhB0()I

    move-result v0

    invoke-static {p2, v0}, Landroidx/compose/ui/graphics/TileMode;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 17
    :cond_2
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_3

    .line 18
    invoke-interface {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->setPadding(F)V

    .line 23
    :cond_3
    new-instance v1, Landroidx/compose/ui/graphics/BlurEffect;

    .line 24
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v2

    const/4 v6, 0x0

    move v4, p1

    move v3, p1

    move v5, p2

    .line 23
    invoke-direct/range {v1 .. v6}, Landroidx/compose/ui/graphics/BlurEffect;-><init>(Landroidx/compose/ui/graphics/RenderEffect;FFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v1, Landroidx/compose/ui/graphics/RenderEffect;

    .line 22
    invoke-interface {p0, v1}, Lcom/kyant/backdrop/BackdropEffectScope;->setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    return-void
.end method

.method public static synthetic blur-3YTHUZs$default(Lcom/kyant/backdrop/BackdropEffectScope;FIILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 11
    sget-object p2, Landroidx/compose/ui/graphics/TileMode;->Companion:Landroidx/compose/ui/graphics/TileMode$Companion;

    invoke-virtual {p2}, Landroidx/compose/ui/graphics/TileMode$Companion;->getClamp-3opZhB0()I

    move-result p2

    .line 9
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/kyant/backdrop/effects/BlurKt;->blur-3YTHUZs(Lcom/kyant/backdrop/BackdropEffectScope;FI)V

    return-void
.end method
