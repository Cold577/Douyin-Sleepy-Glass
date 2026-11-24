.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;
.super Ljava/lang/Object;
.source "LiquidGlassStyle.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J;\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0019\u001a\u00020\u001aH\u00d6\u0081\u0004J\n\u0010\u001b\u001a\u00020\u001cH\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000bR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000b\u00ca\u0001\u000c\u0008\u001e\u0012\u0008\u0008\u001f\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;",
        "",
        "startDp",
        "",
        "endDp",
        "featherDp",
        "blurDp",
        "blend",
        "<init>",
        "(DDDDD)V",
        "getStartDp",
        "()D",
        "getEndDp",
        "getFeatherDp",
        "getBlurDp",
        "getBlend",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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

.field private final blurDp:D

.field private final endDp:D

.field private final featherDp:D

.field private final startDp:D


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(DDDDD)V
    .locals 0

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->startDp:D

    .line 129
    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->endDp:D

    .line 130
    iput-wide p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->featherDp:D

    .line 131
    iput-wide p7, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blurDp:D

    .line 132
    iput-wide p9, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blend:D

    return-void
.end method

.method public synthetic constructor <init>(DDDDDILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 13

    and-int/lit8 v0, p11, 0x10

    if-eqz v0, :cond_0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    move-wide v11, v0

    goto :goto_0

    :cond_0
    move-wide/from16 v11, p9

    :goto_0
    move-object v2, p0

    move-wide v3, p1

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    .line 127
    invoke-direct/range {v2 .. v12}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;-><init>(DDDDD)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;DDDDDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;
    .locals 11

    and-int/lit8 v0, p11, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->startDp:D

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p11, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->endDp:D

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p11, 0x4

    if-eqz p1, :cond_2

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->featherDp:D

    move-wide v5, p1

    goto :goto_0

    :cond_2
    move-wide/from16 v5, p5

    :goto_0
    and-int/lit8 p1, p11, 0x8

    if-eqz p1, :cond_3

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blurDp:D

    move-wide v7, p1

    goto :goto_1

    :cond_3
    move-wide/from16 v7, p7

    :goto_1
    and-int/lit8 p1, p11, 0x10

    if-eqz p1, :cond_4

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blend:D

    move-wide v9, p1

    goto :goto_2

    :cond_4
    move-wide/from16 v9, p9

    :goto_2
    move-object v0, p0

    invoke-virtual/range {v0 .. v10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->copy(DDDDD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->startDp:D

    return-wide v0
.end method

.method public final component2()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->endDp:D

    return-wide v0
.end method

.method public final component3()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->featherDp:D

    return-wide v0
.end method

.method public final component4()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blurDp:D

    return-wide v0
.end method

.method public final component5()D
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blend:D

    return-wide v0
.end method

.method public final copy(DDDDD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;
    .locals 0

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;

    invoke-direct/range {p0 .. p10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;-><init>(DDDDD)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->startDp:D

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->startDp:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->endDp:D

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->endDp:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->featherDp:D

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->featherDp:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blurDp:D

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blurDp:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blend:D

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blend:D

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    if-eqz p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBlend()D
    .locals 2

    .line 132
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blend:D

    return-wide v0
.end method

.method public final getBlurDp()D
    .locals 2

    .line 131
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blurDp:D

    return-wide v0
.end method

.method public final getEndDp()D
    .locals 2

    .line 129
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->endDp:D

    return-wide v0
.end method

.method public final getFeatherDp()D
    .locals 2

    .line 130
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->featherDp:D

    return-wide v0
.end method

.method public final getStartDp()D
    .locals 2

    .line 128
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->startDp:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->startDp:D

    invoke-static {v0, v1}, Ljava/lang/Double;->hashCode(D)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->endDp:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->featherDp:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blurDp:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blend:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 11

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->startDp:D

    iget-wide v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->endDp:D

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->featherDp:D

    iget-wide v6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blurDp:D

    iget-wide v8, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->blend:D

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v10, "LiquidGlassFrostBand(startDp="

    invoke-direct {p0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", endDp="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", featherDp="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", blurDp="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", blend="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
