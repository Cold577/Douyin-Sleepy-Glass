.class public final Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;
.super Ljava/lang/Object;
.source "LiquidGlassStyle.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0018\u001a\u00020\u0019H\u00d6\u0081\u0004J\n\u0010\u001a\u001a\u00020\u001bH\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000b\u00ca\u0001\u000c\u0008\u001d\u0012\u0008\u0008\u001e\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;",
        "",
        "linearIntercept",
        "",
        "linearGain",
        "transition",
        "Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;",
        "blend",
        "<init>",
        "(DDLcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;D)V",
        "getLinearIntercept",
        "()D",
        "getLinearGain",
        "getTransition",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;",
        "getBlend",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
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
.field public static final $stable:I


# instance fields
.field private final blend:D

.field private final linearGain:D

.field private final linearIntercept:D

.field private final transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(DDLcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;D)V
    .locals 6

    const-string/jumbo v0, "transition"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearIntercept:D

    .line 23
    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearGain:D

    .line 24
    iput-object p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    .line 25
    iput-wide p6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->blend:D

    .line 28
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double p0, v0, v2

    const-string p5, "Failed requirement."

    if-gtz p0, :cond_2

    const-wide/16 v0, 0x0

    cmpg-double p0, v0, p1

    if-gtz p0, :cond_2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpg-double p0, p1, v4

    if-gtz p0, :cond_2

    .line 29
    invoke-static {p3, p4}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    cmpg-double p0, p0, v2

    if-gtz p0, :cond_1

    cmpg-double p0, v0, p3

    if-gtz p0, :cond_1

    const-wide/high16 p0, 0x4020000000000000L    # 8.0

    cmpg-double p0, p3, p0

    if-gtz p0, :cond_1

    .line 30
    invoke-static {p6, p7}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    cmpg-double p0, p0, v2

    if-gtz p0, :cond_0

    cmpg-double p0, v0, p6

    if-gtz p0, :cond_0

    cmpg-double p0, p6, v4

    if-gtz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 29
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 28
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public synthetic constructor <init>(DDLcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;DILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 10

    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    move-wide v8, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v8, p6

    :goto_0
    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    .line 21
    invoke-direct/range {v2 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;-><init>(DDLcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;D)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;DDLcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;DILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;
    .locals 8

    and-int/lit8 v0, p8, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearIntercept:D

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p8, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearGain:D

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p8, 0x4

    if-eqz p1, :cond_2

    iget-object p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    :cond_2
    move-object v5, p5

    and-int/lit8 p1, p8, 0x8

    if-eqz p1, :cond_3

    iget-wide p6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->blend:D

    :cond_3
    move-object v0, p0

    move-wide v6, p6

    invoke-virtual/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->copy(DDLcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;D)Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearIntercept:D

    return-wide v0
.end method

.method public final component2()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearGain:D

    return-wide v0
.end method

.method public final component3()Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;
    .locals 0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    return-object p0
.end method

.method public final component4()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->blend:D

    return-wide v0
.end method

.method public final copy(DDLcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;D)Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;
    .locals 8

    const-string/jumbo p0, "transition"

    invoke-static {p5, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move-wide v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;-><init>(DDLcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;D)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearIntercept:D

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearIntercept:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearGain:D

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearGain:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    iget-object v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->blend:D

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->blend:D

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    if-eqz p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getBlend()D
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->blend:D

    return-wide v0
.end method

.method public final getLinearGain()D
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearGain:D

    return-wide v0
.end method

.method public final getLinearIntercept()D
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearIntercept:D

    return-wide v0
.end method

.method public final getTransition()Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearIntercept:D

    invoke-static {v0, v1}, Ljava/lang/Double;->hashCode(D)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearGain:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->blend:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearIntercept:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->linearGain:D

    iget-object v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->transition:Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    iget-wide v5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->blend:D

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v7, "DockDarkLowToneResponse(linearIntercept="

    invoke-direct {p0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", linearGain="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", transition="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", blend="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
