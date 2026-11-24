.class public final Landroidx/compose/foundation/style/StyleAnimationsKt;
.super Ljava/lang/Object;
.source "StyleAnimations.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u001a\u000e\u0010\u0000\u001a\u00020\u0001*\u0004\u0018\u00010\u0002H\u0001\u001a4\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062!\u0010\u0007\u001a\u001d\u0012\u0013\u0012\u00110\t\u00a2\u0006\u000c\u0008\n\u0012\u0008\u0008\u000b\u0012\u0004\u0008\u0008(\u000c\u0012\u0004\u0012\u00020\u00040\u0008H\u0082\u0008\u001a\u0015\u0010\r\u001a\u00020\u0001*\u00020\u00062\u0006\u0010\u000e\u001a\u00020\tH\u0082\u0008\u001a\u0015\u0010\u000f\u001a\u00020\u0006*\u00020\u00062\u0006\u0010\u000e\u001a\u00020\tH\u0082\u0008\u001a\r\u0010\u0010\u001a\u00020\u0006*\u00020\u0006H\u0080\u0008\u001a\r\u0010\u0011\u001a\u00020\t*\u00020\u0006H\u0080\u0008\u001a\u0018\u0010\u0012\u001a\u00020\u00062\u0006\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\tH\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "isNullOrEmpty",
        "",
        "Landroidx/compose/foundation/style/StyleAnimations;",
        "forEachBitOf",
        "",
        "flags",
        "",
        "block",
        "Lkotlin/Function1;",
        "",
        "Lkotlin/ParameterName;",
        "name",
        "value",
        "hasAnimationId",
        "id",
        "withId",
        "toPrimitivesSet",
        "toObjectsSet",
        "propertySetsToAnimationSet",
        "primitivesSet",
        "objectsSet",
        "foundation"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private static final forEachBitOf(JLkotlin/jvm/functions/Function1;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    .line 229
    invoke-static {p0, p1}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    .line 230
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v1, 0x1

    shl-long/2addr v1, v0

    xor-long/2addr p0, v1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static final hasAnimationId(JI)Z
    .locals 2

    const-wide/16 v0, 0x1

    shl-long/2addr v0, p2

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static final isNullOrEmpty(Landroidx/compose/foundation/style/StyleAnimations;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 224
    invoke-virtual {p0}, Landroidx/compose/foundation/style/StyleAnimations;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static final propertySetsToAnimationSet(JI)J
    .locals 2

    int-to-long v0, p2

    const/16 p2, 0x32

    shl-long/2addr v0, p2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static final toObjectsSet(J)I
    .locals 1

    const/16 v0, 0x32

    shr-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method public static final toPrimitivesSet(J)J
    .locals 2

    const-wide v0, 0x7ffffffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method private static final withId(JI)J
    .locals 2

    const-wide/16 v0, 0x1

    shl-long/2addr v0, p2

    or-long/2addr p0, v0

    return-wide p0
.end method
