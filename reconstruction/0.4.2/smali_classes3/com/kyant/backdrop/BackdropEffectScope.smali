.class public interface abstract Lcom/kyant/backdrop/BackdropEffectScope;
.super Ljava/lang/Object;
.source "BackdropEffectScope.kt"

# interfaces
.implements Landroidx/compose/ui/unit/Density;
.implements Lcom/kyant/backdrop/RuntimeShaderCache;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kyant/backdrop/BackdropEffectScope$DefaultImpls;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\u0008v\u0018\u00002\u00020\u00012\u00020\u0002R\u0012\u0010\u0003\u001a\u00020\u0004X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u00088VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\u0006R\u0014\u0010\n\u001a\u00020\u00048VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u0006R\u0016\u0010\u000c\u001a\u0004\u0018\u00010\r8VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000fR\u0012\u0010\u0010\u001a\u00020\u0011X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0012\u0010\u0013R\u0012\u0010\u0014\u001a\u00020\u0015X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0017R\u0018\u0010\u0018\u001a\u00020\rX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0019\u0010\u001a\"\u0004\u0008\u001b\u0010\u001cR\u001a\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001f\u0010 \"\u0004\u0008!\u0010\"R\u001a\u0010#\u001a\u0004\u0018\u00010\u001eX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008$\u0010 \"\u0004\u0008%\u0010\"\u0082\u0001\u0001&\u00a8\u0006\'\u00c0\u0006\u0003"
    }
    d2 = {
        "Lcom/kyant/backdrop/BackdropEffectScope;",
        "Landroidx/compose/ui/unit/Density;",
        "Lcom/kyant/backdrop/RuntimeShaderCache;",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "getSize-NH-jbRc",
        "()J",
        "effectOffset",
        "Landroidx/compose/ui/geometry/Offset;",
        "getEffectOffset-F1C5BW0",
        "captureSize",
        "getCaptureSize-NH-jbRc",
        "captureAllocationPadding",
        "",
        "getCaptureAllocationPadding",
        "()Ljava/lang/Float;",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "getLayoutDirection",
        "()Landroidx/compose/ui/unit/LayoutDirection;",
        "shape",
        "Landroidx/compose/ui/graphics/Shape;",
        "getShape",
        "()Landroidx/compose/ui/graphics/Shape;",
        "padding",
        "getPadding",
        "()F",
        "setPadding",
        "(F)V",
        "inputRenderEffect",
        "Landroidx/compose/ui/graphics/RenderEffect;",
        "getInputRenderEffect",
        "()Landroidx/compose/ui/graphics/RenderEffect;",
        "setInputRenderEffect",
        "(Landroidx/compose/ui/graphics/RenderEffect;)V",
        "renderEffect",
        "getRenderEffect",
        "setRenderEffect",
        "Lcom/kyant/backdrop/BackdropEffectScopeImpl;",
        "SleepyDYYT:backdrop"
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
.method public static synthetic access$getCaptureAllocationPadding$jd(Lcom/kyant/backdrop/BackdropEffectScope;)Ljava/lang/Float;
    .locals 0

    .line 14
    invoke-super {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getCaptureAllocationPadding()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$getCaptureSize-NH-jbRc$jd(Lcom/kyant/backdrop/BackdropEffectScope;)J
    .locals 2

    .line 14
    invoke-super {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getCaptureSize-NH-jbRc()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic access$getEffectOffset-F1C5BW0$jd(Lcom/kyant/backdrop/BackdropEffectScope;)J
    .locals 2

    .line 14
    invoke-super {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getEffectOffset-F1C5BW0()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic access$roundToPx--R2X_6o$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)I
    .locals 0

    .line 14
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->roundToPx--R2X_6o(J)I

    move-result p0

    return p0
.end method

.method public static synthetic access$roundToPx-0680j_4$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)I
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->roundToPx-0680j_4(F)I

    move-result p0

    return p0
.end method

.method public static synthetic access$toDp-GaN1DYA$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)F
    .locals 0

    .line 14
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->toDp-GaN1DYA(J)F

    move-result p0

    return p0
.end method

.method public static synthetic access$toDp-u2uoSUM$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)F
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toDp-u2uoSUM(F)F

    move-result p0

    return p0
.end method

.method public static synthetic access$toDp-u2uoSUM$jd(Lcom/kyant/backdrop/BackdropEffectScope;I)F
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toDp-u2uoSUM(I)F

    move-result p0

    return p0
.end method

.method public static synthetic access$toDpSize-k-rfVVM$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)J
    .locals 0

    .line 14
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->toDpSize-k-rfVVM(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic access$toPx--R2X_6o$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)F
    .locals 0

    .line 14
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->toPx--R2X_6o(J)F

    move-result p0

    return p0
.end method

.method public static synthetic access$toPx-0680j_4$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)F
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toPx-0680j_4(F)F

    move-result p0

    return p0
.end method

.method public static synthetic access$toRect$jd(Lcom/kyant/backdrop/BackdropEffectScope;Landroidx/compose/ui/unit/DpRect;)Landroidx/compose/ui/geometry/Rect;
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toRect(Landroidx/compose/ui/unit/DpRect;)Landroidx/compose/ui/geometry/Rect;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$toSize-XkaWNTQ$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)J
    .locals 0

    .line 14
    invoke-super {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->toSize-XkaWNTQ(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic access$toSp-0xMU5do$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)J
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toSp-0xMU5do(F)J

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic access$toSp-kPz2Gy4$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)J
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toSp-kPz2Gy4(F)J

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic access$toSp-kPz2Gy4$jd(Lcom/kyant/backdrop/BackdropEffectScope;I)J
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->toSp-kPz2Gy4(I)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public getCaptureAllocationPadding()Ljava/lang/Float;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getCaptureSize-NH-jbRc()J
    .locals 2

    .line 22
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getSize-NH-jbRc()J

    move-result-wide v0

    return-wide v0
.end method

.method public getEffectOffset-F1C5BW0()J
    .locals 2

    .line 19
    sget-object p0, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract getInputRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;
.end method

.method public abstract getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;
.end method

.method public abstract getPadding()F
.end method

.method public abstract getRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;
.end method

.method public abstract getShape()Landroidx/compose/ui/graphics/Shape;
.end method

.method public abstract getSize-NH-jbRc()J
.end method

.method public abstract setInputRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V
.end method

.method public abstract setPadding(F)V
.end method

.method public abstract setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V
.end method
