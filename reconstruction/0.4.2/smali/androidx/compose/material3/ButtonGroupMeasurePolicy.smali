.class final Landroidx/compose/material3/ButtonGroupMeasurePolicy;
.super Ljava/lang/Object;
.source "ButtonGroup.kt"

# interfaces
.implements Landroidx/compose/ui/layout/MultiContentMeasurePolicy;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nButtonGroup.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ButtonGroup.kt\nandroidx/compose/material3/ButtonGroupMeasurePolicy\n+ 2 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 3 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n*L\n1#1,1438:1\n27#2:1439\n27#2:1440\n321#3,7:1441\n151#3,2:1448\n35#3,5:1450\n153#3:1455\n169#3,12:1456\n35#3,5:1468\n*S KotlinDebug\n*F\n+ 1 ButtonGroup.kt\nandroidx/compose/material3/ButtonGroupMeasurePolicy\n*L\n634#1:1439\n650#1:1440\n693#1:1441,7\n711#1:1448,2\n711#1:1450,5\n711#1:1455\n795#1:1456,12\n805#1:1468,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ/\u0010\u0014\u001a\u00020\u0015*\u00020\u00162\u0012\u0010\u0017\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00190\u00180\u00182\u0006\u0010\u001a\u001a\u00020\u001bH\u0016\u00a2\u0006\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u001e"
    }
    d2 = {
        "Landroidx/compose/material3/ButtonGroupMeasurePolicy;",
        "Landroidx/compose/ui/layout/MultiContentMeasurePolicy;",
        "overflowState",
        "Landroidx/compose/material3/ButtonGroupOverflowState;",
        "horizontalArrangement",
        "Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
        "verticalAlignment",
        "Landroidx/compose/ui/Alignment$Vertical;",
        "expandedRatio",
        "",
        "<init>",
        "(Landroidx/compose/material3/ButtonGroupOverflowState;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;F)V",
        "getOverflowState",
        "()Landroidx/compose/material3/ButtonGroupOverflowState;",
        "getHorizontalArrangement",
        "()Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
        "getVerticalAlignment",
        "()Landroidx/compose/ui/Alignment$Vertical;",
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

.field private final overflowState:Landroidx/compose/material3/ButtonGroupOverflowState;

.field private final verticalAlignment:Landroidx/compose/ui/Alignment$Vertical;


# direct methods
.method public constructor <init>(Landroidx/compose/material3/ButtonGroupOverflowState;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;F)V
    .locals 0

    .line 554
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 555
    iput-object p1, p0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->overflowState:Landroidx/compose/material3/ButtonGroupOverflowState;

    .line 556
    iput-object p2, p0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .line 557
    iput-object p3, p0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->verticalAlignment:Landroidx/compose/ui/Alignment$Vertical;

    .line 558
    iput p4, p0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->expandedRatio:F

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/ButtonGroupOverflowState;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;FILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    .line 557
    sget-object p3, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p3}, Landroidx/compose/ui/Alignment$Companion;->getTop()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object p3

    .line 554
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/material3/ButtonGroupMeasurePolicy;-><init>(Landroidx/compose/material3/ButtonGroupOverflowState;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;F)V

    return-void
.end method

.method static final measure_3p2s80s$lambda$4(Ljava/util/List;Ljava/util/List;ILandroidx/compose/material3/ButtonGroupMeasurePolicy;[ILjava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    .line 798
    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_2

    move-object/from16 v7, p1

    .line 799
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/compose/ui/layout/Measurable;

    invoke-interface {v8}, Landroidx/compose/ui/layout/Measurable;->getParentData()Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Landroidx/compose/material3/ButtonGroupParentData;

    if-eqz v9, :cond_0

    check-cast v8, Landroidx/compose/material3/ButtonGroupParentData;

    goto :goto_1

    :cond_0
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_1

    .line 801
    invoke-virtual {v8}, Landroidx/compose/material3/ButtonGroupParentData;->getAlignment()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v8

    if-eqz v8, :cond_1

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/compose/ui/layout/Placeable;

    invoke-virtual {v9}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v9

    invoke-interface {v8, v9, v1}, Landroidx/compose/ui/Alignment$Vertical;->align(II)I

    move-result v8

    goto :goto_2

    .line 802
    :cond_1
    iget-object v8, v2, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->verticalAlignment:Landroidx/compose/ui/Alignment$Vertical;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/compose/ui/layout/Placeable;

    invoke-virtual {v9}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v9

    invoke-interface {v8, v9, v1}, Landroidx/compose/ui/Alignment$Vertical;->align(II)I

    move-result v8

    :goto_2
    move v12, v8

    .line 803
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Landroidx/compose/ui/layout/Placeable;

    aget v11, p4, v6

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v13, 0x0

    move-object/from16 v9, p7

    invoke-static/range {v9 .. v15}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFILjava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    .line 1468
    move-object v0, v3

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    :goto_3
    if-ge v5, v0, :cond_3

    .line 1469
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 1470
    move-object/from16 v17, v4

    check-cast v17, Landroidx/compose/ui/layout/Placeable;

    .line 806
    iget-object v4, v2, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->verticalAlignment:Landroidx/compose/ui/Alignment$Vertical;

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v6

    invoke-interface {v4, v6, v1}, Landroidx/compose/ui/Alignment$Vertical;->align(II)I

    move-result v19

    move-object/from16 v4, p6

    .line 807
    iget v6, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/16 v21, 0x4

    const/16 v22, 0x0

    const/16 v20, 0x0

    move-object/from16 v16, p7

    move/from16 v18, v6

    invoke-static/range {v16 .. v22}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->placeRelative$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFILjava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 809
    :cond_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public final getExpandedRatio()F
    .locals 0

    .line 558
    iget p0, p0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->expandedRatio:F

    return p0
.end method

.method public final getHorizontalArrangement()Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .locals 0

    .line 556
    iget-object p0, p0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    return-object p0
.end method

.method public final getOverflowState()Landroidx/compose/material3/ButtonGroupOverflowState;
    .locals 0

    .line 555
    iget-object p0, p0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->overflowState:Landroidx/compose/material3/ButtonGroupOverflowState;

    return-object p0
.end method

.method public final getVerticalAlignment()Landroidx/compose/ui/Alignment$Vertical;
    .locals 0

    .line 557
    iget-object p0, p0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->verticalAlignment:Landroidx/compose/ui/Alignment$Vertical;

    return-object p0
.end method

.method public measure-3p2s80s(Landroidx/compose/ui/layout/MeasureScope;Ljava/util/List;J)Landroidx/compose/ui/layout/MeasureResult;
    .locals 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/layout/MeasureScope;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/Measurable;",
            ">;>;J)",
            "Landroidx/compose/ui/layout/MeasureResult;"
        }
    .end annotation

    move-object/from16 v4, p0

    move-object/from16 v8, p1

    move-object/from16 v0, p2

    const/4 v1, 0x0

    .line 564
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 565
    iget-object v5, v4, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->overflowState:Landroidx/compose/material3/ButtonGroupOverflowState;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v5, v6}, Landroidx/compose/material3/ButtonGroupOverflowState;->setTotalItemCount(I)V

    .line 566
    iget-object v5, v4, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    invoke-interface {v5}, Landroidx/compose/foundation/layout/Arrangement$Horizontal;->getSpacing-D9Ej5fM()F

    move-result v5

    invoke-interface {v8, v5}, Landroidx/compose/ui/layout/MeasureScope;->roundToPx-0680j_4(F)I

    move-result v5

    int-to-long v6, v5

    .line 568
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    .line 572
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/List;

    .line 573
    new-array v11, v9, [I

    .line 574
    new-array v12, v9, [Landroidx/compose/ui/unit/Constraints;

    .line 576
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v13

    new-array v14, v13, [Landroidx/compose/material3/ButtonGroupParentData;

    move v15, v1

    :goto_0
    const/16 v16, 0x0

    if-ge v15, v13, :cond_2

    .line 577
    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroidx/compose/ui/layout/Measurable;

    move/from16 v18, v3

    invoke-interface/range {v17 .. v17}, Landroidx/compose/ui/layout/Measurable;->getParentData()Ljava/lang/Object;

    move-result-object v3

    instance-of v1, v3, Landroidx/compose/material3/ButtonGroupParentData;

    if-eqz v1, :cond_0

    move-object/from16 v16, v3

    check-cast v16, Landroidx/compose/material3/ButtonGroupParentData;

    :cond_0
    if-nez v16, :cond_1

    .line 578
    new-instance v19, Landroidx/compose/material3/ButtonGroupParentData;

    const/16 v24, 0xf

    const/16 v25, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-direct/range {v19 .. v25}, Landroidx/compose/material3/ButtonGroupParentData;-><init>(FLandroidx/compose/animation/core/Animatable;Landroidx/compose/ui/Alignment$Vertical;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v16, v19

    :cond_1
    aput-object v16, v14, v15

    add-int/lit8 v15, v15, 0x1

    move/from16 v3, v18

    goto :goto_0

    :cond_2
    move/from16 v18, v3

    .line 580
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    new-array v3, v1, [Landroidx/compose/animation/core/Animatable;

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v1, :cond_3

    aget-object v15, v14, v13

    invoke-virtual {v15}, Landroidx/compose/material3/ButtonGroupParentData;->getPressedAnimatable()Landroidx/compose/animation/core/Animatable;

    move-result-object v15

    aput-object v15, v3, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 582
    :cond_3
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMinWidth-impl(J)I

    move-result v1

    .line 583
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v13

    const/16 p2, 0x0

    const/4 v15, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_2
    if-ge v15, v9, :cond_5

    .line 588
    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v23, v3

    move-object/from16 v3, v22

    check-cast v3, Landroidx/compose/ui/layout/Measurable;

    .line 589
    move-object/from16 v22, v3

    check-cast v22, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    invoke-static/range {v22 .. v22}, Landroidx/compose/material3/ButtonGroupKt;->getButtonGroupParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/material3/ButtonGroupParentData;

    move-result-object v22

    .line 590
    invoke-static/range {v22 .. v22}, Landroidx/compose/material3/ButtonGroupKt;->getWeight(Landroidx/compose/material3/ButtonGroupParentData;)F

    move-result v22

    cmpl-float v24, v22, p2

    if-lez v24, :cond_4

    add-float v21, v21, v22

    add-int/lit8 v19, v19, 0x1

    move-wide/from16 v24, v6

    goto :goto_3

    :cond_4
    sub-int v22, v13, v20

    move-wide/from16 v24, v6

    .line 597
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v6

    invoke-interface {v3, v6}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicWidth(I)I

    move-result v3

    const/4 v6, 0x0

    .line 599
    invoke-static {v3, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v29

    const/16 v32, 0xc

    const/16 v33, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-wide/from16 v26, p3

    invoke-static/range {v26 .. v33}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v28

    invoke-static/range {v28 .. v29}, Landroidx/compose/ui/unit/Constraints;->box-impl(J)Landroidx/compose/ui/unit/Constraints;

    move-result-object v7

    aput-object v7, v12, v15

    .line 601
    aput v3, v11, v15

    sub-int v7, v22, v3

    .line 604
    invoke-static {v7, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v3, v6

    add-int v20, v20, v3

    .line 606
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_3
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v3, v23

    move-wide/from16 v6, v24

    goto :goto_2

    :cond_5
    move-object/from16 v23, v3

    move-wide/from16 v24, v6

    if-eqz v19, :cond_a

    const v3, 0x7fffffff

    if-eq v13, v3, :cond_6

    move v6, v13

    goto :goto_4

    :cond_6
    move v6, v1

    :goto_4
    add-int/lit8 v7, v19, -0x1

    int-to-long v3, v7

    mul-long v3, v3, v24

    sub-int v6, v6, v20

    int-to-long v6, v6

    sub-long/2addr v6, v3

    move-wide/from16 v24, v3

    const-wide/16 v3, 0x0

    .line 626
    invoke-static {v6, v7, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v3

    long-to-float v6, v3

    div-float v6, v6, v21

    const/4 v7, 0x0

    :goto_5
    if-ge v7, v9, :cond_7

    .line 631
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Landroidx/compose/ui/layout/Measurable;

    .line 632
    check-cast v19, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    invoke-static/range {v19 .. v19}, Landroidx/compose/material3/ButtonGroupKt;->getButtonGroupParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/material3/ButtonGroupParentData;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Landroidx/compose/material3/ButtonGroupKt;->getWeight(Landroidx/compose/material3/ButtonGroupParentData;)F

    move-result v19

    mul-float v19, v19, v6

    .line 1439
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v15

    move-wide/from16 v26, v3

    int-to-long v3, v15

    sub-long v3, v26, v3

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_7
    const/4 v7, 0x0

    const/4 v15, 0x0

    :goto_6
    if-ge v7, v9, :cond_a

    .line 638
    aget-object v19, v12, v7

    if-nez v19, :cond_9

    .line 639
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Landroidx/compose/ui/layout/Measurable;

    .line 640
    check-cast v19, Landroidx/compose/ui/layout/IntrinsicMeasurable;

    invoke-static/range {v19 .. v19}, Landroidx/compose/material3/ButtonGroupKt;->getButtonGroupParentData(Landroidx/compose/ui/layout/IntrinsicMeasurable;)Landroidx/compose/material3/ButtonGroupParentData;

    move-result-object v19

    .line 641
    invoke-static/range {v19 .. v19}, Landroidx/compose/material3/ButtonGroupKt;->getWeight(Landroidx/compose/material3/ButtonGroupParentData;)F

    move-result v19

    move-wide/from16 v26, v3

    .line 646
    invoke-static/range {v26 .. v27}, Lkotlin/math/MathKt;->getSign(J)I

    move-result v3

    move/from16 v22, v5

    int-to-long v4, v3

    sub-long v4, v26, v4

    mul-float v19, v19, v6

    .line 1440
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v19

    add-int v3, v19, v3

    move-wide/from16 v26, v4

    const/4 v4, 0x0

    .line 650
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v4, 0x7fffffff

    if-eq v3, v4, :cond_8

    move/from16 v32, v3

    goto :goto_7

    :cond_8
    const/16 v32, 0x0

    :goto_7
    const/16 v36, 0xc

    const/16 v37, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-wide/from16 v30, p3

    move/from16 v33, v3

    .line 653
    invoke-static/range {v30 .. v37}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v28

    invoke-static/range {v28 .. v29}, Landroidx/compose/ui/unit/Constraints;->box-impl(J)Landroidx/compose/ui/unit/Constraints;

    move-result-object v3

    aput-object v3, v12, v7

    .line 663
    aput v33, v11, v7

    add-int v15, v15, v33

    goto :goto_8

    :cond_9
    move-wide/from16 v26, v3

    move/from16 v22, v5

    :goto_8
    int-to-long v4, v15

    add-long v4, v4, v24

    long-to-int v3, v4

    sub-int v4, v13, v20

    const/4 v5, 0x0

    .line 669
    invoke-static {v3, v5, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v15

    add-int/lit8 v7, v7, 0x1

    move/from16 v5, v22

    move-wide/from16 v3, v26

    goto :goto_6

    :cond_a
    move/from16 v22, v5

    .line 677
    new-instance v7, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 680
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v4, v3, [I

    const/4 v5, 0x0

    :goto_9
    if-ge v5, v3, :cond_c

    aget-object v6, v12, v5

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Landroidx/compose/ui/unit/Constraints;->unbox-impl()J

    move-result-wide v19

    goto :goto_a

    :cond_b
    move-wide/from16 v19, p3

    :goto_a
    invoke-static/range {v19 .. v20}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v6

    aput v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 682
    :cond_c
    invoke-static {v4}, Lkotlin/collections/ArraysKt;->sum([I)I

    move-result v5

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    mul-int v6, v6, v22

    add-int/2addr v5, v6

    if-gt v5, v13, :cond_d

    move-object/from16 v6, v16

    :goto_b
    move-object/from16 v0, p0

    goto/16 :goto_11

    .line 1441
    :cond_d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_e

    move-object/from16 v5, v16

    goto :goto_d

    :cond_e
    const/4 v5, 0x0

    .line 1442
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/compose/ui/layout/Measurable;

    .line 694
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v5

    invoke-interface {v6, v5}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicWidth(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1442
    check-cast v5, Ljava/lang/Comparable;

    .line 1443
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v6

    move/from16 v9, v18

    if-gt v9, v6, :cond_10

    const/4 v9, 0x1

    .line 1444
    :goto_c
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/compose/ui/layout/Measurable;

    .line 694
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v15

    invoke-interface {v11, v15}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicWidth(I)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 1444
    check-cast v11, Ljava/lang/Comparable;

    .line 1445
    invoke-interface {v11, v5}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v15

    if-lez v15, :cond_f

    move-object v5, v11

    :cond_f
    if-eq v9, v6, :cond_10

    add-int/lit8 v9, v9, 0x1

    goto :goto_c

    .line 693
    :cond_10
    :goto_d
    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_11

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_e

    :cond_11
    const/4 v6, 0x0

    :goto_e
    sub-int/2addr v13, v6

    move v9, v6

    const/4 v5, 0x0

    :goto_f
    if-ge v5, v3, :cond_12

    .line 701
    aget v11, v4, v5

    if-gt v11, v13, :cond_12

    add-int/2addr v9, v11

    .line 703
    iget v11, v7, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    aget v15, v4, v5

    add-int/2addr v11, v15

    iput v11, v7, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/lit8 v11, v5, 0x1

    .line 704
    aget v5, v4, v5

    add-int v5, v5, v22

    sub-int/2addr v13, v5

    move v5, v11

    goto :goto_f

    :cond_12
    mul-int v3, v22, v5

    add-int/2addr v9, v3

    .line 709
    iget v11, v7, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v11, v3

    iput v11, v7, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 1448
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    invoke-direct {v3, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 1450
    move-object v11, v0

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->size()I

    move-result v11

    const/4 v15, 0x0

    :goto_10
    if-ge v15, v11, :cond_13

    .line 1451
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v0

    .line 1449
    move-object v0, v3

    check-cast v0, Ljava/util/Collection;

    move-object/from16 v21, v3

    move-object/from16 v3, v19

    check-cast v3, Landroidx/compose/ui/layout/Measurable;

    add-int v33, v13, v6

    const/16 v36, 0xd

    const/16 v37, 0x0

    const/16 v32, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-wide/from16 v30, p3

    move/from16 v22, v5

    move/from16 v19, v6

    .line 712
    invoke-static/range {v30 .. v37}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v5

    invoke-interface {v3, v5, v6}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v3

    .line 1449
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    move/from16 v6, v19

    move-object/from16 v0, v20

    move-object/from16 v3, v21

    move/from16 v5, v22

    goto :goto_10

    :cond_13
    move-object/from16 v21, v3

    move/from16 v22, v5

    .line 1455
    move-object/from16 v3, v21

    check-cast v3, Ljava/util/List;

    move-object v6, v3

    move v5, v9

    move/from16 v3, v22

    goto/16 :goto_b

    .line 716
    :goto_11
    iget-object v9, v0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->overflowState:Landroidx/compose/material3/ButtonGroupOverflowState;

    invoke-interface {v9, v3}, Landroidx/compose/material3/ButtonGroupOverflowState;->setVisibleItemCount(I)V

    .line 718
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    const/4 v11, 0x1

    if-le v9, v11, :cond_17

    const/4 v9, 0x0

    :goto_12
    if-ge v9, v3, :cond_17

    .line 721
    aget-object v13, v23, v9

    invoke-virtual {v13}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->floatValue()F

    move-result v13

    cmpg-float v13, v13, p2

    if-nez v13, :cond_14

    move-object/from16 v20, v6

    move-object/from16 v22, v7

    goto/16 :goto_14

    :cond_14
    if-gt v11, v9, :cond_15

    add-int/lit8 v11, v3, -0x1

    if-ge v9, v11, :cond_15

    .line 726
    aget-object v11, v23, v9

    invoke-virtual {v11}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    .line 728
    iget v13, v0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->expandedRatio:F

    aget v15, v4, v9

    int-to-float v15, v15

    mul-float/2addr v13, v15

    const/high16 v15, 0x40000000    # 2.0f

    div-float/2addr v13, v15

    add-int/lit8 v15, v9, -0x1

    .line 729
    aget-object v19, v14, v15

    move-object/from16 v20, v6

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/material3/ButtonGroupParentData;->getCompressionLimit-D9Ej5fM()F

    move-result v6

    invoke-interface {v8, v6}, Landroidx/compose/ui/layout/MeasureScope;->toPx-0680j_4(F)F

    move-result v6

    add-int/lit8 v19, v9, 0x1

    .line 730
    aget-object v21, v14, v19

    move-object/from16 v22, v7

    invoke-virtual/range {v21 .. v21}, Landroidx/compose/material3/ButtonGroupParentData;->getCompressionLimit-D9Ej5fM()F

    move-result v7

    invoke-interface {v8, v7}, Landroidx/compose/ui/layout/MeasureScope;->toPx-0680j_4(F)F

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v13, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v11, v6

    .line 732
    invoke-static {v11}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v6

    .line 734
    aget v7, v4, v15

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 735
    aget v11, v4, v19

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 736
    aget v11, v4, v15

    sub-int/2addr v11, v7

    aput v11, v4, v15

    .line 737
    aget v11, v4, v19

    sub-int/2addr v11, v6

    aput v11, v4, v19

    add-int/2addr v7, v6

    goto :goto_13

    :cond_15
    move-object/from16 v20, v6

    move-object/from16 v22, v7

    if-nez v9, :cond_16

    .line 743
    aget-object v6, v23, v9

    invoke-virtual {v6}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    .line 745
    iget v7, v0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->expandedRatio:F

    aget v11, v4, v9

    int-to-float v11, v11

    mul-float/2addr v7, v11

    add-int/lit8 v11, v9, 0x1

    .line 746
    aget-object v13, v14, v11

    invoke-virtual {v13}, Landroidx/compose/material3/ButtonGroupParentData;->getCompressionLimit-D9Ej5fM()F

    move-result v13

    invoke-interface {v8, v13}, Landroidx/compose/ui/layout/MeasureScope;->toPx-0680j_4(F)F

    move-result v13

    invoke-static {v7, v13}, Ljava/lang/Math;->min(FF)F

    move-result v7

    mul-float/2addr v6, v7

    .line 748
    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v6

    .line 749
    aget v7, v4, v11

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 750
    aget v6, v4, v11

    sub-int/2addr v6, v7

    aput v6, v4, v11

    goto :goto_13

    .line 755
    :cond_16
    aget-object v6, v23, v9

    invoke-virtual {v6}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    .line 757
    iget v7, v0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->expandedRatio:F

    aget v11, v4, v9

    int-to-float v11, v11

    mul-float/2addr v7, v11

    add-int/lit8 v11, v9, -0x1

    .line 758
    aget-object v13, v14, v11

    invoke-virtual {v13}, Landroidx/compose/material3/ButtonGroupParentData;->getCompressionLimit-D9Ej5fM()F

    move-result v13

    invoke-interface {v8, v13}, Landroidx/compose/ui/layout/MeasureScope;->toPx-0680j_4(F)F

    move-result v13

    invoke-static {v7, v13}, Ljava/lang/Math;->min(FF)F

    move-result v7

    mul-float/2addr v6, v7

    .line 760
    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v6

    .line 761
    aget v7, v4, v11

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 762
    aget v6, v4, v11

    sub-int/2addr v6, v7

    aput v6, v4, v11

    .line 767
    :goto_13
    aget v6, v4, v9

    add-int/2addr v6, v7

    aput v6, v4, v9

    :goto_14
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v6, v20

    move-object/from16 v7, v22

    const/4 v11, 0x1

    goto/16 :goto_12

    :cond_17
    move-object/from16 v20, v6

    move-object/from16 v22, v7

    const/4 v6, 0x0

    :goto_15
    if-ge v6, v3, :cond_19

    .line 773
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/compose/ui/layout/Measurable;

    .line 774
    aget-object v9, v12, v6

    if-eqz v9, :cond_18

    invoke-virtual {v9}, Landroidx/compose/ui/unit/Constraints;->unbox-impl()J

    move-result-wide v13

    move-wide/from16 v23, v13

    goto :goto_16

    :cond_18
    move-wide/from16 v23, p3

    .line 775
    :goto_16
    aget v25, v4, v6

    const/16 v29, 0xc

    const/16 v30, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move/from16 v26, v25

    .line 774
    invoke-static/range {v23 .. v30}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v13

    .line 773
    invoke-interface {v7, v13, v14}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v7

    .line 772
    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_15

    :cond_19
    const/4 v6, 0x0

    .line 783
    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 784
    new-array v5, v3, [I

    .line 786
    iget-object v7, v0, Landroidx/compose/material3/ButtonGroupMeasurePolicy;->horizontalArrangement:Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .line 787
    move-object/from16 v24, v8

    check-cast v24, Landroidx/compose/ui/unit/Density;

    .line 789
    new-instance v9, Lkotlin/ranges/IntRange;

    const/16 v18, 0x1

    add-int/lit8 v3, v3, -0x1

    invoke-direct {v9, v6, v3}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-static {v4, v9}, Lkotlin/collections/ArraysKt;->sliceArray([ILkotlin/ranges/IntRange;)[I

    move-result-object v26

    .line 790
    invoke-interface {v8}, Landroidx/compose/ui/layout/MeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v27

    move/from16 v25, v1

    move-object/from16 v28, v5

    move-object/from16 v23, v7

    .line 787
    invoke-interface/range {v23 .. v28}, Landroidx/compose/foundation/layout/Arrangement$Horizontal;->arrange(Landroidx/compose/ui/unit/Density;I[ILandroidx/compose/ui/unit/LayoutDirection;[I)V

    .line 793
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1456
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c

    .line 1457
    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 1458
    move-object v3, v1

    check-cast v3, Landroidx/compose/ui/layout/Placeable;

    .line 795
    invoke-virtual {v3}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v3

    .line 1459
    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v4

    const/4 v11, 0x1

    if-gt v11, v4, :cond_1b

    move v5, v3

    move v3, v11

    .line 1460
    :goto_17
    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 1461
    move-object v7, v6

    check-cast v7, Landroidx/compose/ui/layout/Placeable;

    .line 795
    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v7

    if-ge v5, v7, :cond_1a

    move-object v1, v6

    move v5, v7

    :cond_1a
    if-eq v3, v4, :cond_1b

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_1b
    move-object/from16 v16, v1

    :cond_1c
    check-cast v16, Landroidx/compose/ui/layout/Placeable;

    if-eqz v16, :cond_1d

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v1

    goto :goto_18

    :cond_1d
    invoke-static/range {p3 .. p4}, Landroidx/compose/ui/unit/Constraints;->getMinHeight-impl(J)I

    move-result v1

    :goto_18
    move v3, v1

    .line 797
    new-instance v4, Landroidx/compose/material3/ButtonGroupMeasurePolicy$$ExternalSyntheticLambda0;

    move-object v1, v4

    move-object v4, v0

    move-object v0, v1

    move-object v1, v10

    move-object/from16 v6, v20

    move-object/from16 v7, v22

    move-object/from16 v5, v28

    invoke-direct/range {v0 .. v7}, Landroidx/compose/material3/ButtonGroupMeasurePolicy$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;Ljava/util/List;ILandroidx/compose/material3/ButtonGroupMeasurePolicy;[ILjava/util/List;Lkotlin/jvm/internal/Ref$IntRef;)V

    move v2, v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v4, v0

    move-object v0, v8

    move/from16 v1, v25

    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/layout/MeasureScope;->layout$default(Landroidx/compose/ui/layout/MeasureScope;IILjava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/layout/MeasureResult;

    move-result-object v0

    return-object v0
.end method
