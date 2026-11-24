.class public final Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;
.super Ljava/lang/Object;
.source "LiquidGlassPhysics.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u001b\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0010\u001a\u00020\u0011H\u00d6\u0081\u0004J\n\u0010\u0012\u001a\u00020\u0013H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008\u00ca\u0001\u000c\u0008\u0016\u0012\u0008\u0008\u0017\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;",
        "",
        "distance",
        "",
        "velocity",
        "<init>",
        "(DD)V",
        "getDistance",
        "()D",
        "getVelocity",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "Companion",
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

.field public static final Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance$Companion;

.field private static final Default:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;


# instance fields
.field private final distance:D

.field private final velocity:D


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance$Companion;

    .line 76
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;-><init>(DDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v2, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->Default:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    const/4 v5, 0x3

    const/4 v6, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;-><init>(DDILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(DD)V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->distance:D

    .line 73
    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->velocity:D

    return-void
.end method

.method public synthetic constructor <init>(DDILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 2

    and-int/lit8 p6, p5, 0x1

    const-wide v0, 0x3f50624dd2f1a9fcL    # 0.001

    if-eqz p6, :cond_0

    move-wide p1, v0

    :cond_0
    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_1

    move-wide p3, v0

    .line 71
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;-><init>(DD)V

    return-void
.end method

.method public static final synthetic access$getDefault$cp()Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;
    .locals 1

    .line 71
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->Default:Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    return-object v0
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;DDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->distance:D

    :cond_0
    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_1

    iget-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->velocity:D

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->copy(DD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->distance:D

    return-wide v0
.end method

.method public final component2()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->velocity:D

    return-wide v0
.end method

.method public final copy(DD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;
    .locals 0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;-><init>(DD)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->distance:D

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->distance:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->velocity:D

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->velocity:D

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getDistance()D
    .locals 2

    .line 72
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->distance:D

    return-wide v0
.end method

.method public final getVelocity()D
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->velocity:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->distance:D

    invoke-static {v0, v1}, Ljava/lang/Double;->hashCode(D)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->velocity:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->distance:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringTolerance;->velocity:D

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "SpringTolerance(distance="

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", velocity="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
