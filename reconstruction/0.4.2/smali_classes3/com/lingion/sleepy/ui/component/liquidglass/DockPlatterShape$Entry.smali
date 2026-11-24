.class final Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;
.super Ljava/lang/Object;
.source "DockPlatterShape.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDockPlatterShape.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DockPlatterShape.kt\ncom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,68:1\n1#2:69\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001d\u0010\u000c\u001a\u0004\u0018\u00010\r8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0010\u0010\u0011\u001a\u0004\u0008\u000e\u0010\u000fR\u001d\u0010\u0012\u001a\u0004\u0018\u00010\u00138FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0016\u0010\u0011\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;",
        "",
        "key",
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;",
        "outline",
        "Landroidx/compose/ui/graphics/Outline;",
        "<init>",
        "(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;Landroidx/compose/ui/graphics/Outline;)V",
        "getKey",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;",
        "getOutline",
        "()Landroidx/compose/ui/graphics/Outline;",
        "exact",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
        "getExact",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
        "exact$delegate",
        "Lkotlin/Lazy;",
        "opticalProfile",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;",
        "getOpticalProfile",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;",
        "opticalProfile$delegate",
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


# instance fields
.field private final exact$delegate:Lkotlin/Lazy;

.field private final key:Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

.field private final opticalProfile$delegate:Lkotlin/Lazy;

.field private final outline:Landroidx/compose/ui/graphics/Outline;


# direct methods
.method public static synthetic $r8$lambda$4c5vVQOWfTzOEAAm9bCtmt8u54U(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;
    .locals 0

    invoke-static {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->opticalProfile_delegate$lambda$0$0$1(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;Landroidx/compose/ui/graphics/Outline;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outline"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->key:Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

    iput-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->outline:Landroidx/compose/ui/graphics/Outline;

    .line 22
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry$$ExternalSyntheticLambda0;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->exact$delegate:Lkotlin/Lazy;

    .line 25
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry$$ExternalSyntheticLambda1;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->opticalProfile$delegate:Lkotlin/Lazy;

    return-void
.end method

.method static final exact_delegate$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;
    .locals 2

    .line 23
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->outline:Landroidx/compose/ui/graphics/Outline;

    instance-of v0, p0, Landroidx/compose/ui/graphics/Outline$Generic;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/compose/ui/graphics/Outline$Generic;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/Outline$Generic;->getPath()Landroidx/compose/ui/graphics/Path;

    move-result-object p0

    if-eqz p0, :cond_1

    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;

    invoke-virtual {v0, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;->fromPath(Landroidx/compose/ui/graphics/Path;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v1
.end method

.method static final opticalProfile_delegate$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;
    .locals 10

    .line 26
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->outline:Landroidx/compose/ui/graphics/Outline;

    instance-of v1, v0, Landroidx/compose/ui/graphics/Outline$Generic;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroidx/compose/ui/graphics/Outline$Generic;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Outline$Generic;->getPath()Landroidx/compose/ui/graphics/Path;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 27
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v3

    const/4 v7, 0x2

    const/4 v8, 0x0

    const-wide/16 v5, 0x0

    .line 28
    invoke-static/range {v3 .. v8}, Landroidx/compose/ui/graphics/Path;->addPath-Uv8p0NA$default(Landroidx/compose/ui/graphics/Path;Landroidx/compose/ui/graphics/Path;JILjava/lang/Object;)V

    const/4 v0, 0x1

    .line 29
    invoke-static {v2, v0, v2}, Landroidx/compose/ui/graphics/Matrix;->constructor-impl$default([FILkotlin/jvm/internal/DefaultConstructorMarker;)[F

    move-result-object v4

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->key:Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->getDensity()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float v5, v1, v0

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->key:Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;->getDensity()F

    move-result v0

    div-float v6, v1, v0

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Landroidx/compose/ui/graphics/Matrix;->scale-impl$default([FFFFILjava/lang/Object;)V

    invoke-interface {v3, v4}, Landroidx/compose/ui/graphics/Path;->transform-58bKbWc([F)V

    .line 31
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;

    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry$$ExternalSyntheticLambda2;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;)V

    invoke-direct {v0, v3, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;-><init>(Landroidx/compose/ui/graphics/Path;Lkotlin/jvm/functions/Function0;)V

    return-object v0

    :cond_1
    return-object v2
.end method

.method private static final opticalProfile_delegate$lambda$0$0$1(Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->getExact()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getExact()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->exact$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    return-object p0
.end method

.method public final getKey()Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->key:Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Key;

    return-object p0
.end method

.method public final getOpticalProfile()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->opticalProfile$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;

    return-object p0
.end method

.method public final getOutline()Landroidx/compose/ui/graphics/Outline;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockPlatterShape$Entry;->outline:Landroidx/compose/ui/graphics/Outline;

    return-object p0
.end method
