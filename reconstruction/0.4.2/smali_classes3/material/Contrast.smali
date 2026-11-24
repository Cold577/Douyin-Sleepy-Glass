.class public final Lmaterial/Contrast;
.super Ljava/lang/Object;
.source "Contrast.java"


# static fields
.field private static final CONTRAST_RATIO_EPSILON:D = 0.04

.field private static final LUMINANCE_GAMUT_MAP_TOLERANCE:D = 0.4

.field public static final RATIO_30:D = 3.0

.field public static final RATIO_45:D = 4.5

.field public static final RATIO_70:D = 7.0

.field public static final RATIO_MAX:D = 21.0

.field public static final RATIO_MIN:D = 1.0


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static darker(DD)D
    .locals 11

    const-wide/16 v0, 0x0

    cmpg-double v2, p0, v0

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    if-ltz v2, :cond_1

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    cmpl-double v2, p0, v5

    if-gtz v2, :cond_1

    .line 127
    invoke-static {p0, p1}, Lmaterial/ColorUtils;->yFromLstar(D)D

    move-result-wide p0

    const-wide/high16 v7, 0x4014000000000000L    # 5.0

    add-double v9, p0, v7

    div-double/2addr v9, p2

    sub-double/2addr v9, v7

    cmpg-double v2, v9, v0

    if-ltz v2, :cond_1

    cmpl-double v2, v9, v5

    if-gtz v2, :cond_1

    .line 132
    invoke-static {p0, p1, v9, v10}, Lmaterial/Contrast;->ratioOfYs(DD)D

    move-result-wide p0

    sub-double v7, p0, p2

    .line 133
    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double p0, p0, p2

    if-gez p0, :cond_0

    const-wide p0, 0x3fa47ae147ae147bL    # 0.04

    cmpl-double p0, v7, p0

    if-lez p0, :cond_0

    return-wide v3

    .line 139
    :cond_0
    invoke-static {v9, v10}, Lmaterial/ColorUtils;->lstarFromY(D)D

    move-result-wide p0

    const-wide p2, 0x3fd999999999999aL    # 0.4

    sub-double/2addr p0, p2

    cmpg-double p2, p0, v0

    if-ltz p2, :cond_1

    cmpl-double p2, p0, v5

    if-gtz p2, :cond_1

    return-wide p0

    :cond_1
    return-wide v3
.end method

.method public static darkerUnsafe(DD)D
    .locals 0

    .line 148
    invoke-static {p0, p1, p2, p3}, Lmaterial/Contrast;->darker(DD)D

    move-result-wide p0

    const-wide/16 p2, 0x0

    .line 149
    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method public static lighter(DD)D
    .locals 11

    const-wide/16 v0, 0x0

    cmpg-double v2, p0, v0

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    if-ltz v2, :cond_1

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    cmpl-double v2, p0, v5

    if-gtz v2, :cond_1

    .line 98
    invoke-static {p0, p1}, Lmaterial/ColorUtils;->yFromLstar(D)D

    move-result-wide p0

    const-wide/high16 v7, 0x4014000000000000L    # 5.0

    add-double v9, p0, v7

    mul-double/2addr v9, p2

    sub-double/2addr v9, v7

    cmpg-double v2, v9, v0

    if-ltz v2, :cond_1

    cmpl-double v2, v9, v5

    if-gtz v2, :cond_1

    .line 103
    invoke-static {v9, v10, p0, p1}, Lmaterial/Contrast;->ratioOfYs(DD)D

    move-result-wide p0

    sub-double v7, p0, p2

    .line 104
    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double p0, p0, p2

    if-gez p0, :cond_0

    const-wide p0, 0x3fa47ae147ae147bL    # 0.04

    cmpl-double p0, v7, p0

    if-lez p0, :cond_0

    return-wide v3

    .line 109
    :cond_0
    invoke-static {v9, v10}, Lmaterial/ColorUtils;->lstarFromY(D)D

    move-result-wide p0

    const-wide p2, 0x3fd999999999999aL    # 0.4

    add-double/2addr p0, p2

    cmpg-double p2, p0, v0

    if-ltz p2, :cond_1

    cmpl-double p2, p0, v5

    if-gtz p2, :cond_1

    return-wide p0

    :cond_1
    return-wide v3
.end method

.method public static lighterUnsafe(DD)D
    .locals 0

    .line 118
    invoke-static {p0, p1, p2, p3}, Lmaterial/Contrast;->lighter(DD)D

    move-result-wide p0

    const-wide/16 p2, 0x0

    cmpg-double p2, p0, p2

    if-gez p2, :cond_0

    const-wide/high16 p0, 0x4059000000000000L    # 100.0

    :cond_0
    return-wide p0
.end method

.method public static ratioOfTones(DD)D
    .locals 0

    .line 90
    invoke-static {p0, p1}, Lmaterial/ColorUtils;->yFromLstar(D)D

    move-result-wide p0

    invoke-static {p2, p3}, Lmaterial/ColorUtils;->yFromLstar(D)D

    move-result-wide p2

    invoke-static {p0, p1, p2, p3}, Lmaterial/Contrast;->ratioOfYs(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method public static ratioOfYs(DD)D
    .locals 3

    .line 84
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    cmpl-double v2, v0, p2

    if-eqz v2, :cond_0

    move-wide p0, p2

    :cond_0
    const-wide/high16 p2, 0x4014000000000000L    # 5.0

    add-double/2addr v0, p2

    add-double/2addr p0, p2

    div-double/2addr v0, p0

    return-wide v0
.end method
