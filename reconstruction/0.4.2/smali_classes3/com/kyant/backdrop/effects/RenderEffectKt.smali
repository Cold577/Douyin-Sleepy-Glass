.class public final Lcom/kyant/backdrop/effects/RenderEffectKt;
.super Ljava/lang/Object;
.source "RenderEffect.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0000\u001a\u00020\u0003\u001aK\u0010\u0004\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u00062\u0016\u0008\u0001\u0010\u0007\u001a\u00020\u0006:\u000c\u0008\u0008\u0012\u0008\u0008\t\u0012\u0004\u0008\u0008(\n2\u0006\u0010\u000b\u001a\u00020\u00062\u0017\u0010\u000c\u001a\u0013\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u00010\r\u00a2\u0006\u0002\u0008\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "effect",
        "",
        "Lcom/kyant/backdrop/BackdropEffectScope;",
        "Landroidx/compose/ui/graphics/RenderEffect;",
        "runtimeShaderEffect",
        "key",
        "",
        "shaderString",
        "Lorg/intellij/lang/annotations/Language;",
        "value",
        "AGSL",
        "uniformShaderName",
        "block",
        "Lkotlin/Function1;",
        "Lcom/kyant/backdrop/RuntimeShader;",
        "Lkotlin/ExtensionFunctionType;",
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
.method public static final effect(Lcom/kyant/backdrop/BackdropEffectScope;Landroidx/compose/ui/graphics/RenderEffect;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "effect"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-static {}, Lcom/kyant/backdrop/PlatformKt;->isRenderEffectSupported()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 16
    :cond_0
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/kyant/backdrop/internal/RenderEffectKt;->chain(Landroidx/compose/ui/graphics/RenderEffect;Landroidx/compose/ui/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    return-void
.end method

.method public static final runtimeShaderEffect(Lcom/kyant/backdrop/BackdropEffectScope;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/BackdropEffectScope;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/kyant/backdrop/RuntimeShader;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shaderString"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "uniformShaderName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "block"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-static {}, Lcom/kyant/backdrop/PlatformKt;->isRuntimeShaderSupported()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 30
    :cond_0
    invoke-interface {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->obtainRuntimeShader(Ljava/lang/String;Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;

    move-result-object p1

    invoke-interface {p4, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    invoke-static {p1, p3}, Lcom/kyant/backdrop/internal/RenderEffectKt;->RuntimeShaderEffect(Lcom/kyant/backdrop/RuntimeShader;Ljava/lang/String;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p1

    .line 33
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/kyant/backdrop/internal/RenderEffectKt;->chain(Landroidx/compose/ui/graphics/RenderEffect;Landroidx/compose/ui/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    return-void
.end method
