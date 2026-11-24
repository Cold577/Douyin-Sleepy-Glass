.class public final Landroidx/compose/material3/ScaffoldKt;
.super Ljava/lang/Object;
.source "Scaffold.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nScaffold.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Scaffold.kt\nandroidx/compose/material3/ScaffoldKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,386:1\n1047#2,6:387\n1047#2,6:393\n1047#2,6:399\n1047#2,6:405\n118#3:411\n35#4,5:412\n35#4,5:417\n35#4,5:422\n35#4,5:427\n35#4,5:432\n151#4,2:437\n35#4,5:439\n153#4:444\n169#4,12:445\n151#4,2:457\n35#4,5:459\n153#4:464\n169#4,12:465\n169#4,12:477\n440#4,2:489\n35#4,3:491\n39#4:496\n442#4:497\n169#4,12:498\n169#4,12:510\n151#4,2:522\n35#4,5:524\n153#4:529\n169#4,12:530\n151#4,2:542\n35#4,5:544\n153#4:549\n1#5:494\n1#5:495\n*S KotlinDebug\n*F\n+ 1 Scaffold.kt\nandroidx/compose/material3/ScaffoldKt\n*L\n99#1:387,6\n102#1:393,6\n147#1:399,6\n163#1:405,6\n370#1:411\n279#1:412,5\n280#1:417,5\n281#1:422,5\n292#1:427,5\n301#1:432,5\n175#1:437,2\n175#1:439,5\n175#1:444\n178#1:445,12\n181#1:457,2\n181#1:459,5\n181#1:464\n185#1:465,12\n186#1:477,12\n189#1:489,2\n189#1:491,3\n189#1:496\n189#1:497\n197#1:498,12\n198#1:510,12\n228#1:522,2\n228#1:524,5\n228#1:529\n232#1:530,12\n274#1:542,2\n274#1:544,5\n274#1:549\n189#1:495\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0005\u001a\u00ae\u0001\u0010\u0000\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0013\u0008\u0002\u0010\u0004\u001a\r\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\u00062\u0013\u0008\u0002\u0010\u0007\u001a\r\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\u00062\u0013\u0008\u0002\u0010\u0008\u001a\r\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\u00062\u0013\u0008\u0002\u0010\t\u001a\r\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\u00062\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u00102\u0017\u0010\u0011\u001a\u0013\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00010\u0012\u00a2\u0006\u0002\u0008\u0006H\u0007\u00a2\u0006\u0004\u0008\u0014\u0010\u0015\u001a\u0084\u0001\u0010\u0016\u001a\u00020\u00012\u0006\u0010\u0017\u001a\u00020\u000b2\u0011\u0010\u0004\u001a\r\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\u00062\u0017\u0010\u0011\u001a\u0013\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00010\u0012\u00a2\u0006\u0002\u0008\u00062\u0011\u0010\u0018\u001a\r\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\u00062\u0011\u0010\u0019\u001a\r\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\u00062\u0006\u0010\u000f\u001a\u00020\u00102\u0011\u0010\u0007\u001a\r\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\u0006H\u0003\u00a2\u0006\u0004\u0008\u001a\u0010\u001b\"\u0014\u0010\u001c\u001a\u00020\u001d8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u001f\"\u000e\u0010 \u001a\u00020!X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\"\u001a\u00020!X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010#\u001a\u00020!X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010$\u001a\u00020!X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010%\u001a\u00020!X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006&"
    }
    d2 = {
        "Scaffold",
        "",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "topBar",
        "Lkotlin/Function0;",
        "Landroidx/compose/runtime/Composable;",
        "bottomBar",
        "snackbarHost",
        "floatingActionButton",
        "floatingActionButtonPosition",
        "Landroidx/compose/material3/FabPosition;",
        "containerColor",
        "Landroidx/compose/ui/graphics/Color;",
        "contentColor",
        "contentWindowInsets",
        "Landroidx/compose/foundation/layout/WindowInsets;",
        "content",
        "Lkotlin/Function1;",
        "Landroidx/compose/foundation/layout/PaddingValues;",
        "Scaffold-TvnljyQ",
        "(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;IJJLandroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V",
        "ScaffoldLayout",
        "fabPosition",
        "snackbar",
        "fab",
        "ScaffoldLayout-FMILGgc",
        "(ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V",
        "FabSpacing",
        "Landroidx/compose/ui/unit/Dp;",
        "getFabSpacing",
        "()F",
        "ContentZIndex",
        "",
        "TopBarZIndex",
        "SnackbarZIndex",
        "BottomBarZIndex",
        "FabZIndex",
        "androidx.compose.material3:material3"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final BottomBarZIndex:F = 3.0f

.field private static final ContentZIndex:F = 0.0f

.field private static final FabZIndex:F = 4.0f

.field private static final SnackbarZIndex:F = 2.0f

.field private static final TopBarZIndex:F = 1.0f


# direct methods
.method public static synthetic $r8$lambda$A8Ql4frQ8rgxvKFg-ckjH4Pbi5A(Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/functions/Function2;Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;Lkotlin/jvm/functions/Function3;Landroidx/compose/ui/layout/SubcomposeMeasureScope;Landroidx/compose/ui/unit/Constraints;)Landroidx/compose/ui/layout/MeasureResult;
    .locals 0

    invoke-static/range {p0 .. p9}, Landroidx/compose/material3/ScaffoldKt;->ScaffoldLayout_FMILGgc$lambda$1$0(Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/functions/Function2;Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;Lkotlin/jvm/functions/Function3;Landroidx/compose/ui/layout/SubcomposeMeasureScope;Landroidx/compose/ui/unit/Constraints;)Landroidx/compose/ui/layout/MeasureResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CI0WQnZo3l9w7Rv4r5kdESJ_-sQ(Landroidx/compose/material3/internal/MutableWindowInsets;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/WindowInsets;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/compose/material3/ScaffoldKt;->Scaffold_TvnljyQ$lambda$1$0(Landroidx/compose/material3/internal/MutableWindowInsets;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/WindowInsets;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$NSCbmXXeL36eBlaEJj1RC7pnbko(Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroidx/compose/material3/FabPlacement;Ljava/util/List;IILandroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/ui/layout/SubcomposeMeasureScope;IILjava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p14}, Landroidx/compose/material3/ScaffoldKt;->ScaffoldLayout_FMILGgc$lambda$1$0$13(Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroidx/compose/material3/FabPlacement;Ljava/util/List;IILandroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/ui/layout/SubcomposeMeasureScope;IILjava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$W3WuQGinItyPJBLx4IDCRjLF_tI(Lkotlin/jvm/functions/Function3;Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Landroidx/compose/material3/ScaffoldKt;->ScaffoldLayout_FMILGgc$lambda$1$0$11(Lkotlin/jvm/functions/Function3;Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final Scaffold-TvnljyQ(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;IJJLandroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;IJJ",
            "Landroidx/compose/foundation/layout/WindowInsets;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/PaddingValues;",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    move/from16 v13, p13

    move/from16 v14, p14

    const v0, -0x4835c278

    move-object/from16 v1, p12

    .line 98
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v1

    const-string v2, "C(Scaffold)N(modifier,topBar,bottomBar,snackbarHost,floatingActionButton,floatingActionButtonPosition:c#material3.FabPosition,containerColor:c#ui.graphics.Color,contentColor:c#ui.graphics.Color,contentWindowInsets,content)98@5083L74,101@5241L224,107@5542L315,99@5162L695:Scaffold.kt#uh7d8r"

    invoke-static {v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v14, 0x1

    if-eqz v2, :cond_0

    or-int/lit8 v3, v13, 0x6

    move v4, v3

    goto :goto_1

    :cond_0
    and-int/lit8 v3, v13, 0x6

    if-nez v3, :cond_2

    move-object/from16 v3, p0

    invoke-interface {v1, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x4

    goto :goto_0

    :cond_1
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v13

    goto :goto_1

    :cond_2
    move v4, v13

    :goto_1
    and-int/lit8 v5, v14, 0x2

    if-eqz v5, :cond_3

    or-int/lit8 v4, v4, 0x30

    goto :goto_3

    :cond_3
    and-int/lit8 v6, v13, 0x30

    if-nez v6, :cond_5

    move-object/from16 v6, p1

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x20

    goto :goto_2

    :cond_4
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v4, v7

    goto :goto_4

    :cond_5
    :goto_3
    move-object/from16 v6, p1

    :goto_4
    and-int/lit8 v7, v14, 0x4

    if-eqz v7, :cond_6

    or-int/lit16 v4, v4, 0x180

    goto :goto_6

    :cond_6
    and-int/lit16 v8, v13, 0x180

    if-nez v8, :cond_8

    move-object/from16 v8, p2

    invoke-interface {v1, v8}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    const/16 v9, 0x100

    goto :goto_5

    :cond_7
    const/16 v9, 0x80

    :goto_5
    or-int/2addr v4, v9

    goto :goto_7

    :cond_8
    :goto_6
    move-object/from16 v8, p2

    :goto_7
    and-int/lit8 v9, v14, 0x8

    if-eqz v9, :cond_9

    or-int/lit16 v4, v4, 0xc00

    goto :goto_9

    :cond_9
    and-int/lit16 v10, v13, 0xc00

    if-nez v10, :cond_b

    move-object/from16 v10, p3

    invoke-interface {v1, v10}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    const/16 v11, 0x800

    goto :goto_8

    :cond_a
    const/16 v11, 0x400

    :goto_8
    or-int/2addr v4, v11

    goto :goto_a

    :cond_b
    :goto_9
    move-object/from16 v10, p3

    :goto_a
    and-int/lit8 v11, v14, 0x10

    if-eqz v11, :cond_c

    or-int/lit16 v4, v4, 0x6000

    goto :goto_c

    :cond_c
    and-int/lit16 v12, v13, 0x6000

    if-nez v12, :cond_e

    move-object/from16 v12, p4

    invoke-interface {v1, v12}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_d

    const/16 v15, 0x4000

    goto :goto_b

    :cond_d
    const/16 v15, 0x2000

    :goto_b
    or-int/2addr v4, v15

    goto :goto_d

    :cond_e
    :goto_c
    move-object/from16 v12, p4

    :goto_d
    const/high16 v15, 0x30000

    and-int/2addr v15, v13

    if-nez v15, :cond_11

    and-int/lit8 v15, v14, 0x20

    if-nez v15, :cond_f

    move/from16 v15, p5

    invoke-interface {v1, v15}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v16

    if-eqz v16, :cond_10

    const/high16 v16, 0x20000

    goto :goto_e

    :cond_f
    move/from16 v15, p5

    :cond_10
    const/high16 v16, 0x10000

    :goto_e
    or-int v4, v4, v16

    goto :goto_f

    :cond_11
    move/from16 v15, p5

    :goto_f
    const/high16 v16, 0x180000

    and-int v16, v13, v16

    if-nez v16, :cond_13

    and-int/lit8 v16, v14, 0x40

    move/from16 p12, v2

    if-nez v16, :cond_12

    move-wide/from16 v2, p6

    invoke-interface {v1, v2, v3}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v16

    if-eqz v16, :cond_12

    const/high16 v16, 0x100000

    goto :goto_10

    :cond_12
    const/high16 v16, 0x80000

    :goto_10
    or-int v4, v4, v16

    goto :goto_11

    :cond_13
    move/from16 p12, v2

    :goto_11
    const/high16 v16, 0xc00000

    and-int v17, v13, v16

    if-nez v17, :cond_15

    and-int/lit16 v0, v14, 0x80

    if-nez v0, :cond_14

    move-wide/from16 v2, p8

    invoke-interface {v1, v2, v3}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v0

    if-eqz v0, :cond_14

    const/high16 v0, 0x800000

    goto :goto_12

    :cond_14
    const/high16 v0, 0x400000

    :goto_12
    or-int/2addr v4, v0

    :cond_15
    const/high16 v0, 0x6000000

    and-int v18, v13, v0

    move/from16 v19, v0

    if-nez v18, :cond_17

    and-int/lit16 v0, v14, 0x100

    if-nez v0, :cond_16

    move-object/from16 v0, p10

    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_16

    const/high16 v20, 0x4000000

    goto :goto_13

    :cond_16
    const/high16 v20, 0x2000000

    :goto_13
    or-int v4, v4, v20

    :cond_17
    const/high16 v20, 0x30000000

    and-int v20, v13, v20

    if-nez v20, :cond_19

    move-object/from16 v0, p11

    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_18

    const/high16 v20, 0x20000000

    goto :goto_14

    :cond_18
    const/high16 v20, 0x10000000

    :goto_14
    or-int v4, v4, v20

    :cond_19
    const v20, 0x12492493

    and-int v0, v4, v20

    const v2, 0x12492492

    if-eq v0, v2, :cond_1a

    const/4 v0, 0x1

    goto :goto_15

    :cond_1a
    const/4 v0, 0x0

    :goto_15
    and-int/lit8 v2, v4, 0x1

    invoke-interface {v1, v0, v2}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v0, "93@4847L11,94@4897L31,95@4987L19"

    invoke-static {v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, v13, 0x1

    const v2, -0xe000001

    const v21, -0x1c00001

    const v22, -0x380001

    const v23, -0x70001

    if-eqz v0, :cond_1f

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 87
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v0, v14, 0x20

    if-eqz v0, :cond_1b

    and-int v4, v4, v23

    :cond_1b
    and-int/lit8 v0, v14, 0x40

    if-eqz v0, :cond_1c

    and-int v4, v4, v22

    :cond_1c
    and-int/lit16 v0, v14, 0x80

    if-eqz v0, :cond_1d

    and-int v4, v4, v21

    :cond_1d
    and-int/lit16 v0, v14, 0x100

    if-eqz v0, :cond_1e

    and-int/2addr v4, v2

    :cond_1e
    move-object/from16 v0, p0

    move-wide/from16 v2, p6

    move-object v5, v6

    move-object v6, v8

    move-object v7, v10

    move-object v8, v12

    move v9, v15

    move/from16 v12, v19

    move-wide/from16 v19, p8

    move-object/from16 v10, p10

    goto/16 :goto_1f

    :cond_1f
    if-eqz p12, :cond_20

    .line 88
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    goto :goto_16

    :cond_20
    move-object/from16 v0, p0

    :goto_16
    if-eqz v5, :cond_21

    sget-object v5, Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;->INSTANCE:Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;

    invoke-virtual {v5}, Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;->getLambda$-39202156$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function2;

    move-result-object v5

    goto :goto_17

    :cond_21
    move-object v5, v6

    :goto_17
    if-eqz v7, :cond_22

    sget-object v6, Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;->INSTANCE:Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;

    invoke-virtual {v6}, Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;->getLambda$1582488484$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    goto :goto_18

    :cond_22
    move-object v6, v8

    :goto_18
    if-eqz v9, :cond_23

    sget-object v7, Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;->INSTANCE:Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;

    invoke-virtual {v7}, Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;->getLambda$414328099$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    goto :goto_19

    :cond_23
    move-object v7, v10

    :goto_19
    if-eqz v11, :cond_24

    sget-object v8, Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;->INSTANCE:Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;

    invoke-virtual {v8}, Landroidx/compose/material3/ComposableSingletons$ScaffoldKt;->getLambda$-1514016380$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function2;

    move-result-object v8

    goto :goto_1a

    :cond_24
    move-object v8, v12

    :goto_1a
    and-int/lit8 v9, v14, 0x20

    if-eqz v9, :cond_25

    .line 93
    sget-object v9, Landroidx/compose/material3/FabPosition;->Companion:Landroidx/compose/material3/FabPosition$Companion;

    invoke-virtual {v9}, Landroidx/compose/material3/FabPosition$Companion;->getEnd-ERTFSPs()I

    move-result v9

    and-int v4, v4, v23

    goto :goto_1b

    :cond_25
    move v9, v15

    :goto_1b
    and-int/lit8 v10, v14, 0x40

    const/4 v11, 0x6

    if-eqz v10, :cond_26

    .line 94
    sget-object v10, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    invoke-virtual {v10, v1, v11}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/compose/material3/ColorScheme;->getBackground-0d7_KjU()J

    move-result-wide v23

    and-int v4, v4, v22

    move/from16 v22, v2

    move-wide/from16 v2, v23

    goto :goto_1c

    :cond_26
    move/from16 v22, v2

    move-wide/from16 v2, p6

    :goto_1c
    and-int/lit16 v10, v14, 0x80

    if-eqz v10, :cond_27

    shr-int/lit8 v10, v4, 0x12

    and-int/lit8 v10, v10, 0xe

    .line 95
    invoke-static {v2, v3, v1, v10}, Landroidx/compose/material3/ColorSchemeKt;->contentColorFor-ek8zF_U(JLandroidx/compose/runtime/Composer;I)J

    move-result-wide v23

    and-int v4, v4, v21

    goto :goto_1d

    :cond_27
    move-wide/from16 v23, p8

    :goto_1d
    and-int/lit16 v10, v14, 0x100

    if-eqz v10, :cond_28

    .line 96
    sget-object v10, Landroidx/compose/material3/ScaffoldDefaults;->INSTANCE:Landroidx/compose/material3/ScaffoldDefaults;

    invoke-virtual {v10, v1, v11}, Landroidx/compose/material3/ScaffoldDefaults;->getContentWindowInsets(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object v10

    and-int v4, v4, v22

    goto :goto_1e

    :cond_28
    move-object/from16 v10, p10

    :goto_1e
    move/from16 v12, v19

    move-wide/from16 v19, v23

    .line 87
    :goto_1f
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v15

    if-eqz v15, :cond_29

    const/4 v15, -0x1

    const-string v11, "androidx.compose.material3.Scaffold (Scaffold.kt:97)"

    move/from16 p1, v12

    const v12, -0x4835c278

    invoke-static {v12, v4, v15, v11}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    goto :goto_20

    :cond_29
    move/from16 p1, v12

    :goto_20
    const v11, -0x11cebbce

    const-string v12, "CC(remember):Scaffold.kt#9igjgp"

    .line 99
    invoke-static {v1, v11, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/high16 v11, 0xe000000

    and-int/2addr v11, v4

    xor-int v11, v11, p1

    const/high16 v12, 0x4000000

    if-le v11, v12, :cond_2a

    invoke-interface {v1, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_2b

    :cond_2a
    and-int v15, v4, p1

    if-ne v15, v12, :cond_2c

    :cond_2b
    const/4 v12, 0x1

    goto :goto_21

    :cond_2c
    const/4 v12, 0x0

    .line 387
    :goto_21
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v15

    if-nez v12, :cond_2d

    .line 388
    sget-object v12, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v12}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v12

    if-ne v15, v12, :cond_2e

    .line 99
    :cond_2d
    new-instance v15, Landroidx/compose/material3/internal/MutableWindowInsets;

    invoke-direct {v15, v10}, Landroidx/compose/material3/internal/MutableWindowInsets;-><init>(Landroidx/compose/foundation/layout/WindowInsets;)V

    .line 390
    invoke-interface {v1, v15}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 99
    :cond_2e
    check-cast v15, Landroidx/compose/material3/internal/MutableWindowInsets;

    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v12, -0x11cea778

    move-wide/from16 p8, v2

    .line 102
    const-string v2, "CC(remember):Scaffold.kt#9igjgp"

    invoke-static {v1, v12, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v1, v15}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v12, 0x4000000

    if-le v11, v12, :cond_2f

    invoke-interface {v1, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    :cond_2f
    and-int v3, v4, p1

    if-ne v3, v12, :cond_31

    :cond_30
    const/4 v3, 0x1

    goto :goto_22

    :cond_31
    const/4 v3, 0x0

    :goto_22
    or-int/2addr v2, v3

    .line 393
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_32

    .line 394
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v3, v2, :cond_33

    .line 102
    :cond_32
    new-instance v3, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda0;

    invoke-direct {v3, v15, v10}, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/material3/internal/MutableWindowInsets;Landroidx/compose/foundation/layout/WindowInsets;)V

    .line 396
    invoke-interface {v1, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 102
    :cond_33
    check-cast v3, Lkotlin/jvm/functions/Function1;

    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v0, v3}, Landroidx/compose/foundation/layout/WindowInsetsPaddingKt;->onConsumedWindowInsetsChanged(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 108
    new-instance v3, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda1;

    move-object/from16 p3, p11

    move-object/from16 p0, v3

    move-object/from16 p2, v5

    move-object/from16 p7, v6

    move-object/from16 p4, v7

    move-object/from16 p5, v8

    move/from16 p1, v9

    move-object/from16 p6, v15

    invoke-direct/range {p0 .. p7}, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda1;-><init>(ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/material3/internal/MutableWindowInsets;Lkotlin/jvm/functions/Function2;)V

    const/16 v11, 0x36

    const v12, 0x329906e3

    const/4 v15, 0x1

    invoke-static {v12, v15, v3, v1, v11}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Lkotlin/jvm/functions/Function2;

    shr-int/lit8 v4, v4, 0xc

    and-int/lit16 v3, v4, 0x380

    or-int v3, v3, v16

    and-int/lit16 v4, v4, 0x1c00

    or-int v26, v3, v4

    const/16 v27, 0x72

    const/16 v16, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-wide/from16 v17, p8

    move-object/from16 v25, v1

    move-object v15, v2

    .line 100
    invoke-static/range {v15 .. v27}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_34
    move-object v1, v0

    move-object v2, v5

    move-object v3, v6

    move-object v4, v7

    move-object v5, v8

    move v6, v9

    move-object v11, v10

    move-wide/from16 v7, v17

    move-wide/from16 v9, v19

    goto :goto_23

    :cond_35
    move-object/from16 v25, v1

    .line 87
    invoke-interface/range {v25 .. v25}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v1, p0

    move-object/from16 v11, p10

    move-object v2, v6

    move-object v3, v8

    move-object v4, v10

    move-object v5, v12

    move v6, v15

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    .line 119
    :goto_23
    invoke-interface/range {v25 .. v25}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v15

    if-eqz v15, :cond_36

    new-instance v0, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda2;

    move-object/from16 v12, p11

    invoke-direct/range {v0 .. v14}, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;IJJLandroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function3;II)V

    invoke-interface {v15, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_36
    return-void
.end method

.method private static final ScaffoldLayout-FMILGgc(ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/PaddingValues;",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/foundation/layout/WindowInsets;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "I)V"
        }
    .end annotation

    move/from16 v8, p8

    const v0, -0x10b4d90d

    move-object/from16 v1, p7

    .line 142
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v1

    const-string v2, "C(ScaffoldLayout)N(fabPosition:c#material3.FabPosition,topBar,content,snackbar,fab,contentWindowInsets,bottomBar)146@7050L626,162@7699L6431,162@7682L6448:Scaffold.kt#uh7d8r"

    invoke-static {v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v8, 0x6

    move/from16 v14, p0

    if-nez v2, :cond_1

    invoke-interface {v1, v14}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v8

    goto :goto_1

    :cond_1
    move v2, v8

    :goto_1
    and-int/lit8 v4, v8, 0x30

    move-object/from16 v11, p1

    if-nez v4, :cond_3

    invoke-interface {v1, v11}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v2, v4

    :cond_3
    and-int/lit16 v4, v8, 0x180

    if-nez v4, :cond_5

    move-object/from16 v4, p2

    invoke-interface {v1, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x100

    goto :goto_3

    :cond_4
    const/16 v7, 0x80

    :goto_3
    or-int/2addr v2, v7

    goto :goto_4

    :cond_5
    move-object/from16 v4, p2

    :goto_4
    and-int/lit16 v7, v8, 0xc00

    move-object/from16 v12, p3

    if-nez v7, :cond_7

    invoke-interface {v1, v12}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v7, 0x800

    goto :goto_5

    :cond_6
    const/16 v7, 0x400

    :goto_5
    or-int/2addr v2, v7

    :cond_7
    and-int/lit16 v7, v8, 0x6000

    move-object/from16 v13, p4

    if-nez v7, :cond_9

    invoke-interface {v1, v13}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    const/16 v7, 0x4000

    goto :goto_6

    :cond_8
    const/16 v7, 0x2000

    :goto_6
    or-int/2addr v2, v7

    :cond_9
    const/high16 v7, 0x30000

    and-int/2addr v7, v8

    const/high16 v15, 0x20000

    if-nez v7, :cond_b

    move-object/from16 v7, p5

    invoke-interface {v1, v7}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_a

    move/from16 v16, v15

    goto :goto_7

    :cond_a
    const/high16 v16, 0x10000

    :goto_7
    or-int v2, v2, v16

    goto :goto_8

    :cond_b
    move-object/from16 v7, p5

    :goto_8
    const/high16 v16, 0x180000

    and-int v16, v8, v16

    move-object/from16 v6, p6

    if-nez v16, :cond_d

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_c

    const/high16 v17, 0x100000

    goto :goto_9

    :cond_c
    const/high16 v17, 0x80000

    :goto_9
    or-int v2, v2, v17

    :cond_d
    const v17, 0x92493

    and-int v3, v2, v17

    const v10, 0x92492

    const/4 v9, 0x0

    const/4 v5, 0x1

    if-eq v3, v10, :cond_e

    move v3, v5

    goto :goto_a

    :cond_e
    move v3, v9

    :goto_a
    and-int/lit8 v10, v2, 0x1

    invoke-interface {v1, v3, v10}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_f

    const/4 v3, -0x1

    const-string v10, "androidx.compose.material3.ScaffoldLayout (Scaffold.kt:141)"

    invoke-static {v0, v2, v3, v10}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_f
    const v0, 0x491d8125

    .line 147
    const-string v3, "CC(remember):Scaffold.kt#9igjgp"

    invoke-static {v1, v0, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 399
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    .line 400
    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v0, v10, :cond_10

    .line 148
    new-instance v0, Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;

    invoke-direct {v0}, Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;-><init>()V

    .line 402
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 147
    :cond_10
    check-cast v0, Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;

    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v10, 0x491de8f2    # 646799.1f

    .line 163
    invoke-static {v1, v10, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/high16 v3, 0x70000

    and-int/2addr v3, v2

    if-ne v3, v15, :cond_11

    move v3, v5

    goto :goto_b

    :cond_11
    move v3, v9

    :goto_b
    and-int/lit8 v10, v2, 0x70

    const/16 v15, 0x20

    if-ne v10, v15, :cond_12

    move v10, v5

    goto :goto_c

    :cond_12
    move v10, v9

    :goto_c
    or-int/2addr v3, v10

    and-int/lit16 v10, v2, 0x1c00

    const/16 v15, 0x800

    if-ne v10, v15, :cond_13

    move v10, v5

    goto :goto_d

    :cond_13
    move v10, v9

    :goto_d
    or-int/2addr v3, v10

    const v10, 0xe000

    and-int/2addr v10, v2

    const/16 v15, 0x4000

    if-ne v10, v15, :cond_14

    move v10, v5

    goto :goto_e

    :cond_14
    move v10, v9

    :goto_e
    or-int/2addr v3, v10

    and-int/lit8 v10, v2, 0xe

    const/4 v15, 0x4

    if-ne v10, v15, :cond_15

    move v10, v5

    goto :goto_f

    :cond_15
    move v10, v9

    :goto_f
    or-int/2addr v3, v10

    const/high16 v10, 0x380000

    and-int/2addr v10, v2

    const/high16 v15, 0x100000

    if-ne v10, v15, :cond_16

    move v10, v5

    goto :goto_10

    :cond_16
    move v10, v9

    :goto_10
    or-int/2addr v3, v10

    and-int/lit16 v2, v2, 0x380

    const/16 v10, 0x100

    if-ne v2, v10, :cond_17

    move v2, v5

    goto :goto_11

    :cond_17
    move v2, v9

    :goto_11
    or-int/2addr v3, v2

    .line 405
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v3, :cond_18

    .line 406
    sget-object v3, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v3}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-eq v2, v3, :cond_18

    move/from16 v18, v9

    move-object v9, v2

    move/from16 v2, v18

    goto :goto_12

    :cond_18
    move v2, v9

    .line 163
    new-instance v9, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda5;

    move-object/from16 v16, v0

    move-object/from16 v17, v4

    move-object v15, v6

    move-object v10, v7

    invoke-direct/range {v9 .. v17}, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda5;-><init>(Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/functions/Function2;Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;Lkotlin/jvm/functions/Function3;)V

    .line 408
    invoke-interface {v1, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 163
    :goto_12
    check-cast v9, Lkotlin/jvm/functions/Function2;

    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/4 v0, 0x0

    invoke-static {v0, v9, v1, v2, v5}, Landroidx/compose/ui/layout/SubcomposeLayoutKt;->SubcomposeLayout(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_13

    .line 134
    :cond_19
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 306
    :cond_1a
    :goto_13
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v9

    if-eqz v9, :cond_1b

    new-instance v0, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda6;

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v8}, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda6;-><init>(ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;I)V

    invoke-interface {v9, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_1b
    return-void
.end method

.method private static final ScaffoldLayout_FMILGgc$lambda$1$0(Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/functions/Function2;Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;Lkotlin/jvm/functions/Function3;Landroidx/compose/ui/layout/SubcomposeMeasureScope;Landroidx/compose/ui/unit/Constraints;)Landroidx/compose/ui/layout/MeasureResult;
    .locals 23

    move-object/from16 v8, p0

    move/from16 v0, p4

    move-object/from16 v1, p6

    move-object/from16 v9, p8

    .line 164
    invoke-virtual/range {p9 .. p9}, Landroidx/compose/ui/unit/Constraints;->unbox-impl()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v6

    .line 165
    invoke-virtual/range {p9 .. p9}, Landroidx/compose/ui/unit/Constraints;->unbox-impl()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v10

    .line 167
    invoke-virtual/range {p9 .. p9}, Landroidx/compose/ui/unit/Constraints;->unbox-impl()J

    move-result-wide v11

    const/16 v17, 0xa

    const/16 v18, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v11 .. v18}, Landroidx/compose/ui/unit/Constraints;->copy-Zbe2FdA$default(JIIIIILjava/lang/Object;)J

    move-result-wide v2

    .line 170
    move-object v4, v9

    check-cast v4, Landroidx/compose/ui/unit/Density;

    invoke-interface {v9}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v5

    invoke-interface {v8, v4, v5}, Landroidx/compose/foundation/layout/WindowInsets;->getLeft(Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)I

    move-result v5

    .line 171
    invoke-interface {v9}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v7

    invoke-interface {v8, v4, v7}, Landroidx/compose/foundation/layout/WindowInsets;->getRight(Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)I

    move-result v7

    .line 172
    invoke-interface {v8, v4}, Landroidx/compose/foundation/layout/WindowInsets;->getBottom(Landroidx/compose/ui/unit/Density;)I

    move-result v11

    .line 175
    sget-object v12, Landroidx/compose/material3/ScaffoldLayoutContent;->TopBar:Landroidx/compose/material3/ScaffoldLayoutContent;

    move-object/from16 v13, p1

    invoke-interface {v9, v12, v13}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->subcompose(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/util/List;

    move-result-object v12

    .line 437
    new-instance v13, Ljava/util/ArrayList;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    .line 439
    move-object v14, v12

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->size()I

    move-result v14

    const/4 v15, 0x0

    :goto_0
    if-ge v15, v14, :cond_0

    .line 440
    invoke-interface {v12, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move/from16 v17, v6

    .line 438
    move-object v6, v13

    check-cast v6, Ljava/util/Collection;

    move/from16 p9, v7

    move-object/from16 v7, v16

    check-cast v7, Landroidx/compose/ui/layout/Measurable;

    .line 176
    invoke-interface {v7, v2, v3}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v7

    .line 438
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    move/from16 v7, p9

    move/from16 v6, v17

    goto :goto_0

    :cond_0
    move/from16 v17, v6

    move/from16 p9, v7

    .line 444
    check-cast v13, Ljava/util/List;

    .line 445
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v6

    const/4 v12, 0x1

    if-eqz v6, :cond_1

    const/4 v14, 0x0

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    .line 446
    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 447
    move-object v6, v14

    check-cast v6, Landroidx/compose/ui/layout/Placeable;

    .line 178
    invoke-virtual {v6}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v6

    .line 448
    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v15

    if-gt v12, v15, :cond_3

    move v7, v12

    .line 449
    :goto_1
    invoke-interface {v13, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    .line 450
    move-object/from16 v19, v18

    check-cast v19, Landroidx/compose/ui/layout/Placeable;

    .line 178
    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v12

    if-ge v6, v12, :cond_2

    move v6, v12

    move-object/from16 v14, v18

    :cond_2
    if-eq v7, v15, :cond_3

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    check-cast v14, Landroidx/compose/ui/layout/Placeable;

    if-eqz v14, :cond_4

    invoke-virtual {v14}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v6

    goto :goto_3

    :cond_4
    const/4 v6, 0x0

    .line 181
    :goto_3
    sget-object v7, Landroidx/compose/material3/ScaffoldLayoutContent;->Snackbar:Landroidx/compose/material3/ScaffoldLayoutContent;

    move-object/from16 v12, p2

    invoke-interface {v9, v7, v12}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->subcompose(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/util/List;

    move-result-object v7

    .line 457
    new-instance v12, Ljava/util/ArrayList;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v14

    invoke-direct {v12, v14}, Ljava/util/ArrayList;-><init>(I)V

    .line 459
    move-object v14, v7

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->size()I

    move-result v14

    const/4 v15, 0x0

    :goto_4
    if-ge v15, v14, :cond_5

    .line 460
    invoke-interface {v7, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 p2, v7

    .line 458
    move-object v7, v12

    check-cast v7, Ljava/util/Collection;

    move/from16 v19, v10

    move-object/from16 v10, v18

    check-cast v10, Landroidx/compose/ui/layout/Measurable;

    move-object/from16 v18, v12

    neg-int v12, v5

    sub-int v12, v12, p9

    move-object/from16 v20, v13

    neg-int v13, v11

    .line 182
    invoke-static {v2, v3, v12, v13}, Landroidx/compose/ui/unit/ConstraintsKt;->offset-NN6Ew-U(JII)J

    move-result-wide v12

    invoke-interface {v10, v12, v13}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v10

    .line 458
    invoke-interface {v7, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v7, p2

    move-object/from16 v12, v18

    move/from16 v10, v19

    move-object/from16 v13, v20

    goto :goto_4

    :cond_5
    move/from16 v19, v10

    move-object/from16 v18, v12

    move-object/from16 v20, v13

    .line 464
    move-object/from16 v12, v18

    check-cast v12, Ljava/util/List;

    .line 465
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_6

    const/4 v10, 0x0

    goto :goto_7

    :cond_6
    const/4 v7, 0x0

    .line 466
    invoke-interface {v12, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 467
    move-object v7, v10

    check-cast v7, Landroidx/compose/ui/layout/Placeable;

    .line 185
    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v7

    .line 468
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v13

    const/4 v14, 0x1

    if-gt v14, v13, :cond_8

    const/4 v14, 0x1

    .line 469
    :goto_5
    invoke-interface {v12, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    .line 470
    move-object/from16 v18, v15

    check-cast v18, Landroidx/compose/ui/layout/Placeable;

    move-object/from16 p2, v10

    .line 185
    invoke-virtual/range {v18 .. v18}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v10

    if-ge v7, v10, :cond_7

    move v7, v10

    move-object v10, v15

    goto :goto_6

    :cond_7
    move-object/from16 v10, p2

    :goto_6
    if-eq v14, v13, :cond_8

    add-int/lit8 v14, v14, 0x1

    goto :goto_5

    :cond_8
    :goto_7
    check-cast v10, Landroidx/compose/ui/layout/Placeable;

    if-eqz v10, :cond_9

    invoke-virtual {v10}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v7

    goto :goto_8

    :cond_9
    const/4 v7, 0x0

    .line 477
    :goto_8
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_a

    move/from16 p2, v7

    const/4 v13, 0x0

    goto :goto_a

    :cond_a
    const/4 v10, 0x0

    .line 478
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    .line 479
    move-object v10, v13

    check-cast v10, Landroidx/compose/ui/layout/Placeable;

    .line 186
    invoke-virtual {v10}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v10

    .line 480
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v14

    const/4 v15, 0x1

    if-gt v15, v14, :cond_c

    const/4 v15, 0x1

    .line 481
    :goto_9
    invoke-interface {v12, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    .line 482
    move-object/from16 v21, v18

    check-cast v21, Landroidx/compose/ui/layout/Placeable;

    move/from16 p2, v7

    .line 186
    invoke-virtual/range {v21 .. v21}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v7

    if-ge v10, v7, :cond_b

    move v10, v7

    move-object/from16 v13, v18

    :cond_b
    if-eq v15, v14, :cond_d

    add-int/lit8 v15, v15, 0x1

    move/from16 v7, p2

    goto :goto_9

    :cond_c
    move/from16 p2, v7

    :cond_d
    :goto_a
    check-cast v13, Landroidx/compose/ui/layout/Placeable;

    if-eqz v13, :cond_e

    invoke-virtual {v13}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v7

    goto :goto_b

    :cond_e
    const/4 v7, 0x0

    .line 189
    :goto_b
    sget-object v10, Landroidx/compose/material3/ScaffoldLayoutContent;->Fab:Landroidx/compose/material3/ScaffoldLayoutContent;

    move-object/from16 v13, p3

    invoke-interface {v9, v10, v13}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->subcompose(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/util/List;

    move-result-object v10

    .line 489
    new-instance v13, Ljava/util/ArrayList;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    .line 491
    move-object v14, v10

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->size()I

    move-result v14

    const/4 v15, 0x0

    :goto_c
    if-ge v15, v14, :cond_12

    .line 492
    invoke-interface {v10, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move/from16 v21, v7

    .line 490
    move-object/from16 v7, v18

    check-cast v7, Landroidx/compose/ui/layout/Measurable;

    move-object/from16 p3, v10

    neg-int v10, v5

    sub-int v10, v10, p9

    move/from16 v18, v5

    neg-int v5, v11

    move/from16 v22, v11

    .line 191
    invoke-static {v2, v3, v10, v5}, Landroidx/compose/ui/unit/ConstraintsKt;->offset-NN6Ew-U(JII)J

    move-result-wide v10

    invoke-interface {v7, v10, v11}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v5

    .line 192
    invoke-virtual {v5}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v7

    if-eqz v7, :cond_f

    invoke-virtual {v5}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v7

    if-nez v7, :cond_10

    :cond_f
    const/4 v5, 0x0

    :cond_10
    if-eqz v5, :cond_11

    .line 490
    move-object v7, v13

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_11
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v10, p3

    move/from16 v5, v18

    move/from16 v7, v21

    move/from16 v11, v22

    goto :goto_c

    :cond_12
    move/from16 v18, v5

    move/from16 v21, v7

    .line 497
    check-cast v13, Ljava/util/List;

    .line 196
    move-object v5, v13

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1d

    .line 498
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_13

    const/4 v5, 0x0

    goto :goto_e

    :cond_13
    const/4 v7, 0x0

    .line 499
    invoke-interface {v13, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 500
    move-object v7, v5

    check-cast v7, Landroidx/compose/ui/layout/Placeable;

    .line 197
    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v7

    .line 501
    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v10

    const/4 v14, 0x1

    if-gt v14, v10, :cond_15

    const/4 v11, 0x1

    .line 502
    :goto_d
    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 503
    move-object v15, v14

    check-cast v15, Landroidx/compose/ui/layout/Placeable;

    .line 197
    invoke-virtual {v15}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v15

    if-ge v7, v15, :cond_14

    move-object v5, v14

    move v7, v15

    :cond_14
    if-eq v11, v10, :cond_15

    add-int/lit8 v11, v11, 0x1

    goto :goto_d

    .line 509
    :cond_15
    :goto_e
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v5, Landroidx/compose/ui/layout/Placeable;

    .line 197
    invoke-virtual {v5}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v5

    .line 510
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_16

    const/4 v10, 0x0

    goto :goto_11

    :cond_16
    const/4 v7, 0x0

    .line 511
    invoke-interface {v13, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 512
    move-object v7, v10

    check-cast v7, Landroidx/compose/ui/layout/Placeable;

    .line 198
    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v7

    .line 513
    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v11

    const/4 v14, 0x1

    if-gt v14, v11, :cond_18

    const/4 v14, 0x1

    .line 514
    :goto_f
    invoke-interface {v13, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    .line 515
    move-object/from16 v22, v15

    check-cast v22, Landroidx/compose/ui/layout/Placeable;

    move-object/from16 p3, v10

    .line 198
    invoke-virtual/range {v22 .. v22}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v10

    if-ge v7, v10, :cond_17

    move v7, v10

    move-object v10, v15

    goto :goto_10

    :cond_17
    move-object/from16 v10, p3

    :goto_10
    if-eq v14, v11, :cond_18

    add-int/lit8 v14, v14, 0x1

    goto :goto_f

    .line 521
    :cond_18
    :goto_11
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v10, Landroidx/compose/ui/layout/Placeable;

    .line 198
    invoke-virtual {v10}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v7

    .line 202
    sget-object v10, Landroidx/compose/material3/FabPosition;->Companion:Landroidx/compose/material3/FabPosition$Companion;

    invoke-virtual {v10}, Landroidx/compose/material3/FabPosition$Companion;->getStart-ERTFSPs()I

    move-result v10

    invoke-static {v0, v10}, Landroidx/compose/material3/FabPosition;->equals-impl0(II)Z

    move-result v10

    if-eqz v10, :cond_1a

    .line 203
    invoke-interface {v9}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v10

    sget-object v11, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne v10, v11, :cond_19

    .line 204
    invoke-static {}, Landroidx/compose/material3/ScaffoldKt;->getFabSpacing()F

    move-result v10

    invoke-interface {v9, v10}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->roundToPx-0680j_4(F)I

    move-result v10

    :goto_12
    add-int v10, v10, v18

    goto :goto_14

    .line 206
    :cond_19
    invoke-static {}, Landroidx/compose/material3/ScaffoldKt;->getFabSpacing()F

    move-result v10

    invoke-interface {v9, v10}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->roundToPx-0680j_4(F)I

    move-result v10

    :goto_13
    sub-int v10, v17, v10

    sub-int/2addr v10, v5

    sub-int v10, v10, p9

    goto :goto_14

    .line 210
    :cond_1a
    sget-object v10, Landroidx/compose/material3/FabPosition;->Companion:Landroidx/compose/material3/FabPosition$Companion;

    invoke-virtual {v10}, Landroidx/compose/material3/FabPosition$Companion;->getEnd-ERTFSPs()I

    move-result v10

    invoke-static {v0, v10}, Landroidx/compose/material3/FabPosition;->equals-impl0(II)Z

    move-result v10

    if-nez v10, :cond_1b

    .line 211
    sget-object v10, Landroidx/compose/material3/FabPosition;->Companion:Landroidx/compose/material3/FabPosition$Companion;

    invoke-virtual {v10}, Landroidx/compose/material3/FabPosition$Companion;->getEndOverlay-ERTFSPs()I

    move-result v10

    invoke-static {v0, v10}, Landroidx/compose/material3/FabPosition;->equals-impl0(II)Z

    move-result v10

    if-nez v10, :cond_1b

    sub-int v10, v17, v5

    add-int v10, v10, v18

    sub-int v10, v10, p9

    .line 219
    div-int/lit8 v10, v10, 0x2

    goto :goto_14

    .line 212
    :cond_1b
    invoke-interface {v9}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v10

    sget-object v11, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne v10, v11, :cond_1c

    .line 213
    invoke-static {}, Landroidx/compose/material3/ScaffoldKt;->getFabSpacing()F

    move-result v10

    invoke-interface {v9, v10}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->roundToPx-0680j_4(F)I

    move-result v10

    goto :goto_13

    .line 215
    :cond_1c
    invoke-static {}, Landroidx/compose/material3/ScaffoldKt;->getFabSpacing()F

    move-result v10

    invoke-interface {v9, v10}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->roundToPx-0680j_4(F)I

    move-result v10

    goto :goto_12

    .line 222
    :goto_14
    new-instance v11, Landroidx/compose/material3/FabPlacement;

    invoke-direct {v11, v10, v5, v7}, Landroidx/compose/material3/FabPlacement;-><init>(III)V

    goto :goto_15

    :cond_1d
    const/4 v11, 0x0

    .line 228
    :goto_15
    sget-object v5, Landroidx/compose/material3/ScaffoldLayoutContent;->BottomBar:Landroidx/compose/material3/ScaffoldLayoutContent;

    move-object/from16 v7, p5

    invoke-interface {v9, v5, v7}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->subcompose(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/util/List;

    move-result-object v5

    .line 522
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    invoke-direct {v7, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 524
    move-object v10, v5

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v10

    const/4 v14, 0x0

    :goto_16
    if-ge v14, v10, :cond_1e

    .line 525
    invoke-interface {v5, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    move-object/from16 p3, v5

    .line 523
    move-object v5, v7

    check-cast v5, Ljava/util/Collection;

    check-cast v15, Landroidx/compose/ui/layout/Measurable;

    .line 229
    invoke-interface {v15, v2, v3}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v15

    .line 523
    invoke-interface {v5, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v5, p3

    goto :goto_16

    .line 529
    :cond_1e
    move-object v5, v7

    check-cast v5, Ljava/util/List;

    .line 530
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1f

    move-object/from16 p3, v5

    const/4 v10, 0x0

    goto :goto_18

    :cond_1f
    const/4 v7, 0x0

    .line 531
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 532
    move-object v14, v10

    check-cast v14, Landroidx/compose/ui/layout/Placeable;

    .line 232
    invoke-virtual {v14}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v14

    .line 533
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v15

    const/4 v7, 0x1

    if-gt v7, v15, :cond_21

    move v7, v14

    const/4 v14, 0x1

    .line 534
    :goto_17
    invoke-interface {v5, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    .line 535
    move-object/from16 v22, v18

    check-cast v22, Landroidx/compose/ui/layout/Placeable;

    move-object/from16 p3, v5

    .line 232
    invoke-virtual/range {v22 .. v22}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v5

    if-ge v7, v5, :cond_20

    move v7, v5

    move-object/from16 v10, v18

    :cond_20
    if-eq v14, v15, :cond_22

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v5, p3

    goto :goto_17

    :cond_21
    move-object/from16 p3, v5

    :cond_22
    :goto_18
    check-cast v10, Landroidx/compose/ui/layout/Placeable;

    if-eqz v10, :cond_23

    invoke-virtual {v10}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v14, v5

    goto :goto_19

    :cond_23
    const/4 v14, 0x0

    :goto_19
    if-eqz v11, :cond_25

    if-eqz v14, :cond_24

    .line 235
    sget-object v5, Landroidx/compose/material3/FabPosition;->Companion:Landroidx/compose/material3/FabPosition$Companion;

    invoke-virtual {v5}, Landroidx/compose/material3/FabPosition$Companion;->getEndOverlay-ERTFSPs()I

    move-result v5

    invoke-static {v0, v5}, Landroidx/compose/material3/FabPosition;->equals-impl0(II)Z

    move-result v0

    if-nez v0, :cond_24

    .line 242
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v11}, Landroidx/compose/material3/FabPlacement;->getHeight()I

    move-result v5

    add-int/2addr v0, v5

    invoke-static {}, Landroidx/compose/material3/ScaffoldKt;->getFabSpacing()F

    move-result v5

    invoke-interface {v9, v5}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->roundToPx-0680j_4(F)I

    move-result v5

    goto :goto_1a

    .line 236
    :cond_24
    invoke-virtual {v11}, Landroidx/compose/material3/FabPlacement;->getHeight()I

    move-result v0

    .line 237
    invoke-static {}, Landroidx/compose/material3/ScaffoldKt;->getFabSpacing()F

    move-result v5

    invoke-interface {v9, v5}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->roundToPx-0680j_4(F)I

    move-result v5

    add-int/2addr v0, v5

    .line 238
    invoke-interface {v8, v4}, Landroidx/compose/foundation/layout/WindowInsets;->getBottom(Landroidx/compose/ui/unit/Density;)I

    move-result v5

    :goto_1a
    add-int/2addr v0, v5

    .line 243
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    goto :goto_1b

    :cond_25
    const/4 v7, 0x0

    :goto_1b
    if-eqz p2, :cond_28

    if-eqz v7, :cond_26

    .line 249
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1c

    :cond_26
    if-eqz v14, :cond_27

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1c

    .line 251
    :cond_27
    invoke-interface {v8, v4}, Landroidx/compose/foundation/layout/WindowInsets;->getBottom(Landroidx/compose/ui/unit/Density;)I

    move-result v0

    :goto_1c
    add-int v0, p2, v0

    move-object/from16 v16, v11

    move v11, v0

    goto :goto_1d

    :cond_28
    move-object/from16 v16, v11

    const/4 v11, 0x0

    .line 257
    :goto_1d
    invoke-static {v8, v4}, Landroidx/compose/foundation/layout/WindowInsetsKt;->asPaddingValues(Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/ui/unit/Density;)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v0

    .line 261
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_29

    .line 262
    invoke-interface {v0}, Landroidx/compose/foundation/layout/PaddingValues;->calculateTopPadding-D9Ej5fM()F

    move-result v4

    goto :goto_1e

    .line 264
    :cond_29
    invoke-interface {v9, v6}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->toDp-u2uoSUM(I)F

    move-result v4

    :goto_1e
    if-eqz v14, :cond_2a

    .line 266
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v9, v5}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->toDp-u2uoSUM(I)F

    move-result v5

    goto :goto_1f

    :cond_2a
    invoke-interface {v0}, Landroidx/compose/foundation/layout/PaddingValues;->calculateBottomPadding-D9Ej5fM()F

    move-result v5

    .line 267
    :goto_1f
    invoke-interface {v9}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v6

    invoke-static {v0, v6}, Landroidx/compose/foundation/layout/PaddingKt;->calculateStartPadding(Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/ui/unit/LayoutDirection;)F

    move-result v6

    .line 268
    invoke-interface {v9}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v10

    invoke-static {v0, v10}, Landroidx/compose/foundation/layout/PaddingKt;->calculateEndPadding(Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/ui/unit/LayoutDirection;)F

    move-result v0

    .line 259
    invoke-static {v6, v4, v0, v5}, Landroidx/compose/foundation/layout/PaddingKt;->PaddingValues-a9UjIt4(FFFF)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v0

    .line 258
    invoke-virtual {v1, v0}, Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;->setPaddingHolder(Landroidx/compose/foundation/layout/PaddingValues;)V

    .line 273
    sget-object v0, Landroidx/compose/material3/ScaffoldLayoutContent;->MainContent:Landroidx/compose/material3/ScaffoldLayoutContent;

    new-instance v4, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda3;

    move-object/from16 v5, p7

    invoke-direct {v4, v5, v1}, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/functions/Function3;Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;)V

    const v1, -0x10924627

    const/4 v15, 0x1

    invoke-static {v1, v15, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-interface {v9, v0, v1}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->subcompose(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)Ljava/util/List;

    move-result-object v0

    .line 542
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 544
    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v15, 0x0

    :goto_20
    if-ge v15, v4, :cond_2b

    .line 545
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 543
    move-object v6, v1

    check-cast v6, Ljava/util/Collection;

    check-cast v5, Landroidx/compose/ui/layout/Measurable;

    .line 274
    invoke-interface {v5, v2, v3}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v5

    .line 543
    invoke-interface {v6, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_20

    .line 549
    :cond_2b
    move-object v2, v1

    check-cast v2, Ljava/util/List;

    .line 276
    move-object v15, v9

    check-cast v15, Landroidx/compose/ui/layout/MeasureScope;

    new-instance v0, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda4;

    move-object/from16 v5, p3

    move-object v3, v12

    move-object v12, v13

    move-object/from16 v4, v16

    move/from16 v6, v17

    move/from16 v10, v19

    move-object/from16 v1, v20

    move-object v13, v7

    move/from16 v7, v21

    invoke-direct/range {v0 .. v14}, Landroidx/compose/material3/ScaffoldKt$$ExternalSyntheticLambda4;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroidx/compose/material3/FabPlacement;Ljava/util/List;IILandroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/ui/layout/SubcomposeMeasureScope;IILjava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)V

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 p4, v0

    move/from16 p5, v1

    move-object/from16 p6, v2

    move-object/from16 p3, v3

    move/from16 p1, v6

    move/from16 p2, v10

    move-object/from16 p0, v15

    invoke-static/range {p0 .. p6}, Landroidx/compose/ui/layout/MeasureScope;->layout$default(Landroidx/compose/ui/layout/MeasureScope;IILjava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/layout/MeasureResult;

    move-result-object v0

    return-object v0
.end method

.method private static final ScaffoldLayout_FMILGgc$lambda$1$0$11(Lkotlin/jvm/functions/Function3;Landroidx/compose/material3/ScaffoldKt$ScaffoldLayout$contentPadding$1$1;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 3

    const-string v0, "C272@12560L23:Scaffold.kt#uh7d8r"

    invoke-static {p2, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p3, 0x3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/lit8 v1, p3, 0x1

    invoke-interface {p2, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    const-string v1, "androidx.compose.material3.ScaffoldLayout.<anonymous>.<anonymous>.<anonymous> (Scaffold.kt:272)"

    const v2, -0x10924627

    invoke-static {v2, p3, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_1
    const/4 p3, 0x6

    .line 273
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p0, p1, p2, p3}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_1

    :cond_2
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final ScaffoldLayout_FMILGgc$lambda$1$0$13(Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroidx/compose/material3/FabPlacement;Ljava/util/List;IILandroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/ui/layout/SubcomposeMeasureScope;IILjava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 8

    move-object v0, p7

    move-object/from16 v1, p11

    move-object/from16 v2, p14

    .line 412
    move-object v3, p0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_0

    .line 413
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 414
    check-cast v6, Landroidx/compose/ui/layout/Placeable;

    const/high16 v7, 0x3f800000    # 1.0f

    .line 279
    invoke-virtual {v2, v6, v4, v4, v7}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place(Landroidx/compose/ui/layout/Placeable;IIF)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 417
    :cond_0
    move-object p0, p1

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    move v3, v4

    :goto_1
    if-ge v3, p0, :cond_1

    .line 418
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 419
    check-cast v5, Landroidx/compose/ui/layout/Placeable;

    const/4 v6, 0x0

    .line 280
    invoke-virtual {v2, v5, v4, v4, v6}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place(Landroidx/compose/ui/layout/Placeable;IIF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 422
    :cond_1
    move-object p0, p2

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    move p1, v4

    :goto_2
    if-ge p1, p0, :cond_2

    .line 423
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 424
    check-cast v3, Landroidx/compose/ui/layout/Placeable;

    sub-int v5, p5, p6

    .line 284
    move-object/from16 v6, p8

    check-cast v6, Landroidx/compose/ui/unit/Density;

    invoke-interface/range {p8 .. p8}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v7

    invoke-interface {p7, v6, v7}, Landroidx/compose/foundation/layout/WindowInsets;->getLeft(Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)I

    move-result v7

    add-int/2addr v5, v7

    .line 285
    invoke-interface/range {p8 .. p8}, Landroidx/compose/ui/layout/SubcomposeMeasureScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v7

    invoke-interface {p7, v6, v7}, Landroidx/compose/foundation/layout/WindowInsets;->getRight(Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/unit/LayoutDirection;)I

    move-result v6

    sub-int/2addr v5, v6

    .line 283
    div-int/lit8 v5, v5, 0x2

    sub-int v6, p9, p10

    const/high16 v7, 0x40000000    # 2.0f

    .line 282
    invoke-virtual {v2, v3, v5, v6, v7}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place(Landroidx/compose/ui/layout/Placeable;IIF)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_2
    if-eqz p3, :cond_3

    .line 427
    move-object p0, v1

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    move p1, v4

    :goto_3
    if-ge p1, p0, :cond_3

    .line 428
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    .line 429
    check-cast p2, Landroidx/compose/ui/layout/Placeable;

    .line 294
    invoke-virtual {p3}, Landroidx/compose/material3/FabPlacement;->getLeft()I

    move-result v0

    .line 295
    invoke-static/range {p12 .. p12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual/range {p12 .. p12}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int v3, p9, v3

    const/high16 v5, 0x40800000    # 4.0f

    .line 293
    invoke-virtual {v2, p2, v0, v3, v5}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place(Landroidx/compose/ui/layout/Placeable;IIF)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 432
    :cond_3
    move-object p0, p4

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    move p1, v4

    :goto_4
    if-ge p1, p0, :cond_5

    .line 433
    invoke-interface {p4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    .line 434
    check-cast p2, Landroidx/compose/ui/layout/Placeable;

    if-eqz p13, :cond_4

    .line 302
    invoke-virtual/range {p13 .. p13}, Ljava/lang/Integer;->intValue()I

    move-result p3

    goto :goto_5

    :cond_4
    move p3, v4

    :goto_5
    sub-int p3, p9, p3

    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {v2, p2, v4, p3, v0}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->place(Landroidx/compose/ui/layout/Placeable;IIF)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 304
    :cond_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final ScaffoldLayout_FMILGgc$lambda$2(ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 10

    or-int/lit8 v0, p7, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v9

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p8

    invoke-static/range {v1 .. v9}, Landroidx/compose/material3/ScaffoldKt;->ScaffoldLayout-FMILGgc(ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final Scaffold_TvnljyQ$lambda$1$0(Landroidx/compose/material3/internal/MutableWindowInsets;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/WindowInsets;)Lkotlin/Unit;
    .locals 0

    .line 104
    invoke-static {p1, p2}, Landroidx/compose/foundation/layout/WindowInsetsKt;->exclude(Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/WindowInsets;)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/compose/material3/internal/MutableWindowInsets;->setInsets(Landroidx/compose/foundation/layout/WindowInsets;)V

    .line 105
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final Scaffold_TvnljyQ$lambda$2(ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/material3/internal/MutableWindowInsets;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 3

    const-string v0, "C108@5552L299:Scaffold.kt#uh7d8r"

    invoke-static {p7, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p8, 0x3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/lit8 v1, p8, 0x1

    invoke-interface {p7, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    const-string v1, "androidx.compose.material3.Scaffold.<anonymous> (Scaffold.kt:108)"

    const v2, 0x329906e3

    invoke-static {v2, p8, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 115
    :cond_1
    check-cast p5, Landroidx/compose/foundation/layout/WindowInsets;

    const/4 p8, 0x0

    .line 109
    invoke-static/range {p0 .. p8}, Landroidx/compose/material3/ScaffoldKt;->ScaffoldLayout-FMILGgc(ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_1

    .line 108
    :cond_2
    invoke-interface {p7}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 118
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final Scaffold_TvnljyQ$lambda$3(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;IJJLandroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function3;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 16

    or-int/lit8 v0, p12, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move/from16 v15, p13

    move-object/from16 v13, p14

    invoke-static/range {v1 .. v15}, Landroidx/compose/material3/ScaffoldKt;->Scaffold-TvnljyQ(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;IJJLandroidx/compose/foundation/layout/WindowInsets;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final getFabSpacing()F
    .locals 1

    const/high16 v0, 0x41800000    # 16.0f

    .line 411
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    return v0
.end method
