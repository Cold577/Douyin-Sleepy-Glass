.class public final Landroidx/compose/ui/graphics/layer/ViewLayer$Companion$LayerOutlineProvider$1;
.super Landroid/view/ViewOutlineProvider;
.source "GraphicsViewLayer.android.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/compose/ui/graphics/layer/ViewLayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001a\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "androidx/compose/ui/graphics/layer/ViewLayer$Companion$LayerOutlineProvider$1",
        "Landroid/view/ViewOutlineProvider;",
        "getOutline",
        "",
        "view",
        "Landroid/view/View;",
        "outline",
        "Landroid/graphics/Outline;",
        "ui-graphics"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 168
    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 1

    .line 170
    instance-of p0, p1, Landroidx/compose/ui/graphics/layer/ViewLayer;

    if-eqz p0, :cond_1

    .line 171
    check-cast p1, Landroidx/compose/ui/graphics/layer/ViewLayer;

    invoke-static {p1}, Landroidx/compose/ui/graphics/layer/ViewLayer;->access$getLayerOutline$p(Landroidx/compose/ui/graphics/layer/ViewLayer;)Landroid/graphics/Outline;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 172
    invoke-virtual {p2, p0}, Landroid/graphics/Outline;->set(Landroid/graphics/Outline;)V

    .line 173
    invoke-static {p1}, Landroidx/compose/ui/graphics/layer/ViewLayer;->access$getOutsetLeft$p(Landroidx/compose/ui/graphics/layer/ViewLayer;)F

    move-result p0

    const/4 v0, 0x0

    cmpg-float p0, p0, v0

    if-nez p0, :cond_0

    invoke-static {p1}, Landroidx/compose/ui/graphics/layer/ViewLayer;->access$getOutsetTop$p(Landroidx/compose/ui/graphics/layer/ViewLayer;)F

    move-result p0

    cmpg-float p0, p0, v0

    if-nez p0, :cond_0

    return-void

    .line 174
    :cond_0
    invoke-static {p1}, Landroidx/compose/ui/graphics/layer/ViewLayer;->access$getOutsetLeft$p(Landroidx/compose/ui/graphics/layer/ViewLayer;)F

    move-result p0

    float-to-int p0, p0

    invoke-static {p1}, Landroidx/compose/ui/graphics/layer/ViewLayer;->access$getOutsetTop$p(Landroidx/compose/ui/graphics/layer/ViewLayer;)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p2, p0, p1}, Landroid/graphics/Outline;->offset(II)V

    :cond_1
    return-void
.end method
