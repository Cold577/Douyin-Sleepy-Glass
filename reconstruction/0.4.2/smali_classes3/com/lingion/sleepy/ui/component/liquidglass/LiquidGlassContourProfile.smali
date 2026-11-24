.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;
.super Ljava/lang/Object;
.source "LiquidGlassGeometry.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0010\u0010\r\u001a\u00020\u0003H\u00c6\u0003\u00a2\u0006\u0004\u0008\u000e\u0010\tJ\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J$\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001\u00a2\u0006\u0004\u0008\u0011\u0010\u0012J\u0014\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0016\u001a\u00020\u0017H\u00d6\u0081\u0004J\n\u0010\u0018\u001a\u00020\u0019H\u00d6\u0081\u0004R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\n\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00ca\u0001\u000c\u0008\u001b\u0012\u0008\u0008\u001c\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;",
        "",
        "center",
        "Landroidx/compose/ui/geometry/Offset;",
        "radii",
        "",
        "<init>",
        "(J[FLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getCenter-F1C5BW0",
        "()J",
        "J",
        "getRadii",
        "()[F",
        "component1",
        "component1-F1C5BW0",
        "component2",
        "copy",
        "copy-3MmeM6k",
        "(J[F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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
.field private final center:J

.field private final radii:[F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(J[F)V
    .locals 1

    const-string v0, "radii"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->center:J

    iput-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->radii:[F

    return-void
.end method

.method public synthetic constructor <init>(J[FLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;-><init>(J[F)V

    return-void
.end method

.method public static synthetic copy-3MmeM6k$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;J[FILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->center:J

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    iget-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->radii:[F

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->copy-3MmeM6k(J[F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1-F1C5BW0()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->center:J

    return-wide v0
.end method

.method public final component2()[F
    .locals 0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->radii:[F

    return-object p0
.end method

.method public final copy-3MmeM6k(J[F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;
    .locals 1

    const-string p0, "radii"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;-><init>(J[FLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->center:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->center:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/geometry/Offset;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->radii:[F

    iget-object p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->radii:[F

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getCenter-F1C5BW0()J
    .locals 2

    .line 270
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->center:J

    return-wide v0
.end method

.method public final getRadii()[F
    .locals 0

    .line 270
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->radii:[F

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->center:J

    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->hashCode-impl(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->radii:[F

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->center:J

    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->toString-impl(J)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->radii:[F

    invoke-static {p0}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "LiquidGlassContourProfile(center="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", radii="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
