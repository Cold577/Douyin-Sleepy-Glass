.class public abstract Lcom/kyant/backdrop/BackdropEffectScopeImpl;
.super Ljava/lang/Object;
.source "BackdropEffectScope.kt"

# interfaces
.implements Lcom/kyant/backdrop/BackdropEffectScope;
.implements Lcom/kyant/backdrop/RuntimeShaderCache;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000h\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008!\u0018\u00002\u00020\u00012\u00020\u0002B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0018\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020,H\u0016J\u000e\u0010.\u001a\u00020/2\u0006\u00100\u001a\u000201J\u001f\u00102\u001a\u0002032\u0017\u00104\u001a\u0013\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020305\u00a2\u0006\u0002\u00086J\u0006\u00107\u001a\u000203R\u001a\u0010\u0005\u001a\u00020\u0006X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\u0006X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\u0008\"\u0004\u0008\r\u0010\nR\u001c\u0010\u000e\u001a\u00020\u000fX\u0096\u000e\u00a2\u0006\u0010\n\u0002\u0010\u0014\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u001a\u0010\u0015\u001a\u00020\u0016X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\u0006X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0008\"\u0004\u0008\u001d\u0010\nR\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008 \u0010!\"\u0004\u0008\"\u0010#R\u001c\u0010$\u001a\u0004\u0018\u00010\u001fX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008%\u0010!\"\u0004\u0008&\u0010#R\u000e\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u00089\u0012\u0008\u0008:\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u00068"
    }
    d2 = {
        "Lcom/kyant/backdrop/BackdropEffectScopeImpl;",
        "Lcom/kyant/backdrop/BackdropEffectScope;",
        "Lcom/kyant/backdrop/RuntimeShaderCache;",
        "<init>",
        "()V",
        "density",
        "",
        "getDensity",
        "()F",
        "setDensity",
        "(F)V",
        "fontScale",
        "getFontScale",
        "setFontScale",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "getSize-NH-jbRc",
        "()J",
        "setSize-uvyYCjk",
        "(J)V",
        "J",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "getLayoutDirection",
        "()Landroidx/compose/ui/unit/LayoutDirection;",
        "setLayoutDirection",
        "(Landroidx/compose/ui/unit/LayoutDirection;)V",
        "padding",
        "getPadding",
        "setPadding",
        "inputRenderEffect",
        "Landroidx/compose/ui/graphics/RenderEffect;",
        "getInputRenderEffect",
        "()Landroidx/compose/ui/graphics/RenderEffect;",
        "setInputRenderEffect",
        "(Landroidx/compose/ui/graphics/RenderEffect;)V",
        "renderEffect",
        "getRenderEffect",
        "setRenderEffect",
        "runtimeShaderCache",
        "Lcom/kyant/backdrop/RuntimeShaderCacheImpl;",
        "obtainRuntimeShader",
        "Lcom/kyant/backdrop/RuntimeShader;",
        "key",
        "",
        "string",
        "update",
        "",
        "scope",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "apply",
        "",
        "effects",
        "Lkotlin/Function1;",
        "Lkotlin/ExtensionFunctionType;",
        "reset",
        "SleepyDYYT:backdrop",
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
.field public static final $stable:I


# instance fields
.field private density:F

.field private fontScale:F

.field private inputRenderEffect:Landroidx/compose/ui/graphics/RenderEffect;

.field private layoutDirection:Landroidx/compose/ui/unit/LayoutDirection;

.field private padding:F

.field private renderEffect:Landroidx/compose/ui/graphics/RenderEffect;

.field private final runtimeShaderCache:Lcom/kyant/backdrop/RuntimeShaderCacheImpl;

.field private size:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 41
    iput v0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->density:F

    .line 42
    iput v0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->fontScale:F

    .line 43
    sget-object v0, Landroidx/compose/ui/geometry/Size;->Companion:Landroidx/compose/ui/geometry/Size$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Size$Companion;->getUnspecified-NH-jbRc()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->size:J

    .line 44
    sget-object v0, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    iput-object v0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->layoutDirection:Landroidx/compose/ui/unit/LayoutDirection;

    .line 49
    new-instance v0, Lcom/kyant/backdrop/RuntimeShaderCacheImpl;

    invoke-direct {v0}, Lcom/kyant/backdrop/RuntimeShaderCacheImpl;-><init>()V

    iput-object v0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->runtimeShaderCache:Lcom/kyant/backdrop/RuntimeShaderCacheImpl;

    return-void
.end method


# virtual methods
.method public final apply(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/kyant/backdrop/BackdropEffectScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "effects"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 77
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setPadding(F)V

    const/4 v0, 0x0

    .line 78
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setInputRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    .line 79
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    .line 80
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public bridge getCaptureAllocationPadding()Ljava/lang/Float;
    .locals 0

    .line 39
    invoke-super {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getCaptureAllocationPadding()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge getCaptureSize-NH-jbRc()J
    .locals 2

    .line 39
    invoke-super {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getCaptureSize-NH-jbRc()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDensity()F
    .locals 0

    .line 41
    iget p0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->density:F

    return p0
.end method

.method public bridge getEffectOffset-F1C5BW0()J
    .locals 2

    .line 39
    invoke-super {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getEffectOffset-F1C5BW0()J

    move-result-wide v0

    return-wide v0
.end method

.method public getFontScale()F
    .locals 0

    .line 42
    iget p0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->fontScale:F

    return p0
.end method

.method public getInputRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->inputRenderEffect:Landroidx/compose/ui/graphics/RenderEffect;

    return-object p0
.end method

.method public getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->layoutDirection:Landroidx/compose/ui/unit/LayoutDirection;

    return-object p0
.end method

.method public getPadding()F
    .locals 0

    .line 45
    iget p0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->padding:F

    return p0
.end method

.method public getRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->renderEffect:Landroidx/compose/ui/graphics/RenderEffect;

    return-object p0
.end method

.method public getSize-NH-jbRc()J
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->size:J

    return-wide v0
.end method

.method public obtainRuntimeShader(Ljava/lang/String;Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "string"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    iget-object p0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->runtimeShaderCache:Lcom/kyant/backdrop/RuntimeShaderCacheImpl;

    invoke-virtual {p0, p1, p2}, Lcom/kyant/backdrop/RuntimeShaderCacheImpl;->obtainRuntimeShader(Ljava/lang/String;Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;

    move-result-object p0

    return-object p0
.end method

.method public final reset()V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 84
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setDensity(F)V

    .line 85
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setFontScale(F)V

    .line 86
    sget-object v0, Landroidx/compose/ui/geometry/Size;->Companion:Landroidx/compose/ui/geometry/Size$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Size$Companion;->getUnspecified-NH-jbRc()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setSize-uvyYCjk(J)V

    .line 87
    sget-object v0, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setLayoutDirection(Landroidx/compose/ui/unit/LayoutDirection;)V

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setPadding(F)V

    const/4 v0, 0x0

    .line 89
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setInputRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    .line 90
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    .line 91
    iget-object p0, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->runtimeShaderCache:Lcom/kyant/backdrop/RuntimeShaderCacheImpl;

    invoke-virtual {p0}, Lcom/kyant/backdrop/RuntimeShaderCacheImpl;->clear()V

    return-void
.end method

.method public bridge roundToPx--R2X_6o(J)I
    .locals 0

    .line 39
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->roundToPx--R2X_6o(J)I

    move-result p0

    return p0
.end method

.method public bridge roundToPx-0680j_4(F)I
    .locals 0

    .line 39
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->roundToPx-0680j_4(F)I

    move-result p0

    return p0
.end method

.method public setDensity(F)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->density:F

    return-void
.end method

.method public setFontScale(F)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->fontScale:F

    return-void
.end method

.method public setInputRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->inputRenderEffect:Landroidx/compose/ui/graphics/RenderEffect;

    return-void
.end method

.method public setLayoutDirection(Landroidx/compose/ui/unit/LayoutDirection;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iput-object p1, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->layoutDirection:Landroidx/compose/ui/unit/LayoutDirection;

    return-void
.end method

.method public setPadding(F)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->padding:F

    return-void
.end method

.method public setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->renderEffect:Landroidx/compose/ui/graphics/RenderEffect;

    return-void
.end method

.method public setSize-uvyYCjk(J)V
    .locals 0

    .line 43
    iput-wide p1, p0, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->size:J

    return-void
.end method

.method public bridge toDp-GaN1DYA(J)F
    .locals 0

    .line 39
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->toDp-GaN1DYA(J)F

    move-result p0

    return p0
.end method

.method public bridge toDp-u2uoSUM(F)F
    .locals 0

    .line 39
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toDp-u2uoSUM(F)F

    move-result p0

    return p0
.end method

.method public bridge toDp-u2uoSUM(I)F
    .locals 0

    .line 39
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toDp-u2uoSUM(I)F

    move-result p0

    return p0
.end method

.method public bridge toDpSize-k-rfVVM(J)J
    .locals 0

    .line 39
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->toDpSize-k-rfVVM(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public bridge toPx--R2X_6o(J)F
    .locals 0

    .line 39
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->toPx--R2X_6o(J)F

    move-result p0

    return p0
.end method

.method public bridge toPx-0680j_4(F)F
    .locals 0

    .line 39
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toPx-0680j_4(F)F

    move-result p0

    return p0
.end method

.method public bridge toRect(Landroidx/compose/ui/unit/DpRect;)Landroidx/compose/ui/geometry/Rect;
    .locals 0

    .line 39
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toRect(Landroidx/compose/ui/unit/DpRect;)Landroidx/compose/ui/geometry/Rect;

    move-result-object p0

    return-object p0
.end method

.method public bridge toSize-XkaWNTQ(J)J
    .locals 0

    .line 39
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->toSize-XkaWNTQ(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public bridge toSp-0xMU5do(F)J
    .locals 0

    .line 39
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toSp-0xMU5do(F)J

    move-result-wide p0

    return-wide p0
.end method

.method public bridge toSp-kPz2Gy4(F)J
    .locals 0

    .line 39
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toSp-kPz2Gy4(F)J

    move-result-wide p0

    return-wide p0
.end method

.method public bridge toSp-kPz2Gy4(I)J
    .locals 0

    .line 39
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toSp-kPz2Gy4(I)J

    move-result-wide p0

    return-wide p0
.end method

.method public final update(Landroidx/compose/ui/graphics/drawscope/DrawScope;)Z
    .locals 6

    const-string v0, "scope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDensity()F

    move-result v0

    .line 57
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getFontScale()F

    move-result v1

    .line 58
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    .line 59
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object p1

    .line 61
    invoke-virtual {p0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->getDensity()F

    move-result v4

    cmpg-float v4, v0, v4

    if-nez v4, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->getFontScale()F

    move-result v4

    cmpg-float v4, v1, v4

    if-nez v4, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->getSize-NH-jbRc()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/ui/geometry/Size;->equals-impl0(JJ)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 64
    invoke-virtual {p0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v4

    if-ne p1, v4, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    const/4 v4, 0x1

    :goto_0
    if-eqz v4, :cond_1

    .line 67
    invoke-virtual {p0, v0}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setDensity(F)V

    .line 68
    invoke-virtual {p0, v1}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setFontScale(F)V

    .line 69
    invoke-virtual {p0, v2, v3}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setSize-uvyYCjk(J)V

    .line 70
    invoke-virtual {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScopeImpl;->setLayoutDirection(Landroidx/compose/ui/unit/LayoutDirection;)V

    :cond_1
    return v4
.end method
