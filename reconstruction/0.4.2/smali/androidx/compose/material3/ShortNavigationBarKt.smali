.class public final Landroidx/compose/material3/ShortNavigationBarKt;
.super Ljava/lang/Object;
.source "ShortNavigationBar.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nShortNavigationBar.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ShortNavigationBar.kt\nandroidx/compose/material3/ShortNavigationBarKt\n+ 2 NavigationBarTokens.kt\nandroidx/compose/material3/tokens/NavigationBarTokens\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n+ 5 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 6 NavigationBarVerticalItemTokens.kt\nandroidx/compose/material3/tokens/NavigationBarVerticalItemTokens\n+ 7 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 8 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 9 Dp.kt\nandroidx/compose/ui/unit/Dp\n+ 10 NavigationBarHorizontalItemTokens.kt\nandroidx/compose/material3/tokens/NavigationBarHorizontalItemTokens\n*L\n1#1,641:1\n31#2:642\n65#2:651\n43#2:652\n65#2:662\n43#2:663\n40#2:669\n123#3:643\n123#3:654\n123#3:665\n123#3:667\n118#3:668\n123#3:670\n123#3:697\n123#3:699\n123#3:710\n123#3:712\n123#3:723\n123#3:725\n123#3:736\n75#4:644\n75#4:661\n1047#5,6:645\n1047#5,6:655\n28#6:653\n28#6:664\n31#6:666\n25#6:696\n34#6:698\n28#6:709\n34#6:711\n81#7,6:671\n88#7,6:686\n96#7:695\n402#8,9:677\n411#8,3:692\n52#9,9:700\n52#9,9:713\n52#9,9:726\n25#10:722\n34#10:724\n28#10:735\n*S KotlinDebug\n*F\n+ 1 ShortNavigationBar.kt\nandroidx/compose/material3/ShortNavigationBarKt\n*L\n111#1:642\n284#1:651\n285#1:652\n347#1:662\n348#1:663\n640#1:669\n111#1:643\n286#1:654\n349#1:665\n619#1:667\n634#1:668\n640#1:670\n622#1:697\n623#1:699\n626#1:710\n627#1:712\n630#1:723\n631#1:725\n637#1:736\n126#1:644\n319#1:661\n264#1:645,6\n318#1:655,6\n286#1:653\n349#1:664\n619#1:666\n622#1:696\n623#1:698\n626#1:709\n627#1:711\n164#1:671,6\n164#1:686,6\n164#1:695\n164#1:677,9\n164#1:692,3\n622#1:700,9\n626#1:713,9\n630#1:726,9\n630#1:722\n631#1:724\n637#1:735\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0013\u001aT\u0010\u0000\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0011\u0010\u000b\u001a\r\u0012\u0004\u0012\u00020\u00010\u000c\u00a2\u0006\u0002\u0008\rH\u0007\u00a2\u0006\u0004\u0008\u000e\u0010\u000f\u001aP\u0010\u0010\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0011\u0010\u000b\u001a\r\u0012\u0004\u0012\u00020\u00010\u000c\u00a2\u0006\u0002\u0008\rH\u0001\u00a2\u0006\u0004\u0008\u0013\u0010\u0014\u001aT\u0010\u0015\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u00172\u0011\u0010\u000b\u001a\r\u0012\u0004\u0012\u00020\u00010\u000c\u00a2\u0006\u0002\u0008\rH\u0003\u00a2\u0006\u0004\u0008\u0018\u0010\u0019\u001a\u0081\u0001\u0010\u001a\u001a\u00020\u00012\u0006\u0010\u001b\u001a\u00020\u001c2\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000c2\u0011\u0010\u001e\u001a\r\u0012\u0004\u0012\u00020\u00010\u000c\u00a2\u0006\u0002\u0008\r2\u0013\u0010\u001f\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u000c\u00a2\u0006\u0002\u0008\r2\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010 \u001a\u00020\u001c2\u0008\u0008\u0002\u0010!\u001a\u00020\"2\u0008\u0008\u0002\u0010#\u001a\u00020$2\n\u0008\u0002\u0010%\u001a\u0004\u0018\u00010&H\u0007\u00a2\u0006\u0004\u0008\'\u0010(\u001a\u0083\u0001\u0010)\u001a\u00020\u00012\u0006\u0010\u001b\u001a\u00020\u001c2\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u000c2\u0011\u0010\u001e\u001a\r\u0012\u0004\u0012\u00020\u00010\u000c\u00a2\u0006\u0002\u0008\r2\u0013\u0010\u001f\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u000c\u00a2\u0006\u0002\u0008\r2\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010 \u001a\u00020\u001c2\u0008\u0008\u0002\u0010!\u001a\u00020\"2\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010*2\n\u0008\u0002\u0010%\u001a\u0004\u0018\u00010&H\u0001\u00a2\u0006\u0004\u0008+\u0010,\u001a\u0018\u0010-\u001a\u00020.2\u0006\u0010/\u001a\u00020.2\u0006\u00100\u001a\u00020.H\u0002\"\u0014\u00101\u001a\u00020\u00178@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u00082\u00103\"\u0016\u00104\u001a\u00020\u0017X\u0080\u0004\u00a2\u0006\n\n\u0002\u00106\u001a\u0004\u00085\u00103\"\u0016\u00107\u001a\u00020\u0017X\u0080\u0004\u00a2\u0006\n\n\u0002\u00106\u001a\u0004\u00088\u00103\"\u0016\u00109\u001a\u00020\u0017X\u0080\u0004\u00a2\u0006\n\n\u0002\u00106\u001a\u0004\u0008:\u00103\"\u0014\u0010;\u001a\u00020\u00178@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008<\u00103\"\u0016\u0010=\u001a\u00020\u0017X\u0080\u0004\u00a2\u0006\n\n\u0002\u00106\u001a\u0004\u0008>\u00103\"\u0014\u0010?\u001a\u00020\u00178@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008@\u00103\u00a8\u0006A"
    }
    d2 = {
        "ShortNavigationBar",
        "",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "containerColor",
        "Landroidx/compose/ui/graphics/Color;",
        "contentColor",
        "windowInsets",
        "Landroidx/compose/foundation/layout/WindowInsets;",
        "arrangement",
        "Landroidx/compose/material3/ShortNavigationBarArrangement;",
        "content",
        "Lkotlin/Function0;",
        "Landroidx/compose/runtime/Composable;",
        "ShortNavigationBar-kQ6Tpik",
        "(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;ILkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V",
        "StyleableShortNavigationBar",
        "style",
        "Landroidx/compose/material3/NavigationBarStyle;",
        "StyleableShortNavigationBar-n2pS66w",
        "(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/material3/ShortNavigationBarArrangement;Landroidx/compose/material3/NavigationBarStyle;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V",
        "ShortNavigationBarImpl",
        "containerHeight",
        "Landroidx/compose/ui/unit/Dp;",
        "ShortNavigationBarImpl-aKuEkFw",
        "(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V",
        "ShortNavigationBarItem",
        "selected",
        "",
        "onClick",
        "icon",
        "label",
        "enabled",
        "iconPosition",
        "Landroidx/compose/material3/NavigationItemIconPosition;",
        "colors",
        "Landroidx/compose/material3/NavigationItemColors;",
        "interactionSource",
        "Landroidx/compose/foundation/interaction/MutableInteractionSource;",
        "ShortNavigationBarItem-6ZDA4I0",
        "(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationItemColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V",
        "StyleableShortNavigationBarItem",
        "Landroidx/compose/material3/NavigationBarItemStyle;",
        "StyleableShortNavigationBarItem-6ZDA4I0",
        "(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationBarItemStyle;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V",
        "calculateCenteredContentHorizontalPadding",
        "",
        "itemsCount",
        "barWidth",
        "TopIconItemVerticalPadding",
        "getTopIconItemVerticalPadding",
        "()F",
        "TopIconIndicatorVerticalPadding",
        "getTopIconIndicatorVerticalPadding",
        "F",
        "TopIconIndicatorHorizontalPadding",
        "getTopIconIndicatorHorizontalPadding",
        "StartIconIndicatorVerticalPadding",
        "getStartIconIndicatorVerticalPadding",
        "TopIconIndicatorToLabelPadding",
        "getTopIconIndicatorToLabelPadding",
        "StartIconIndicatorHorizontalPadding",
        "getStartIconIndicatorHorizontalPadding",
        "StartIconToLabelPadding",
        "getStartIconToLabelPadding",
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
.field private static final StartIconIndicatorHorizontalPadding:F

.field private static final StartIconIndicatorVerticalPadding:F

.field private static final TopIconIndicatorHorizontalPadding:F

.field private static final TopIconIndicatorVerticalPadding:F


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 622
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;

    const/high16 v0, 0x42000000    # 32.0f

    .line 697
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 623
    sget-object v1, Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;

    const/high16 v1, 0x41c00000    # 24.0f

    .line 699
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    sub-float/2addr v0, v2

    .line 700
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 708
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 622
    sput v0, Landroidx/compose/material3/ShortNavigationBarKt;->TopIconIndicatorVerticalPadding:F

    .line 626
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;

    const/high16 v0, 0x42600000    # 56.0f

    .line 710
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 627
    sget-object v3, Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;

    .line 712
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    sub-float/2addr v0, v3

    .line 713
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    div-float/2addr v0, v2

    .line 721
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 626
    sput v0, Landroidx/compose/material3/ShortNavigationBarKt;->TopIconIndicatorHorizontalPadding:F

    .line 630
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarHorizontalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarHorizontalItemTokens;

    const/high16 v0, 0x42200000    # 40.0f

    .line 723
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 631
    sget-object v3, Landroidx/compose/material3/tokens/NavigationBarHorizontalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarHorizontalItemTokens;

    .line 725
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    sub-float/2addr v0, v1

    .line 726
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    div-float/2addr v0, v2

    .line 734
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 630
    sput v0, Landroidx/compose/material3/ShortNavigationBarKt;->StartIconIndicatorVerticalPadding:F

    .line 637
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarHorizontalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarHorizontalItemTokens;

    const/high16 v0, 0x41800000    # 16.0f

    .line 736
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 637
    sput v0, Landroidx/compose/material3/ShortNavigationBarKt;->StartIconIndicatorHorizontalPadding:F

    return-void
.end method

.method public static final ShortNavigationBar-kQ6Tpik(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;ILkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "JJ",
            "Landroidx/compose/foundation/layout/WindowInsets;",
            "I",
            "Lkotlin/jvm/functions/Function2<",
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

    move/from16 v9, p9

    const v0, 0x20e82f74

    move-object/from16 v1, p8

    .line 104
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v1

    const-string v2, "C(ShortNavigationBar)N(modifier,containerColor:c#ui.graphics.Color,contentColor:c#ui.graphics.Color,windowInsets,arrangement:c#material3.ShortNavigationBarArrangement,content)104@4914L298:ShortNavigationBar.kt#uh7d8r"

    invoke-static {v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, p10, 0x1

    if-eqz v2, :cond_0

    or-int/lit8 v3, v9, 0x6

    move v4, v3

    move-object/from16 v3, p0

    goto :goto_1

    :cond_0
    and-int/lit8 v3, v9, 0x6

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
    or-int/2addr v4, v9

    goto :goto_1

    :cond_2
    move-object/from16 v3, p0

    move v4, v9

    :goto_1
    and-int/lit8 v5, v9, 0x30

    if-nez v5, :cond_5

    and-int/lit8 v5, p10, 0x2

    if-nez v5, :cond_3

    move-wide/from16 v5, p1

    invoke-interface {v1, v5, v6}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x20

    goto :goto_2

    :cond_3
    move-wide/from16 v5, p1

    :cond_4
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v4, v7

    goto :goto_3

    :cond_5
    move-wide/from16 v5, p1

    :goto_3
    and-int/lit16 v7, v9, 0x180

    if-nez v7, :cond_8

    and-int/lit8 v7, p10, 0x4

    if-nez v7, :cond_6

    move-wide/from16 v7, p3

    invoke-interface {v1, v7, v8}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v10

    if-eqz v10, :cond_7

    const/16 v10, 0x100

    goto :goto_4

    :cond_6
    move-wide/from16 v7, p3

    :cond_7
    const/16 v10, 0x80

    :goto_4
    or-int/2addr v4, v10

    goto :goto_5

    :cond_8
    move-wide/from16 v7, p3

    :goto_5
    and-int/lit16 v10, v9, 0xc00

    if-nez v10, :cond_b

    and-int/lit8 v10, p10, 0x8

    if-nez v10, :cond_9

    move-object/from16 v10, p5

    invoke-interface {v1, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    const/16 v11, 0x800

    goto :goto_6

    :cond_9
    move-object/from16 v10, p5

    :cond_a
    const/16 v11, 0x400

    :goto_6
    or-int/2addr v4, v11

    goto :goto_7

    :cond_b
    move-object/from16 v10, p5

    :goto_7
    and-int/lit16 v11, v9, 0x6000

    if-nez v11, :cond_e

    and-int/lit8 v11, p10, 0x10

    if-nez v11, :cond_c

    move/from16 v11, p6

    invoke-interface {v1, v11}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v12

    if-eqz v12, :cond_d

    const/16 v12, 0x4000

    goto :goto_8

    :cond_c
    move/from16 v11, p6

    :cond_d
    const/16 v12, 0x2000

    :goto_8
    or-int/2addr v4, v12

    goto :goto_9

    :cond_e
    move/from16 v11, p6

    :goto_9
    const/high16 v12, 0x30000

    and-int/2addr v12, v9

    if-nez v12, :cond_10

    move-object/from16 v12, p7

    invoke-interface {v1, v12}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_f

    const/high16 v13, 0x20000

    goto :goto_a

    :cond_f
    const/high16 v13, 0x10000

    :goto_a
    or-int/2addr v4, v13

    :cond_10
    const v13, 0x12493

    and-int/2addr v13, v4

    const v14, 0x12492

    if-eq v13, v14, :cond_11

    const/4 v13, 0x1

    goto :goto_b

    :cond_11
    const/4 v13, 0x0

    :goto_b
    and-int/lit8 v14, v4, 0x1

    invoke-interface {v1, v13, v14}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v13

    if-eqz v13, :cond_1e

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v13, "98@4623L14,99@4692L12,100@4766L12"

    invoke-static {v1, v13}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v13, v9, 0x1

    const v14, -0xe001

    if-eqz v13, :cond_16

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v13

    if-nez v13, :cond_16

    .line 97
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v2, p10, 0x2

    if-eqz v2, :cond_12

    and-int/lit8 v4, v4, -0x71

    :cond_12
    and-int/lit8 v2, p10, 0x4

    if-eqz v2, :cond_13

    and-int/lit16 v4, v4, -0x381

    :cond_13
    and-int/lit8 v2, p10, 0x8

    if-eqz v2, :cond_14

    and-int/lit16 v4, v4, -0x1c01

    :cond_14
    and-int/lit8 v2, p10, 0x10

    if-eqz v2, :cond_15

    and-int/2addr v4, v14

    :cond_15
    move-wide v13, v7

    move-object v15, v10

    move/from16 v16, v11

    move-object v10, v3

    goto :goto_d

    :cond_16
    if-eqz v2, :cond_17

    .line 98
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    goto :goto_c

    :cond_17
    move-object v2, v3

    :goto_c
    and-int/lit8 v3, p10, 0x2

    const/4 v13, 0x6

    if-eqz v3, :cond_18

    .line 99
    sget-object v3, Landroidx/compose/material3/ShortNavigationBarDefaults;->INSTANCE:Landroidx/compose/material3/ShortNavigationBarDefaults;

    invoke-virtual {v3, v1, v13}, Landroidx/compose/material3/ShortNavigationBarDefaults;->getContainerColor(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v5

    and-int/lit8 v4, v4, -0x71

    :cond_18
    and-int/lit8 v3, p10, 0x4

    if-eqz v3, :cond_19

    .line 100
    sget-object v3, Landroidx/compose/material3/ShortNavigationBarDefaults;->INSTANCE:Landroidx/compose/material3/ShortNavigationBarDefaults;

    invoke-virtual {v3, v1, v13}, Landroidx/compose/material3/ShortNavigationBarDefaults;->getContentColor(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v7

    and-int/lit16 v4, v4, -0x381

    :cond_19
    and-int/lit8 v3, p10, 0x8

    if-eqz v3, :cond_1a

    .line 101
    sget-object v3, Landroidx/compose/material3/ShortNavigationBarDefaults;->INSTANCE:Landroidx/compose/material3/ShortNavigationBarDefaults;

    invoke-virtual {v3, v1, v13}, Landroidx/compose/material3/ShortNavigationBarDefaults;->getWindowInsets(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object v3

    and-int/lit16 v4, v4, -0x1c01

    move-object v10, v3

    :cond_1a
    and-int/lit8 v3, p10, 0x10

    if-eqz v3, :cond_1b

    .line 102
    sget-object v3, Landroidx/compose/material3/ShortNavigationBarDefaults;->INSTANCE:Landroidx/compose/material3/ShortNavigationBarDefaults;

    invoke-virtual {v3}, Landroidx/compose/material3/ShortNavigationBarDefaults;->getArrangement-LnnQw40()I

    move-result v3

    and-int/2addr v4, v14

    move/from16 v16, v3

    move-wide v11, v5

    move-wide v13, v7

    move-object v15, v10

    move-object v10, v2

    goto :goto_e

    :cond_1b
    move-wide v13, v7

    move-object v15, v10

    move/from16 v16, v11

    move-object v10, v2

    :goto_d
    move-wide v11, v5

    .line 97
    :goto_e
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_1c

    const/4 v2, -0x1

    const-string v3, "androidx.compose.material3.ShortNavigationBar (ShortNavigationBar.kt:103)"

    invoke-static {v0, v4, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 111
    :cond_1c
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    const/high16 v0, 0x42800000    # 64.0f

    .line 643
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v17

    const v0, 0xfffe

    and-int/2addr v0, v4

    shl-int/lit8 v4, v4, 0x3

    const/high16 v2, 0x380000

    and-int/2addr v4, v2

    or-int v20, v0, v4

    const/16 v21, 0x0

    move-object/from16 v18, p7

    move-object/from16 v19, v1

    .line 105
    invoke-static/range {v10 .. v21}, Landroidx/compose/material3/ShortNavigationBarKt;->ShortNavigationBarImpl-aKuEkFw(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1d
    move-object v1, v10

    move-wide v2, v11

    move-wide v4, v13

    move-object v6, v15

    move/from16 v7, v16

    goto :goto_f

    :cond_1e
    move-object/from16 v19, v1

    .line 97
    invoke-interface/range {v19 .. v19}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v1, v3

    move-wide v2, v5

    move-wide v4, v7

    move-object v6, v10

    move v7, v11

    .line 114
    :goto_f
    invoke-interface/range {v19 .. v19}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v11

    if-eqz v11, :cond_1f

    new-instance v0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda0;

    move-object/from16 v8, p7

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;ILkotlin/jvm/functions/Function2;II)V

    invoke-interface {v11, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_1f
    return-void
.end method

.method private static final ShortNavigationBarImpl-aKuEkFw(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "JJ",
            "Landroidx/compose/foundation/layout/WindowInsets;",
            "IF",
            "Lkotlin/jvm/functions/Function2<",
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

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p10

    const v0, 0xa642a5e

    move-object/from16 v1, p9

    .line 162
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v1

    const-string v2, "C(ShortNavigationBarImpl)N(modifier,containerColor:c#ui.graphics.Color,contentColor:c#ui.graphics.Color,windowInsets,arrangement:c#material3.ShortNavigationBarArrangement,containerHeight:c#ui.unit.Dp,content)162@7015L765,162@6933L847:ShortNavigationBar.kt#uh7d8r"

    invoke-static {v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, p11, 0x1

    if-eqz v2, :cond_0

    or-int/lit8 v3, v10, 0x6

    move v4, v3

    move-object/from16 v3, p0

    goto :goto_1

    :cond_0
    and-int/lit8 v3, v10, 0x6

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
    or-int/2addr v4, v10

    goto :goto_1

    :cond_2
    move-object/from16 v3, p0

    move v4, v10

    :goto_1
    and-int/lit8 v5, v10, 0x30

    move-wide/from16 v13, p1

    if-nez v5, :cond_4

    invoke-interface {v1, v13, v14}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v5

    if-eqz v5, :cond_3

    const/16 v5, 0x20

    goto :goto_2

    :cond_3
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v4, v5

    :cond_4
    and-int/lit16 v5, v10, 0x180

    if-nez v5, :cond_6

    move-wide/from16 v11, p3

    invoke-interface {v1, v11, v12}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v5

    if-eqz v5, :cond_5

    const/16 v5, 0x100

    goto :goto_3

    :cond_5
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v4, v5

    :cond_6
    and-int/lit16 v5, v10, 0xc00

    if-nez v5, :cond_8

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const/16 v5, 0x800

    goto :goto_4

    :cond_7
    const/16 v5, 0x400

    :goto_4
    or-int/2addr v4, v5

    :cond_8
    and-int/lit16 v5, v10, 0x6000

    if-nez v5, :cond_a

    invoke-interface {v1, v7}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v5

    if-eqz v5, :cond_9

    const/16 v5, 0x4000

    goto :goto_5

    :cond_9
    const/16 v5, 0x2000

    :goto_5
    or-int/2addr v4, v5

    :cond_a
    const/high16 v5, 0x30000

    and-int/2addr v5, v10

    if-nez v5, :cond_c

    invoke-interface {v1, v8}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v5

    if-eqz v5, :cond_b

    const/high16 v5, 0x20000

    goto :goto_6

    :cond_b
    const/high16 v5, 0x10000

    :goto_6
    or-int/2addr v4, v5

    :cond_c
    const/high16 v5, 0x180000

    and-int/2addr v5, v10

    if-nez v5, :cond_e

    invoke-interface {v1, v9}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    const/high16 v5, 0x100000

    goto :goto_7

    :cond_d
    const/high16 v5, 0x80000

    :goto_7
    or-int/2addr v4, v5

    :cond_e
    const v5, 0x92493

    and-int/2addr v5, v4

    const v15, 0x92492

    const/4 v0, 0x1

    if-eq v5, v15, :cond_f

    move v5, v0

    goto :goto_8

    :cond_f
    const/4 v5, 0x0

    :goto_8
    and-int/lit8 v15, v4, 0x1

    invoke-interface {v1, v5, v15}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v5

    if-eqz v5, :cond_13

    if-eqz v2, :cond_10

    .line 155
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    move-object v11, v2

    goto :goto_9

    :cond_10
    move-object v11, v3

    :goto_9
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 v2, -0x1

    const-string v3, "androidx.compose.material3.ShortNavigationBarImpl (ShortNavigationBar.kt:161)"

    const v5, 0xa642a5e

    invoke-static {v5, v4, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 163
    :cond_11
    new-instance v2, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;

    invoke-direct {v2, v6, v8, v7, v9}, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda3;-><init>(Landroidx/compose/foundation/layout/WindowInsets;FILkotlin/jvm/functions/Function2;)V

    const/16 v3, 0x36

    const v5, -0x1e02551d

    invoke-static {v5, v0, v2, v1, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Lkotlin/jvm/functions/Function2;

    and-int/lit8 v0, v4, 0xe

    const/high16 v2, 0xc00000

    or-int/2addr v0, v2

    shl-int/lit8 v4, v4, 0x3

    and-int/lit16 v2, v4, 0x380

    or-int/2addr v0, v2

    and-int/lit16 v4, v4, 0x1c00

    or-int v22, v0, v4

    const/16 v23, 0x72

    const/4 v12, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-wide/from16 v15, p3

    move-object/from16 v21, v1

    invoke-static/range {v11 .. v23}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_12
    move-object v1, v11

    goto :goto_a

    :cond_13
    move-object/from16 v21, v1

    .line 154
    invoke-interface/range {v21 .. v21}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v1, v3

    .line 184
    :goto_a
    invoke-interface/range {v21 .. v21}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v12

    if-eqz v12, :cond_14

    new-instance v0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda4;-><init>(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;II)V

    invoke-interface {v12, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_14
    return-void
.end method

.method static final ShortNavigationBarImpl_aKuEkFw$lambda$0(Landroidx/compose/foundation/layout/WindowInsets;FILkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 5

    const-string v0, "C163@7025L749:ShortNavigationBar.kt#uh7d8r"

    invoke-static {p4, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p5, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    and-int/lit8 v1, p5, 0x1

    invoke-interface {p4, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    const-string v1, "androidx.compose.material3.ShortNavigationBarImpl.<anonymous> (ShortNavigationBar.kt:163)"

    const v4, -0x1e02551d

    invoke-static {v4, p5, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 166
    :cond_1
    sget-object p5, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast p5, Landroidx/compose/ui/Modifier;

    invoke-static {p5, p0}, Landroidx/compose/foundation/layout/WindowInsetsPaddingKt;->windowInsetsPadding(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    const/4 p5, 0x0

    const/4 v0, 0x0

    .line 167
    invoke-static {p0, p5, p1, v2, v0}, Landroidx/compose/foundation/layout/SizeKt;->defaultMinSize-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    .line 168
    invoke-static {p0}, Landroidx/compose/foundation/selection/SelectableGroupKt;->selectableGroup(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    .line 172
    sget-object p1, Landroidx/compose/material3/ShortNavigationBarArrangement;->Companion:Landroidx/compose/material3/ShortNavigationBarArrangement$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/ShortNavigationBarArrangement$Companion;->getEqualWeight-LnnQw40()I

    move-result p1

    invoke-static {p2, p1}, Landroidx/compose/material3/ShortNavigationBarArrangement;->equals-impl0(II)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 173
    new-instance p1, Landroidx/compose/material3/EqualWeightContentMeasurePolicy;

    invoke-direct {p1}, Landroidx/compose/material3/EqualWeightContentMeasurePolicy;-><init>()V

    check-cast p1, Landroidx/compose/ui/layout/MeasurePolicy;

    goto :goto_1

    .line 175
    :cond_2
    sget-object p1, Landroidx/compose/material3/ShortNavigationBarArrangement;->Companion:Landroidx/compose/material3/ShortNavigationBarArrangement$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/ShortNavigationBarArrangement$Companion;->getCentered-LnnQw40()I

    move-result p1

    invoke-static {p2, p1}, Landroidx/compose/material3/ShortNavigationBarArrangement;->equals-impl0(II)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 176
    new-instance p1, Landroidx/compose/material3/CenteredContentMeasurePolicy;

    invoke-direct {p1}, Landroidx/compose/material3/CenteredContentMeasurePolicy;-><init>()V

    check-cast p1, Landroidx/compose/ui/layout/MeasurePolicy;

    :goto_1
    const p2, -0x451e1427

    .line 164
    const-string p5, "CC(Layout)N(content,modifier,measurePolicy)81@3355L27,84@3521L415:Layout.kt#80mrfh"

    .line 671
    invoke-static {p4, p2, p5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 672
    invoke-static {p4, v3}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHashCode(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p2

    .line 673
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object p5

    .line 674
    invoke-static {p4, p0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    .line 676
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    const v1, -0x20f7d59c

    .line 675
    const-string v2, "CC(ReusableComposeNode)N(factory,update,content)410@16216L9:Composables.kt#9igjgp"

    .line 677
    invoke-static {p4, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 678
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v1

    instance-of v1, v1, Landroidx/compose/runtime/Applier;

    if-nez v1, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 679
    :cond_3
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 680
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 681
    invoke-interface {p4, v0}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_2

    .line 683
    :cond_4
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 685
    :goto_2
    invoke-static {p4}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v0

    .line 686
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v0, p1, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 687
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object p1

    invoke-static {v0, p5, p1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 688
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object p2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object p2

    invoke-static {v0, p1, p2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 689
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getApplyOnDeactivatedNodeAssertion()Lkotlin/jvm/functions/Function1;

    move-result-object p1

    invoke-static {v0, p1}, Landroidx/compose/runtime/Updater;->reconcile-impl(Landroidx/compose/runtime/Composer;Lkotlin/jvm/functions/Function1;)V

    .line 690
    sget-object p1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object p1

    invoke-static {v0, p0, p1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 692
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p4, p0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 693
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 677
    invoke-static {p4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 671
    invoke-static {p4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 695
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_3

    .line 179
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid ItemsArrangement value."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 163
    :cond_6
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 183
    :cond_7
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final ShortNavigationBarImpl_aKuEkFw$lambda$1(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 13

    or-int/lit8 v0, p9, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v11

    move-object v1, p0

    move-wide v2, p1

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v12, p10

    move-object/from16 v10, p11

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/ShortNavigationBarKt;->ShortNavigationBarImpl-aKuEkFw(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final ShortNavigationBarItem-6ZDA4I0(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationItemColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function0<",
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
            "Landroidx/compose/ui/Modifier;",
            "ZI",
            "Landroidx/compose/material3/NavigationItemColors;",
            "Landroidx/compose/foundation/interaction/MutableInteractionSource;",
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    move/from16 v0, p0

    move/from16 v1, p10

    move/from16 v2, p11

    const v3, -0x45707030

    move-object/from16 v4, p9

    .line 262
    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v4

    const-string v5, "C(ShortNavigationBarItem)N(selected,onClick,icon,label,modifier,enabled,iconPosition:c#material3.NavigationItemIconPosition,colors,interactionSource)283@11979L5,284@12056L5,279@11827L1006:ShortNavigationBar.kt#uh7d8r"

    invoke-static {v4, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v5, v1, 0x6

    if-nez v5, :cond_1

    invoke-interface {v4, v0}, Landroidx/compose/runtime/Composer;->changed(Z)Z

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
    and-int/lit8 v6, v1, 0x30

    if-nez v6, :cond_3

    move-object/from16 v6, p1

    invoke-interface {v4, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v5, v7

    :cond_3
    and-int/lit16 v7, v1, 0x180

    if-nez v7, :cond_5

    move-object/from16 v7, p2

    invoke-interface {v4, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0x100

    goto :goto_3

    :cond_4
    const/16 v8, 0x80

    :goto_3
    or-int/2addr v5, v8

    goto :goto_4

    :cond_5
    move-object/from16 v7, p2

    :goto_4
    and-int/lit16 v8, v1, 0xc00

    if-nez v8, :cond_7

    move-object/from16 v8, p3

    invoke-interface {v4, v8}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    const/16 v9, 0x800

    goto :goto_5

    :cond_6
    const/16 v9, 0x400

    :goto_5
    or-int/2addr v5, v9

    :cond_7
    and-int/lit8 v9, v2, 0x10

    if-eqz v9, :cond_8

    or-int/lit16 v5, v5, 0x6000

    goto :goto_7

    :cond_8
    and-int/lit16 v10, v1, 0x6000

    if-nez v10, :cond_a

    move-object/from16 v10, p4

    invoke-interface {v4, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_9

    const/16 v11, 0x4000

    goto :goto_6

    :cond_9
    const/16 v11, 0x2000

    :goto_6
    or-int/2addr v5, v11

    goto :goto_8

    :cond_a
    :goto_7
    move-object/from16 v10, p4

    :goto_8
    and-int/lit8 v11, v2, 0x20

    const/high16 v12, 0x30000

    if-eqz v11, :cond_b

    or-int/2addr v5, v12

    goto :goto_a

    :cond_b
    and-int/2addr v12, v1

    if-nez v12, :cond_d

    move/from16 v12, p5

    invoke-interface {v4, v12}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v13

    if-eqz v13, :cond_c

    const/high16 v13, 0x20000

    goto :goto_9

    :cond_c
    const/high16 v13, 0x10000

    :goto_9
    or-int/2addr v5, v13

    goto :goto_b

    :cond_d
    :goto_a
    move/from16 v12, p5

    :goto_b
    const/high16 v13, 0x180000

    and-int/2addr v13, v1

    if-nez v13, :cond_10

    and-int/lit8 v13, v2, 0x40

    if-nez v13, :cond_e

    move/from16 v13, p6

    invoke-interface {v4, v13}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v14

    if-eqz v14, :cond_f

    const/high16 v14, 0x100000

    goto :goto_c

    :cond_e
    move/from16 v13, p6

    :cond_f
    const/high16 v14, 0x80000

    :goto_c
    or-int/2addr v5, v14

    goto :goto_d

    :cond_10
    move/from16 v13, p6

    :goto_d
    const/high16 v14, 0xc00000

    and-int/2addr v14, v1

    if-nez v14, :cond_13

    and-int/lit16 v14, v2, 0x80

    if-nez v14, :cond_11

    move-object/from16 v14, p7

    invoke-interface {v4, v14}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_12

    const/high16 v15, 0x800000

    goto :goto_e

    :cond_11
    move-object/from16 v14, p7

    :cond_12
    const/high16 v15, 0x400000

    :goto_e
    or-int/2addr v5, v15

    goto :goto_f

    :cond_13
    move-object/from16 v14, p7

    :goto_f
    and-int/lit16 v15, v2, 0x100

    const/high16 v16, 0x6000000

    if-eqz v15, :cond_14

    or-int v5, v5, v16

    goto :goto_11

    :cond_14
    and-int v16, v1, v16

    if-nez v16, :cond_16

    move-object/from16 v3, p8

    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_15

    const/high16 v17, 0x4000000

    goto :goto_10

    :cond_15
    const/high16 v17, 0x2000000

    :goto_10
    or-int v5, v5, v17

    :cond_16
    :goto_11
    const v17, 0x2492493

    and-int v1, v5, v17

    const v3, 0x2492492

    move/from16 p9, v5

    const/4 v5, 0x0

    const/16 v17, 0x1

    if-eq v1, v3, :cond_17

    move/from16 v1, v17

    goto :goto_12

    :cond_17
    move v1, v5

    :goto_12
    and-int/lit8 v3, p9, 0x1

    invoke-interface {v4, v1, v3}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v1, "259@11178L8"

    invoke-static {v4, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, p10, 0x1

    const v3, -0x1c00001

    const v18, -0x380001

    if-eqz v1, :cond_1a

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 252
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v1, v2, 0x40

    if-eqz v1, :cond_18

    and-int v1, p9, v18

    goto :goto_13

    :cond_18
    move/from16 v1, p9

    :goto_13
    and-int/lit16 v9, v2, 0x80

    if-eqz v9, :cond_19

    and-int/2addr v1, v3

    :cond_19
    move-object/from16 v25, p8

    move v3, v1

    move-object/from16 v17, v10

    :goto_14
    move-object v1, v14

    goto :goto_16

    :cond_1a
    if-eqz v9, :cond_1b

    .line 257
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    move-object v10, v1

    :cond_1b
    if-eqz v11, :cond_1c

    move/from16 v12, v17

    :cond_1c
    and-int/lit8 v1, v2, 0x40

    if-eqz v1, :cond_1d

    .line 259
    sget-object v1, Landroidx/compose/material3/NavigationItemIconPosition;->Companion:Landroidx/compose/material3/NavigationItemIconPosition$Companion;

    invoke-virtual {v1}, Landroidx/compose/material3/NavigationItemIconPosition$Companion;->getTop--xw1Ddg()I

    move-result v1

    and-int v9, p9, v18

    move v13, v1

    goto :goto_15

    :cond_1d
    move/from16 v9, p9

    :goto_15
    and-int/lit16 v1, v2, 0x80

    if-eqz v1, :cond_1e

    .line 260
    sget-object v1, Landroidx/compose/material3/ShortNavigationBarItemDefaults;->INSTANCE:Landroidx/compose/material3/ShortNavigationBarItemDefaults;

    const/4 v11, 0x6

    invoke-virtual {v1, v4, v11}, Landroidx/compose/material3/ShortNavigationBarItemDefaults;->colors(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/NavigationItemColors;

    move-result-object v1

    and-int/2addr v9, v3

    move-object v14, v1

    :cond_1e
    move v1, v9

    if-eqz v15, :cond_19

    const/4 v3, 0x0

    move-object/from16 v25, v3

    move-object/from16 v17, v10

    move v3, v1

    goto :goto_14

    .line 252
    :goto_16
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v9

    if-eqz v9, :cond_1f

    const/4 v9, -0x1

    const-string v10, "androidx.compose.material3.ShortNavigationBarItem (ShortNavigationBar.kt:261)"

    const v11, -0x45707030

    invoke-static {v11, v3, v9, v10}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_1f
    if-nez v25, :cond_21

    const v9, 0x4878574b

    .line 264
    invoke-interface {v4, v9}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v9, "263@11330L39"

    invoke-static {v4, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const v9, 0x54eb1b97

    const-string v10, "CC(remember):ShortNavigationBar.kt#9igjgp"

    invoke-static {v4, v9, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 645
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v9

    .line 646
    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v9, v10, :cond_20

    .line 264
    invoke-static {}, Landroidx/compose/foundation/interaction/InteractionSourceKt;->MutableInteractionSource()Landroidx/compose/foundation/interaction/MutableInteractionSource;

    move-result-object v9

    .line 648
    invoke-interface {v4, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 264
    :cond_20
    check-cast v9, Landroidx/compose/foundation/interaction/MutableInteractionSource;

    invoke-static {v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v21, v9

    goto :goto_17

    :cond_21
    const v9, 0x54eb190c

    invoke-interface {v4, v9}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v21, v25

    .line 266
    :goto_17
    sget-object v9, Landroidx/compose/material3/NavigationItemIconPosition;->Companion:Landroidx/compose/material3/NavigationItemIconPosition$Companion;

    invoke-virtual {v9}, Landroidx/compose/material3/NavigationItemIconPosition$Companion;->getTop--xw1Ddg()I

    move-result v9

    invoke-static {v13, v9}, Landroidx/compose/material3/NavigationItemIconPosition;->equals-impl0(II)Z

    move-result v9

    if-eqz v9, :cond_22

    .line 269
    sget v10, Landroidx/compose/material3/ShortNavigationBarKt;->TopIconIndicatorHorizontalPadding:F

    .line 275
    sget v11, Landroidx/compose/material3/ShortNavigationBarKt;->TopIconIndicatorVerticalPadding:F

    goto :goto_18

    .line 271
    :cond_22
    sget v10, Landroidx/compose/material3/ShortNavigationBarKt;->StartIconIndicatorHorizontalPadding:F

    .line 277
    sget v11, Landroidx/compose/material3/ShortNavigationBarKt;->StartIconIndicatorVerticalPadding:F

    .line 284
    :goto_18
    sget-object v14, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 651
    sget-object v14, Landroidx/compose/material3/tokens/TypographyKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/TypographyKeyTokens;

    invoke-virtual {v14}, Landroidx/compose/material3/tokens/TypographyKeyTokens;->getLabelMedium-YW3gv-w()I

    move-result v14

    .line 284
    invoke-static {v14, v4, v5}, Landroidx/compose/material3/TypographyKt;->getValue(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;

    move-result-object v14

    .line 285
    sget-object v15, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 652
    sget-object v15, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v15}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerFull-9JTCj0c()I

    move-result v15

    .line 285
    invoke-static {v15, v4, v5}, Landroidx/compose/material3/ShapesKt;->getValue(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v5

    .line 286
    sget-object v15, Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;

    const/high16 v15, 0x42600000    # 56.0f

    .line 654
    invoke-static {v15}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v15

    .line 289
    invoke-static {}, Landroidx/compose/material3/ShortNavigationBarKt;->getTopIconIndicatorToLabelPadding()F

    move-result v8

    .line 290
    invoke-static {}, Landroidx/compose/material3/ShortNavigationBarKt;->getStartIconToLabelPadding()F

    move-result v16

    move v6, v10

    .line 291
    invoke-static {}, Landroidx/compose/material3/ShortNavigationBarKt;->getTopIconItemVerticalPadding()F

    move-result v10

    .line 292
    invoke-virtual {v1, v0, v12, v9}, Landroidx/compose/material3/NavigationItemColors;->textColor-XeAY9LY(ZZZ)J

    move-result-wide v18

    move/from16 v20, v13

    move-object v9, v14

    .line 293
    invoke-virtual {v1, v0, v12}, Landroidx/compose/material3/NavigationItemColors;->iconColor-WaAFU9c(ZZ)J

    move-result-wide v13

    move-object/from16 v22, v4

    move-object v4, v5

    move-object/from16 v23, v9

    move v5, v15

    move/from16 v9, v16

    .line 294
    invoke-virtual {v1}, Landroidx/compose/material3/NavigationItemColors;->getSelectedIndicatorColor-0d7_KjU()J

    move-result-wide v15

    and-int/lit16 v0, v3, 0x3fe

    const v24, 0x7e000

    and-int v24, v3, v24

    shl-int/lit8 v26, v3, 0x9

    const/high16 v27, 0x380000

    and-int v26, v26, v27

    or-int v24, v24, v26

    shl-int/lit8 v3, v3, 0x3

    const/high16 v26, 0x1c00000

    and-int v3, v3, v26

    or-int v24, v24, v3

    move-object/from16 v26, v1

    move-object v2, v7

    move v7, v11

    move-object/from16 v3, v23

    move-object/from16 v1, p1

    move/from16 v23, v0

    move/from16 v0, p0

    move-wide/from16 v28, v18

    move-object/from16 v19, p3

    move/from16 v18, v12

    move-wide/from16 v11, v28

    .line 280
    invoke-static/range {v0 .. v24}, Landroidx/compose/material3/NavigationItemKt;->NavigationItem-6ELLPOA(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/graphics/Shape;FFFFFFJJJLandroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function2;ILandroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_23
    move-object/from16 v5, v17

    move/from16 v6, v18

    move/from16 v7, v20

    move-object/from16 v9, v25

    move-object/from16 v8, v26

    goto :goto_19

    :cond_24
    move-object/from16 v22, v4

    .line 252
    invoke-interface/range {v22 .. v22}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v9, p8

    move-object v5, v10

    move v6, v12

    move v7, v13

    move-object v8, v14

    .line 301
    :goto_19
    invoke-interface/range {v22 .. v22}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v12

    if-eqz v12, :cond_25

    new-instance v0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda1;

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda1;-><init>(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationItemColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;II)V

    invoke-interface {v12, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_25
    return-void
.end method

.method static final ShortNavigationBarItem_6ZDA4I0$lambda$1(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationItemColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 13

    or-int/lit8 v0, p9, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v11

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v12, p10

    move-object/from16 v10, p11

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/ShortNavigationBarKt;->ShortNavigationBarItem-6ZDA4I0(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationItemColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final ShortNavigationBar_kQ6Tpik$lambda$0(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;ILkotlin/jvm/functions/Function2;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 12

    or-int/lit8 v0, p8, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v10

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v11, p9

    move-object/from16 v9, p10

    invoke-static/range {v1 .. v11}, Landroidx/compose/material3/ShortNavigationBarKt;->ShortNavigationBar-kQ6Tpik(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;ILkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final StyleableShortNavigationBar-n2pS66w(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/material3/ShortNavigationBarArrangement;Landroidx/compose/material3/NavigationBarStyle;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "Landroidx/compose/foundation/layout/WindowInsets;",
            "Landroidx/compose/material3/ShortNavigationBarArrangement;",
            "Landroidx/compose/material3/NavigationBarStyle;",
            "Lkotlin/jvm/functions/Function2<",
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

    move-object/from16 v0, p3

    move/from16 v6, p6

    const v1, 0x4db72995    # 3.84119456E8f

    move-object/from16 v2, p5

    .line 125
    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v2

    const-string v3, "C(StyleableShortNavigationBar)N(modifier,windowInsets,arrangement:c#material3.ShortNavigationBarArrangement,style,content)125@5698L7,141@6333L311:ShortNavigationBar.kt#uh7d8r"

    invoke-static {v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v3, p7, 0x1

    if-eqz v3, :cond_0

    or-int/lit8 v4, v6, 0x6

    move v5, v4

    move-object/from16 v4, p0

    goto :goto_1

    :cond_0
    and-int/lit8 v4, v6, 0x6

    if-nez v4, :cond_2

    move-object/from16 v4, p0

    invoke-interface {v2, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x4

    goto :goto_0

    :cond_1
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v6

    goto :goto_1

    :cond_2
    move-object/from16 v4, p0

    move v5, v6

    :goto_1
    and-int/lit8 v7, p7, 0x2

    if-eqz v7, :cond_3

    or-int/lit8 v5, v5, 0x30

    goto :goto_3

    :cond_3
    and-int/lit8 v8, v6, 0x30

    if-nez v8, :cond_5

    move-object/from16 v8, p1

    invoke-interface {v2, v8}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    const/16 v9, 0x20

    goto :goto_2

    :cond_4
    const/16 v9, 0x10

    :goto_2
    or-int/2addr v5, v9

    goto :goto_4

    :cond_5
    :goto_3
    move-object/from16 v8, p1

    :goto_4
    and-int/lit8 v9, p7, 0x4

    if-eqz v9, :cond_6

    or-int/lit16 v5, v5, 0x180

    goto :goto_6

    :cond_6
    and-int/lit16 v10, v6, 0x180

    if-nez v10, :cond_8

    move-object/from16 v10, p2

    invoke-interface {v2, v10}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    const/16 v11, 0x100

    goto :goto_5

    :cond_7
    const/16 v11, 0x80

    :goto_5
    or-int/2addr v5, v11

    goto :goto_7

    :cond_8
    :goto_6
    move-object/from16 v10, p2

    :goto_7
    and-int/lit8 v11, p7, 0x8

    if-eqz v11, :cond_9

    or-int/lit16 v5, v5, 0xc00

    goto :goto_a

    :cond_9
    and-int/lit16 v12, v6, 0xc00

    if-nez v12, :cond_c

    and-int/lit16 v12, v6, 0x1000

    if-nez v12, :cond_a

    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v12

    goto :goto_8

    :cond_a
    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v12

    :goto_8
    if-eqz v12, :cond_b

    const/16 v12, 0x800

    goto :goto_9

    :cond_b
    const/16 v12, 0x400

    :goto_9
    or-int/2addr v5, v12

    :cond_c
    :goto_a
    and-int/lit16 v12, v6, 0x6000

    move-object/from16 v15, p4

    if-nez v12, :cond_e

    invoke-interface {v2, v15}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d

    const/16 v12, 0x4000

    goto :goto_b

    :cond_d
    const/16 v12, 0x2000

    :goto_b
    or-int/2addr v5, v12

    :cond_e
    and-int/lit16 v12, v5, 0x2493

    const/16 v13, 0x2492

    if-eq v12, v13, :cond_f

    const/4 v12, 0x1

    goto :goto_c

    :cond_f
    const/4 v12, 0x0

    :goto_c
    and-int/lit8 v13, v5, 0x1

    invoke-interface {v2, v12, v13}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v12

    if-eqz v12, :cond_1a

    if-eqz v3, :cond_10

    .line 120
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    move/from16 v20, v7

    move-object v7, v3

    move/from16 v3, v20

    goto :goto_d

    :cond_10
    move v3, v7

    move-object v7, v4

    :goto_d
    const/4 v4, 0x0

    if-eqz v3, :cond_11

    move-object v3, v4

    goto :goto_e

    :cond_11
    move-object v3, v8

    :goto_e
    if-eqz v9, :cond_12

    move-object/from16 v19, v4

    goto :goto_f

    :cond_12
    move-object/from16 v19, v10

    :goto_f
    if-eqz v11, :cond_13

    move-object v0, v4

    .line 123
    :cond_13
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v4

    if-eqz v4, :cond_14

    const/4 v4, -0x1

    const-string v8, "androidx.compose.material3.StyleableShortNavigationBar (ShortNavigationBar.kt:124)"

    invoke-static {v1, v5, v4, v8}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 126
    :cond_14
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    invoke-virtual {v1}, Landroidx/compose/material3/MaterialTheme;->getLocalMaterialTheme()Landroidx/compose/runtime/CompositionLocal;

    move-result-object v1

    const v4, 0x789c5f52

    const-string v8, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    .line 644
    invoke-static {v2, v4, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 126
    check-cast v1, Landroidx/compose/material3/MaterialTheme$Values;

    .line 127
    new-instance v4, Landroidx/compose/material3/NavigationBarStyleScope;

    invoke-direct {v4, v1}, Landroidx/compose/material3/NavigationBarStyleScope;-><init>(Landroidx/compose/material3/MaterialTheme$Values;)V

    if-nez v0, :cond_15

    .line 128
    invoke-virtual {v1}, Landroidx/compose/material3/MaterialTheme$Values;->getComponentProperties$androidx_compose_material3_material3()Landroidx/compose/material3/ComponentProperties;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/compose/material3/ComponentProperties;->getNavigationBarProperties()Landroidx/compose/material3/NavigationBarProperties;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/compose/material3/NavigationBarProperties;->getStyle()Landroidx/compose/material3/NavigationBarStyle;

    move-result-object v8

    goto :goto_10

    :cond_15
    move-object v8, v0

    .line 129
    :goto_10
    move-object v9, v4

    check-cast v9, Landroidx/compose/material3/StyleResolver;

    invoke-interface {v8, v9}, Landroidx/compose/material3/NavigationBarStyle;->applyStyle(Landroidx/compose/material3/StyleResolver;)V

    if-eqz v19, :cond_16

    .line 132
    invoke-virtual/range {v19 .. v19}, Landroidx/compose/material3/ShortNavigationBarArrangement;->unbox-impl()I

    move-result v8

    goto :goto_11

    :cond_16
    invoke-virtual {v1}, Landroidx/compose/material3/MaterialTheme$Values;->getComponentProperties$androidx_compose_material3_material3()Landroidx/compose/material3/ComponentProperties;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/compose/material3/ComponentProperties;->getNavigationBarProperties()Landroidx/compose/material3/NavigationBarProperties;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/compose/material3/NavigationBarProperties;->getArrangement-LnnQw40()I

    move-result v8

    :goto_11
    move v13, v8

    .line 133
    invoke-virtual {v1}, Landroidx/compose/material3/MaterialTheme$Values;->getComponentProperties$androidx_compose_material3_material3()Landroidx/compose/material3/ComponentProperties;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/ComponentProperties;->getNavigationBarProperties()Landroidx/compose/material3/NavigationBarProperties;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/NavigationBarProperties;->getWindowInsets()Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object v1

    const/4 v8, 0x6

    if-nez v3, :cond_18

    .line 136
    sget-object v9, Landroidx/compose/foundation/layout/WindowInsets;->Companion:Landroidx/compose/foundation/layout/WindowInsets$Companion;

    invoke-static {v9}, Landroidx/compose/material3/ComponentPropertiesKt;->getUnspecified(Landroidx/compose/foundation/layout/WindowInsets$Companion;)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object v9

    invoke-static {v1, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_17

    const v1, -0x2a241b7a

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "136@6246L12"

    invoke-static {v2, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 137
    sget-object v1, Landroidx/compose/material3/ShortNavigationBarDefaults;->INSTANCE:Landroidx/compose/material3/ShortNavigationBarDefaults;

    invoke-virtual {v1, v2, v8}, Landroidx/compose/material3/ShortNavigationBarDefaults;->getWindowInsets(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object v1

    .line 136
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_12

    :cond_17
    const v9, -0x2a22f3c4

    .line 138
    invoke-interface {v2, v9}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 140
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_12
    move-object v12, v1

    goto :goto_13

    :cond_18
    move-object v12, v3

    :goto_13
    move v1, v8

    .line 144
    invoke-virtual {v4}, Landroidx/compose/material3/NavigationBarStyleScope;->getContainerColor-0d7_KjU()J

    move-result-wide v8

    .line 145
    invoke-virtual {v4}, Landroidx/compose/material3/NavigationBarStyleScope;->getContentColor-0d7_KjU()J

    move-result-wide v10

    .line 148
    invoke-virtual {v4}, Landroidx/compose/material3/NavigationBarStyleScope;->getContainerHeight-D9Ej5fM()F

    move-result v14

    and-int/lit8 v4, v5, 0xe

    const/high16 v16, 0x380000

    shl-int/2addr v5, v1

    and-int v5, v5, v16

    or-int v17, v4, v5

    const/16 v18, 0x0

    move-object/from16 v16, v2

    .line 142
    invoke-static/range {v7 .. v18}, Landroidx/compose/material3/ShortNavigationBarKt;->ShortNavigationBarImpl-aKuEkFw(Landroidx/compose/ui/Modifier;JJLandroidx/compose/foundation/layout/WindowInsets;IFLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_19
    move-object v2, v3

    move-object v1, v7

    move-object/from16 v3, v19

    goto :goto_14

    :cond_1a
    move-object/from16 v16, v2

    .line 119
    invoke-interface/range {v16 .. v16}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v1, v4

    move-object v2, v8

    move-object v3, v10

    :goto_14
    move-object v4, v0

    .line 151
    invoke-interface/range {v16 .. v16}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v8

    if-eqz v8, :cond_1b

    new-instance v0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda2;

    move-object/from16 v5, p4

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/material3/ShortNavigationBarArrangement;Landroidx/compose/material3/NavigationBarStyle;Lkotlin/jvm/functions/Function2;II)V

    invoke-interface {v8, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_1b
    return-void
.end method

.method public static final StyleableShortNavigationBarItem-6ZDA4I0(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationBarItemStyle;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function0<",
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
            "Landroidx/compose/ui/Modifier;",
            "ZI",
            "Landroidx/compose/material3/NavigationBarItemStyle;",
            "Landroidx/compose/foundation/interaction/MutableInteractionSource;",
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    move/from16 v0, p0

    move-object/from16 v1, p7

    move/from16 v2, p10

    move/from16 v3, p11

    const v4, -0x60d96277

    move-object/from16 v5, p9

    .line 316
    invoke-interface {v5, v4}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v5

    const-string v6, "C(StyleableShortNavigationBarItem)N(selected,onClick,icon,label,modifier,enabled,iconPosition:c#material3.NavigationItemIconPosition,style,interactionSource)318@13604L7,346@14532L5,347@14609L5,342@14380L953:ShortNavigationBar.kt#uh7d8r"

    invoke-static {v5, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v6, v2, 0x6

    if-nez v6, :cond_1

    invoke-interface {v5, v0}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    :goto_0
    or-int/2addr v6, v2

    goto :goto_1

    :cond_1
    move v6, v2

    :goto_1
    and-int/lit8 v7, v2, 0x30

    if-nez v7, :cond_3

    move-object/from16 v7, p1

    invoke-interface {v5, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x20

    goto :goto_2

    :cond_2
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v6, v8

    goto :goto_3

    :cond_3
    move-object/from16 v7, p1

    :goto_3
    and-int/lit16 v8, v2, 0x180

    if-nez v8, :cond_5

    move-object/from16 v8, p2

    invoke-interface {v5, v8}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    const/16 v9, 0x100

    goto :goto_4

    :cond_4
    const/16 v9, 0x80

    :goto_4
    or-int/2addr v6, v9

    :cond_5
    and-int/lit16 v9, v2, 0xc00

    if-nez v9, :cond_7

    move-object/from16 v9, p3

    invoke-interface {v5, v9}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    const/16 v10, 0x800

    goto :goto_5

    :cond_6
    const/16 v10, 0x400

    :goto_5
    or-int/2addr v6, v10

    :cond_7
    and-int/lit8 v10, v3, 0x10

    if-eqz v10, :cond_8

    or-int/lit16 v6, v6, 0x6000

    goto :goto_7

    :cond_8
    and-int/lit16 v11, v2, 0x6000

    if-nez v11, :cond_a

    move-object/from16 v11, p4

    invoke-interface {v5, v11}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_9

    const/16 v12, 0x4000

    goto :goto_6

    :cond_9
    const/16 v12, 0x2000

    :goto_6
    or-int/2addr v6, v12

    goto :goto_8

    :cond_a
    :goto_7
    move-object/from16 v11, p4

    :goto_8
    and-int/lit8 v12, v3, 0x20

    const/high16 v13, 0x30000

    if-eqz v12, :cond_b

    or-int/2addr v6, v13

    goto :goto_a

    :cond_b
    and-int/2addr v13, v2

    if-nez v13, :cond_d

    move/from16 v13, p5

    invoke-interface {v5, v13}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v14

    if-eqz v14, :cond_c

    const/high16 v14, 0x20000

    goto :goto_9

    :cond_c
    const/high16 v14, 0x10000

    :goto_9
    or-int/2addr v6, v14

    goto :goto_b

    :cond_d
    :goto_a
    move/from16 v13, p5

    :goto_b
    const/high16 v14, 0x180000

    and-int/2addr v14, v2

    if-nez v14, :cond_10

    and-int/lit8 v14, v3, 0x40

    if-nez v14, :cond_e

    move/from16 v14, p6

    invoke-interface {v5, v14}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v15

    if-eqz v15, :cond_f

    const/high16 v15, 0x100000

    goto :goto_c

    :cond_e
    move/from16 v14, p6

    :cond_f
    const/high16 v15, 0x80000

    :goto_c
    or-int/2addr v6, v15

    goto :goto_d

    :cond_10
    move/from16 v14, p6

    :goto_d
    and-int/lit16 v15, v3, 0x80

    const/high16 v16, 0xc00000

    if-nez v15, :cond_13

    and-int v16, v2, v16

    if-nez v16, :cond_14

    const/high16 v16, 0x1000000

    and-int v16, v2, v16

    if-nez v16, :cond_11

    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v16

    goto :goto_e

    :cond_11
    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v16

    :goto_e
    if-eqz v16, :cond_12

    const/high16 v16, 0x800000

    goto :goto_f

    :cond_12
    const/high16 v16, 0x400000

    :cond_13
    :goto_f
    or-int v6, v6, v16

    :cond_14
    and-int/lit16 v4, v3, 0x100

    const/high16 v17, 0x6000000

    if-nez v4, :cond_16

    and-int v17, v2, v17

    if-nez v17, :cond_17

    move-object/from16 v1, p8

    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_15

    const/high16 v17, 0x4000000

    goto :goto_10

    :cond_15
    const/high16 v17, 0x2000000

    :cond_16
    :goto_10
    or-int v6, v6, v17

    :cond_17
    const v17, 0x2492493

    and-int v1, v6, v17

    const v2, 0x2492492

    const/4 v3, 0x0

    const/16 v17, 0x1

    if-eq v1, v2, :cond_18

    move/from16 v1, v17

    goto :goto_11

    :cond_18
    move v1, v3

    :goto_11
    and-int/lit8 v2, v6, 0x1

    invoke-interface {v5, v1, v2}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->startDefaults()V

    and-int/lit8 v1, p10, 0x1

    const p9, -0x380001

    const/4 v2, 0x0

    if-eqz v1, :cond_1a

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 306
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v1, p11, 0x40

    if-eqz v1, :cond_19

    and-int v6, v6, p9

    :cond_19
    move-object/from16 v25, p7

    move-object/from16 v26, p8

    :goto_12
    move-object/from16 v17, v11

    goto :goto_14

    :cond_1a
    if-eqz v10, :cond_1b

    .line 311
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    move-object v11, v1

    :cond_1b
    if-eqz v12, :cond_1c

    move/from16 v13, v17

    :cond_1c
    and-int/lit8 v1, p11, 0x40

    if-eqz v1, :cond_1d

    .line 313
    sget-object v1, Landroidx/compose/material3/NavigationItemIconPosition;->Companion:Landroidx/compose/material3/NavigationItemIconPosition$Companion;

    invoke-virtual {v1}, Landroidx/compose/material3/NavigationItemIconPosition$Companion;->getTop--xw1Ddg()I

    move-result v1

    and-int v6, v6, p9

    move v14, v1

    :cond_1d
    if-eqz v15, :cond_1e

    move-object v1, v2

    goto :goto_13

    :cond_1e
    move-object/from16 v1, p7

    :goto_13
    if-eqz v4, :cond_1f

    move-object/from16 v25, v1

    move-object/from16 v26, v2

    goto :goto_12

    :cond_1f
    move-object/from16 v26, p8

    move-object/from16 v25, v1

    goto :goto_12

    .line 306
    :goto_14
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_20

    const/4 v1, -0x1

    const-string v4, "androidx.compose.material3.StyleableShortNavigationBarItem (ShortNavigationBar.kt:315)"

    const v10, -0x60d96277

    invoke-static {v10, v6, v1, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_20
    if-nez v26, :cond_22

    const v1, -0x71421a0e

    .line 318
    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "317@13524L39"

    invoke-static {v5, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const v1, 0x6ff59c10

    const-string v4, "CC(remember):ShortNavigationBar.kt#9igjgp"

    invoke-static {v5, v1, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 655
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    .line 656
    sget-object v4, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v4}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v4

    if-ne v1, v4, :cond_21

    .line 318
    invoke-static {}, Landroidx/compose/foundation/interaction/InteractionSourceKt;->MutableInteractionSource()Landroidx/compose/foundation/interaction/MutableInteractionSource;

    move-result-object v1

    .line 658
    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 318
    :cond_21
    check-cast v1, Landroidx/compose/foundation/interaction/MutableInteractionSource;

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v21, v1

    goto :goto_15

    :cond_22
    const v1, 0x6ff59985

    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v21, v26

    .line 319
    :goto_15
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    invoke-virtual {v1}, Landroidx/compose/material3/MaterialTheme;->getLocalMaterialTheme()Landroidx/compose/runtime/CompositionLocal;

    move-result-object v1

    const v4, 0x789c5f52

    const-string v10, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    .line 661
    invoke-static {v5, v4, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 319
    check-cast v1, Landroidx/compose/material3/MaterialTheme$Values;

    .line 320
    sget-object v4, Landroidx/compose/material3/NavigationItemIconPosition;->Companion:Landroidx/compose/material3/NavigationItemIconPosition$Companion;

    invoke-virtual {v4}, Landroidx/compose/material3/NavigationItemIconPosition$Companion;->getTop--xw1Ddg()I

    move-result v4

    invoke-static {v14, v4}, Landroidx/compose/material3/NavigationItemIconPosition;->equals-impl0(II)Z

    move-result v4

    .line 322
    new-instance v10, Landroidx/compose/material3/NavigationBarItemStyleScope;

    .line 324
    sget-object v11, Landroidx/compose/material3/ComponentState;->Companion:Landroidx/compose/material3/ComponentState$Companion;

    invoke-virtual {v11, v0}, Landroidx/compose/material3/ComponentState$Companion;->selected-O39tapo(Z)I

    move-result v11

    invoke-static {v11, v13}, Landroidx/compose/material3/ComponentState;->enabled-O39tapo(IZ)I

    move-result v11

    invoke-static {v11, v4}, Landroidx/compose/material3/ComponentState;->orientation-O39tapo(IZ)I

    move-result v11

    .line 322
    invoke-direct {v10, v1, v11, v2}, Landroidx/compose/material3/NavigationBarItemStyleScope;-><init>(Landroidx/compose/material3/MaterialTheme$Values;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    if-nez v25, :cond_23

    .line 326
    invoke-virtual {v1}, Landroidx/compose/material3/MaterialTheme$Values;->getComponentProperties$androidx_compose_material3_material3()Landroidx/compose/material3/ComponentProperties;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/ComponentProperties;->getNavigationBarItemProperties()Landroidx/compose/material3/NavigationBarItemProperties;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/NavigationBarItemProperties;->getStyle()Landroidx/compose/material3/NavigationBarItemStyle;

    move-result-object v1

    goto :goto_16

    :cond_23
    move-object/from16 v1, v25

    .line 327
    :goto_16
    move-object v2, v10

    check-cast v2, Landroidx/compose/material3/StyleResolver;

    invoke-interface {v1, v2}, Landroidx/compose/material3/NavigationBarItemStyle;->applyStyle(Landroidx/compose/material3/StyleResolver;)V

    if-eqz v4, :cond_24

    .line 332
    sget v1, Landroidx/compose/material3/ShortNavigationBarKt;->TopIconIndicatorHorizontalPadding:F

    .line 338
    sget v2, Landroidx/compose/material3/ShortNavigationBarKt;->TopIconIndicatorVerticalPadding:F

    goto :goto_17

    .line 334
    :cond_24
    sget v1, Landroidx/compose/material3/ShortNavigationBarKt;->StartIconIndicatorHorizontalPadding:F

    .line 340
    sget v2, Landroidx/compose/material3/ShortNavigationBarKt;->StartIconIndicatorVerticalPadding:F

    .line 347
    :goto_17
    sget-object v4, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 662
    sget-object v4, Landroidx/compose/material3/tokens/TypographyKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/TypographyKeyTokens;

    invoke-virtual {v4}, Landroidx/compose/material3/tokens/TypographyKeyTokens;->getLabelMedium-YW3gv-w()I

    move-result v4

    .line 347
    invoke-static {v4, v5, v3}, Landroidx/compose/material3/TypographyKt;->getValue(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;

    move-result-object v4

    .line 348
    sget-object v11, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 663
    sget-object v11, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v11}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerFull-9JTCj0c()I

    move-result v11

    .line 348
    invoke-static {v11, v5, v3}, Landroidx/compose/material3/ShapesKt;->getValue(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v3

    .line 349
    sget-object v11, Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;

    const/high16 v11, 0x42600000    # 56.0f

    .line 665
    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v11

    .line 352
    invoke-static {}, Landroidx/compose/material3/ShortNavigationBarKt;->getTopIconIndicatorToLabelPadding()F

    move-result v8

    .line 353
    invoke-static {}, Landroidx/compose/material3/ShortNavigationBarKt;->getStartIconToLabelPadding()F

    move-result v9

    move-object v12, v10

    .line 354
    invoke-static {}, Landroidx/compose/material3/ShortNavigationBarKt;->getTopIconItemVerticalPadding()F

    move-result v10

    move-object/from16 v22, v5

    move v5, v11

    move-object v15, v12

    .line 355
    invoke-virtual {v15}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getTextColor-0d7_KjU()J

    move-result-wide v11

    move/from16 v18, v13

    move/from16 v20, v14

    .line 356
    invoke-virtual {v15}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getIconColor-0d7_KjU()J

    move-result-wide v13

    .line 357
    invoke-virtual {v15}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getIndicatorColor-0d7_KjU()J

    move-result-wide v15

    and-int/lit16 v0, v6, 0x3fe

    const v19, 0x7e000

    and-int v19, v6, v19

    shl-int/lit8 v23, v6, 0x9

    const/high16 v24, 0x380000

    and-int v23, v23, v24

    or-int v19, v19, v23

    shl-int/lit8 v6, v6, 0x3

    const/high16 v23, 0x1c00000

    and-int v6, v6, v23

    or-int v24, v19, v6

    move-object v6, v4

    move-object v4, v3

    move-object v3, v6

    move-object/from16 v19, p3

    move/from16 v23, v0

    move v6, v1

    move-object v1, v7

    move/from16 v0, p0

    move v7, v2

    move-object/from16 v2, p2

    .line 343
    invoke-static/range {v0 .. v24}, Landroidx/compose/material3/NavigationItemKt;->NavigationItem-6ELLPOA(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/graphics/Shape;FFFFFFJJJLandroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function2;ILandroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_25
    move-object/from16 v5, v17

    move/from16 v6, v18

    move/from16 v7, v20

    move-object/from16 v8, v25

    move-object/from16 v9, v26

    goto :goto_18

    :cond_26
    move-object/from16 v22, v5

    .line 306
    invoke-interface/range {v22 .. v22}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object v5, v11

    move v6, v13

    move v7, v14

    .line 364
    :goto_18
    invoke-interface/range {v22 .. v22}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v12

    if-eqz v12, :cond_27

    new-instance v0, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda5;

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Landroidx/compose/material3/ShortNavigationBarKt$$ExternalSyntheticLambda5;-><init>(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationBarItemStyle;Landroidx/compose/foundation/interaction/MutableInteractionSource;II)V

    invoke-interface {v12, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_27
    return-void
.end method

.method static final StyleableShortNavigationBarItem_6ZDA4I0$lambda$2(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationBarItemStyle;Landroidx/compose/foundation/interaction/MutableInteractionSource;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 13

    or-int/lit8 v0, p9, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v11

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v12, p10

    move-object/from16 v10, p11

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/ShortNavigationBarKt;->StyleableShortNavigationBarItem-6ZDA4I0(ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZILandroidx/compose/material3/NavigationBarItemStyle;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final StyleableShortNavigationBar_n2pS66w$lambda$1(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/material3/ShortNavigationBarArrangement;Landroidx/compose/material3/NavigationBarStyle;Lkotlin/jvm/functions/Function2;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 8

    or-int/lit8 p5, p5, 0x1

    invoke-static {p5}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v7, p6

    move-object v5, p7

    invoke-static/range {v0 .. v7}, Landroidx/compose/material3/ShortNavigationBarKt;->StyleableShortNavigationBar-n2pS66w(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/material3/ShortNavigationBarArrangement;Landroidx/compose/material3/NavigationBarStyle;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$calculateCenteredContentHorizontalPadding(II)I
    .locals 0

    .line 1
    invoke-static {p0, p1}, Landroidx/compose/material3/ShortNavigationBarKt;->calculateCenteredContentHorizontalPadding(II)I

    move-result p0

    return p0
.end method

.method private static final calculateCenteredContentHorizontalPadding(II)I
    .locals 1

    const/4 v0, 0x6

    if-le p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/lit8 p0, p0, 0x3

    mul-int/lit8 p0, p0, 0xa

    rsub-int/lit8 p0, p0, 0x64

    int-to-float p0, p0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    int-to-float p1, p1

    mul-float/2addr p0, p1

    .line 614
    invoke-static {p0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p0

    return p0
.end method

.method public static final getStartIconIndicatorHorizontalPadding()F
    .locals 1

    .line 636
    sget v0, Landroidx/compose/material3/ShortNavigationBarKt;->StartIconIndicatorHorizontalPadding:F

    return v0
.end method

.method public static final getStartIconIndicatorVerticalPadding()F
    .locals 1

    .line 629
    sget v0, Landroidx/compose/material3/ShortNavigationBarKt;->StartIconIndicatorVerticalPadding:F

    return v0
.end method

.method public static final getStartIconToLabelPadding()F
    .locals 1

    .line 640
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    const/high16 v0, 0x40800000    # 4.0f

    .line 670
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    return v0
.end method

.method public static final getTopIconIndicatorHorizontalPadding()F
    .locals 1

    .line 625
    sget v0, Landroidx/compose/material3/ShortNavigationBarKt;->TopIconIndicatorHorizontalPadding:F

    return v0
.end method

.method public static final getTopIconIndicatorToLabelPadding()F
    .locals 1

    const/high16 v0, 0x40800000    # 4.0f

    .line 668
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    return v0
.end method

.method public static final getTopIconIndicatorVerticalPadding()F
    .locals 1

    .line 621
    sget v0, Landroidx/compose/material3/ShortNavigationBarKt;->TopIconIndicatorVerticalPadding:F

    return v0
.end method

.method public static final getTopIconItemVerticalPadding()F
    .locals 1

    .line 619
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarVerticalItemTokens;

    const/high16 v0, 0x40c00000    # 6.0f

    .line 667
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    return v0
.end method
