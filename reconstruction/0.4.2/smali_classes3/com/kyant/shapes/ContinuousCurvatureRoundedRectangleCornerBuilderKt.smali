.class public final Lcom/kyant/shapes/ContinuousCurvatureRoundedRectangleCornerBuilderKt;
.super Ljava/lang/Object;
.source "ContinuousCurvatureRoundedRectangleCornerBuilder.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u000c\u001a(\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0002\u001a \u0010\u0006\u001a\u00020\u00012\u0006\u0010\u0007\u001a\u00020\u00012\u0006\u0010\u0008\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\u0001H\u0002\"\u000e\u0010\n\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u000b\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u000c\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "solveCubicSingle",
        "",
        "a",
        "b",
        "c",
        "d",
        "solveDepressedQuarticSingle",
        "p",
        "q",
        "r",
        "SQRT_2",
        "FRAC_PI_4",
        "FRAC_1_SQRT_2",
        "Shapes:shapes"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final FRAC_1_SQRT_2:D = 0.7071067811865476

.field private static final FRAC_PI_4:D = 0.7853981633974483

.field private static final SQRT_2:D = 1.4142135623730951


# direct methods
.method public static final synthetic access$solveCubicSingle(DDDD)D
    .locals 0

    .line 1
    invoke-static/range {p0 .. p7}, Lcom/kyant/shapes/ContinuousCurvatureRoundedRectangleCornerBuilderKt;->solveCubicSingle(DDDD)D

    move-result-wide p0

    return-wide p0
.end method

.method public static final synthetic access$solveDepressedQuarticSingle(DDD)D
    .locals 0

    .line 1
    invoke-static/range {p0 .. p5}, Lcom/kyant/shapes/ContinuousCurvatureRoundedRectangleCornerBuilderKt;->solveDepressedQuarticSingle(DDD)D

    move-result-wide p0

    return-wide p0
.end method

.method private static final solveCubicSingle(DDDD)D
    .locals 14

    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    mul-double v2, p4, v0

    div-double/2addr v2, p0

    mul-double v4, p2, p2

    mul-double v6, p0, p0

    div-double/2addr v4, v6

    sub-double/2addr v2, v4

    div-double/2addr v2, v0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v8, p2, v4

    mul-double v8, v8, p2

    mul-double v8, v8, p2

    mul-double v10, v6, p0

    div-double/2addr v8, v10

    const-wide/high16 v10, 0x4022000000000000L    # 9.0

    mul-double v10, v10, p2

    mul-double v10, v10, p4

    div-double/2addr v10, v6

    sub-double/2addr v8, v10

    const-wide/high16 v6, 0x403b000000000000L    # 27.0

    mul-double v10, p6, v6

    div-double/2addr v10, p0

    add-double/2addr v8, v10

    div-double/2addr v8, v6

    mul-double v10, v8, v8

    const-wide/high16 v12, 0x4010000000000000L    # 4.0

    div-double/2addr v10, v12

    mul-double v12, v2, v2

    mul-double/2addr v12, v2

    div-double/2addr v12, v6

    add-double/2addr v10, v12

    .line 154
    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    neg-double v6, v8

    div-double/2addr v6, v4

    add-double v4, v6, v2

    .line 155
    invoke-static {v4, v5}, Ljava/lang/Math;->cbrt(D)D

    move-result-wide v4

    sub-double/2addr v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->cbrt(D)D

    move-result-wide v2

    add-double/2addr v4, v2

    mul-double/2addr p0, v0

    div-double p0, p2, p0

    sub-double/2addr v4, p0

    return-wide v4
.end method

.method private static final solveDepressedQuarticSingle(DDD)D
    .locals 18

    move-wide/from16 v0, p0

    move-wide/from16 v2, p4

    neg-double v4, v0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    neg-double v8, v2

    mul-double/2addr v2, v0

    div-double/2addr v2, v6

    mul-double v10, p2, p2

    const-wide/high16 v12, 0x4020000000000000L    # 8.0

    div-double/2addr v10, v12

    sub-double/2addr v2, v10

    const-wide/high16 v10, 0x4008000000000000L    # 3.0

    mul-double v12, v8, v10

    mul-double v14, v4, v4

    sub-double/2addr v12, v14

    div-double/2addr v12, v10

    mul-double v14, v4, v6

    mul-double/2addr v14, v4

    mul-double/2addr v14, v4

    const-wide/high16 v16, 0x4022000000000000L    # 9.0

    mul-double v16, v16, v4

    mul-double v16, v16, v8

    sub-double v14, v14, v16

    const-wide/high16 v8, 0x403b000000000000L    # 27.0

    mul-double/2addr v2, v8

    add-double/2addr v14, v2

    div-double/2addr v14, v8

    neg-double v2, v12

    mul-double v16, v2, v12

    mul-double v16, v16, v12

    div-double v16, v16, v8

    .line 164
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    neg-double v12, v14

    mul-double/2addr v8, v6

    div-double/2addr v12, v8

    .line 165
    invoke-static {v12, v13}, Ljava/lang/Math;->acos(D)D

    move-result-wide v8

    div-double/2addr v2, v10

    .line 166
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    mul-double/2addr v2, v6

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double/2addr v2, v8

    div-double/2addr v4, v10

    sub-double/2addr v2, v4

    mul-double v4, v2, v6

    sub-double/2addr v4, v0

    .line 168
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    mul-double v4, v0, v0

    mul-double v8, v0, v6

    div-double v8, p2, v8

    add-double/2addr v2, v8

    const-wide/high16 v8, 0x4010000000000000L    # 4.0

    mul-double/2addr v2, v8

    sub-double/2addr v4, v2

    .line 169
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    sub-double/2addr v0, v2

    div-double/2addr v0, v6

    return-wide v0
.end method
