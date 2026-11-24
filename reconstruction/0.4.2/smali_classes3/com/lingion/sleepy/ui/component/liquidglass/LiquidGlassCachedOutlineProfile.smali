.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;
.super Ljava/lang/Object;
.source "LiquidGlassOutlineProfile.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u001a\u0010\u0011\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u0012\u001a\u00020\u00032\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0006R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0016\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u000b\u001a\u00020\u000c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000f\u0010\u0010\u001a\u0004\u0008\r\u0010\u000e\u00ca\u0001\u000c\u0008\u0015\u0012\u0008\u0008\u0016\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;",
        "",
        "path",
        "Landroidx/compose/ui/graphics/Path;",
        "exactContour",
        "Lkotlin/Function0;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
        "<init>",
        "(Landroidx/compose/ui/graphics/Path;Lkotlin/jvm/functions/Function0;)V",
        "getPath",
        "()Landroidx/compose/ui/graphics/Path;",
        "profile",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;",
        "getProfile",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;",
        "profile$delegate",
        "Lkotlin/Lazy;",
        "matchingProfile",
        "outline",
        "contour",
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
.field public static final $stable:I


# instance fields
.field private final exactContour:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
            ">;"
        }
    .end annotation
.end field

.field private final path:Landroidx/compose/ui/graphics/Path;

.field private final profile$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/ui/graphics/Path;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/Path;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
            ">;)V"
        }
    .end annotation

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "exactContour"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->path:Landroidx/compose/ui/graphics/Path;

    .line 8
    iput-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->exactContour:Lkotlin/jvm/functions/Function0;

    .line 10
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile$$ExternalSyntheticLambda0;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->profile$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private final getProfile()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->profile$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    return-object p0
.end method

.method static final profile_delegate$lambda$0(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->path:Landroidx/compose/ui/graphics/Path;

    invoke-static {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassContourProfile(Landroidx/compose/ui/graphics/Path;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getPath()Landroidx/compose/ui/graphics/Path;
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->path:Landroidx/compose/ui/graphics/Path;

    return-object p0
.end method

.method public final matchingProfile(Landroidx/compose/ui/graphics/Path;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;
    .locals 1

    const-string v0, "outline"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->path:Landroidx/compose/ui/graphics/Path;

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->exactContour:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    if-ne p2, p1, :cond_0

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->getProfile()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
