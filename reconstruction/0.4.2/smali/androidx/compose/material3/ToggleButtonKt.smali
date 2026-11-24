.class public final Landroidx/compose/material3/ToggleButtonKt;
.super Ljava/lang/Object;
.source "ToggleButton.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nToggleButton.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ToggleButton.kt\nandroidx/compose/material3/ToggleButtonKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 5 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 6 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 7 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 8 Box.kt\nandroidx/compose/foundation/layout/BoxKt\n*L\n1#1,1752:1\n1047#2,6:1753\n1047#2,6:1760\n1047#2,6:1768\n118#3:1759\n118#3:1766\n118#3:1767\n85#4:1774\n85#4:1775\n85#4:1776\n99#5,6:1777\n106#5:1840\n81#6,6:1783\n88#6,6:1798\n81#6,6:1811\n88#6,6:1826\n96#6:1835\n96#6:1839\n402#7,9:1789\n411#7:1804\n402#7,9:1817\n411#7,3:1832\n412#7,2:1837\n70#8,6:1805\n77#8:1836\n*S KotlinDebug\n*F\n+ 1 ToggleButton.kt\nandroidx/compose/material3/ToggleButtonKt\n*L\n174#1:1753,6\n191#1:1760,6\n1744#1:1768,6\n180#1:1759\n1724#1:1766\n1739#1:1767\n177#1:1774\n1726#1:1775\n1734#1:1776\n201#1:1777,6\n201#1:1840\n201#1:1783,6\n201#1:1798,6\n207#1:1811,6\n207#1:1826,6\n207#1:1835\n201#1:1839\n201#1:1789,9\n201#1:1804\n207#1:1817,9\n207#1:1832,3\n201#1:1837,2\n207#1:1805,6\n207#1:1836\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000z\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u001a\u00c0\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00010\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0015\u0008\u0002\u0010\u000b\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u000c\u00a2\u0006\u0002\u0008\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00112\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u00172\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u001c\u0010\u001a\u001a\u0018\u0012\u0004\u0012\u00020\u001b\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0002\u0008\u001cH\u0007\u00a2\u0006\u0004\u0008\u001d\u0010\u001e\u001a\u00c0\u0001\u0010\u001f\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00010\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0015\u0008\u0002\u0010\u000b\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u000c\u00a2\u0006\u0002\u0008\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00112\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u00172\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u001c\u0010\u001a\u001a\u0018\u0012\u0004\u0012\u00020\u001b\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0002\u0008\u001cH\u0007\u00a2\u0006\u0004\u0008 \u0010\u001e\u001a\u00c0\u0001\u0010!\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00010\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0015\u0008\u0002\u0010\u000b\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u000c\u00a2\u0006\u0002\u0008\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00112\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u00172\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u001c\u0010\u001a\u001a\u0018\u0012\u0004\u0012\u00020\u001b\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0002\u0008\u001cH\u0007\u00a2\u0006\u0004\u0008\"\u0010\u001e\u001a\u00c0\u0001\u0010#\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00010\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0015\u0008\u0002\u0010\u000b\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u000c\u00a2\u0006\u0002\u0008\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00112\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0008\u0008\u0002\u0010\u0016\u001a\u00020\u00172\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u001c\u0010\u001a\u001a\u0018\u0012\u0004\u0012\u00020\u001b\u0012\u0004\u0012\u00020\u00010\u0005\u00a2\u0006\u0002\u0008\r\u00a2\u0006\u0002\u0008\u001cH\u0007\u00a2\u0006\u0004\u0008$\u0010\u001e\u001a3\u0010*\u001a\u00020+2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010,\u001a\u00020\u00032\u0006\u0010\u0002\u001a\u00020\u00032\u000c\u0010-\u001a\u0008\u0012\u0004\u0012\u00020/0.H\u0003\u00a2\u0006\u0002\u00100\u001a\u0019\u00101\u001a\u0004\u0018\u00010\u00152\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0003\u00a2\u0006\u0002\u00102\"\u0018\u0010%\u001a\u00020\u0003*\u00020\u000f8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008&\u0010\'\"\u0018\u0010(\u001a\u00020\u0003*\u00020\u000f8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008)\u0010\'\u00a8\u00063\u00b2\u0006\n\u0010,\u001a\u00020\u0003X\u008a\u0084\u0002\u00b2\u0006\n\u00104\u001a\u000205X\u008a\u0084\u0002\u00b2\u0006\n\u00106\u001a\u000207X\u008a\u0084\u0002"
    }
    d2 = {
        "ToggleButton",
        "",
        "checked",
        "",
        "onCheckedChange",
        "Lkotlin/Function1;",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "buttonSize",
        "Landroidx/compose/material3/ToggleButtonSize;",
        "enabled",
        "icon",
        "Lkotlin/Function0;",
        "Landroidx/compose/runtime/Composable;",
        "shapes",
        "Landroidx/compose/material3/ToggleButtonShapes;",
        "colors",
        "Landroidx/compose/material3/ToggleButtonColors;",
        "elevation",
        "Landroidx/compose/material3/ToggleButtonElevation;",
        "border",
        "Landroidx/compose/foundation/BorderStroke;",
        "contentPadding",
        "Landroidx/compose/foundation/layout/PaddingValues;",
        "interactionSource",
        "Landroidx/compose/foundation/interaction/MutableInteractionSource;",
        "content",
        "Landroidx/compose/foundation/layout/RowScope;",
        "Lkotlin/ExtensionFunctionType;",
        "ToggleButton-EwToSPQ",
        "(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V",
        "ElevatedToggleButton",
        "ElevatedToggleButton-EwToSPQ",
        "FilledTonalToggleButton",
        "FilledTonalToggleButton-EwToSPQ",
        "OutlinedToggleButton",
        "OutlinedToggleButton-EwToSPQ",
        "hasRoundedCornerShapes",
        "getHasRoundedCornerShapes",
        "(Landroidx/compose/material3/ToggleButtonShapes;)Z",
        "hasCornerBasedShapes",
        "getHasCornerBasedShapes",
        "shapeByInteraction",
        "Landroidx/compose/ui/graphics/Shape;",
        "pressed",
        "animationSpec",
        "Landroidx/compose/animation/core/FiniteAnimationSpec;",
        "",
        "(Landroidx/compose/material3/ToggleButtonShapes;ZZLandroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;",
        "animateBorderStrokeAsState",
        "(Landroidx/compose/foundation/BorderStroke;Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/BorderStroke;",
        "androidx.compose.material3:material3",
        "animatedWidth",
        "Landroidx/compose/ui/unit/Dp;",
        "animatedColor",
        "Landroidx/compose/ui/graphics/Color;"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$5YTveFE9yOv1NJTyjw5JXOq-Gug(FLandroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;FFLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Landroidx/compose/material3/ToggleButtonKt;->ToggleButton_EwToSPQ$lambda$3$0(FLandroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;FFLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kx9mdsQN0plkTwVYkqy37Ezblas(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/ToggleButtonKt;->ToggleButton_EwToSPQ$lambda$2$0(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final ElevatedToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/Modifier;",
            "FZ",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/material3/ToggleButtonShapes;",
            "Landroidx/compose/material3/ToggleButtonColors;",
            "Landroidx/compose/material3/ToggleButtonElevation;",
            "Landroidx/compose/foundation/BorderStroke;",
            "Landroidx/compose/foundation/layout/PaddingValues;",
            "Landroidx/compose/foundation/interaction/MutableInteractionSource;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/RowScope;",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "III)V"
        }
    .end annotation

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v0, p16

    const v1, 0x4be1a746    # 2.9576844E7f

    move-object/from16 v2, p13

    .line 290
    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v8

    const-string v2, "C(ElevatedToggleButton)N(checked,onCheckedChange,modifier,buttonSize:c#material3.ToggleButtonSize,enabled,icon,shapes,colors,elevation,border,contentPadding,interactionSource,content)290@15285L420:ToggleButton.kt#uh7d8r"

    invoke-static {v8, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v14, 0x6

    move/from16 v11, p0

    if-nez v2, :cond_1

    invoke-interface {v8, v11}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v14

    goto :goto_1

    :cond_1
    move v2, v14

    :goto_1
    and-int/lit8 v5, v14, 0x30

    move-object/from16 v12, p1

    if-nez v5, :cond_3

    invoke-interface {v8, v12}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v2, v5

    :cond_3
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_4

    or-int/lit16 v2, v2, 0x180

    goto :goto_4

    :cond_4
    and-int/lit16 v13, v14, 0x180

    if-nez v13, :cond_6

    move-object/from16 v13, p2

    invoke-interface {v8, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_5

    const/16 v16, 0x100

    goto :goto_3

    :cond_5
    const/16 v16, 0x80

    :goto_3
    or-int v2, v2, v16

    goto :goto_5

    :cond_6
    :goto_4
    move-object/from16 v13, p2

    :goto_5
    and-int/lit8 v16, v0, 0x8

    if-eqz v16, :cond_7

    or-int/lit16 v2, v2, 0xc00

    goto :goto_7

    :cond_7
    and-int/lit16 v3, v14, 0xc00

    if-nez v3, :cond_9

    move/from16 v3, p3

    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v17

    if-eqz v17, :cond_8

    const/16 v17, 0x800

    goto :goto_6

    :cond_8
    const/16 v17, 0x400

    :goto_6
    or-int v2, v2, v17

    :cond_9
    :goto_7
    and-int/lit8 v17, v0, 0x10

    if-eqz v17, :cond_a

    or-int/lit16 v2, v2, 0x6000

    goto :goto_9

    :cond_a
    and-int/lit16 v4, v14, 0x6000

    if-nez v4, :cond_c

    move/from16 v4, p4

    invoke-interface {v8, v4}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v19

    if-eqz v19, :cond_b

    const/16 v19, 0x4000

    goto :goto_8

    :cond_b
    const/16 v19, 0x2000

    :goto_8
    or-int v2, v2, v19

    goto :goto_a

    :cond_c
    :goto_9
    move/from16 v4, p4

    :goto_a
    and-int/lit8 v19, v0, 0x20

    const/high16 v20, 0x30000

    if-eqz v19, :cond_d

    or-int v2, v2, v20

    move-object/from16 v6, p5

    goto :goto_c

    :cond_d
    and-int v20, v14, v20

    move-object/from16 v6, p5

    if-nez v20, :cond_f

    invoke-interface {v8, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_e

    const/high16 v21, 0x20000

    goto :goto_b

    :cond_e
    const/high16 v21, 0x10000

    :goto_b
    or-int v2, v2, v21

    :cond_f
    :goto_c
    const/high16 v21, 0x180000

    and-int v21, v14, v21

    if-nez v21, :cond_11

    and-int/lit8 v21, v0, 0x40

    move-object/from16 v7, p6

    if-nez v21, :cond_10

    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_10

    const/high16 v22, 0x100000

    goto :goto_d

    :cond_10
    const/high16 v22, 0x80000

    :goto_d
    or-int v2, v2, v22

    goto :goto_e

    :cond_11
    move-object/from16 v7, p6

    :goto_e
    const/high16 v22, 0xc00000

    and-int v22, v14, v22

    if-nez v22, :cond_14

    and-int/lit16 v9, v0, 0x80

    if-nez v9, :cond_12

    move-object/from16 v9, p7

    invoke-interface {v8, v9}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_13

    const/high16 v23, 0x800000

    goto :goto_f

    :cond_12
    move-object/from16 v9, p7

    :cond_13
    const/high16 v23, 0x400000

    :goto_f
    or-int v2, v2, v23

    goto :goto_10

    :cond_14
    move-object/from16 v9, p7

    :goto_10
    const/high16 v23, 0x6000000

    and-int v23, v14, v23

    if-nez v23, :cond_17

    and-int/lit16 v10, v0, 0x100

    if-nez v10, :cond_15

    move-object/from16 v10, p8

    invoke-interface {v8, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_16

    const/high16 v24, 0x4000000

    goto :goto_11

    :cond_15
    move-object/from16 v10, p8

    :cond_16
    const/high16 v24, 0x2000000

    :goto_11
    or-int v2, v2, v24

    goto :goto_12

    :cond_17
    move-object/from16 v10, p8

    :goto_12
    and-int/lit16 v1, v0, 0x200

    const/high16 v25, 0x30000000

    if-nez v1, :cond_19

    and-int v25, v14, v25

    if-nez v25, :cond_1a

    move-object/from16 v3, p9

    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_18

    const/high16 v25, 0x20000000

    goto :goto_13

    :cond_18
    const/high16 v25, 0x10000000

    :cond_19
    :goto_13
    or-int v2, v2, v25

    :cond_1a
    and-int/lit8 v25, v15, 0x6

    if-nez v25, :cond_1c

    move/from16 v25, v1

    and-int/lit16 v1, v0, 0x400

    if-nez v1, :cond_1b

    move-object/from16 v1, p10

    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_1b

    const/16 v18, 0x4

    goto :goto_14

    :cond_1b
    const/16 v18, 0x2

    :goto_14
    or-int v18, v15, v18

    goto :goto_15

    :cond_1c
    move/from16 v25, v1

    move/from16 v18, v15

    :goto_15
    and-int/lit16 v3, v0, 0x800

    if-eqz v3, :cond_1d

    or-int/lit8 v18, v18, 0x30

    goto :goto_17

    :cond_1d
    and-int/lit8 v26, v15, 0x30

    if-nez v26, :cond_1f

    move/from16 v26, v3

    move-object/from16 v3, p11

    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_1e

    const/16 v20, 0x20

    goto :goto_16

    :cond_1e
    const/16 v20, 0x10

    :goto_16
    or-int v18, v18, v20

    goto :goto_18

    :cond_1f
    :goto_17
    move/from16 v26, v3

    :goto_18
    and-int/lit16 v1, v15, 0x180

    if-nez v1, :cond_21

    move-object/from16 v1, p12

    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_20

    const/16 v22, 0x100

    goto :goto_19

    :cond_20
    const/16 v22, 0x80

    :goto_19
    or-int v18, v18, v22

    :cond_21
    move/from16 v3, v18

    const v18, 0x12492493

    and-int v1, v2, v18

    move/from16 p13, v2

    const v2, 0x12492492

    const/16 v18, 0x0

    const/16 v20, 0x1

    if-ne v1, v2, :cond_22

    and-int/lit16 v1, v3, 0x93

    const/16 v2, 0x92

    if-ne v1, v2, :cond_22

    move/from16 v1, v18

    goto :goto_1a

    :cond_22
    move/from16 v1, v20

    :goto_1a
    and-int/lit8 v2, p13, 0x1

    invoke-interface {v8, v1, v2}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v1, "281@14830L21,282@14915L8,283@14994L11"

    invoke-static {v8, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v14, 0x1

    const v2, -0x1c00001

    const v21, -0x380001

    if-eqz v1, :cond_27

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v1

    if-nez v1, :cond_27

    .line 275
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_23

    and-int v1, p13, v21

    goto :goto_1b

    :cond_23
    move/from16 v1, p13

    :goto_1b
    and-int/lit16 v5, v0, 0x80

    if-eqz v5, :cond_24

    and-int/2addr v1, v2

    :cond_24
    and-int/lit16 v2, v0, 0x100

    if-eqz v2, :cond_25

    const v2, -0xe000001

    and-int/2addr v1, v2

    :cond_25
    and-int/lit16 v2, v0, 0x400

    if-eqz v2, :cond_26

    and-int/lit8 v3, v3, -0xf

    :cond_26
    move/from16 v19, p3

    move-object/from16 v25, p9

    move-object/from16 v26, p10

    move-object/from16 v27, p11

    move/from16 v20, v4

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    move-object/from16 v18, v13

    const v2, 0x4be1a746    # 2.9576844E7f

    goto/16 :goto_26

    :cond_27
    if-eqz v5, :cond_28

    .line 278
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    goto :goto_1c

    :cond_28
    move-object v1, v13

    :goto_1c
    if-eqz v16, :cond_29

    .line 279
    sget-object v5, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ElevatedToggleButtonDefaults;

    invoke-virtual {v5}, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->getSize-z7fuIzI()F

    move-result v5

    move v13, v5

    goto :goto_1d

    :cond_29
    move/from16 v13, p3

    :goto_1d
    if-eqz v17, :cond_2a

    move/from16 v16, v20

    goto :goto_1e

    :cond_2a
    move/from16 v16, v4

    :goto_1e
    const/16 v17, 0x0

    if-eqz v19, :cond_2b

    move-object/from16 v19, v17

    goto :goto_1f

    :cond_2b
    move-object/from16 v19, v6

    :goto_1f
    and-int/lit8 v4, v0, 0x40

    if-eqz v4, :cond_2c

    .line 282
    sget-object v4, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ElevatedToggleButtonDefaults;

    shr-int/lit8 v5, p13, 0x9

    and-int/lit8 v5, v5, 0xe

    or-int/lit8 v5, v5, 0x30

    invoke-virtual {v4, v13, v8, v5}, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->shapesFor-X-zQ7-s(FLandroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ToggleButtonShapes;

    move-result-object v4

    and-int v5, p13, v21

    move-object/from16 v21, v4

    goto :goto_20

    :cond_2c
    move/from16 v5, p13

    move-object/from16 v21, v7

    :goto_20
    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_2d

    .line 283
    sget-object v4, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ElevatedToggleButtonDefaults;

    const/4 v6, 0x6

    invoke-virtual {v4, v8, v6}, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->colors(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ToggleButtonColors;

    move-result-object v4

    and-int/2addr v5, v2

    move-object/from16 v22, v4

    goto :goto_21

    :cond_2d
    move-object/from16 v22, v9

    :goto_21
    move/from16 v23, v5

    and-int/lit16 v2, v0, 0x100

    if-eqz v2, :cond_2e

    .line 284
    sget-object v2, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ElevatedToggleButtonDefaults;

    const/high16 v9, 0x30000

    const/16 v10, 0x1f

    move v4, v3

    const/4 v3, 0x0

    move v5, v4

    const/4 v4, 0x0

    move v6, v5

    const/4 v5, 0x0

    move v7, v6

    const/4 v6, 0x0

    move/from16 v27, v7

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v10}, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->elevation-R_JCAzs(FFFFFLandroidx/compose/runtime/Composer;II)Landroidx/compose/material3/ToggleButtonElevation;

    move-result-object v2

    const v3, -0xe000001

    and-int v23, v23, v3

    goto :goto_22

    :cond_2e
    move/from16 v27, v3

    move-object v2, v10

    :goto_22
    if-eqz v25, :cond_2f

    move-object/from16 v3, v17

    goto :goto_23

    :cond_2f
    move-object/from16 v3, p9

    :goto_23
    and-int/lit16 v4, v0, 0x400

    if-eqz v4, :cond_31

    .line 287
    sget-object v4, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ElevatedToggleButtonDefaults;

    if-eqz v19, :cond_30

    move/from16 v18, v20

    :cond_30
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 p2, v4

    move/from16 p6, v5

    move-object/from16 p7, v6

    move/from16 p5, v7

    move/from16 p3, v13

    move/from16 p4, v18

    invoke-static/range {p2 .. p7}, Landroidx/compose/material3/ElevatedToggleButtonDefaults;->contentPaddingFor-X-zQ7-s$default(Landroidx/compose/material3/ElevatedToggleButtonDefaults;FZZILjava/lang/Object;)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v4

    move/from16 v5, p3

    and-int/lit8 v6, v27, -0xf

    goto :goto_24

    :cond_31
    move v5, v13

    move-object/from16 v4, p10

    move/from16 v6, v27

    :goto_24
    if-eqz v26, :cond_32

    move-object/from16 v18, v1

    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move-object/from16 v26, v4

    move v3, v6

    move/from16 v20, v16

    move-object/from16 v27, v17

    goto :goto_25

    :cond_32
    move-object/from16 v27, p11

    move-object/from16 v18, v1

    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move-object/from16 v26, v4

    move v3, v6

    move/from16 v20, v16

    :goto_25
    move/from16 v1, v23

    const v2, 0x4be1a746    # 2.9576844E7f

    move-object/from16 v23, v22

    move-object/from16 v22, v21

    move-object/from16 v21, v19

    move/from16 v19, v5

    .line 275
    :goto_26
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v4

    if-eqz v4, :cond_33

    const-string v4, "androidx.compose.material3.ElevatedToggleButton (ToggleButton.kt:289)"

    invoke-static {v2, v1, v3, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_33
    const v2, 0x7ffffffe

    and-int v30, v1, v2

    and-int/lit16 v3, v3, 0x3fe

    const/16 v32, 0x0

    move-object/from16 v28, p12

    move/from16 v31, v3

    move-object/from16 v29, v8

    move/from16 v16, v11

    move-object/from16 v17, v12

    .line 291
    invoke-static/range {v16 .. v32}, Landroidx/compose/material3/ToggleButtonKt;->ToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_34
    move-object/from16 v29, v8

    move-object/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v8, v23

    move-object/from16 v9, v24

    move-object/from16 v10, v25

    move-object/from16 v11, v26

    move-object/from16 v12, v27

    goto :goto_27

    .line 275
    :cond_35
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move v5, v4

    move-object/from16 v29, v8

    move-object v8, v9

    move-object v9, v10

    move-object v3, v13

    move/from16 v4, p3

    move-object/from16 v10, p9

    .line 306
    :goto_27
    invoke-interface/range {v29 .. v29}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v1

    if-eqz v1, :cond_36

    new-instance v0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda4;

    move-object/from16 v2, p1

    move-object/from16 v13, p12

    move/from16 v16, p16

    move-object/from16 v33, v1

    move/from16 v1, p0

    invoke-direct/range {v0 .. v16}, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda4;-><init>(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;III)V

    move-object v1, v0

    move-object/from16 v0, v33

    invoke-interface {v0, v1}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_36
    return-void
.end method

.method static final ElevatedToggleButton_EwToSPQ$lambda$0(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;IIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 18

    or-int/lit8 v0, p13, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v15

    invoke-static/range {p14 .. p14}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v16

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v17, p15

    move-object/from16 v14, p16

    invoke-static/range {v1 .. v17}, Landroidx/compose/material3/ToggleButtonKt;->ElevatedToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static final FilledTonalToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/Modifier;",
            "FZ",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/material3/ToggleButtonShapes;",
            "Landroidx/compose/material3/ToggleButtonColors;",
            "Landroidx/compose/material3/ToggleButtonElevation;",
            "Landroidx/compose/foundation/BorderStroke;",
            "Landroidx/compose/foundation/layout/PaddingValues;",
            "Landroidx/compose/foundation/interaction/MutableInteractionSource;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/RowScope;",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "III)V"
        }
    .end annotation

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v0, p16

    const v1, -0x2a949ab0

    move-object/from16 v2, p13

    .line 377
    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v8

    const-string v2, "C(FilledTonalToggleButton)N(checked,onCheckedChange,modifier,buttonSize:c#material3.ToggleButtonSize,enabled,icon,shapes,colors,elevation,border,contentPadding,interactionSource,content)377@19918L420:ToggleButton.kt#uh7d8r"

    invoke-static {v8, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v14, 0x6

    move/from16 v11, p0

    if-nez v2, :cond_1

    invoke-interface {v8, v11}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v14

    goto :goto_1

    :cond_1
    move v2, v14

    :goto_1
    and-int/lit8 v5, v14, 0x30

    move-object/from16 v12, p1

    if-nez v5, :cond_3

    invoke-interface {v8, v12}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v2, v5

    :cond_3
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_4

    or-int/lit16 v2, v2, 0x180

    goto :goto_4

    :cond_4
    and-int/lit16 v13, v14, 0x180

    if-nez v13, :cond_6

    move-object/from16 v13, p2

    invoke-interface {v8, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_5

    const/16 v16, 0x100

    goto :goto_3

    :cond_5
    const/16 v16, 0x80

    :goto_3
    or-int v2, v2, v16

    goto :goto_5

    :cond_6
    :goto_4
    move-object/from16 v13, p2

    :goto_5
    and-int/lit8 v16, v0, 0x8

    if-eqz v16, :cond_7

    or-int/lit16 v2, v2, 0xc00

    goto :goto_7

    :cond_7
    and-int/lit16 v3, v14, 0xc00

    if-nez v3, :cond_9

    move/from16 v3, p3

    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v17

    if-eqz v17, :cond_8

    const/16 v17, 0x800

    goto :goto_6

    :cond_8
    const/16 v17, 0x400

    :goto_6
    or-int v2, v2, v17

    :cond_9
    :goto_7
    and-int/lit8 v17, v0, 0x10

    if-eqz v17, :cond_a

    or-int/lit16 v2, v2, 0x6000

    goto :goto_9

    :cond_a
    and-int/lit16 v4, v14, 0x6000

    if-nez v4, :cond_c

    move/from16 v4, p4

    invoke-interface {v8, v4}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v19

    if-eqz v19, :cond_b

    const/16 v19, 0x4000

    goto :goto_8

    :cond_b
    const/16 v19, 0x2000

    :goto_8
    or-int v2, v2, v19

    goto :goto_a

    :cond_c
    :goto_9
    move/from16 v4, p4

    :goto_a
    and-int/lit8 v19, v0, 0x20

    const/high16 v20, 0x30000

    if-eqz v19, :cond_d

    or-int v2, v2, v20

    move-object/from16 v6, p5

    goto :goto_c

    :cond_d
    and-int v20, v14, v20

    move-object/from16 v6, p5

    if-nez v20, :cond_f

    invoke-interface {v8, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_e

    const/high16 v21, 0x20000

    goto :goto_b

    :cond_e
    const/high16 v21, 0x10000

    :goto_b
    or-int v2, v2, v21

    :cond_f
    :goto_c
    const/high16 v21, 0x180000

    and-int v21, v14, v21

    if-nez v21, :cond_11

    and-int/lit8 v21, v0, 0x40

    move-object/from16 v7, p6

    if-nez v21, :cond_10

    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_10

    const/high16 v22, 0x100000

    goto :goto_d

    :cond_10
    const/high16 v22, 0x80000

    :goto_d
    or-int v2, v2, v22

    goto :goto_e

    :cond_11
    move-object/from16 v7, p6

    :goto_e
    const/high16 v22, 0xc00000

    and-int v22, v14, v22

    if-nez v22, :cond_14

    and-int/lit16 v9, v0, 0x80

    if-nez v9, :cond_12

    move-object/from16 v9, p7

    invoke-interface {v8, v9}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_13

    const/high16 v23, 0x800000

    goto :goto_f

    :cond_12
    move-object/from16 v9, p7

    :cond_13
    const/high16 v23, 0x400000

    :goto_f
    or-int v2, v2, v23

    goto :goto_10

    :cond_14
    move-object/from16 v9, p7

    :goto_10
    const/high16 v23, 0x6000000

    and-int v23, v14, v23

    if-nez v23, :cond_17

    and-int/lit16 v10, v0, 0x100

    if-nez v10, :cond_15

    move-object/from16 v10, p8

    invoke-interface {v8, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_16

    const/high16 v24, 0x4000000

    goto :goto_11

    :cond_15
    move-object/from16 v10, p8

    :cond_16
    const/high16 v24, 0x2000000

    :goto_11
    or-int v2, v2, v24

    goto :goto_12

    :cond_17
    move-object/from16 v10, p8

    :goto_12
    and-int/lit16 v1, v0, 0x200

    const/high16 v25, 0x30000000

    if-nez v1, :cond_19

    and-int v25, v14, v25

    if-nez v25, :cond_1a

    move-object/from16 v3, p9

    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_18

    const/high16 v25, 0x20000000

    goto :goto_13

    :cond_18
    const/high16 v25, 0x10000000

    :cond_19
    :goto_13
    or-int v2, v2, v25

    :cond_1a
    and-int/lit8 v25, v15, 0x6

    if-nez v25, :cond_1c

    move/from16 v25, v1

    and-int/lit16 v1, v0, 0x400

    if-nez v1, :cond_1b

    move-object/from16 v1, p10

    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_1b

    const/16 v18, 0x4

    goto :goto_14

    :cond_1b
    const/16 v18, 0x2

    :goto_14
    or-int v18, v15, v18

    goto :goto_15

    :cond_1c
    move/from16 v25, v1

    move/from16 v18, v15

    :goto_15
    and-int/lit16 v3, v0, 0x800

    if-eqz v3, :cond_1d

    or-int/lit8 v18, v18, 0x30

    goto :goto_17

    :cond_1d
    and-int/lit8 v26, v15, 0x30

    if-nez v26, :cond_1f

    move/from16 v26, v3

    move-object/from16 v3, p11

    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_1e

    const/16 v20, 0x20

    goto :goto_16

    :cond_1e
    const/16 v20, 0x10

    :goto_16
    or-int v18, v18, v20

    goto :goto_18

    :cond_1f
    :goto_17
    move/from16 v26, v3

    :goto_18
    and-int/lit16 v1, v15, 0x180

    if-nez v1, :cond_21

    move-object/from16 v1, p12

    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_20

    const/16 v22, 0x100

    goto :goto_19

    :cond_20
    const/16 v22, 0x80

    :goto_19
    or-int v18, v18, v22

    :cond_21
    move/from16 v3, v18

    const v18, 0x12492493

    and-int v1, v2, v18

    move/from16 p13, v2

    const v2, 0x12492492

    const/16 v18, 0x0

    const/16 v20, 0x1

    if-ne v1, v2, :cond_22

    and-int/lit16 v1, v3, 0x93

    const/16 v2, 0x92

    if-ne v1, v2, :cond_22

    move/from16 v1, v18

    goto :goto_1a

    :cond_22
    move/from16 v1, v20

    :goto_1a
    and-int/lit8 v2, p13, 0x1

    invoke-interface {v8, v1, v2}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v1, "368@19454L21,369@19542L8,370@19624L11"

    invoke-static {v8, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v14, 0x1

    const v2, -0x1c00001

    const v21, -0x380001

    if-eqz v1, :cond_27

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v1

    if-nez v1, :cond_27

    .line 362
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_23

    and-int v1, p13, v21

    goto :goto_1b

    :cond_23
    move/from16 v1, p13

    :goto_1b
    and-int/lit16 v5, v0, 0x80

    if-eqz v5, :cond_24

    and-int/2addr v1, v2

    :cond_24
    and-int/lit16 v2, v0, 0x100

    if-eqz v2, :cond_25

    const v2, -0xe000001

    and-int/2addr v1, v2

    :cond_25
    and-int/lit16 v2, v0, 0x400

    if-eqz v2, :cond_26

    and-int/lit8 v3, v3, -0xf

    :cond_26
    move/from16 v19, p3

    move-object/from16 v25, p9

    move-object/from16 v26, p10

    move-object/from16 v27, p11

    move/from16 v20, v4

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    move-object/from16 v18, v13

    const v2, -0x2a949ab0

    goto/16 :goto_26

    :cond_27
    if-eqz v5, :cond_28

    .line 365
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    goto :goto_1c

    :cond_28
    move-object v1, v13

    :goto_1c
    if-eqz v16, :cond_29

    .line 366
    sget-object v5, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/FilledTonalToggleButtonDefaults;

    invoke-virtual {v5}, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->getSize-z7fuIzI()F

    move-result v5

    move v13, v5

    goto :goto_1d

    :cond_29
    move/from16 v13, p3

    :goto_1d
    if-eqz v17, :cond_2a

    move/from16 v16, v20

    goto :goto_1e

    :cond_2a
    move/from16 v16, v4

    :goto_1e
    const/16 v17, 0x0

    if-eqz v19, :cond_2b

    move-object/from16 v19, v17

    goto :goto_1f

    :cond_2b
    move-object/from16 v19, v6

    :goto_1f
    and-int/lit8 v4, v0, 0x40

    if-eqz v4, :cond_2c

    .line 369
    sget-object v4, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/FilledTonalToggleButtonDefaults;

    shr-int/lit8 v5, p13, 0x9

    and-int/lit8 v5, v5, 0xe

    or-int/lit8 v5, v5, 0x30

    invoke-virtual {v4, v13, v8, v5}, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->shapesFor-X-zQ7-s(FLandroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ToggleButtonShapes;

    move-result-object v4

    and-int v5, p13, v21

    move-object/from16 v21, v4

    goto :goto_20

    :cond_2c
    move/from16 v5, p13

    move-object/from16 v21, v7

    :goto_20
    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_2d

    .line 370
    sget-object v4, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/FilledTonalToggleButtonDefaults;

    const/4 v6, 0x6

    invoke-virtual {v4, v8, v6}, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->colors(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ToggleButtonColors;

    move-result-object v4

    and-int/2addr v5, v2

    move-object/from16 v22, v4

    goto :goto_21

    :cond_2d
    move-object/from16 v22, v9

    :goto_21
    move/from16 v23, v5

    and-int/lit16 v2, v0, 0x100

    if-eqz v2, :cond_2e

    .line 371
    sget-object v2, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/FilledTonalToggleButtonDefaults;

    const/high16 v9, 0x30000

    const/16 v10, 0x1f

    move v4, v3

    const/4 v3, 0x0

    move v5, v4

    const/4 v4, 0x0

    move v6, v5

    const/4 v5, 0x0

    move v7, v6

    const/4 v6, 0x0

    move/from16 v27, v7

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v10}, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->elevation-R_JCAzs(FFFFFLandroidx/compose/runtime/Composer;II)Landroidx/compose/material3/ToggleButtonElevation;

    move-result-object v2

    const v3, -0xe000001

    and-int v23, v23, v3

    goto :goto_22

    :cond_2e
    move/from16 v27, v3

    move-object v2, v10

    :goto_22
    if-eqz v25, :cond_2f

    move-object/from16 v3, v17

    goto :goto_23

    :cond_2f
    move-object/from16 v3, p9

    :goto_23
    and-int/lit16 v4, v0, 0x400

    if-eqz v4, :cond_31

    .line 374
    sget-object v4, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/FilledTonalToggleButtonDefaults;

    if-eqz v19, :cond_30

    move/from16 v18, v20

    :cond_30
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 p2, v4

    move/from16 p6, v5

    move-object/from16 p7, v6

    move/from16 p5, v7

    move/from16 p3, v13

    move/from16 p4, v18

    invoke-static/range {p2 .. p7}, Landroidx/compose/material3/FilledTonalToggleButtonDefaults;->contentPaddingFor-X-zQ7-s$default(Landroidx/compose/material3/FilledTonalToggleButtonDefaults;FZZILjava/lang/Object;)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v4

    move/from16 v5, p3

    and-int/lit8 v6, v27, -0xf

    goto :goto_24

    :cond_31
    move v5, v13

    move-object/from16 v4, p10

    move/from16 v6, v27

    :goto_24
    if-eqz v26, :cond_32

    move-object/from16 v18, v1

    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move-object/from16 v26, v4

    move v3, v6

    move/from16 v20, v16

    move-object/from16 v27, v17

    goto :goto_25

    :cond_32
    move-object/from16 v27, p11

    move-object/from16 v18, v1

    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move-object/from16 v26, v4

    move v3, v6

    move/from16 v20, v16

    :goto_25
    move/from16 v1, v23

    const v2, -0x2a949ab0

    move-object/from16 v23, v22

    move-object/from16 v22, v21

    move-object/from16 v21, v19

    move/from16 v19, v5

    .line 362
    :goto_26
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v4

    if-eqz v4, :cond_33

    const-string v4, "androidx.compose.material3.FilledTonalToggleButton (ToggleButton.kt:376)"

    invoke-static {v2, v1, v3, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_33
    const v2, 0x7ffffffe

    and-int v30, v1, v2

    and-int/lit16 v3, v3, 0x3fe

    const/16 v32, 0x0

    move-object/from16 v28, p12

    move/from16 v31, v3

    move-object/from16 v29, v8

    move/from16 v16, v11

    move-object/from16 v17, v12

    .line 378
    invoke-static/range {v16 .. v32}, Landroidx/compose/material3/ToggleButtonKt;->ToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_34
    move-object/from16 v29, v8

    move-object/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v8, v23

    move-object/from16 v9, v24

    move-object/from16 v10, v25

    move-object/from16 v11, v26

    move-object/from16 v12, v27

    goto :goto_27

    .line 362
    :cond_35
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move v5, v4

    move-object/from16 v29, v8

    move-object v8, v9

    move-object v9, v10

    move-object v3, v13

    move/from16 v4, p3

    move-object/from16 v10, p9

    .line 393
    :goto_27
    invoke-interface/range {v29 .. v29}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v1

    if-eqz v1, :cond_36

    new-instance v0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda6;

    move-object/from16 v2, p1

    move-object/from16 v13, p12

    move/from16 v16, p16

    move-object/from16 v33, v1

    move/from16 v1, p0

    invoke-direct/range {v0 .. v16}, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda6;-><init>(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;III)V

    move-object v1, v0

    move-object/from16 v0, v33

    invoke-interface {v0, v1}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_36
    return-void
.end method

.method static final FilledTonalToggleButton_EwToSPQ$lambda$0(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;IIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 18

    or-int/lit8 v0, p13, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v15

    invoke-static/range {p14 .. p14}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v16

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v17, p15

    move-object/from16 v14, p16

    invoke-static/range {v1 .. v17}, Landroidx/compose/material3/ToggleButtonKt;->FilledTonalToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static final OutlinedToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/Modifier;",
            "FZ",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/material3/ToggleButtonShapes;",
            "Landroidx/compose/material3/ToggleButtonColors;",
            "Landroidx/compose/material3/ToggleButtonElevation;",
            "Landroidx/compose/foundation/BorderStroke;",
            "Landroidx/compose/foundation/layout/PaddingValues;",
            "Landroidx/compose/foundation/interaction/MutableInteractionSource;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/RowScope;",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "III)V"
        }
    .end annotation

    move/from16 v0, p0

    move/from16 v1, p14

    move/from16 v2, p15

    move/from16 v3, p16

    const v4, 0x7c25058e

    move-object/from16 v5, p13

    .line 462
    invoke-interface {v5, v4}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v13

    const-string v5, "C(OutlinedToggleButton)N(checked,onCheckedChange,modifier,buttonSize:c#material3.ToggleButtonSize,enabled,icon,shapes,colors,elevation,border,contentPadding,interactionSource,content)462@24412L420:ToggleButton.kt#uh7d8r"

    invoke-static {v13, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v5, v1, 0x6

    if-nez v5, :cond_1

    invoke-interface {v13, v0}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v1

    goto :goto_1

    :cond_1
    move v5, v1

    :goto_1
    and-int/lit8 v8, v1, 0x30

    if-nez v8, :cond_3

    move-object/from16 v8, p1

    invoke-interface {v13, v8}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    const/16 v11, 0x20

    goto :goto_2

    :cond_2
    const/16 v11, 0x10

    :goto_2
    or-int/2addr v5, v11

    :cond_3
    and-int/lit8 v11, v3, 0x4

    if-eqz v11, :cond_4

    or-int/lit16 v5, v5, 0x180

    goto :goto_4

    :cond_4
    and-int/lit16 v15, v1, 0x180

    if-nez v15, :cond_6

    move-object/from16 v15, p2

    invoke-interface {v13, v15}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_5

    const/16 v16, 0x100

    goto :goto_3

    :cond_5
    const/16 v16, 0x80

    :goto_3
    or-int v5, v5, v16

    goto :goto_5

    :cond_6
    :goto_4
    move-object/from16 v15, p2

    :goto_5
    and-int/lit8 v16, v3, 0x8

    if-eqz v16, :cond_7

    or-int/lit16 v5, v5, 0xc00

    goto :goto_7

    :cond_7
    and-int/lit16 v6, v1, 0xc00

    if-nez v6, :cond_9

    move/from16 v6, p3

    invoke-interface {v13, v6}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v17

    if-eqz v17, :cond_8

    const/16 v17, 0x800

    goto :goto_6

    :cond_8
    const/16 v17, 0x400

    :goto_6
    or-int v5, v5, v17

    goto :goto_8

    :cond_9
    :goto_7
    move/from16 v6, p3

    :goto_8
    and-int/lit8 v17, v3, 0x10

    if-eqz v17, :cond_a

    or-int/lit16 v5, v5, 0x6000

    goto :goto_a

    :cond_a
    and-int/lit16 v7, v1, 0x6000

    if-nez v7, :cond_c

    move/from16 v7, p4

    invoke-interface {v13, v7}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v19

    if-eqz v19, :cond_b

    const/16 v19, 0x4000

    goto :goto_9

    :cond_b
    const/16 v19, 0x2000

    :goto_9
    or-int v5, v5, v19

    goto :goto_b

    :cond_c
    :goto_a
    move/from16 v7, p4

    :goto_b
    and-int/lit8 v19, v3, 0x20

    const/high16 v20, 0x30000

    if-eqz v19, :cond_d

    or-int v5, v5, v20

    move-object/from16 v9, p5

    goto :goto_d

    :cond_d
    and-int v20, v1, v20

    move-object/from16 v9, p5

    if-nez v20, :cond_f

    invoke-interface {v13, v9}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_e

    const/high16 v21, 0x20000

    goto :goto_c

    :cond_e
    const/high16 v21, 0x10000

    :goto_c
    or-int v5, v5, v21

    :cond_f
    :goto_d
    const/high16 v21, 0x180000

    and-int v21, v1, v21

    if-nez v21, :cond_11

    and-int/lit8 v21, v3, 0x40

    move-object/from16 v10, p6

    if-nez v21, :cond_10

    invoke-interface {v13, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_10

    const/high16 v22, 0x100000

    goto :goto_e

    :cond_10
    const/high16 v22, 0x80000

    :goto_e
    or-int v5, v5, v22

    goto :goto_f

    :cond_11
    move-object/from16 v10, p6

    :goto_f
    const/high16 v22, 0xc00000

    and-int v22, v1, v22

    if-nez v22, :cond_14

    and-int/lit16 v12, v3, 0x80

    if-nez v12, :cond_12

    move-object/from16 v12, p7

    invoke-interface {v13, v12}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_13

    const/high16 v23, 0x800000

    goto :goto_10

    :cond_12
    move-object/from16 v12, p7

    :cond_13
    const/high16 v23, 0x400000

    :goto_10
    or-int v5, v5, v23

    goto :goto_11

    :cond_14
    move-object/from16 v12, p7

    :goto_11
    and-int/lit16 v14, v3, 0x100

    const/high16 v24, 0x6000000

    if-eqz v14, :cond_15

    or-int v5, v5, v24

    goto :goto_13

    :cond_15
    and-int v24, v1, v24

    if-nez v24, :cond_17

    move-object/from16 v4, p8

    invoke-interface {v13, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_16

    const/high16 v25, 0x4000000

    goto :goto_12

    :cond_16
    const/high16 v25, 0x2000000

    :goto_12
    or-int v5, v5, v25

    :cond_17
    :goto_13
    const/high16 v25, 0x30000000

    and-int v25, v1, v25

    if-nez v25, :cond_19

    and-int/lit16 v1, v3, 0x200

    if-nez v1, :cond_18

    move-object/from16 v1, p9

    invoke-interface {v13, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_18

    const/high16 v25, 0x20000000

    goto :goto_14

    :cond_18
    const/high16 v25, 0x10000000

    :goto_14
    or-int v5, v5, v25

    :cond_19
    and-int/lit8 v25, v2, 0x6

    if-nez v25, :cond_1b

    and-int/lit16 v1, v3, 0x400

    if-nez v1, :cond_1a

    move-object/from16 v1, p10

    invoke-interface {v13, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_1a

    const/16 v18, 0x4

    goto :goto_15

    :cond_1a
    const/16 v18, 0x2

    :goto_15
    or-int v18, v2, v18

    goto :goto_16

    :cond_1b
    move/from16 v18, v2

    :goto_16
    and-int/lit16 v1, v3, 0x800

    if-eqz v1, :cond_1c

    or-int/lit8 v18, v18, 0x30

    goto :goto_18

    :cond_1c
    and-int/lit8 v25, v2, 0x30

    if-nez v25, :cond_1e

    move/from16 v25, v1

    move-object/from16 v1, p11

    invoke-interface {v13, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_1d

    const/16 v20, 0x20

    goto :goto_17

    :cond_1d
    const/16 v20, 0x10

    :goto_17
    or-int v18, v18, v20

    goto :goto_19

    :cond_1e
    :goto_18
    move/from16 v25, v1

    :goto_19
    and-int/lit16 v1, v2, 0x180

    if-nez v1, :cond_20

    move-object/from16 v1, p12

    invoke-interface {v13, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_1f

    const/16 v22, 0x100

    goto :goto_1a

    :cond_1f
    const/16 v22, 0x80

    :goto_1a
    or-int v18, v18, v22

    :cond_20
    move/from16 v1, v18

    const v18, 0x12492493

    and-int v2, v5, v18

    const v4, 0x12492492

    const/16 v18, 0x0

    const/16 v20, 0x1

    if-ne v2, v4, :cond_21

    and-int/lit16 v2, v1, 0x93

    const/16 v4, 0x92

    if-ne v2, v4, :cond_21

    move/from16 v2, v18

    goto :goto_1b

    :cond_21
    move/from16 v2, v20

    :goto_1b
    and-int/lit8 v4, v5, 0x1

    invoke-interface {v13, v2, v4}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v2, "453@23944L21,454@24029L8,456@24142L24"

    invoke-static {v13, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, p14, 0x1

    const v4, -0x380001

    if-eqz v2, :cond_26

    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v2

    if-nez v2, :cond_26

    .line 447
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v2, v3, 0x40

    if-eqz v2, :cond_22

    and-int/2addr v5, v4

    :cond_22
    and-int/lit16 v2, v3, 0x80

    if-eqz v2, :cond_23

    const v2, -0x1c00001

    and-int/2addr v5, v2

    :cond_23
    and-int/lit16 v2, v3, 0x200

    if-eqz v2, :cond_24

    const v2, -0x70000001

    and-int/2addr v5, v2

    :cond_24
    and-int/lit16 v2, v3, 0x400

    if-eqz v2, :cond_25

    and-int/lit8 v1, v1, -0xf

    :cond_25
    move-object/from16 v8, p8

    move-object/from16 v11, p11

    move v3, v6

    move v4, v7

    move-object v6, v10

    move-object v7, v12

    move-object v2, v15

    move-object/from16 v10, p10

    move v12, v5

    move-object v5, v9

    move-object/from16 v9, p9

    goto/16 :goto_22

    :cond_26
    if-eqz v11, :cond_27

    .line 450
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    move-object v15, v2

    :cond_27
    if-eqz v16, :cond_28

    .line 451
    sget-object v2, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/OutlinedToggleButtonDefaults;

    invoke-virtual {v2}, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->getSize-z7fuIzI()F

    move-result v2

    goto :goto_1c

    :cond_28
    move v2, v6

    :goto_1c
    if-eqz v17, :cond_29

    move/from16 v7, v20

    :cond_29
    const/4 v6, 0x0

    if-eqz v19, :cond_2a

    move-object v9, v6

    :cond_2a
    and-int/lit8 v11, v3, 0x40

    if-eqz v11, :cond_2b

    .line 454
    sget-object v10, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/OutlinedToggleButtonDefaults;

    shr-int/lit8 v11, v5, 0x9

    and-int/lit8 v11, v11, 0xe

    or-int/lit8 v11, v11, 0x30

    invoke-virtual {v10, v2, v13, v11}, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->shapesFor-X-zQ7-s(FLandroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ToggleButtonShapes;

    move-result-object v10

    and-int/2addr v5, v4

    :cond_2b
    and-int/lit16 v4, v3, 0x80

    if-eqz v4, :cond_2c

    .line 455
    sget-object v4, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/OutlinedToggleButtonDefaults;

    const/4 v11, 0x6

    invoke-virtual {v4, v13, v11}, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->colors(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ToggleButtonColors;

    move-result-object v4

    const v11, -0x1c00001

    and-int/2addr v5, v11

    goto :goto_1d

    :cond_2c
    move-object v4, v12

    :goto_1d
    if-eqz v14, :cond_2d

    move-object v11, v6

    goto :goto_1e

    :cond_2d
    move-object/from16 v11, p8

    :goto_1e
    and-int/lit16 v12, v3, 0x200

    if-eqz v12, :cond_2e

    .line 457
    sget-object v12, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/OutlinedToggleButtonDefaults;

    shr-int/lit8 v14, v5, 0xc

    and-int/lit8 v14, v14, 0xe

    or-int/lit16 v14, v14, 0x180

    shl-int/lit8 v16, v5, 0x3

    and-int/lit8 v16, v16, 0x70

    or-int v14, v14, v16

    invoke-virtual {v12, v7, v0, v13, v14}, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->border(ZZLandroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/BorderStroke;

    move-result-object v12

    const v14, -0x70000001

    and-int/2addr v5, v14

    goto :goto_1f

    :cond_2e
    move-object/from16 v12, p9

    :goto_1f
    and-int/lit16 v14, v3, 0x400

    if-eqz v14, :cond_30

    .line 459
    sget-object v14, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/OutlinedToggleButtonDefaults;

    if-eqz v9, :cond_2f

    move/from16 v18, v20

    :cond_2f
    const/16 v16, 0x4

    const/16 v17, 0x0

    const/16 v19, 0x0

    move/from16 p3, v2

    move-object/from16 p2, v14

    move/from16 p6, v16

    move-object/from16 p7, v17

    move/from16 p4, v18

    move/from16 p5, v19

    invoke-static/range {p2 .. p7}, Landroidx/compose/material3/OutlinedToggleButtonDefaults;->contentPaddingFor-X-zQ7-s$default(Landroidx/compose/material3/OutlinedToggleButtonDefaults;FZZILjava/lang/Object;)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v2

    move/from16 v14, p3

    and-int/lit8 v1, v1, -0xf

    goto :goto_20

    :cond_30
    move v14, v2

    move-object/from16 v2, p10

    :goto_20
    move v3, v7

    move-object v7, v4

    move v4, v3

    move-object v3, v12

    move v12, v5

    move-object v5, v9

    move-object v9, v3

    if-eqz v25, :cond_31

    move-object v8, v11

    move v3, v14

    move-object v11, v6

    move-object v6, v10

    goto :goto_21

    :cond_31
    move-object v6, v10

    move-object v8, v11

    move v3, v14

    move-object/from16 v11, p11

    :goto_21
    move-object v10, v2

    move-object v2, v15

    .line 447
    :goto_22
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v14

    if-eqz v14, :cond_32

    const-string v14, "androidx.compose.material3.OutlinedToggleButton (ToggleButton.kt:461)"

    const v15, 0x7c25058e

    invoke-static {v15, v12, v1, v14}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_32
    const v14, 0x7ffffffe

    and-int/2addr v14, v12

    and-int/lit16 v15, v1, 0x3fe

    const/16 v16, 0x0

    move-object/from16 v1, p1

    move-object/from16 v12, p12

    .line 463
    invoke-static/range {v0 .. v16}, Landroidx/compose/material3/ToggleButtonKt;->ToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_33
    move-object v12, v11

    move-object v11, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    move v5, v4

    move v4, v3

    move-object v3, v2

    goto :goto_23

    .line 447
    :cond_34
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v11, p10

    move v4, v6

    move v5, v7

    move-object v6, v9

    move-object v7, v10

    move-object v8, v12

    move-object v3, v15

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v12, p11

    .line 478
    :goto_23
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v0

    if-eqz v0, :cond_35

    move-object v1, v0

    new-instance v0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda3;

    move-object/from16 v2, p1

    move-object/from16 v13, p12

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move-object/from16 v27, v1

    move/from16 v1, p0

    invoke-direct/range {v0 .. v16}, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda3;-><init>(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;III)V

    move-object/from16 v1, v27

    invoke-interface {v1, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_35
    return-void
.end method

.method static final OutlinedToggleButton_EwToSPQ$lambda$0(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;IIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 18

    or-int/lit8 v0, p13, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v15

    invoke-static/range {p14 .. p14}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v16

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v17, p15

    move-object/from16 v14, p16

    invoke-static/range {v1 .. v17}, Landroidx/compose/material3/ToggleButtonKt;->OutlinedToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static final ToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/Modifier;",
            "FZ",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/material3/ToggleButtonShapes;",
            "Landroidx/compose/material3/ToggleButtonColors;",
            "Landroidx/compose/material3/ToggleButtonElevation;",
            "Landroidx/compose/foundation/BorderStroke;",
            "Landroidx/compose/foundation/layout/PaddingValues;",
            "Landroidx/compose/foundation/interaction/MutableInteractionSource;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/RowScope;",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "III)V"
        }
    .end annotation

    move/from16 v0, p0

    move/from16 v1, p14

    move/from16 v2, p15

    move/from16 v3, p16

    const v4, 0x1bb827d0

    move-object/from16 v5, p13

    .line 172
    invoke-interface {v5, v4}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v11

    const-string v5, "C(ToggleButton)N(checked,onCheckedChange,modifier,buttonSize:c#material3.ToggleButtonSize,enabled,icon,shapes,colors,elevation,border,contentPadding,interactionSource,content)175@9175L14,176@9227L25,180@9497L66,181@9589L34,185@9796L31,190@9950L24,198@10230L779,187@9833L1176:ToggleButton.kt#uh7d8r"

    invoke-static {v11, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v5, v1, 0x6

    if-nez v5, :cond_1

    invoke-interface {v11, v0}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v1

    goto :goto_1

    :cond_1
    move v5, v1

    :goto_1
    and-int/lit8 v8, v1, 0x30

    if-nez v8, :cond_3

    move-object/from16 v14, p1

    invoke-interface {v11, v14}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x20

    goto :goto_2

    :cond_2
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v5, v8

    :cond_3
    and-int/lit8 v8, v3, 0x4

    if-eqz v8, :cond_4

    or-int/lit16 v5, v5, 0x180

    goto :goto_4

    :cond_4
    and-int/lit16 v15, v1, 0x180

    if-nez v15, :cond_6

    move-object/from16 v15, p2

    invoke-interface {v11, v15}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_5

    const/16 v16, 0x100

    goto :goto_3

    :cond_5
    const/16 v16, 0x80

    :goto_3
    or-int v5, v5, v16

    goto :goto_5

    :cond_6
    :goto_4
    move-object/from16 v15, p2

    :goto_5
    and-int/lit8 v16, v3, 0x8

    if-eqz v16, :cond_7

    or-int/lit16 v5, v5, 0xc00

    goto :goto_7

    :cond_7
    and-int/lit16 v6, v1, 0xc00

    if-nez v6, :cond_9

    move/from16 v6, p3

    invoke-interface {v11, v6}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v17

    if-eqz v17, :cond_8

    const/16 v17, 0x800

    goto :goto_6

    :cond_8
    const/16 v17, 0x400

    :goto_6
    or-int v5, v5, v17

    :cond_9
    :goto_7
    and-int/lit8 v17, v3, 0x10

    if-eqz v17, :cond_a

    or-int/lit16 v5, v5, 0x6000

    goto :goto_9

    :cond_a
    and-int/lit16 v7, v1, 0x6000

    if-nez v7, :cond_c

    move/from16 v7, p4

    invoke-interface {v11, v7}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v19

    if-eqz v19, :cond_b

    const/16 v19, 0x4000

    goto :goto_8

    :cond_b
    const/16 v19, 0x2000

    :goto_8
    or-int v5, v5, v19

    :cond_c
    :goto_9
    and-int/lit8 v19, v3, 0x20

    const/high16 v20, 0x30000

    if-eqz v19, :cond_d

    or-int v5, v5, v20

    move-object/from16 v9, p5

    goto :goto_b

    :cond_d
    and-int v20, v1, v20

    move-object/from16 v9, p5

    if-nez v20, :cond_f

    invoke-interface {v11, v9}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_e

    const/high16 v21, 0x20000

    goto :goto_a

    :cond_e
    const/high16 v21, 0x10000

    :goto_a
    or-int v5, v5, v21

    :cond_f
    :goto_b
    const/high16 v21, 0x180000

    and-int v21, v1, v21

    if-nez v21, :cond_11

    and-int/lit8 v21, v3, 0x40

    move-object/from16 v10, p6

    if-nez v21, :cond_10

    invoke-interface {v11, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_10

    const/high16 v22, 0x100000

    goto :goto_c

    :cond_10
    const/high16 v22, 0x80000

    :goto_c
    or-int v5, v5, v22

    goto :goto_d

    :cond_11
    move-object/from16 v10, p6

    :goto_d
    const/high16 v22, 0xc00000

    and-int v22, v1, v22

    if-nez v22, :cond_14

    and-int/lit16 v12, v3, 0x80

    if-nez v12, :cond_12

    move-object/from16 v12, p7

    invoke-interface {v11, v12}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_13

    const/high16 v23, 0x800000

    goto :goto_e

    :cond_12
    move-object/from16 v12, p7

    :cond_13
    const/high16 v23, 0x400000

    :goto_e
    or-int v5, v5, v23

    goto :goto_f

    :cond_14
    move-object/from16 v12, p7

    :goto_f
    const/high16 v23, 0x6000000

    and-int v23, v1, v23

    if-nez v23, :cond_17

    and-int/lit16 v13, v3, 0x100

    if-nez v13, :cond_15

    move-object/from16 v13, p8

    invoke-interface {v11, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_16

    const/high16 v24, 0x4000000

    goto :goto_10

    :cond_15
    move-object/from16 v13, p8

    :cond_16
    const/high16 v24, 0x2000000

    :goto_10
    or-int v5, v5, v24

    goto :goto_11

    :cond_17
    move-object/from16 v13, p8

    :goto_11
    and-int/lit16 v4, v3, 0x200

    const/high16 v25, 0x30000000

    if-nez v4, :cond_19

    and-int v25, v1, v25

    if-nez v25, :cond_1a

    move-object/from16 v6, p9

    invoke-interface {v11, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_18

    const/high16 v25, 0x20000000

    goto :goto_12

    :cond_18
    const/high16 v25, 0x10000000

    :cond_19
    :goto_12
    or-int v5, v5, v25

    :cond_1a
    and-int/lit8 v25, v2, 0x6

    if-nez v25, :cond_1c

    and-int/lit16 v1, v3, 0x400

    if-nez v1, :cond_1b

    move-object/from16 v1, p10

    invoke-interface {v11, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_1b

    const/16 v18, 0x4

    goto :goto_13

    :cond_1b
    const/16 v18, 0x2

    :goto_13
    or-int v18, v2, v18

    goto :goto_14

    :cond_1c
    move/from16 v18, v2

    :goto_14
    and-int/lit16 v6, v3, 0x800

    if-eqz v6, :cond_1d

    or-int/lit8 v18, v18, 0x30

    goto :goto_16

    :cond_1d
    and-int/lit8 v25, v2, 0x30

    if-nez v25, :cond_1f

    move/from16 v25, v6

    move-object/from16 v6, p11

    invoke-interface {v11, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_1e

    const/16 v20, 0x20

    goto :goto_15

    :cond_1e
    const/16 v20, 0x10

    :goto_15
    or-int v18, v18, v20

    goto :goto_17

    :cond_1f
    :goto_16
    move/from16 v25, v6

    :goto_17
    and-int/lit16 v1, v2, 0x180

    if-nez v1, :cond_21

    move-object/from16 v1, p12

    invoke-interface {v11, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_20

    const/16 v22, 0x100

    goto :goto_18

    :cond_20
    const/16 v22, 0x80

    :goto_18
    or-int v18, v18, v22

    :cond_21
    move/from16 v6, v18

    const v18, 0x12492493

    and-int v1, v5, v18

    const v2, 0x12492492

    const/4 v7, 0x1

    if-ne v1, v2, :cond_22

    and-int/lit16 v1, v6, 0x93

    const/16 v2, 0x92

    if-ne v1, v2, :cond_22

    const/4 v1, 0x0

    goto :goto_19

    :cond_22
    move v1, v7

    :goto_19
    and-int/lit8 v2, v5, 0x1

    invoke-interface {v11, v1, v2}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v1, "163@8490L21,164@8567L8,165@8638L11"

    invoke-static {v11, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, p14, 0x1

    const v18, -0x380001

    const/16 v2, 0x30

    if-eqz v1, :cond_27

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v1

    if-nez v1, :cond_27

    .line 157
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v1, v3, 0x40

    if-eqz v1, :cond_23

    and-int v5, v5, v18

    :cond_23
    and-int/lit16 v1, v3, 0x80

    if-eqz v1, :cond_24

    const v1, -0x1c00001

    and-int/2addr v5, v1

    :cond_24
    and-int/lit16 v1, v3, 0x100

    if-eqz v1, :cond_25

    const v1, -0xe000001

    and-int/2addr v5, v1

    :cond_25
    and-int/lit16 v1, v3, 0x400

    if-eqz v1, :cond_26

    and-int/lit8 v6, v6, -0xf

    :cond_26
    move/from16 v3, p4

    move-object/from16 v7, p9

    move-object/from16 v8, p10

    move-object/from16 v19, p11

    move-object/from16 v17, v9

    move-object/from16 v18, v10

    move-object v4, v12

    move-object v1, v15

    const/4 v2, 0x0

    move v9, v5

    move v10, v6

    move-object v5, v13

    move/from16 v6, p3

    goto/16 :goto_23

    :cond_27
    if-eqz v8, :cond_28

    .line 160
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    move-object v15, v1

    :cond_28
    if-eqz v16, :cond_29

    .line 161
    sget-object v1, Landroidx/compose/material3/ToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ToggleButtonDefaults;

    invoke-virtual {v1}, Landroidx/compose/material3/ToggleButtonDefaults;->getSize-z7fuIzI()F

    move-result v1

    goto :goto_1a

    :cond_29
    move/from16 v1, p3

    :goto_1a
    if-eqz v17, :cond_2a

    move/from16 v16, v7

    goto :goto_1b

    :cond_2a
    move/from16 v16, p4

    :goto_1b
    if-eqz v19, :cond_2b

    const/16 v17, 0x0

    goto :goto_1c

    :cond_2b
    move-object/from16 v17, v9

    :goto_1c
    and-int/lit8 v8, v3, 0x40

    if-eqz v8, :cond_2c

    .line 164
    sget-object v8, Landroidx/compose/material3/ToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ToggleButtonDefaults;

    shr-int/lit8 v9, v5, 0x9

    and-int/lit8 v9, v9, 0xe

    or-int/2addr v9, v2

    invoke-virtual {v8, v1, v11, v9}, Landroidx/compose/material3/ToggleButtonDefaults;->shapesFor-X-zQ7-s(FLandroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ToggleButtonShapes;

    move-result-object v8

    and-int v5, v5, v18

    move-object/from16 v18, v8

    goto :goto_1d

    :cond_2c
    move-object/from16 v18, v10

    :goto_1d
    and-int/lit16 v8, v3, 0x80

    if-eqz v8, :cond_2d

    .line 165
    sget-object v8, Landroidx/compose/material3/ToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ToggleButtonDefaults;

    const/4 v9, 0x6

    invoke-virtual {v8, v11, v9}, Landroidx/compose/material3/ToggleButtonDefaults;->colors(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ToggleButtonColors;

    move-result-object v8

    const v9, -0x1c00001

    and-int/2addr v5, v9

    move-object/from16 v19, v8

    goto :goto_1e

    :cond_2d
    move-object/from16 v19, v12

    :goto_1e
    move/from16 v21, v5

    and-int/lit16 v5, v3, 0x100

    if-eqz v5, :cond_2e

    .line 166
    sget-object v5, Landroidx/compose/material3/ToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ToggleButtonDefaults;

    const/high16 v12, 0x30000

    const/16 v13, 0x1f

    move v8, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v10, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    move/from16 v23, v10

    const/4 v10, 0x0

    const/4 v2, 0x0

    invoke-virtual/range {v5 .. v13}, Landroidx/compose/material3/ToggleButtonDefaults;->elevation-R_JCAzs(FFFFFLandroidx/compose/runtime/Composer;II)Landroidx/compose/material3/ToggleButtonElevation;

    move-result-object v5

    const v6, -0xe000001

    and-int v21, v21, v6

    goto :goto_1f

    :cond_2e
    move/from16 v23, v6

    const/4 v2, 0x0

    move-object v5, v13

    :goto_1f
    if-eqz v4, :cond_2f

    const/4 v4, 0x0

    goto :goto_20

    :cond_2f
    move-object/from16 v4, p9

    :goto_20
    and-int/lit16 v6, v3, 0x400

    if-eqz v6, :cond_31

    .line 169
    sget-object v6, Landroidx/compose/material3/ToggleButtonDefaults;->INSTANCE:Landroidx/compose/material3/ToggleButtonDefaults;

    if-eqz v17, :cond_30

    const/4 v7, 0x1

    goto :goto_21

    :cond_30
    move v7, v2

    :goto_21
    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v10, 0x0

    move/from16 p3, v1

    move-object/from16 p2, v6

    move/from16 p4, v7

    move/from16 p6, v8

    move-object/from16 p7, v9

    move/from16 p5, v10

    invoke-static/range {p2 .. p7}, Landroidx/compose/material3/ToggleButtonDefaults;->contentPaddingFor-X-zQ7-s$default(Landroidx/compose/material3/ToggleButtonDefaults;FZZILjava/lang/Object;)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v1

    move/from16 v6, p3

    and-int/lit8 v7, v23, -0xf

    move/from16 v23, v7

    goto :goto_22

    :cond_31
    move v6, v1

    move-object/from16 v1, p10

    :goto_22
    move-object v8, v1

    move-object v7, v4

    move-object v1, v15

    move/from16 v3, v16

    move-object/from16 v4, v19

    move/from16 v9, v21

    move/from16 v10, v23

    if-eqz v25, :cond_32

    const/16 v19, 0x0

    goto :goto_23

    :cond_32
    move-object/from16 v19, p11

    .line 157
    :goto_23
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v12

    if-eqz v12, :cond_33

    const-string v12, "androidx.compose.material3.ToggleButton (ToggleButton.kt:171)"

    const v13, 0x1bb827d0

    invoke-static {v13, v9, v10, v12}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_33
    if-nez v19, :cond_35

    const v10, -0x4492aa95

    .line 174
    invoke-interface {v11, v10}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v10, "173@8998L39"

    invoke-static {v11, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const v10, 0xe4dd977

    const-string v12, "CC(remember):ToggleButton.kt#9igjgp"

    invoke-static {v11, v10, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1753
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v10

    .line 1754
    sget-object v12, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v12}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v12

    if-ne v10, v12, :cond_34

    .line 174
    invoke-static {}, Landroidx/compose/foundation/interaction/InteractionSourceKt;->MutableInteractionSource()Landroidx/compose/foundation/interaction/MutableInteractionSource;

    move-result-object v10

    .line 1756
    invoke-interface {v11, v10}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 174
    :cond_34
    check-cast v10, Landroidx/compose/foundation/interaction/MutableInteractionSource;

    invoke-static {v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object v12, v10

    goto :goto_24

    :cond_35
    const v10, 0xe4dd6ec

    invoke-interface {v11, v10}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v12, v19

    .line 176
    :goto_24
    sget-object v10, Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;

    invoke-virtual {v10}, Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;->getFastSpatial-x8lHwR4()I

    move-result v10

    invoke-static {v10, v11, v2}, Landroidx/compose/material3/MotionSchemeKt;->value-yDoVZcs(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/animation/core/FiniteAnimationSpec;

    move-result-object v10

    .line 177
    move-object v13, v12

    check-cast v13, Landroidx/compose/foundation/interaction/InteractionSource;

    invoke-static {v13, v11, v2}, Landroidx/compose/foundation/interaction/PressInteractionKt;->collectIsPressedAsState(Landroidx/compose/foundation/interaction/InteractionSource;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/State;

    move-result-object v15

    .line 178
    invoke-virtual {v4, v3, v0}, Landroidx/compose/material3/ToggleButtonColors;->containerColor-WaAFU9c$androidx_compose_material3_material3(ZZ)J

    move-result-wide v21

    .line 179
    invoke-virtual {v4, v3, v0}, Landroidx/compose/material3/ToggleButtonColors;->contentColor-WaAFU9c$androidx_compose_material3_material3(ZZ)J

    move-result-wide v23

    if-nez v5, :cond_36

    const v13, -0x448c565a

    .line 180
    invoke-interface {v11, v13}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v0, 0x0

    goto :goto_25

    :cond_36
    const v2, 0xe4e0dbb

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "179@9416L43"

    invoke-static {v11, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    shr-int/lit8 v2, v9, 0xc

    and-int/lit8 v2, v2, 0xe

    shr-int/lit8 v0, v9, 0x12

    and-int/lit16 v0, v0, 0x380

    or-int/2addr v2, v0

    invoke-virtual {v5, v3, v13, v11, v2}, Landroidx/compose/material3/ToggleButtonElevation;->shadowElevation$androidx_compose_material3_material3(ZLandroidx/compose/foundation/interaction/InteractionSource;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/State;

    move-result-object v0

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_25
    if-eqz v0, :cond_37

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/unit/Dp;

    invoke-virtual {v0}, Landroidx/compose/ui/unit/Dp;->unbox-impl()F

    move-result v0

    goto :goto_26

    :cond_37
    const/4 v0, 0x0

    .line 1759
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 181
    :goto_26
    invoke-static {v15}, Landroidx/compose/material3/ToggleButtonKt;->ToggleButton_EwToSPQ$lambda$1(Landroidx/compose/runtime/State;)Z

    move-result v2

    shr-int/lit8 v13, v9, 0x12

    and-int/lit8 v13, v13, 0xe

    shl-int/lit8 v15, v9, 0x6

    and-int/lit16 v15, v15, 0x380

    or-int/2addr v13, v15

    move/from16 p4, p0

    move/from16 p3, v2

    move-object/from16 p5, v10

    move-object/from16 p6, v11

    move/from16 p7, v13

    move-object/from16 p2, v18

    invoke-static/range {p2 .. p7}, Landroidx/compose/material3/ToggleButtonKt;->shapeByInteraction(Landroidx/compose/material3/ToggleButtonShapes;ZZLandroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v2

    shr-int/lit8 v10, v9, 0x1b

    and-int/lit8 v10, v10, 0xe

    .line 182
    invoke-static {v7, v11, v10}, Landroidx/compose/material3/ToggleButtonKt;->animateBorderStrokeAsState(Landroidx/compose/foundation/BorderStroke;Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/BorderStroke;

    move-result-object v10

    .line 184
    sget-object v13, Landroidx/compose/material3/ButtonDefaults;->INSTANCE:Landroidx/compose/material3/ButtonDefaults;

    invoke-virtual {v13, v6}, Landroidx/compose/material3/ButtonDefaults;->iconSizeFor-5rwHm24(F)F

    move-result v13

    .line 185
    sget-object v15, Landroidx/compose/material3/ButtonDefaults;->INSTANCE:Landroidx/compose/material3/ButtonDefaults;

    invoke-virtual {v15, v6}, Landroidx/compose/material3/ButtonDefaults;->iconSpacingFor-5rwHm24(F)F

    move-result v15

    move/from16 v16, v0

    .line 186
    sget-object v0, Landroidx/compose/material3/ButtonDefaults;->INSTANCE:Landroidx/compose/material3/ButtonDefaults;

    move-object/from16 v25, v2

    const/16 v2, 0x30

    invoke-virtual {v0, v6, v11, v2}, Landroidx/compose/material3/ButtonDefaults;->textStyleFor-8Feqmps(FLandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;

    move-result-object v0

    const v2, 0xe4e5068

    move-object/from16 p5, v0

    .line 191
    const-string v0, "CC(remember):ToggleButton.kt#9igjgp"

    invoke-static {v11, v2, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1760
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    .line 1761
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_38

    .line 191
    new-instance v0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda0;-><init>()V

    .line 1763
    invoke-interface {v11, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 191
    :cond_38
    check-cast v0, Lkotlin/jvm/functions/Function1;

    invoke-static {v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    move/from16 v20, v3

    move-object/from16 v26, v4

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v1, v3, v0, v4, v2}, Landroidx/compose/ui/semantics/SemanticsModifierKt;->semantics$default(Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 199
    new-instance v0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda1;

    move-object/from16 p11, p12

    move-object/from16 p2, v0

    move/from16 p6, v6

    move-object/from16 p7, v8

    move/from16 p9, v13

    move/from16 p10, v15

    move-object/from16 p8, v17

    move-wide/from16 p3, v23

    invoke-direct/range {p2 .. p11}, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda1;-><init>(JLandroidx/compose/ui/text/TextStyle;FLandroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;FFLkotlin/jvm/functions/Function3;)V

    move-object/from16 v3, p2

    move/from16 v23, p6

    move-object/from16 v24, p7

    move-object/from16 v27, p8

    move-object v0, v7

    move-wide/from16 v7, p3

    const/16 v6, 0x36

    const v13, -0x3f305b86

    invoke-static {v13, v4, v3, v11, v6}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lkotlin/jvm/functions/Function2;

    and-int/lit8 v3, v9, 0x7e

    shr-int/lit8 v9, v9, 0x3

    and-int/lit16 v9, v9, 0x1c00

    or-int v15, v3, v9

    move-object v14, v11

    move-object v11, v10

    move/from16 v10, v16

    const/16 v16, 0x30

    const/16 v17, 0x80

    const/4 v9, 0x0

    move/from16 v3, v20

    move-object/from16 v4, v25

    move-object/from16 v20, v5

    move-wide/from16 v5, v21

    move-object/from16 v21, v0

    move-object/from16 v22, v1

    move/from16 v0, p0

    move-object/from16 v1, p1

    .line 188
    invoke-static/range {v0 .. v17}, Landroidx/compose/material3/SurfaceKt;->Surface-d85dljk(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;III)V

    move-object v11, v14

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_39
    move v5, v3

    move-object v14, v11

    move-object/from16 v7, v18

    move-object/from16 v12, v19

    move-object/from16 v9, v20

    move-object/from16 v10, v21

    move-object/from16 v3, v22

    move/from16 v4, v23

    move-object/from16 v11, v24

    move-object/from16 v8, v26

    move-object/from16 v6, v27

    goto :goto_27

    .line 157
    :cond_3a
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move/from16 v4, p3

    move/from16 v5, p4

    move-object v6, v9

    move-object v7, v10

    move-object v14, v11

    move-object v8, v12

    move-object v9, v13

    move-object v3, v15

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    .line 220
    :goto_27
    invoke-interface {v14}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v0

    if-eqz v0, :cond_3b

    move-object v1, v0

    new-instance v0, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda2;

    move-object/from16 v2, p1

    move-object/from16 v13, p12

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move-object/from16 v28, v1

    move/from16 v1, p0

    invoke-direct/range {v0 .. v16}, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda2;-><init>(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;III)V

    move-object/from16 v1, v28

    invoke-interface {v1, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_3b
    return-void
.end method

.method private static final ToggleButton_EwToSPQ$lambda$1(Landroidx/compose/runtime/State;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 1774
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final ToggleButton_EwToSPQ$lambda$2$0(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;
    .locals 1

    .line 191
    sget-object v0, Landroidx/compose/ui/semantics/Role;->Companion:Landroidx/compose/ui/semantics/Role$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/semantics/Role$Companion;->getCheckbox-o7Vup1c()I

    move-result v0

    invoke-static {p0, v0}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->setRole-kuIjeqM(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final ToggleButton_EwToSPQ$lambda$3(JLandroidx/compose/ui/text/TextStyle;FLandroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;FFLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 13

    move-object/from16 v0, p9

    move/from16 v1, p10

    const-string v2, "C199@10321L682,199@10240L763:ToggleButton.kt#uh7d8r"

    invoke-static {v0, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v2, v3, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    and-int/lit8 v3, v1, 0x1

    invoke-interface {v0, v2, v3}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, -0x1

    const-string v3, "androidx.compose.material3.ToggleButton.<anonymous> (ToggleButton.kt:199)"

    const v5, -0x3f305b86

    invoke-static {v5, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 200
    :cond_1
    new-instance v6, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;

    move/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move-object/from16 v12, p8

    invoke-direct/range {v6 .. v12}, Landroidx/compose/material3/ToggleButtonKt$$ExternalSyntheticLambda5;-><init>(FLandroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;FFLkotlin/jvm/functions/Function3;)V

    const/16 v1, 0x36

    const v2, 0x7b0e7ea2

    invoke-static {v2, v4, v6, v0, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function2;

    const/16 v2, 0x180

    move-wide/from16 p3, p0

    move-object/from16 p5, p2

    move-object/from16 p7, v0

    move-object/from16 p6, v1

    move/from16 p8, v2

    invoke-static/range {p3 .. p8}, Landroidx/compose/material3/internal/ProvideContentColorTextStyleKt;->ProvideContentColorTextStyle-3J-VO9M(JLandroidx/compose/ui/text/TextStyle;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_1

    .line 199
    :cond_2
    invoke-interface/range {p9 .. p9}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 219
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final ToggleButton_EwToSPQ$lambda$3$0(FLandroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function2;FFLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 12

    move-object/from16 v1, p6

    move/from16 v2, p7

    const-string v3, "C200@10335L658:ToggleButton.kt#uh7d8r"

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v3, v4, :cond_0

    move v3, v5

    goto :goto_0

    :cond_0
    move v3, v6

    :goto_0
    and-int/lit8 v4, v2, 0x1

    invoke-interface {v1, v3, v4}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, -0x1

    const-string v4, "androidx.compose.material3.ToggleButton.<anonymous>.<anonymous> (ToggleButton.kt:200)"

    const v7, 0x7b0e7ea2

    invoke-static {v7, v2, v3, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 202
    :cond_1
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v2, v3, p0, v5, v4}, Landroidx/compose/foundation/layout/SizeKt;->defaultMinSize-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    invoke-static {p0, p1}, Landroidx/compose/foundation/layout/PaddingKt;->padding(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/PaddingValues;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    .line 203
    sget-object p1, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/Arrangement;->getCenter()Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object p1

    check-cast p1, Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .line 204
    sget-object v2, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v2

    const v3, 0x3255a44b

    .line 201
    const-string v4, "CC(Row)N(modifier,horizontalArrangement,verticalAlignment,content)99@5125L58,100@5188L131:Row.kt#2w3rfo"

    .line 1777
    invoke-static {v1, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/16 v3, 0x36

    .line 1778
    invoke-static {p1, v2, v1, v3}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object p1

    const v2, -0x451e1427

    .line 1783
    const-string v3, "CC(Layout)N(content,modifier,measurePolicy)81@3355L27,84@3521L415:Layout.kt#80mrfh"

    invoke-static {v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1784
    invoke-static {v1, v6}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHashCode(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    .line 1785
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v7

    .line 1786
    invoke-static {v1, p0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    .line 1788
    sget-object v8, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v8}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v8

    const v9, -0x20f7d59c

    .line 1789
    const-string v10, "CC(ReusableComposeNode)N(factory,update,content)410@16216L9:Composables.kt#9igjgp"

    invoke-static {v1, v9, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1790
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v11

    instance-of v11, v11, Landroidx/compose/runtime/Applier;

    if-nez v11, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 1791
    :cond_2
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 1792
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v11

    if-eqz v11, :cond_3

    .line 1793
    invoke-interface {v1, v8}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 1795
    :cond_3
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 1797
    :goto_1
    invoke-static {v1}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v8

    .line 1798
    sget-object v11, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v11}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v11

    invoke-static {v8, p1, v11}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1799
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object p1

    invoke-static {v8, v7, p1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1800
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    invoke-static {v8, p1, v4}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1801
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getApplyOnDeactivatedNodeAssertion()Lkotlin/jvm/functions/Function1;

    move-result-object p1

    invoke-static {v8, p1}, Landroidx/compose/runtime/Updater;->reconcile-impl(Landroidx/compose/runtime/Composer;Lkotlin/jvm/functions/Function1;)V

    .line 1802
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object p1

    invoke-static {v8, p0, p1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    const p0, 0x56ccd6f5

    .line 1804
    const-string p1, "C101@5233L9:Row.kt#2w3rfo"

    .line 1780
    invoke-static {v1, p0, p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object p0, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    check-cast p0, Landroidx/compose/foundation/layout/RowScope;

    const p1, 0x704669da

    const-string v4, "C215@10970L9:ToggleButton.kt#uh7d8r"

    .line 206
    invoke-static {v1, p1, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    if-eqz p2, :cond_6

    const p1, 0x7046aa45

    invoke-interface {v1, p1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string p1, "206@10632L247,213@10900L35"

    invoke-static {v1, p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 208
    sget-object p1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast p1, Landroidx/compose/ui/Modifier;

    invoke-static {p1, p3}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object p1

    .line 209
    sget-object v4, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/Alignment$Companion;->getCenter()Landroidx/compose/ui/Alignment;

    move-result-object v4

    const v7, 0x3e277f0a

    .line 207
    const-string v8, "CC(Box)N(modifier,contentAlignment,propagateMinConstraints,content)71@3424L131:Box.kt#2w3rfo"

    .line 1805
    invoke-static {v1, v7, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1806
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/BoxKt;->maybeCachedBoxMeasurePolicy(Landroidx/compose/ui/Alignment;Z)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v4

    .line 1811
    invoke-static {v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1812
    invoke-static {v1, v6}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHashCode(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    .line 1813
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v3

    .line 1814
    invoke-static {v1, p1}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p1

    .line 1816
    sget-object v5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v5

    .line 1817
    invoke-static {v1, v9, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 1818
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v7

    instance-of v7, v7, Landroidx/compose/runtime/Applier;

    if-nez v7, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 1819
    :cond_4
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 1820
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 1821
    invoke-interface {v1, v5}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_2

    .line 1823
    :cond_5
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 1825
    :goto_2
    invoke-static {v1}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    .line 1826
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v5, v4, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1827
    sget-object v4, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v4}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v4

    invoke-static {v5, v3, v4}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1828
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v5, v2, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 1829
    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getApplyOnDeactivatedNodeAssertion()Lkotlin/jvm/functions/Function1;

    move-result-object v2

    invoke-static {v5, v2}, Landroidx/compose/runtime/Updater;->reconcile-impl(Landroidx/compose/runtime/Composer;Lkotlin/jvm/functions/Function1;)V

    .line 1830
    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v5, p1, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    const p1, 0x6d423196

    .line 1832
    const-string v2, "C72@3469L9:Box.kt#2w3rfo"

    .line 1808
    invoke-static {v1, p1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object p1, Landroidx/compose/foundation/layout/BoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/BoxScopeInstance;

    check-cast p1, Landroidx/compose/foundation/layout/BoxScope;

    const p1, -0x6f3c5b0a

    const-string v2, "C211@10851L6:ToggleButton.kt#uh7d8r"

    .line 212
    invoke-static {v1, p1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, v1, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1808
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1833
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 1817
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1811
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1805
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 214
    sget-object p1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast p1, Landroidx/compose/ui/Modifier;

    move/from16 v0, p4

    invoke-static {p1, v0}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object p1

    invoke-static {p1, v1, v6}, Landroidx/compose/foundation/layout/SpacerKt;->Spacer(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 206
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_3

    :cond_6
    const p1, 0x704bb1dc

    .line 215
    invoke-interface {v1, p1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_3
    const/4 p1, 0x6

    .line 216
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object/from16 v0, p5

    invoke-interface {v0, p0, v1, p1}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1780
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1837
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 1789
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1783
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1777
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 1840
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_4

    .line 200
    :cond_7
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 218
    :cond_8
    :goto_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final ToggleButton_EwToSPQ$lambda$4(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;IIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 18

    or-int/lit8 v0, p13, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v15

    invoke-static/range {p14 .. p14}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v16

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v17, p15

    move-object/from16 v14, p16

    invoke-static/range {v1 .. v17}, Landroidx/compose/material3/ToggleButtonKt;->ToggleButton-EwToSPQ(ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;FZLkotlin/jvm/functions/Function2;Landroidx/compose/material3/ToggleButtonShapes;Landroidx/compose/material3/ToggleButtonColors;Landroidx/compose/material3/ToggleButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final animateBorderStrokeAsState(Landroidx/compose/foundation/BorderStroke;Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/BorderStroke;
    .locals 10

    const v0, 0x363462bd

    .line 1723
    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "C(animateBorderStrokeAsState)N(border)1727@78129L7,1725@78010L137,1735@78389L7,1733@78264L143,1743@78510L246:ToggleButton.kt#uh7d8r"

    invoke-static {p1, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    const-string v2, "androidx.compose.material3.animateBorderStrokeAsState (ToggleButton.kt:1722)"

    invoke-static {v0, p2, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    const/4 p2, 0x0

    if-eqz p0, :cond_1

    .line 1724
    invoke-virtual {p0}, Landroidx/compose/foundation/BorderStroke;->getWidth-D9Ej5fM()F

    move-result v0

    goto :goto_0

    .line 1766
    :cond_1
    invoke-static {p2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    :goto_0
    move v1, v0

    .line 1728
    sget-object v0, Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;->getFastSpatial-x8lHwR4()I

    move-result v0

    const/4 v8, 0x0

    invoke-static {v0, p1, v8}, Landroidx/compose/material3/MotionSchemeKt;->value-yDoVZcs(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/animation/core/FiniteAnimationSpec;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroidx/compose/animation/core/AnimationSpec;

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p1

    .line 1726
    invoke-static/range {v1 .. v7}, Landroidx/compose/animation/core/AnimateAsStateKt;->animateDpAsState-AjpBEmI(FLandroidx/compose/animation/core/AnimationSpec;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)Landroidx/compose/runtime/State;

    move-result-object p1

    const/4 v9, 0x0

    if-eqz p0, :cond_2

    .line 1731
    invoke-virtual {p0}, Landroidx/compose/foundation/BorderStroke;->getBrush()Landroidx/compose/ui/graphics/Brush;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v0, v9

    :goto_1
    instance-of v1, v0, Landroidx/compose/ui/graphics/SolidColor;

    if-eqz v1, :cond_3

    check-cast v0, Landroidx/compose/ui/graphics/SolidColor;

    goto :goto_2

    :cond_3
    move-object v0, v9

    :goto_2
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/SolidColor;->getValue-0d7_KjU()J

    move-result-wide v0

    goto :goto_3

    :cond_4
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v0

    .line 1736
    :goto_3
    sget-object v2, Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;

    invoke-virtual {v2}, Landroidx/compose/material3/tokens/MotionSchemeKeyTokens;->getDefaultEffects-x8lHwR4()I

    move-result v2

    invoke-static {v2, v5, v8}, Landroidx/compose/material3/MotionSchemeKt;->value-yDoVZcs(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/animation/core/FiniteAnimationSpec;

    move-result-object v2

    check-cast v2, Landroidx/compose/animation/core/AnimationSpec;

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1734
    invoke-static/range {v0 .. v7}, Landroidx/compose/animation/SingleValueAnimationKt;->animateColorAsState-euL9pac(JLandroidx/compose/animation/core/AnimationSpec;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)Landroidx/compose/runtime/State;

    move-result-object v0

    .line 1739
    invoke-static {p1}, Landroidx/compose/material3/ToggleButtonKt;->animateBorderStrokeAsState$lambda$0(Landroidx/compose/runtime/State;)F

    move-result v1

    .line 1767
    invoke-static {p2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p2

    .line 1739
    invoke-static {v1, p2}, Landroidx/compose/ui/unit/Dp;->compareTo-0680j_4(FF)I

    move-result p2

    if-gtz p2, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 1751
    :cond_5
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    return-object v9

    :cond_6
    if-eqz p0, :cond_7

    .line 1743
    invoke-virtual {p0}, Landroidx/compose/foundation/BorderStroke;->getBrush()Landroidx/compose/ui/graphics/Brush;

    move-result-object p0

    goto :goto_4

    :cond_7
    move-object p0, v9

    .line 1744
    :goto_4
    invoke-static {p1}, Landroidx/compose/material3/ToggleButtonKt;->animateBorderStrokeAsState$lambda$0(Landroidx/compose/runtime/State;)F

    move-result p2

    invoke-static {v0}, Landroidx/compose/material3/ToggleButtonKt;->animateBorderStrokeAsState$lambda$1(Landroidx/compose/runtime/State;)J

    move-result-wide v1

    const v3, 0x7aa6f973

    const-string v4, "CC(remember):ToggleButton.kt#9igjgp"

    invoke-static {v5, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v5, p2}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result p2

    invoke-interface {v5, v1, v2}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v1

    or-int/2addr p2, v1

    invoke-interface {v5, p0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr p2, v1

    .line 1768
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez p2, :cond_8

    .line 1769
    sget-object p2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p2

    if-ne v1, p2, :cond_a

    .line 1745
    :cond_8
    instance-of p2, p0, Landroidx/compose/ui/graphics/SolidColor;

    if-nez p2, :cond_9

    if-eqz p0, :cond_9

    .line 1748
    new-instance p2, Landroidx/compose/foundation/BorderStroke;

    invoke-static {p1}, Landroidx/compose/material3/ToggleButtonKt;->animateBorderStrokeAsState$lambda$0(Landroidx/compose/runtime/State;)F

    move-result p1

    invoke-direct {p2, p1, p0, v9}, Landroidx/compose/foundation/BorderStroke;-><init>(FLandroidx/compose/ui/graphics/Brush;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v1, p2

    goto :goto_5

    .line 1746
    :cond_9
    new-instance p0, Landroidx/compose/foundation/BorderStroke;

    invoke-static {p1}, Landroidx/compose/material3/ToggleButtonKt;->animateBorderStrokeAsState$lambda$0(Landroidx/compose/runtime/State;)F

    move-result p1

    new-instance p2, Landroidx/compose/ui/graphics/SolidColor;

    invoke-static {v0}, Landroidx/compose/material3/ToggleButtonKt;->animateBorderStrokeAsState$lambda$1(Landroidx/compose/runtime/State;)J

    move-result-wide v0

    invoke-direct {p2, v0, v1, v9}, Landroidx/compose/ui/graphics/SolidColor;-><init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast p2, Landroidx/compose/ui/graphics/Brush;

    invoke-direct {p0, p1, p2, v9}, Landroidx/compose/foundation/BorderStroke;-><init>(FLandroidx/compose/ui/graphics/Brush;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v1, p0

    .line 1771
    :goto_5
    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 1744
    :cond_a
    check-cast v1, Landroidx/compose/foundation/BorderStroke;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 1751
    :cond_b
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    return-object v1
.end method

.method private static final animateBorderStrokeAsState$lambda$0(Landroidx/compose/runtime/State;)F
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Landroidx/compose/ui/unit/Dp;",
            ">;)F"
        }
    .end annotation

    .line 1775
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/unit/Dp;

    invoke-virtual {p0}, Landroidx/compose/ui/unit/Dp;->unbox-impl()F

    move-result p0

    return p0
.end method

.method private static final animateBorderStrokeAsState$lambda$1(Landroidx/compose/runtime/State;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Landroidx/compose/ui/graphics/Color;",
            ">;)J"
        }
    .end annotation

    .line 1776
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v0

    return-wide v0
.end method

.method public static final getHasCornerBasedShapes(Landroidx/compose/material3/ToggleButtonShapes;)Z
    .locals 1

    .line 1694
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz v0, :cond_0

    .line 1695
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getPressedShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz v0, :cond_0

    .line 1696
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getCheckedShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object p0

    instance-of p0, p0, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static final getHasRoundedCornerShapes(Landroidx/compose/material3/ToggleButtonShapes;)Z
    .locals 1

    .line 1688
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/foundation/shape/RoundedCornerShape;

    if-eqz v0, :cond_0

    .line 1689
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getPressedShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/foundation/shape/RoundedCornerShape;

    if-eqz v0, :cond_0

    .line 1690
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getCheckedShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object p0

    instance-of p0, p0, Landroidx/compose/foundation/shape/RoundedCornerShape;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final shapeByInteraction(Landroidx/compose/material3/ToggleButtonShapes;ZZLandroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/material3/ToggleButtonShapes;",
            "ZZ",
            "Landroidx/compose/animation/core/FiniteAnimationSpec<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "I)",
            "Landroidx/compose/ui/graphics/Shape;"
        }
    .end annotation

    const v0, -0x22dfeb60

    .line 1704
    invoke-interface {p4, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "C(shapeByInteraction)N(shapes,pressed,checked,animationSpec):ToggleButton.kt#uh7d8r"

    invoke-static {p4, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    const-string v2, "androidx.compose.material3.shapeByInteraction (ToggleButton.kt:1703)"

    invoke-static {v0, p5, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 1707
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getPressedShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object p1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 1709
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getCheckedShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object p1

    goto :goto_0

    .line 1711
    :cond_2
    invoke-virtual {p0}, Landroidx/compose/material3/ToggleButtonShapes;->getShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object p1

    .line 1714
    :goto_0
    invoke-static {p0}, Landroidx/compose/material3/ToggleButtonKt;->getHasRoundedCornerShapes(Landroidx/compose/material3/ToggleButtonShapes;)Z

    move-result p2

    const-string v0, ""

    if-eqz p2, :cond_3

    const p2, -0x67b9e2d6

    invoke-interface {p4, p2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-static {p4, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const p2, 0x156d9eb1

    .line 1715
    invoke-interface {p4, p2, p0}, Landroidx/compose/runtime/Composer;->startMovableGroup(ILjava/lang/Object;)V

    const-string p0, "1714@77616L65"

    invoke-static {p4, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const-string p0, "null cannot be cast to non-null type androidx.compose.foundation.shape.RoundedCornerShape"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/compose/foundation/shape/RoundedCornerShape;

    check-cast p1, Landroidx/compose/foundation/shape/CornerBasedShape;

    shr-int/lit8 p5, p5, 0x6

    and-int/lit8 p5, p5, 0x70

    invoke-static {p1, p3, p4, p5}, Landroidx/compose/material3/internal/AnimatedShapeKt;->rememberAnimatedShape(Landroidx/compose/foundation/shape/CornerBasedShape;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object p0

    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endMovableGroup()V

    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_1

    .line 1716
    :cond_3
    invoke-static {p0}, Landroidx/compose/material3/ToggleButtonKt;->getHasCornerBasedShapes(Landroidx/compose/material3/ToggleButtonShapes;)Z

    move-result p2

    if-eqz p2, :cond_5

    const p2, -0x67b7c874

    invoke-interface {p4, p2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-static {p4, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const p2, 0x156db00f    # 4.8000655E-26f

    .line 1717
    invoke-interface {p4, p2, p0}, Landroidx/compose/runtime/Composer;->startMovableGroup(ILjava/lang/Object;)V

    const-string p0, "1716@77755L63"

    invoke-static {p4, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const-string p0, "null cannot be cast to non-null type androidx.compose.foundation.shape.CornerBasedShape"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/compose/foundation/shape/CornerBasedShape;

    shr-int/lit8 p5, p5, 0x6

    and-int/lit8 p5, p5, 0x70

    invoke-static {p1, p3, p4, p5}, Landroidx/compose/material3/internal/AnimatedShapeKt;->rememberAnimatedShape(Landroidx/compose/foundation/shape/CornerBasedShape;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object p0

    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endMovableGroup()V

    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 1720
    :cond_4
    :goto_1
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    return-object p0

    :cond_5
    const p0, -0x67b6859e

    .line 1717
    invoke-interface {p4, p0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 1720
    :cond_6
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    return-object p1
.end method
