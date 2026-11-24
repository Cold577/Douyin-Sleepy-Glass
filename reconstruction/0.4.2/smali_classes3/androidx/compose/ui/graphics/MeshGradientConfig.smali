.class public final Landroidx/compose/ui/graphics/MeshGradientConfig;
.super Ljava/lang/Object;
.source "MeshGradientConfig.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMeshGradientConfig.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MeshGradientConfig.kt\nandroidx/compose/ui/graphics/MeshGradientConfig\n+ 2 InlineClassHelper.kt\nandroidx/compose/ui/internal/InlineClassHelperKt\n+ 3 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,223:1\n103#2,4:224\n278#3:228\n278#3:229\n278#3:230\n278#3:231\n*S KotlinDebug\n*F\n+ 1 MeshGradientConfig.kt\nandroidx/compose/ui/graphics/MeshGradientConfig\n*L\n62#1:224,4\n114#1:228\n121#1:229\n137#1:230\n145#1:231\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u0015\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0001\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u001f\u0010!\u001a\u00020\"2\u0017\u0010#\u001a\u0013\u0012\u0004\u0012\u00020%\u0012\u0004\u0012\u00020\"0$\u00a2\u0006\u0002\u0008&J\u0008\u0010\'\u001a\u00020\"H\u0002J\u0008\u0010(\u001a\u00020\"H\u0002R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u001c\u0010\u0005\u001a\u00020\u00068\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0011\u001a\u00020\u00128F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0015\u001a\u00020\u00168F\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u0019\u001a\u00020\u00128F\u00a2\u0006\u0006\u001a\u0004\u0008\u001a\u0010\u0014R\u0011\u0010\u001b\u001a\u00020\u00128F\u00a2\u0006\u0006\u001a\u0004\u0008\u001c\u0010\u0014R\u0011\u0010\u001d\u001a\u00020\u00128F\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u0014R\u0011\u0010\u001f\u001a\u00020\u00128F\u00a2\u0006\u0006\u001a\u0004\u0008 \u0010\u0014\u00a8\u0006)"
    }
    d2 = {
        "Landroidx/compose/ui/graphics/MeshGradientConfig;",
        "",
        "rows",
        "",
        "columns",
        "hasBicubicColor",
        "",
        "<init>",
        "(IIZ)V",
        "getRows",
        "()I",
        "getColumns",
        "()Z",
        "setHasBicubicColor",
        "(Z)V",
        "gradientScopeImpl",
        "Landroidx/compose/ui/graphics/MeshGradientScopeImpl;",
        "positions",
        "",
        "getPositions",
        "()[F",
        "colors",
        "",
        "getColors",
        "()[I",
        "leftBezierOffsets",
        "getLeftBezierOffsets",
        "rightBezierOffsets",
        "getRightBezierOffsets",
        "topBezierOffsets",
        "getTopBezierOffsets",
        "bottomBezierOffsets",
        "getBottomBezierOffsets",
        "configure",
        "",
        "block",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/graphics/MeshGradientScope;",
        "Lkotlin/ExtensionFunctionType;",
        "resetScope",
        "inferBezierControlPointsIfRequired",
        "ui"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final columns:I

.field private final gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

.field private hasBicubicColor:Z

.field private final rows:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IIZ)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput p1, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->rows:I

    .line 37
    iput p2, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->columns:I

    .line 38
    iput-boolean p3, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->hasBicubicColor:Z

    .line 41
    new-instance p3, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-direct {p3, p1, p2}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;-><init>(II)V

    iput-object p3, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    .line 63
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Rows and Columns must be greater than 0. rows: "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", columns: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 225
    invoke-static {p0}, Landroidx/compose/ui/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public synthetic constructor <init>(IIZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 35
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/ui/graphics/MeshGradientConfig;-><init>(IIZ)V

    return-void
.end method

.method private final inferBezierControlPointsIfRequired()V
    .locals 24

    move-object/from16 v0, p0

    .line 98
    iget v1, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->columns:I

    add-int/lit8 v1, v1, 0x1

    .line 100
    iget v2, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->rows:I

    if-ltz v2, :cond_a

    const/4 v4, 0x0

    .line 101
    :goto_0
    iget v5, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->columns:I

    if-ltz v5, :cond_8

    const/4 v6, 0x0

    :goto_1
    mul-int v7, v4, v1

    add-int/2addr v7, v6

    shl-int/lit8 v8, v7, 0x1

    .line 103
    iget-object v9, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v9}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getPositions()[F

    move-result-object v9

    invoke-static {v9, v8}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v9

    if-lez v6, :cond_0

    add-int/lit8 v11, v7, -0x1

    shl-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_0
    move v11, v8

    .line 108
    :goto_2
    iget v12, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->columns:I

    if-ge v6, v12, :cond_1

    add-int/lit8 v7, v7, 0x1

    shl-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_1
    move v7, v8

    .line 109
    :goto_3
    iget-object v12, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v12}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getPositions()[F

    move-result-object v12

    invoke-static {v12, v11}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v11

    .line 110
    iget-object v13, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v13}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getPositions()[F

    move-result-object v13

    invoke-static {v13, v7}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v13

    .line 111
    invoke-static {v13, v14, v11, v12}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v15

    move/from16 v17, v4

    invoke-static/range {v15 .. v16}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$normalized-k-4lQ0M(J)J

    move-result-wide v3

    const v15, 0x3ea8f5c3    # 0.33f

    invoke-static {v3, v4, v15}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v3

    .line 113
    iget-object v7, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v7}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getLeftBezierOffsets()[F

    move-result-object v7

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v18

    const-wide v20, 0x7fffffff7fffffffL

    and-long v18, v18, v20

    const-wide v22, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v7, v18, v22

    const/high16 v15, -0x40800000    # -1.0f

    if-nez v7, :cond_2

    .line 115
    invoke-static {v11, v12, v9, v10}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$distanceFrom-0a9Yr6o(JJ)F

    move-result v7

    .line 116
    invoke-static {v3, v4, v7}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v11

    invoke-static {v11, v12, v15}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v11

    .line 117
    iget-object v7, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v7}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getLeftBezierOffsets()[F

    move-result-object v7

    invoke-static {v7, v8, v11, v12}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    .line 120
    :cond_2
    iget-object v7, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v7}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getRightBezierOffsets()[F

    move-result-object v7

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v11

    and-long v11, v11, v20

    cmp-long v7, v11, v22

    if-nez v7, :cond_3

    .line 122
    invoke-static {v13, v14, v9, v10}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$distanceFrom-0a9Yr6o(JJ)F

    move-result v7

    .line 123
    invoke-static {v3, v4, v7}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v3

    .line 124
    iget-object v7, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v7}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getRightBezierOffsets()[F

    move-result-object v7

    invoke-static {v7, v8, v3, v4}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    :cond_3
    if-lez v17, :cond_4

    add-int/lit8 v4, v17, -0x1

    mul-int/2addr v4, v1

    add-int/2addr v4, v6

    shl-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_4
    move v4, v8

    .line 130
    :goto_4
    iget v3, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->rows:I

    move/from16 v7, v17

    if-ge v7, v3, :cond_5

    add-int/lit8 v3, v7, 0x1

    mul-int/2addr v3, v1

    add-int/2addr v3, v6

    shl-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_5
    move v3, v8

    .line 131
    :goto_5
    iget-object v11, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v11}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getPositions()[F

    move-result-object v11

    invoke-static {v11, v4}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v11

    .line 132
    iget-object v4, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v4}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getPositions()[F

    move-result-object v4

    invoke-static {v4, v3}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v3

    .line 133
    invoke-static {v3, v4, v11, v12}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v13

    invoke-static {v13, v14}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$normalized-k-4lQ0M(J)J

    move-result-wide v13

    const v15, 0x3ea8f5c3    # 0.33f

    invoke-static {v13, v14, v15}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v13

    .line 135
    iget-object v15, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v15}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getTopBezierOffsets()[F

    move-result-object v15

    invoke-static {v15, v8}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v18

    and-long v18, v18, v20

    cmp-long v15, v18, v22

    if-nez v15, :cond_6

    .line 138
    invoke-static {v11, v12, v9, v10}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$distanceFrom-0a9Yr6o(JJ)F

    move-result v11

    .line 139
    invoke-static {v13, v14, v11}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v11

    const/high16 v15, -0x40800000    # -1.0f

    invoke-static {v11, v12, v15}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v11

    .line 140
    iget-object v15, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v15}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getTopBezierOffsets()[F

    move-result-object v15

    invoke-static {v15, v8, v11, v12}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    .line 144
    :cond_6
    iget-object v11, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v11}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getBottomBezierOffsets()[F

    move-result-object v11

    invoke-static {v11, v8}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$getOffset([FI)J

    move-result-wide v11

    and-long v11, v11, v20

    cmp-long v11, v11, v22

    if-nez v11, :cond_7

    .line 146
    invoke-static {v3, v4, v9, v10}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$distanceFrom-0a9Yr6o(JJ)F

    move-result v3

    .line 147
    invoke-static {v13, v14, v3}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v3

    .line 148
    iget-object v9, v0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v9}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getBottomBezierOffsets()[F

    move-result-object v9

    invoke-static {v9, v8, v3, v4}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    :cond_7
    if-eq v6, v5, :cond_9

    add-int/lit8 v6, v6, 0x1

    move v4, v7

    goto/16 :goto_1

    :cond_8
    move v7, v4

    :cond_9
    if-eq v7, v2, :cond_a

    add-int/lit8 v4, v7, 0x1

    goto/16 :goto_0

    :cond_a
    return-void
.end method

.method private final resetScope()V
    .locals 7

    .line 78
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getPositions()[F

    move-result-object v1

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 79
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getColors()[I

    move-result-object v1

    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v2

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/collections/ArraysKt;->fill$default([IIIIILjava/lang/Object;)V

    .line 80
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getLeftBezierOffsets()[F

    move-result-object v1

    const/high16 v2, 0x7fc00000    # Float.NaN

    invoke-static/range {v1 .. v6}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 81
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getRightBezierOffsets()[F

    move-result-object v1

    invoke-static/range {v1 .. v6}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 82
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getTopBezierOffsets()[F

    move-result-object v1

    invoke-static/range {v1 .. v6}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    .line 83
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getBottomBezierOffsets()[F

    move-result-object v0

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/high16 v1, 0x7fc00000    # Float.NaN

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/collections/ArraysKt;->fill$default([FFIIILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final configure(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/MeshGradientScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Landroidx/compose/ui/graphics/MeshGradientConfig;->resetScope()V

    .line 73
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    invoke-direct {p0}, Landroidx/compose/ui/graphics/MeshGradientConfig;->inferBezierControlPointsIfRequired()V

    return-void
.end method

.method public final getBottomBezierOffsets()[F
    .locals 0

    .line 59
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getBottomBezierOffsets()[F

    move-result-object p0

    return-object p0
.end method

.method public final getColors()[I
    .locals 0

    .line 47
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getColors()[I

    move-result-object p0

    return-object p0
.end method

.method public final getColumns()I
    .locals 0

    .line 37
    iget p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->columns:I

    return p0
.end method

.method public final getLeftBezierOffsets()[F
    .locals 0

    .line 50
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getLeftBezierOffsets()[F

    move-result-object p0

    return-object p0
.end method

.method public final getPositions()[F
    .locals 0

    .line 44
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getPositions()[F

    move-result-object p0

    return-object p0
.end method

.method public final getRightBezierOffsets()[F
    .locals 0

    .line 53
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getRightBezierOffsets()[F

    move-result-object p0

    return-object p0
.end method

.method public final getRows()I
    .locals 0

    .line 36
    iget p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->rows:I

    return p0
.end method

.method public final getTopBezierOffsets()[F
    .locals 0

    .line 56
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->gradientScopeImpl:Landroidx/compose/ui/graphics/MeshGradientScopeImpl;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getTopBezierOffsets()[F

    move-result-object p0

    return-object p0
.end method

.method public final hasBicubicColor()Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->hasBicubicColor:Z

    return p0
.end method

.method public final setHasBicubicColor(Z)V
    .locals 0

    .line 38
    iput-boolean p1, p0, Landroidx/compose/ui/graphics/MeshGradientConfig;->hasBicubicColor:Z

    return-void
.end method
