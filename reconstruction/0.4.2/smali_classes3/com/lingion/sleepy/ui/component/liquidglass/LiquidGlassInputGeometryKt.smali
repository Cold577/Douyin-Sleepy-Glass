.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometryKt;
.super Ljava/lang/Object;
.source "LiquidGlassInputGeometry.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassInputGeometry.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassInputGeometry.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometryKt\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 6 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 7 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 8 Size.kt\nandroidx/compose/ui/geometry/SizeKt\n*L\n1#1,47:1\n65#2:48\n69#2:51\n65#2:74\n69#2:77\n60#3:49\n70#3:52\n60#3:54\n70#3:57\n60#3:59\n70#3:62\n60#3:64\n70#3:67\n53#3,3:71\n60#3:75\n70#3:78\n53#3,3:80\n23#4:50\n23#4:55\n23#4:60\n23#4:65\n23#4:68\n23#4:76\n57#5:53\n61#5:56\n57#5:58\n61#5:61\n57#5:63\n61#5:66\n1#6:69\n30#7:70\n33#8:79\n*S KotlinDebug\n*F\n+ 1 LiquidGlassInputGeometry.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometryKt\n*L\n27#1:48\n27#1:51\n40#1:74\n40#1:77\n27#1:49\n27#1:52\n28#1:54\n28#1:57\n29#1:59\n29#1:62\n34#1:64\n35#1:67\n39#1:71,3\n40#1:75\n40#1:78\n43#1:80,3\n27#1:50\n28#1:55\n29#1:60\n34#1:65\n35#1:68\n40#1:76\n28#1:53\n28#1:56\n29#1:58\n29#1:61\n34#1:63\n35#1:66\n39#1:70\n43#1:79\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0004\u001a3\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0007H\u0000\u00a2\u0006\u0004\u0008\t\u0010\n\u00a8\u0006\u000b"
    }
    d2 = {
        "liquidGlassInputGeometry",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;",
        "effectOriginPx",
        "Landroidx/compose/ui/geometry/Offset;",
        "captureSizePx",
        "Landroidx/compose/ui/geometry/Size;",
        "paddingPx",
        "",
        "allocationPaddingPx",
        "liquidGlassInputGeometry-fk0IrS8",
        "(JJFLjava/lang/Float;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;",
        "SleepyDYYT:runtime"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final liquidGlassInputGeometry-fk0IrS8(JJFLjava/lang/Float;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;
    .locals 18

    move-wide/from16 v0, p0

    const/16 v2, 0x20

    shr-long v3, v0, v2

    long-to-int v3, v3

    .line 50
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    .line 27
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v3, v3, v4

    const-string v5, "Failed requirement."

    if-gtz v3, :cond_6

    const-wide v6, 0xffffffffL

    and-long v8, v0, v6

    long-to-int v3, v8

    .line 50
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    .line 27
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_6

    shr-long v8, p2, v2

    long-to-int v3, v8

    .line 55
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 28
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v4

    if-gtz v8, :cond_5

    and-long v8, p2, v6

    long-to-int v8, v8

    .line 55
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 28
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v4

    if-gtz v9, :cond_5

    .line 60
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    const/4 v10, 0x0

    cmpl-float v9, v9, v10

    if-lez v9, :cond_5

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    cmpl-float v8, v8, v10

    if-lez v8, :cond_5

    .line 30
    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v4

    if-gtz v8, :cond_4

    cmpl-float v8, p4, v10

    if-ltz v8, :cond_4

    if-eqz p5, :cond_0

    .line 31
    invoke-virtual/range {p5 .. p5}, Ljava/lang/Float;->floatValue()F

    move-result v8

    goto :goto_0

    :cond_0
    move/from16 v8, p4

    .line 32
    :goto_0
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v4

    if-gtz v9, :cond_3

    cmpl-float v9, v8, p4

    if-ltz v9, :cond_3

    .line 65
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v8, v5

    add-float/2addr v3, v8

    float-to-double v11, v3

    .line 34
    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-float v3, v11

    and-long v11, p2, v6

    long-to-int v5, v11

    .line 68
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    add-float/2addr v5, v8

    float-to-double v8, v5

    .line 35
    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-float v5, v8

    .line 36
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v4

    if-gtz v8, :cond_2

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v4

    if-gtz v8, :cond_2

    float-to-int v3, v3

    const/4 v8, 0x1

    .line 37
    invoke-static {v3, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    int-to-float v3, v3

    float-to-int v5, v5

    .line 38
    invoke-static {v5, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    int-to-float v5, v5

    .line 71
    invoke-static/range {p4 .. p4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 72
    invoke-static/range {p4 .. p4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    int-to-long v11, v11

    shl-long/2addr v8, v2

    and-long/2addr v11, v6

    or-long/2addr v8, v11

    .line 70
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v8

    .line 39
    invoke-static {v0, v1, v8, v9}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v12

    shr-long v0, v12, v2

    long-to-int v0, v0

    .line 76
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 40
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_1

    and-long v0, v12, v6

    long-to-int v0, v0

    .line 76
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 40
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v4

    if-gtz v0, :cond_1

    .line 41
    new-instance v11, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;

    .line 80
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    .line 81
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v8, v4

    shl-long/2addr v0, v2

    and-long/2addr v8, v6

    or-long/2addr v0, v8

    .line 79
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v14

    .line 44
    new-instance v0, Landroidx/compose/ui/geometry/Rect;

    invoke-direct {v0, v10, v10, v3, v5}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    const/16 v17, 0x0

    move-object/from16 v16, v0

    .line 41
    invoke-direct/range {v11 .. v17}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;-><init>(JJLandroidx/compose/ui/geometry/Rect;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v11

    .line 40
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Input raster origin overflows"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 36
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Input raster size overflows"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 32
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 30
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 28
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 27
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic liquidGlassInputGeometry-fk0IrS8$default(JJFLjava/lang/Float;ILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;
    .locals 6

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-wide v0, p0

    move-wide v2, p2

    move v4, p4

    move-object v5, p5

    .line 21
    invoke-static/range {v0 .. v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometryKt;->liquidGlassInputGeometry-fk0IrS8(JJFLjava/lang/Float;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;

    move-result-object p0

    return-object p0
.end method
