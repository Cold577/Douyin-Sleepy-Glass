.class public final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;
.super Ljava/lang/Object;
.source "BackdropAppearanceHysteresis.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u000e\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0005R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u001e\u0010\r\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\u0003@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00ca\u0001\u000c\u0008\u0013\u0012\u0008\u0008\u0014\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;",
        "",
        "initialDark",
        "",
        "enterLightLuma",
        "",
        "enterDarkLuma",
        "<init>",
        "(ZFF)V",
        "getEnterLightLuma",
        "()F",
        "getEnterDarkLuma",
        "value",
        "dark",
        "getDark",
        "()Z",
        "accept",
        "luma",
        "SleepyDYYT:runtime",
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
.field public static final $stable:I = 0x8


# instance fields
.field private dark:Z

.field private final enterDarkLuma:F

.field private final enterLightLuma:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZFF)V
    .locals 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->enterLightLuma:F

    .line 11
    iput p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->enterDarkLuma:F

    .line 14
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, p3, v0

    if-ltz v0, :cond_0

    cmpg-float p3, p3, p2

    if-gez p3, :cond_0

    const/high16 p3, 0x3f800000    # 1.0f

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_0

    .line 18
    iput-boolean p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->dark:Z

    return-void

    .line 15
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed requirement."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final accept(F)Z
    .locals 3

    .line 23
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_3

    const/4 v0, 0x0

    cmpg-float v0, v0, p1

    if-gtz v0, :cond_3

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_3

    .line 24
    iget-boolean v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->dark:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->enterLightLuma:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->enterDarkLuma:F

    cmpg-float p1, p1, v0

    if-lez p1, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    :goto_0
    iput-boolean v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->dark:Z

    return v1

    .line 23
    :cond_3
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->dark:Z

    return p0
.end method

.method public final getDark()Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->dark:Z

    return p0
.end method

.method public final getEnterDarkLuma()F
    .locals 0

    .line 11
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->enterDarkLuma:F

    return p0
.end method

.method public final getEnterLightLuma()F
    .locals 0

    .line 10
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAppearanceHysteresis;->enterLightLuma:F

    return p0
.end method
