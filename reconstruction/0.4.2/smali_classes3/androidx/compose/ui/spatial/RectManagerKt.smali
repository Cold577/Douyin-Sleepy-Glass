.class public final Landroidx/compose/ui/spatial/RectManagerKt;
.super Ljava/lang/Object;
.source "RectManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRectManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RectManager.kt\nandroidx/compose/ui/spatial/RectManagerKt\n*L\n1#1,768:1\n741#1:769\n741#1:770\n741#1:771\n741#1:772\n741#1:773\n741#1:774\n741#1:775\n741#1:776\n741#1:777\n741#1:778\n741#1:779\n741#1:780\n741#1:781\n*S KotlinDebug\n*F\n+ 1 RectManager.kt\nandroidx/compose/ui/spatial/RectManagerKt\n*L\n713#1:769\n714#1:770\n715#1:771\n716#1:772\n717#1:773\n718#1:774\n719#1:775\n720#1:776\n721#1:777\n725#1:778\n726#1:779\n727#1:780\n728#1:781\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u001a\u0013\u0010\u0005\u001a\u00020\u0006*\u00020\u0007H\u0002\u00a2\u0006\u0004\u0008\u0008\u0010\t\u001a\r\u0010\u0011\u001a\u00020\u0006*\u00020\u0001H\u0080\u0008\"\u0018\u0010\u0000\u001a\u00020\u0001*\u00020\u00028BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0003\u0010\u0004\"\u001f\u0010\n\u001a\u00020\u0001*\u00020\u00068\u00c2\u0002X\u0082\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\n\u0010\r\"\u001f\u0010\u000e\u001a\u00020\u0001*\u00020\u00068\u00c2\u0002X\u0082\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u000f\u0010\u000c\u001a\u0004\u0008\u0010\u0010\r\u00a8\u0006\u0012"
    }
    d2 = {
        "isSet",
        "",
        "Landroidx/compose/ui/unit/IntOffset;",
        "isSet--gyyYBs",
        "(J)Z",
        "analyzeComponents",
        "",
        "Landroidx/compose/ui/graphics/Matrix;",
        "analyzeComponents-58bKbWc",
        "([F)I",
        "isIdentity",
        "isIdentity$annotations",
        "(I)V",
        "(I)Z",
        "hasNonTranslationComponents",
        "getHasNonTranslationComponents$annotations",
        "getHasNonTranslationComponents",
        "toInt",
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
.method public static final synthetic access$analyzeComponents-58bKbWc([F)I
    .locals 0

    .line 1
    invoke-static {p0}, Landroidx/compose/ui/spatial/RectManagerKt;->analyzeComponents-58bKbWc([F)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$isSet--gyyYBs(J)Z
    .locals 0

    .line 1
    invoke-static {p0, p1}, Landroidx/compose/ui/spatial/RectManagerKt;->isSet--gyyYBs(J)Z

    move-result p0

    return p0
.end method

.method private static final analyzeComponents-58bKbWc([F)I
    .locals 7

    .line 709
    array-length v0, p0

    const/16 v1, 0x10

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 713
    :cond_0
    aget v0, p0, v2

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    const/4 v3, 0x1

    if-nez v0, :cond_1

    move v0, v3

    goto :goto_0

    :cond_1
    move v0, v2

    .line 714
    :goto_0
    aget v4, p0, v3

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2

    move v4, v3

    goto :goto_1

    :cond_2
    move v4, v2

    :goto_1
    and-int/2addr v0, v4

    const/4 v4, 0x2

    .line 715
    aget v4, p0, v4

    cmpg-float v4, v4, v5

    if-nez v4, :cond_3

    move v4, v3

    goto :goto_2

    :cond_3
    move v4, v2

    :goto_2
    and-int/2addr v0, v4

    const/4 v4, 0x4

    .line 716
    aget v4, p0, v4

    cmpg-float v4, v4, v5

    if-nez v4, :cond_4

    move v4, v3

    goto :goto_3

    :cond_4
    move v4, v2

    :goto_3
    and-int/2addr v0, v4

    const/4 v4, 0x5

    .line 717
    aget v4, p0, v4

    cmpg-float v4, v4, v1

    if-nez v4, :cond_5

    move v4, v3

    goto :goto_4

    :cond_5
    move v4, v2

    :goto_4
    and-int/2addr v0, v4

    const/4 v4, 0x6

    .line 718
    aget v4, p0, v4

    cmpg-float v4, v4, v5

    if-nez v4, :cond_6

    move v4, v3

    goto :goto_5

    :cond_6
    move v4, v2

    :goto_5
    and-int/2addr v0, v4

    const/16 v4, 0x8

    .line 719
    aget v4, p0, v4

    cmpg-float v4, v4, v5

    if-nez v4, :cond_7

    move v4, v3

    goto :goto_6

    :cond_7
    move v4, v2

    :goto_6
    and-int/2addr v0, v4

    const/16 v4, 0x9

    .line 720
    aget v4, p0, v4

    cmpg-float v4, v4, v5

    if-nez v4, :cond_8

    move v4, v3

    goto :goto_7

    :cond_8
    move v4, v2

    :goto_7
    and-int/2addr v0, v4

    const/16 v4, 0xa

    .line 721
    aget v4, p0, v4

    cmpg-float v4, v4, v1

    if-nez v4, :cond_9

    move v4, v3

    goto :goto_8

    :cond_9
    move v4, v2

    :goto_8
    and-int/2addr v0, v4

    const/16 v4, 0xc

    .line 725
    aget v4, p0, v4

    cmpg-float v4, v4, v5

    if-nez v4, :cond_a

    move v4, v3

    goto :goto_9

    :cond_a
    move v4, v2

    :goto_9
    const/16 v6, 0xd

    .line 726
    aget v6, p0, v6

    cmpg-float v6, v6, v5

    if-nez v6, :cond_b

    move v6, v3

    goto :goto_a

    :cond_b
    move v6, v2

    :goto_a
    and-int/2addr v4, v6

    const/16 v6, 0xe

    .line 727
    aget v6, p0, v6

    cmpg-float v5, v6, v5

    if-nez v5, :cond_c

    move v5, v3

    goto :goto_b

    :cond_c
    move v5, v2

    :goto_b
    and-int/2addr v4, v5

    const/16 v5, 0xf

    .line 728
    aget p0, p0, v5

    cmpg-float p0, p0, v1

    if-nez p0, :cond_d

    move v2, v3

    :cond_d
    and-int/2addr v4, v2

    shl-int/2addr v0, v3

    or-int/2addr v0, v4

    return v0
.end method

.method private static final getHasNonTranslationComponents(I)Z
    .locals 0

    and-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic getHasNonTranslationComponents$annotations(I)V
    .locals 0

    return-void
.end method

.method private static final isIdentity(I)Z
    .locals 1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic isIdentity$annotations(I)V
    .locals 0

    return-void
.end method

.method private static final isSet--gyyYBs(J)Z
    .locals 2

    .line 692
    sget-object v0, Landroidx/compose/ui/unit/IntOffset;->Companion:Landroidx/compose/ui/unit/IntOffset$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/unit/IntOffset$Companion;->getMax-nOcc-ac()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Landroidx/compose/ui/unit/IntOffset;->equals-impl0(JJ)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static final toInt(Z)I
    .locals 0

    return p0
.end method
