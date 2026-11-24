.class public final Landroidx/compose/ui/graphics/MeshGradientConfigKt;
.super Ljava/lang/Object;
.source "MeshGradientConfig.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMeshGradientConfig.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MeshGradientConfig.kt\nandroidx/compose/ui/graphics/MeshGradientConfigKt\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 5 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,223:1\n30#2:224\n30#2:239\n53#3,3:225\n60#3:229\n70#3:232\n60#3:235\n70#3:238\n53#3,3:240\n65#4:228\n69#4:231\n65#4:234\n69#4:237\n23#5:230\n23#5:233\n23#5:236\n*S KotlinDebug\n*F\n+ 1 MeshGradientConfig.kt\nandroidx/compose/ui/graphics/MeshGradientConfigKt\n*L\n210#1:224\n221#1:239\n210#1:225,3\n213#1:229\n214#1:232\n221#1:235\n221#1:238\n221#1:240,3\n213#1:228\n214#1:231\n221#1:234\n221#1:237\n213#1:230\n214#1:233\n221#1:236\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0007\u001a\u0019\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0002\u00a2\u0006\u0002\u0010\u0005\u001a#\u0010\u0006\u001a\u00020\u0007*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u0001H\u0002\u00a2\u0006\u0004\u0008\t\u0010\n\u001a\u001b\u0010\u000b\u001a\u00020\u000c*\u00020\u00012\u0006\u0010\r\u001a\u00020\u0001H\u0002\u00a2\u0006\u0004\u0008\u000e\u0010\u000f\u001a\u0013\u0010\u0010\u001a\u00020\u0001*\u00020\u0001H\u0002\u00a2\u0006\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0013"
    }
    d2 = {
        "getOffset",
        "Landroidx/compose/ui/geometry/Offset;",
        "",
        "index",
        "",
        "([FI)J",
        "setOffset",
        "",
        "offset",
        "setOffset-0AR0LA0",
        "([FIJ)V",
        "distanceFrom",
        "",
        "other",
        "distanceFrom-0a9Yr6o",
        "(JJ)F",
        "normalized",
        "normalized-k-4lQ0M",
        "(J)J",
        "ui"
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
.method public static final synthetic access$distanceFrom-0a9Yr6o(JJ)F
    .locals 0

    .line 1
    invoke-static {p0, p1, p2, p3}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->distanceFrom-0a9Yr6o(JJ)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getOffset([FI)J
    .locals 0

    .line 1
    invoke-static {p0, p1}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->getOffset([FI)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final synthetic access$normalized-k-4lQ0M(J)J
    .locals 0

    .line 1
    invoke-static {p0, p1}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->normalized-k-4lQ0M(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final synthetic access$setOffset-0AR0LA0([FIJ)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2, p3}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->setOffset-0AR0LA0([FIJ)V

    return-void
.end method

.method private static final distanceFrom-0a9Yr6o(JJ)F
    .locals 0

    .line 217
    invoke-static {p0, p1, p2, p3}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Landroidx/compose/ui/geometry/Offset;->getDistance-impl(J)F

    move-result p0

    return p0
.end method

.method private static final getOffset([FI)J
    .locals 4

    .line 210
    aget v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    aget p0, p0, p1

    .line 225
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v0, p1

    .line 226
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    or-long/2addr v0, p0

    .line 224
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide p0

    return-wide p0
.end method

.method private static final normalized-k-4lQ0M(J)J
    .locals 7

    .line 220
    invoke-static {p0, p1}, Landroidx/compose/ui/geometry/Offset;->getDistance-impl(J)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-nez v1, :cond_0

    .line 221
    sget-object p0, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide p0

    return-wide p0

    :cond_0
    const/16 v1, 0x20

    shr-long v2, p0, v1

    long-to-int v2, v2

    .line 236
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    div-float/2addr v2, v0

    const-wide v3, 0xffffffffL

    and-long/2addr p0, v3

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    div-float/2addr p0, v0

    .line 240
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v5, p1

    .line 241
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long p0, p0

    shl-long/2addr v5, v1

    and-long/2addr p0, v3

    or-long/2addr v5, p0

    .line 239
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide p0

    return-wide p0
.end method

.method private static final setOffset-0AR0LA0([FIJ)V
    .locals 2

    const/16 v0, 0x20

    shr-long v0, p2, v0

    long-to-int v0, v0

    .line 230
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 228
    aput v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    const-wide v0, 0xffffffffL

    and-long/2addr p2, v0

    long-to-int p2, p2

    .line 233
    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    .line 231
    aput p2, p0, p1

    return-void
.end method
