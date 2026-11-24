.class final Landroidx/compose/material3/SliderKt$SliderImpl$2$1;
.super Ljava/lang/Object;
.source "Slider.kt"

# interfaces
.implements Landroidx/compose/ui/layout/MeasurePolicy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/compose/material3/SliderKt;->SliderImpl(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SliderState;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSlider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Slider.kt\nandroidx/compose/material3/SliderKt$SliderImpl$2$1\n+ 2 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n*L\n1#1,3937:1\n564#2:3938\n35#2,5:3939\n565#2:3944\n564#2:3945\n35#2,5:3946\n565#2:3951\n*S KotlinDebug\n*F\n+ 1 Slider.kt\nandroidx/compose/material3/SliderKt$SliderImpl$2$1\n*L\n1003#1:3938\n1003#1:3939,5\n1003#1:3944\n1005#1:3945\n1005#1:3946,5\n1005#1:3951\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x530
.end annotation


# instance fields
.field final synthetic $isFocused$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $isInsetFocusRing:Z

.field final synthetic $orientation:Landroidx/compose/foundation/gestures/Orientation;

.field final synthetic $reverseVerticalDirection:Z

.field final synthetic $state:Landroidx/compose/material3/SliderState;


# direct methods
.method constructor <init>(ZLandroidx/compose/foundation/gestures/Orientation;Landroidx/compose/material3/SliderState;ZLandroidx/compose/runtime/State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroidx/compose/foundation/gestures/Orientation;",
            "Landroidx/compose/material3/SliderState;",
            "Z",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$isInsetFocusRing:Z

    iput-object p2, p0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$orientation:Landroidx/compose/foundation/gestures/Orientation;

    iput-object p3, p0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$state:Landroidx/compose/material3/SliderState;

    iput-boolean p4, p0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$reverseVerticalDirection:Z

    iput-object p5, p0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$isFocused$delegate:Landroidx/compose/runtime/State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final measure_3p2s80s$lambda$3(Landroidx/compose/ui/layout/Placeable;IILandroidx/compose/ui/layout/Placeable;ILkotlin/jvm/internal/Ref$IntRef;Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 8

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v0, p6

    .line 1078
    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->placeRelative$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFILjava/lang/Object;)V

    move-object p0, v0

    .line 1079
    iget p1, p5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 p5, 0x4

    const/4 p6, 0x0

    move p2, p4

    const/4 p4, 0x0

    move-object v7, p3

    move p3, p1

    move-object p1, v7

    invoke-static/range {p0 .. p6}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->placeRelative$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFILjava/lang/Object;)V

    .line 1080
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final measure-3p2s80s(Landroidx/compose/ui/layout/MeasureScope;Ljava/util/List;J)Landroidx/compose/ui/layout/MeasureResult;
    .locals 26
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

    move-object/from16 v1, p2

    .line 1000
    iget-boolean v2, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$isInsetFocusRing:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$isFocused$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Landroidx/compose/material3/SliderKt;->access$SliderImpl$lambda$0(Landroidx/compose/runtime/State;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Landroidx/compose/material3/SliderKt;->access$getInsetFocusRingPadding()F

    move-result v2

    move-object/from16 v4, p1

    invoke-interface {v4, v2}, Landroidx/compose/ui/layout/MeasureScope;->roundToPx-0680j_4(F)I

    move-result v2

    goto :goto_0

    :cond_0
    move-object/from16 v4, p1

    move v2, v3

    .line 3939
    :goto_0
    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v6

    move v7, v3

    :goto_1
    const-string v8, "Collection contains no element matching the predicate."

    if-ge v7, v6, :cond_b

    .line 3940
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 3938
    check-cast v9, Landroidx/compose/ui/layout/Measurable;

    .line 1003
    invoke-static {v9}, Landroidx/compose/ui/layout/LayoutIdKt;->getLayoutId(Landroidx/compose/ui/layout/Measurable;)Ljava/lang/Object;

    move-result-object v10

    sget-object v11, Landroidx/compose/material3/SliderComponents;->THUMB:Landroidx/compose/material3/SliderComponents;

    if-ne v10, v11, :cond_a

    move-wide/from16 v12, p3

    invoke-interface {v9, v12, v13}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v6

    .line 3946
    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v5

    move v7, v3

    :goto_2
    if-ge v7, v5, :cond_9

    .line 3947
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 3945
    check-cast v9, Landroidx/compose/ui/layout/Measurable;

    .line 1005
    invoke-static {v9}, Landroidx/compose/ui/layout/LayoutIdKt;->getLayoutId(Landroidx/compose/ui/layout/Measurable;)Ljava/lang/Object;

    move-result-object v10

    sget-object v11, Landroidx/compose/material3/SliderComponents;->TRACK:Landroidx/compose/material3/SliderComponents;

    if-ne v10, v11, :cond_8

    .line 1007
    iget-object v1, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$orientation:Landroidx/compose/foundation/gestures/Orientation;

    sget-object v5, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v1, v5, :cond_1

    .line 1010
    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v1

    shl-int/lit8 v5, v2, 0x1

    sub-int/2addr v1, v5

    neg-int v15, v1

    const/16 v16, 0x1

    const/16 v17, 0x0

    const/4 v14, 0x0

    invoke-static/range {v12 .. v17}, Landroidx/compose/ui/unit/ConstraintsKt;->offset-NN6Ew-U$default(JIIILjava/lang/Object;)J

    move-result-wide v18

    const/16 v24, 0xe

    const/16 v25, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    .line 1011
    invoke-static/range {v18 .. v25}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v7

    .line 1008
    invoke-interface {v9, v7, v8}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v1

    goto :goto_3

    .line 1016
    :cond_1
    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v1

    shl-int/lit8 v5, v2, 0x1

    sub-int/2addr v1, v5

    neg-int v14, v1

    const/16 v16, 0x2

    const/16 v17, 0x0

    const/4 v15, 0x0

    move-wide/from16 v12, p3

    invoke-static/range {v12 .. v17}, Landroidx/compose/ui/unit/ConstraintsKt;->offset-NN6Ew-U$default(JIIILjava/lang/Object;)J

    move-result-wide v18

    const/16 v24, 0xb

    const/16 v25, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    .line 1017
    invoke-static/range {v18 .. v25}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v7

    .line 1014
    invoke-interface {v9, v7, v8}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v1

    :goto_3
    move-object v11, v1

    .line 1026
    new-instance v1, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 1027
    iget-object v5, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$state:Landroidx/compose/material3/SliderState;

    invoke-virtual {v5}, Landroidx/compose/material3/SliderState;->getCoercedValueAsFraction()F

    move-result v5

    .line 1029
    iget-object v7, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$state:Landroidx/compose/material3/SliderState;

    invoke-virtual {v7}, Landroidx/compose/material3/SliderState;->getTickFractions$androidx_compose_material3_material3()[F

    move-result-object v7

    invoke-static {v7}, Lkotlin/collections/ArraysKt;->firstOrNull([F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(FLjava/lang/Float;)Z

    move-result v7

    const/4 v8, 0x1

    if-nez v7, :cond_2

    .line 1030
    iget-object v7, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$state:Landroidx/compose/material3/SliderState;

    invoke-virtual {v7}, Landroidx/compose/material3/SliderState;->getTickFractions$androidx_compose_material3_material3()[F

    move-result-object v7

    invoke-static {v7}, Lkotlin/collections/ArraysKt;->lastOrNull([F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(FLjava/lang/Float;)Z

    move-result v7

    if-nez v7, :cond_2

    move v7, v3

    goto :goto_4

    :cond_2
    move v7, v8

    .line 1032
    :goto_4
    invoke-static {}, Landroidx/compose/material3/SliderKt;->getCornerSizeAlignmentLine()Landroidx/compose/ui/layout/VerticalAlignmentLine;

    move-result-object v9

    check-cast v9, Landroidx/compose/ui/layout/AlignmentLine;

    invoke-virtual {v11, v9}, Landroidx/compose/ui/layout/Placeable;->get(Landroidx/compose/ui/layout/AlignmentLine;)I

    move-result v9

    const/high16 v10, -0x80000000

    if-eq v9, v10, :cond_3

    move v3, v9

    .line 1036
    :cond_3
    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v9

    shl-int/2addr v2, v8

    sub-int/2addr v9, v2

    .line 1037
    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v8

    sub-int/2addr v8, v2

    .line 1039
    iget-object v2, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$orientation:Landroidx/compose/foundation/gestures/Orientation;

    sget-object v10, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-ne v2, v10, :cond_6

    .line 1040
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v2

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1041
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v9

    add-int/2addr v9, v8

    .line 1042
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v10

    sub-int v10, v2, v10

    div-int/lit8 v10, v10, 0x2

    .line 1043
    div-int/lit8 v8, v8, 0x2

    .line 1044
    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v12

    sub-int v12, v2, v12

    div-int/lit8 v12, v12, 0x2

    .line 1046
    iget-object v13, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$state:Landroidx/compose/material3/SliderState;

    invoke-virtual {v13}, Landroidx/compose/material3/SliderState;->getSteps()I

    move-result v13

    if-lez v13, :cond_4

    if-nez v7, :cond_4

    .line 1047
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v7

    shl-int/lit8 v13, v3, 0x1

    sub-int/2addr v7, v13

    int-to-float v7, v7

    mul-float/2addr v7, v5

    invoke-static {v7}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v5

    add-int/2addr v5, v3

    goto :goto_5

    .line 1050
    :cond_4
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v5

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v5

    .line 1053
    :goto_5
    iget-boolean v3, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$reverseVerticalDirection:Z

    if-eqz v3, :cond_5

    .line 1054
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v3

    sub-int v5, v3, v5

    .line 1052
    :cond_5
    iput v5, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 1058
    iget v3, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    sub-int v5, v8, v5

    add-int/2addr v3, v5

    iput v3, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    move v13, v8

    goto :goto_7

    .line 1060
    :cond_6
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v2

    add-int/2addr v2, v9

    .line 1061
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v10

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 1062
    div-int/lit8 v10, v9, 0x2

    .line 1063
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v9

    sub-int v9, v8, v9

    div-int/lit8 v9, v9, 0x2

    .line 1065
    iget-object v12, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$state:Landroidx/compose/material3/SliderState;

    invoke-virtual {v12}, Landroidx/compose/material3/SliderState;->getSteps()I

    move-result v12

    if-lez v12, :cond_7

    if-nez v7, :cond_7

    .line 1066
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v7

    shl-int/lit8 v12, v3, 0x1

    sub-int/2addr v7, v12

    int-to-float v7, v7

    mul-float/2addr v7, v5

    invoke-static {v7}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v5

    add-int/2addr v5, v3

    goto :goto_6

    .line 1069
    :cond_7
    invoke-virtual {v11}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v5

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v5

    :goto_6
    add-int/2addr v5, v10

    .line 1071
    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int v12, v5, v3

    .line 1072
    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v3

    sub-int v3, v8, v3

    div-int/lit8 v3, v3, 0x2

    iput v3, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    move v13, v9

    move v9, v8

    :goto_7
    move v5, v2

    move v15, v12

    move v12, v10

    .line 1075
    iget-object v0, v0, Landroidx/compose/material3/SliderKt$SliderImpl$2$1;->$state:Landroidx/compose/material3/SliderState;

    invoke-virtual {v0, v5, v9}, Landroidx/compose/material3/SliderState;->updateDimensions$androidx_compose_material3_material3(II)V

    .line 1077
    new-instance v8, Landroidx/compose/material3/SliderKt$SliderImpl$2$1$$ExternalSyntheticLambda0;

    move-object/from16 v16, v1

    move-object v14, v6

    move-object v10, v8

    invoke-direct/range {v10 .. v16}, Landroidx/compose/material3/SliderKt$SliderImpl$2$1$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/ui/layout/Placeable;IILandroidx/compose/ui/layout/Placeable;ILkotlin/jvm/internal/Ref$IntRef;)V

    move v6, v9

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v10}, Landroidx/compose/ui/layout/MeasureScope;->layout$default(Landroidx/compose/ui/layout/MeasureScope;IILjava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/layout/MeasureResult;

    move-result-object v0

    return-object v0

    :cond_8
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v4, p1

    move-wide/from16 v12, p3

    goto/16 :goto_2

    .line 3951
    :cond_9
    invoke-static {v8}, Landroidx/compose/ui/util/ListUtilsKt;->throwNoSuchElementException(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, Lkotlin/KotlinNothingValueException;

    invoke-direct {v0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw v0

    :cond_a
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v4, p1

    goto/16 :goto_1

    .line 3944
    :cond_b
    invoke-static {v8}, Landroidx/compose/ui/util/ListUtilsKt;->throwNoSuchElementException(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, Lkotlin/KotlinNothingValueException;

    invoke-direct {v0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw v0
.end method
