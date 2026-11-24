.class final Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;
.super Ljava/lang/Object;
.source "ButtonGroup.kt"

# interfaces
.implements Landroidx/compose/ui/layout/MeasurePolicy;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nButtonGroup.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ButtonGroup.kt\nandroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy\n+ 2 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 3 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n*L\n1#1,1438:1\n27#2:1439\n27#2:1440\n287#3,2:1441\n71#3,5:1443\n289#3:1448\n169#3,12:1449\n*S KotlinDebug\n*F\n+ 1 ButtonGroup.kt\nandroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy\n*L\n428#1:1439\n444#1:1440\n523#1:1441,2\n523#1:1443,5\n523#1:1448\n545#1:1449,12\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J)\u0010\u000c\u001a\u00020\r*\u00020\u000e2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102\u0006\u0010\u0012\u001a\u00020\u0013H\u0016\u00a2\u0006\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;",
        "Landroidx/compose/ui/layout/MeasurePolicy;",
        "horizontalArrangement",
        "Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
        "expandedRatio",
        "",
        "<init>",
        "(Landroidx/compose/foundation/layout/Arrangement$Horizontal;F)V",
        "getHorizontalArrangement",
        "()Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
        "getExpandedRatio",
        "()F",
        "measure",
        "Landroidx/compose/ui/layout/MeasureResult;",
        "Landroidx/compose/ui/layout/MeasureScope;",
        "measurables",
        "",
        "Landroidx/compose/ui/layout/Measurable;",
        "constraints",
        "Landroidx/compose/ui/unit/Constraints;",
        "measure-3p2s80s",
        "(Landroidx/compose/ui/layout/MeasureScope;Ljava/util/List;J)Landroidx/compose/ui/layout/MeasureResult;",
        "androidx.compose.material3:material3"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final expandedRatio:F

.field private final horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;


# direct methods
.method public constructor <init>(Landroidx/compose/foundation/layout/Arrangement$Horizontal;F)V
    .locals 0

    .line 354
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 355
    iput-object p1, p0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .line 356
    iput p2, p0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->expandedRatio:F

    return-void
.end method

.method static final measure_3p2s80s$lambda$3(Ljava/util/List;[ILandroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 10

    .line 547
    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 548
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroidx/compose/ui/layout/Placeable;

    aget v5, p1, v1

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p2

    invoke-static/range {v3 .. v9}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 550
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final getExpandedRatio()F
    .locals 0

    .line 356
    iget p0, p0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->expandedRatio:F

    return p0
.end method

.method public final getHorizontalArrangement()Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .locals 0

    .line 355
    iget-object p0, p0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    return-object p0
.end method

.method public measure-3p2s80s(Landroidx/compose/ui/layout/MeasureScope;Ljava/util/List;J)Landroidx/compose/ui/layout/MeasureResult;
    .locals 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/layout/MeasureScope;",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/Measurable;",
            ">;J)",
            "Landroidx/compose/ui/layout/MeasureResult;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 362
    iget-object v3, v0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    invoke-interface {v3}, Landroidx/compose/foundation/layout/Arrangement$Horizontal;->getSpacing-D9Ej5fM()F

    move-result v3

    invoke-interface {v1, v3}, Landroidx/compose/ui/layout/MeasureScope;->roundToPx-0680j_4(F)I

    move-result v3

    int-to-long v4, v3

    .line 364
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    .line 369
    new-array v7, v6, [I

    .line 370
    new-array v8, v6, [Landroidx/compose/ui/unit/Constraints;

    .line 372
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    new-array v10, v9, [Landroidx/compose/material3/ButtonGroupParentData;

    const/4 v11, 0x0

    move v12, v11

    :goto_0
    if-ge v12, v9, :cond_2

    .line 373
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/compose/ui/layout/Measurable;

    invoke-interface {v14}, Landroidx/compose/ui/layout/Measurable;->getParentData()Ljava/lang/Object;

    move-result-object v14

    instance-of v15, v14, Landroidx/compose/material3/ButtonGroupParentData;

    if-eqz v15, :cond_0

    move-object v13, v14

    check-cast v13, Landroidx/compose/material3/ButtonGroupParentData;

    goto :goto_1

    :cond_0
    const/4 v13, 0x0

    :goto_1
    if-nez v13, :cond_1

    new-instance v14, Landroidx/compose/material3/ButtonGroupParentData;

    const/16 v19, 0xf

    const/16 v20, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v14 .. v20}, Landroidx/compose/material3/ButtonGroupParentData;-><init>(FLandroidx/compose/animation/core/Animatable;Landroidx/compose/ui/Alignment$Vertical;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v13, v14

    :cond_1
    aput-object v13, v10, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 375
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    new-array v12, v9, [Landroidx/compose/animation/core/Animatable;

    move v14, v11

    :goto_2
    if-ge v14, v9, :cond_3

    aget-object v15, v10, v14

    invoke-virtual {v15}, Landroidx/compose/material3/ButtonGroupParentData;->getPressedAnimatable()Landroidx/compose/animation/core/Animatable;

    move-result-object v15

    aput-object v15, v12, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 377
    :cond_3
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMinWidth-impl(J)I

    move-result v9

    .line 378
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v14

    move v13, v11

    move/from16 v17, v13

    move/from16 v18, v17

    move/from16 v19, v18

    const/16 v20, 0x0

    :goto_3
    if-ge v13, v6, :cond_5

    .line 383
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v21

    const/16 v22, 0x0

    move-object/from16 v15, v21

    check-cast v15, Landroidx/compose/ui/layout/Measurable;

    .line 384
    move-object/from16 v21, v15

    check-cast v21, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    invoke-static/range {v21 .. v21}, Landroidx/compose/material3/ButtonGroupKt;->getButtonGroupParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/material3/ButtonGroupParentData;

    move-result-object v21

    .line 385
    invoke-static/range {v21 .. v21}, Landroidx/compose/material3/ButtonGroupKt;->getWeight(Landroidx/compose/material3/ButtonGroupParentData;)F

    move-result v21

    cmpl-float v23, v21, v22

    if-lez v23, :cond_4

    add-float v20, v20, v21

    add-int/lit8 v17, v17, 0x1

    move-wide/from16 v23, v4

    goto :goto_4

    :cond_4
    sub-int v19, v14, v18

    move-wide/from16 v23, v4

    .line 392
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v4

    invoke-interface {v15, v4}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicWidth(I)I

    move-result v4

    .line 394
    invoke-static {v4, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v28

    const/16 v31, 0xc

    const/16 v32, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-wide/from16 v25, p3

    invoke-static/range {v25 .. v32}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v27

    invoke-static/range {v27 .. v28}, Landroidx/compose/ui/unit/Constraints;->box-impl(J)Landroidx/compose/ui/unit/Constraints;

    move-result-object v5

    aput-object v5, v8, v13

    .line 396
    aput v4, v7, v13

    sub-int v5, v19, v4

    .line 399
    invoke-static {v5, v11}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v19

    add-int v4, v4, v19

    add-int v18, v18, v4

    :goto_4
    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v4, v23

    goto :goto_3

    :cond_5
    move-wide/from16 v23, v4

    const/16 v22, 0x0

    const/4 v3, 0x1

    if-nez v17, :cond_6

    sub-int v18, v18, v19

    move/from16 v21, v11

    move-object/from16 v19, v12

    goto/16 :goto_a

    :cond_6
    const v4, 0x7fffffff

    if-eq v14, v4, :cond_7

    move v5, v14

    goto :goto_5

    :cond_7
    move v5, v9

    :goto_5
    add-int/lit8 v13, v17, -0x1

    int-to-long v3, v13

    mul-long v3, v3, v23

    sub-int v5, v5, v18

    move-object/from16 v19, v12

    int-to-long v11, v5

    sub-long/2addr v11, v3

    move v5, v14

    const-wide/16 v13, 0x0

    .line 420
    invoke-static {v11, v12, v13, v14}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v11

    long-to-float v13, v11

    div-float v14, v13, v20

    const/4 v13, 0x0

    :goto_6
    if-ge v13, v6, :cond_8

    .line 425
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Landroidx/compose/ui/layout/Measurable;

    .line 426
    check-cast v20, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    invoke-static/range {v20 .. v20}, Landroidx/compose/material3/ButtonGroupKt;->getButtonGroupParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/material3/ButtonGroupParentData;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Landroidx/compose/material3/ButtonGroupKt;->getWeight(Landroidx/compose/material3/ButtonGroupParentData;)F

    move-result v20

    mul-float v20, v20, v14

    .line 1439
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v15

    move-wide/from16 v24, v3

    int-to-long v3, v15

    sub-long/2addr v11, v3

    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v3, v24

    goto :goto_6

    :cond_8
    move-wide/from16 v24, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_7
    if-ge v3, v6, :cond_b

    .line 432
    aget-object v13, v8, v3

    if-nez v13, :cond_a

    .line 433
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/compose/ui/layout/Measurable;

    .line 434
    check-cast v13, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    invoke-static {v13}, Landroidx/compose/material3/ButtonGroupKt;->getButtonGroupParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/material3/ButtonGroupParentData;

    move-result-object v13

    .line 435
    invoke-static {v13}, Landroidx/compose/material3/ButtonGroupKt;->getWeight(Landroidx/compose/material3/ButtonGroupParentData;)F

    move-result v13

    .line 440
    invoke-static {v11, v12}, Lkotlin/math/MathKt;->getSign(J)I

    move-result v15

    move/from16 v20, v3

    move/from16 v26, v4

    int-to-long v3, v15

    sub-long/2addr v11, v3

    mul-float/2addr v13, v14

    .line 1440
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v3, v15

    const/4 v13, 0x0

    .line 444
    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v4, 0x7fffffff

    if-eq v3, v4, :cond_9

    move/from16 v31, v3

    goto :goto_8

    :cond_9
    const/16 v31, 0x0

    :goto_8
    const/16 v35, 0xc

    const/16 v36, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-wide/from16 v29, p3

    move/from16 v32, v3

    .line 447
    invoke-static/range {v29 .. v36}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v27

    invoke-static/range {v27 .. v28}, Landroidx/compose/ui/unit/Constraints;->box-impl(J)Landroidx/compose/ui/unit/Constraints;

    move-result-object v3

    aput-object v3, v8, v20

    .line 457
    aput v32, v7, v20

    add-int v3, v26, v32

    goto :goto_9

    :cond_a
    move/from16 v20, v3

    move/from16 v26, v4

    move/from16 v3, v26

    :goto_9
    move v15, v5

    int-to-long v4, v3

    add-long v4, v4, v24

    long-to-int v3, v4

    sub-int v4, v15, v18

    const/4 v13, 0x0

    .line 463
    invoke-static {v3, v13, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    add-int/lit8 v3, v20, 0x1

    move v5, v15

    goto :goto_7

    :cond_b
    move/from16 v26, v4

    move/from16 v21, v26

    .line 469
    :goto_a
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v4, v3, [I

    const/4 v5, 0x0

    :goto_b
    if-ge v5, v3, :cond_d

    aget-object v7, v8, v5

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Landroidx/compose/ui/unit/Constraints;->unbox-impl()J

    move-result-wide v11

    goto :goto_c

    :cond_c
    move-wide/from16 v11, p3

    :goto_c
    invoke-static {v11, v12}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v7

    aput v7, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    .line 470
    :cond_d
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v15, 0x1

    if-le v3, v15, :cond_11

    .line 471
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_d
    if-ge v5, v3, :cond_11

    .line 472
    aget-object v7, v19, v5

    invoke-virtual {v7}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    cmpg-float v7, v7, v22

    if-eqz v7, :cond_10

    const/4 v15, 0x1

    if-gt v15, v5, :cond_e

    .line 475
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v7

    if-ge v5, v7, :cond_e

    add-int/lit8 v7, v5, -0x1

    .line 477
    aget-object v11, v10, v7

    invoke-virtual {v11}, Landroidx/compose/material3/ButtonGroupParentData;->getCompressionLimit-D9Ej5fM()F

    move-result v11

    invoke-interface {v1, v11}, Landroidx/compose/ui/layout/MeasureScope;->toPx-0680j_4(F)F

    move-result v11

    add-int/lit8 v12, v5, 0x1

    .line 478
    aget-object v14, v10, v12

    invoke-virtual {v14}, Landroidx/compose/material3/ButtonGroupParentData;->getCompressionLimit-D9Ej5fM()F

    move-result v14

    invoke-interface {v1, v14}, Landroidx/compose/ui/layout/MeasureScope;->toPx-0680j_4(F)F

    move-result v14

    .line 480
    aget-object v17, v19, v5

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v17

    .line 482
    iget v13, v0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->expandedRatio:F

    aget v15, v4, v5

    int-to-float v15, v15

    mul-float/2addr v13, v15

    const/high16 v15, 0x40000000    # 2.0f

    div-float/2addr v13, v15

    invoke-static {v11, v14}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-static {v13, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    mul-float v17, v17, v11

    .line 486
    invoke-static/range {v17 .. v17}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v11

    .line 488
    aget v13, v4, v7

    invoke-static {v11, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 489
    aget v14, v4, v12

    invoke-static {v11, v14}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 490
    aget v14, v4, v7

    sub-int/2addr v14, v13

    aput v14, v4, v7

    .line 491
    aget v7, v4, v12

    sub-int/2addr v7, v11

    aput v7, v4, v12

    add-int/2addr v13, v11

    goto :goto_e

    :cond_e
    if-nez v5, :cond_f

    add-int/lit8 v7, v5, 0x1

    .line 497
    aget-object v11, v10, v7

    invoke-virtual {v11}, Landroidx/compose/material3/ButtonGroupParentData;->getCompressionLimit-D9Ej5fM()F

    move-result v11

    invoke-interface {v1, v11}, Landroidx/compose/ui/layout/MeasureScope;->toPx-0680j_4(F)F

    move-result v11

    .line 499
    aget-object v12, v19, v5

    invoke-virtual {v12}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    .line 500
    iget v13, v0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->expandedRatio:F

    aget v14, v4, v5

    int-to-float v14, v14

    mul-float/2addr v13, v14

    invoke-static {v13, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    mul-float/2addr v12, v11

    .line 501
    invoke-static {v12}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v11

    .line 502
    aget v12, v4, v7

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 503
    aget v11, v4, v7

    sub-int/2addr v11, v13

    aput v11, v4, v7

    goto :goto_e

    :cond_f
    add-int/lit8 v7, v5, -0x1

    .line 508
    aget-object v11, v10, v7

    invoke-virtual {v11}, Landroidx/compose/material3/ButtonGroupParentData;->getCompressionLimit-D9Ej5fM()F

    move-result v11

    invoke-interface {v1, v11}, Landroidx/compose/ui/layout/MeasureScope;->toPx-0680j_4(F)F

    move-result v11

    .line 510
    aget-object v12, v19, v5

    invoke-virtual {v12}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    .line 511
    iget v13, v0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->expandedRatio:F

    aget v14, v4, v5

    int-to-float v14, v14

    mul-float/2addr v13, v14

    invoke-static {v13, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    mul-float/2addr v12, v11

    .line 512
    invoke-static {v12}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v11

    .line 513
    aget v12, v4, v7

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 514
    aget v11, v4, v7

    sub-int/2addr v11, v13

    aput v11, v4, v7

    .line 519
    :goto_e
    aget v7, v4, v5

    add-int/2addr v7, v13

    aput v7, v4, v5

    :cond_10
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_d

    .line 1441
    :cond_11
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 1443
    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v7, 0x0

    :goto_f
    if-ge v7, v5, :cond_13

    .line 1444
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 1442
    move-object v11, v3

    check-cast v11, Ljava/util/Collection;

    check-cast v10, Landroidx/compose/ui/layout/Measurable;

    .line 525
    aget-object v12, v8, v7

    if-eqz v12, :cond_12

    invoke-virtual {v12}, Landroidx/compose/ui/unit/Constraints;->unbox-impl()J

    move-result-wide v12

    move-wide/from16 v24, v12

    goto :goto_10

    :cond_12
    move-wide/from16 v24, p3

    .line 526
    :goto_10
    aget v26, v4, v7

    const/16 v30, 0xc

    const/16 v31, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move/from16 v27, v26

    .line 525
    invoke-static/range {v24 .. v31}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v12

    .line 524
    invoke-interface {v10, v12, v13}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v10

    .line 1442
    invoke-interface {v11, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_f

    .line 1448
    :cond_13
    check-cast v3, Ljava/util/List;

    add-int v2, v18, v21

    const/4 v13, 0x0

    .line 533
    invoke-static {v2, v13}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v26

    .line 534
    new-array v2, v6, [I

    .line 536
    iget-object v0, v0, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy;->horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .line 537
    move-object/from16 v25, v1

    check-cast v25, Landroidx/compose/ui/unit/Density;

    .line 540
    invoke-interface {v1}, Landroidx/compose/ui/layout/MeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v28

    move-object/from16 v24, v0

    move-object/from16 v29, v2

    move-object/from16 v27, v4

    .line 537
    invoke-interface/range {v24 .. v29}, Landroidx/compose/foundation/layout/Arrangement$Horizontal;->arrange(Landroidx/compose/ui/unit/Density;I[ILandroidx/compose/ui/unit/LayoutDirection;[I)V

    move-object/from16 v0, v29

    .line 1449
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v13, 0x0

    goto :goto_12

    .line 1450
    :cond_14
    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 1451
    move-object v4, v2

    check-cast v4, Landroidx/compose/ui/layout/Placeable;

    .line 545
    invoke-virtual {v4}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v4

    .line 1452
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v5

    const/4 v15, 0x1

    if-gt v15, v5, :cond_16

    .line 1453
    :goto_11
    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 1454
    move-object v7, v6

    check-cast v7, Landroidx/compose/ui/layout/Placeable;

    .line 545
    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v7

    if-ge v4, v7, :cond_15

    move-object v2, v6

    move v4, v7

    :cond_15
    if-eq v15, v5, :cond_16

    add-int/lit8 v15, v15, 0x1

    goto :goto_11

    :cond_16
    move-object v13, v2

    :goto_12
    check-cast v13, Landroidx/compose/ui/layout/Placeable;

    if-eqz v13, :cond_17

    invoke-virtual {v13}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v2

    goto :goto_13

    :cond_17
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMinHeight-impl(J)I

    move-result v2

    .line 546
    :goto_13
    new-instance v4, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3, v0}, Landroidx/compose/material3/NonAdaptiveButtonGroupMeasurePolicy$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;[I)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, v1

    move/from16 v1, v26

    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/layout/MeasureScope;->layout$default(Landroidx/compose/ui/layout/MeasureScope;IILjava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/layout/MeasureResult;

    move-result-object v0

    return-object v0
.end method
