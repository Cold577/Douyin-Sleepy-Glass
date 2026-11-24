.class public final Lcom/kyant/backdrop/internal/RenderEffectKt;
.super Ljava/lang/Object;
.source "RenderEffect.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u001a$\u0010\u0000\u001a\u00020\u0001*\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0001b\u000c\u0008\u0003\u0012\u0008\u0008\u0004\u0012\u0004\u0008\u0003\u0010>\u001a&\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0001b\u000c\u0008\u0003\u0012\u0008\u0008\u0004\u0012\u0004\u0008\u0003\u0010B\u001a*\u0010\n\u001a\u00020\u00012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u000c\u001a\u00020\rH\u0001b\u000c\u0008\u0003\u0012\u0008\u0008\u0004\u0012\u0004\u0008\u0003\u0010>\u00a8\u0006\u000e"
    }
    d2 = {
        "chain",
        "Landroidx/compose/ui/graphics/RenderEffect;",
        "other",
        "Landroidx/annotation/RequiresApi;",
        "value",
        "RuntimeShaderEffect",
        "runtimeShader",
        "Lcom/kyant/backdrop/RuntimeShader;",
        "uniformShaderName",
        "",
        "ColorFilterEffect",
        "renderEffect",
        "colorFilter",
        "Landroidx/compose/ui/graphics/ColorFilter;",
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
.method public static final ColorFilterEffect(Landroidx/compose/ui/graphics/RenderEffect;Landroidx/compose/ui/graphics/ColorFilter;)Landroidx/compose/ui/graphics/RenderEffect;
    .locals 1

    const-string v0, "colorFilter"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    const-string v0, "createColorFilterEffect(...)"

    if-eqz p0, :cond_0

    .line 42
    invoke-static {p1}, Landroidx/compose/ui/graphics/AndroidColorFilter_androidKt;->asAndroidColorFilter(Landroidx/compose/ui/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    move-result-object p1

    .line 43
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/RenderEffect;->asAndroidRenderEffect()Landroid/graphics/RenderEffect;

    move-result-object p0

    .line 41
    invoke-static {p1, p0}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p0

    .line 43
    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-static {p0}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p0

    return-object p0

    .line 47
    :cond_0
    invoke-static {p1}, Landroidx/compose/ui/graphics/AndroidColorFilter_androidKt;->asAndroidColorFilter(Landroidx/compose/ui/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    move-result-object p0

    .line 46
    invoke-static {p0}, Landroid/graphics/RenderEffect;->createColorFilterEffect(Landroid/graphics/ColorFilter;)Landroid/graphics/RenderEffect;

    move-result-object p0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-static {p0}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic ColorFilterEffect$default(Landroidx/compose/ui/graphics/RenderEffect;Landroidx/compose/ui/graphics/ColorFilter;ILjava/lang/Object;)Landroidx/compose/ui/graphics/RenderEffect;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p0, 0x0

    .line 36
    :cond_0
    invoke-static {p0, p1}, Lcom/kyant/backdrop/internal/RenderEffectKt;->ColorFilterEffect(Landroidx/compose/ui/graphics/RenderEffect;Landroidx/compose/ui/graphics/ColorFilter;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method public static final RuntimeShaderEffect(Lcom/kyant/backdrop/RuntimeShader;Ljava/lang/String;)Landroidx/compose/ui/graphics/RenderEffect;
    .locals 1

    const-string v0, "runtimeShader"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "uniformShaderName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-static {p0}, Lcom/kyant/backdrop/RuntimeShaderKt;->asAndroidRuntimeShader(Lcom/kyant/backdrop/RuntimeShader;)Landroid/graphics/RuntimeShader;

    move-result-object p0

    .line 29
    invoke-static {p0, p1}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p0

    const-string p1, "createRuntimeShaderEffect(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-static {p0}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method public static final chain(Landroidx/compose/ui/graphics/RenderEffect;Landroidx/compose/ui/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;
    .locals 1

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    .line 16
    invoke-virtual {p1}, Landroidx/compose/ui/graphics/RenderEffect;->asAndroidRenderEffect()Landroid/graphics/RenderEffect;

    move-result-object p1

    .line 17
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/RenderEffect;->asAndroidRenderEffect()Landroid/graphics/RenderEffect;

    move-result-object p0

    .line 15
    invoke-static {p1, p0}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p0

    .line 17
    const-string p1, "createChainEffect(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-static {p0}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p1
.end method
