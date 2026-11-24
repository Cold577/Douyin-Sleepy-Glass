.class public final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;
.super Ljava/lang/Object;
.source "BackdropAwareForeground.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0018\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0010\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003\u00a2\u0006\u0004\u0008\u0014\u0010\u000cJ\u0010\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003\u00a2\u0006\u0004\u0008\u0016\u0010\u000cJ\t\u0010\u0017\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0006H\u00c6\u0003J\u0010\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003\u00a2\u0006\u0004\u0008\u001a\u0010\u000cJB\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003H\u00c6\u0001\u00a2\u0006\u0004\u0008\u001c\u0010\u001dJ\u0014\u0010\u001e\u001a\u00020\u001f2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010!\u001a\u00020\"H\u00d6\u0081\u0004J\n\u0010#\u001a\u00020$H\u00d6\u0081\u0004R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0013\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u0012\u0010\u000c\u00ca\u0001\u0002\u0008&\u00a8\u0006%"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
        "",
        "lowBackground",
        "Landroidx/compose/ui/graphics/Color;",
        "highBackground",
        "lowerLuma",
        "",
        "upperLuma",
        "transparentBackground",
        "<init>",
        "(JJFFJLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getLowBackground-0d7_KjU",
        "()J",
        "J",
        "getHighBackground-0d7_KjU",
        "getLowerLuma",
        "()F",
        "getUpperLuma",
        "getTransparentBackground-0d7_KjU",
        "component1",
        "component1-0d7_KjU",
        "component2",
        "component2-0d7_KjU",
        "component3",
        "component4",
        "component5",
        "component5-0d7_KjU",
        "copy",
        "copy-is2D6_U",
        "(JJFFJ)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "SleepyDYYT:runtime",
        "Landroidx/compose/runtime/Immutable;"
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
.field private final highBackground:J

.field private final lowBackground:J

.field private final lowerLuma:F

.field private final transparentBackground:J

.field private final upperLuma:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(JJFFJ)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowBackground:J

    .line 40
    iput-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->highBackground:J

    .line 41
    iput p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowerLuma:F

    .line 42
    iput p6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->upperLuma:F

    .line 43
    iput-wide p7, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->transparentBackground:J

    .line 46
    invoke-static {p5}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float p0, p0, p1

    const-string p2, "Failed requirement."

    if-gtz p0, :cond_1

    invoke-static {p6}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_1

    const/4 p0, 0x0

    cmpl-float p0, p5, p0

    if-ltz p0, :cond_1

    cmpg-float p0, p5, p6

    if-gez p0, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    cmpg-float p1, p6, p0

    if-gtz p1, :cond_1

    .line 48
    invoke-static {p7, p8}, Landroidx/compose/ui/graphics/Color;->getAlpha-impl(J)F

    move-result p1

    cmpg-float p0, p1, p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 47
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public synthetic constructor <init>(JJFFJLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;-><init>(JJFFJ)V

    return-void
.end method

.method public static synthetic copy-is2D6_U$default(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;JJFFJILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;
    .locals 9

    and-int/lit8 v0, p9, 0x1

    if-eqz v0, :cond_0

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowBackground:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p9, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->highBackground:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p9, 0x4

    if-eqz p1, :cond_2

    iget p5, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowerLuma:F

    :cond_2
    move v5, p5

    and-int/lit8 p1, p9, 0x8

    if-eqz p1, :cond_3

    iget p6, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->upperLuma:F

    :cond_3
    move v6, p6

    and-int/lit8 p1, p9, 0x10

    if-eqz p1, :cond_4

    iget-wide p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->transparentBackground:J

    move-wide v7, p1

    goto :goto_0

    :cond_4
    move-wide/from16 v7, p7

    :goto_0
    move-object v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->copy-is2D6_U(JJFFJ)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1-0d7_KjU()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowBackground:J

    return-wide v0
.end method

.method public final component2-0d7_KjU()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->highBackground:J

    return-wide v0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowerLuma:F

    return p0
.end method

.method public final component4()F
    .locals 0

    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->upperLuma:F

    return p0
.end method

.method public final component5-0d7_KjU()J
    .locals 2

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->transparentBackground:J

    return-wide v0
.end method

.method public final copy-is2D6_U(JJFFJ)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;
    .locals 10

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    const/4 v9, 0x0

    move-wide v1, p1

    move-wide v3, p3

    move v5, p5

    move/from16 v6, p6

    move-wide/from16 v7, p7

    invoke-direct/range {v0 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;-><init>(JJFFJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowBackground:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowBackground:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->highBackground:J

    iget-wide v5, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->highBackground:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowerLuma:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowerLuma:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->upperLuma:F

    iget v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->upperLuma:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->transparentBackground:J

    iget-wide p0, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->transparentBackground:J

    invoke-static {v3, v4, p0, p1}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getHighBackground-0d7_KjU()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->highBackground:J

    return-wide v0
.end method

.method public final getLowBackground-0d7_KjU()J
    .locals 2

    .line 39
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowBackground:J

    return-wide v0
.end method

.method public final getLowerLuma()F
    .locals 0

    .line 41
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowerLuma:F

    return p0
.end method

.method public final getTransparentBackground-0d7_KjU()J
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->transparentBackground:J

    return-wide v0
.end method

.method public final getUpperLuma()F
    .locals 0

    .line 42
    iget p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->upperLuma:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowBackground:J

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/Color;->hashCode-impl(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->highBackground:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->hashCode-impl(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowerLuma:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->upperLuma:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->transparentBackground:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->hashCode-impl(J)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowBackground:J

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/Color;->toString-impl(J)Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->highBackground:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->toString-impl(J)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->lowerLuma:F

    iget v3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->upperLuma:F

    iget-wide v4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->transparentBackground:J

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/Color;->toString-impl(J)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "BackdropForegroundResponse(lowBackground="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", highBackground="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lowerLuma="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", upperLuma="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", transparentBackground="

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
