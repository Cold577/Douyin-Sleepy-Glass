.class public final Landroidx/compose/material3/BottomSheetKt;
.super Ljava/lang/Object;
.source "BottomSheet.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/BottomSheetKt$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBottomSheet.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BottomSheet.kt\nandroidx/compose/material3/BottomSheetKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 Effects.kt\nandroidx/compose/runtime/EffectsKt\n+ 5 Effects.kt\nandroidx/compose/runtime/EffectsKt$rememberCoroutineScope$1\n+ 6 Strings.android.kt\nandroidx/compose/material3/internal/Strings$Companion\n+ 7 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n+ 8 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 9 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 10 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 11 IntSize.kt\nandroidx/compose/ui/unit/IntSize\n+ 12 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 13 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 14 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n*L\n1#1,507:1\n1047#2,6:508\n1047#2,6:515\n1047#2,6:521\n1047#2,3:534\n1050#2,3:538\n1047#2,6:541\n1047#2,6:547\n1047#2,6:553\n1047#2,6:563\n1047#2,6:569\n1047#2,3:582\n1050#2,3:586\n1047#2,6:589\n1047#2,6:595\n1047#2,6:601\n1047#2,6:607\n1047#2,6:658\n1047#2,6:664\n118#3:514\n118#3:559\n118#3:619\n118#3:620\n762#4:527\n759#4,6:528\n762#4:575\n759#4,6:576\n760#5:537\n760#5:585\n187#6:560\n193#6:655\n196#6:656\n199#6:657\n75#7:561\n75#7:562\n57#8:613\n61#8:616\n61#8:674\n60#9:614\n70#9:617\n90#9:622\n70#9:675\n23#10:615\n23#10:618\n23#10:676\n59#11:621\n87#12:623\n84#12,9:624\n94#12:673\n81#13,6:633\n88#13,6:648\n96#13:672\n402#14,9:639\n411#14:654\n412#14,2:670\n*S KotlinDebug\n*F\n+ 1 BottomSheet.kt\nandroidx/compose/material3/BottomSheetKt\n*L\n120#1:508,6\n138#1:515,6\n144#1:521,6\n145#1:534,3\n145#1:538,3\n146#1:541,6\n157#1:547,6\n192#1:553,6\n214#1:563,6\n219#1:569,6\n262#1:582,3\n262#1:586,3\n263#1:589,6\n283#1:595,6\n293#1:601,6\n335#1:607,6\n366#1:658,6\n373#1:664,6\n132#1:514\n199#1:559\n502#1:619\n504#1:620\n145#1:527\n145#1:528,6\n262#1:575\n262#1:576,6\n145#1:537\n262#1:585\n206#1:560\n361#1:655\n362#1:656\n363#1:657\n207#1:561\n209#1:562\n463#1:613\n472#1:616\n486#1:674\n463#1:614\n472#1:617\n297#1:622\n486#1:675\n463#1:615\n472#1:618\n486#1:676\n297#1:621\n351#1:623\n351#1:624,9\n351#1:673\n351#1:633,6\n351#1:648,6\n351#1:672\n351#1:639,9\n351#1:654\n351#1:670,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001a\u00cd\u0001\u0010\u0000\u001a\u00020\u00012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u000b2\u0015\u0008\u0002\u0010\r\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0007\u00a2\u0006\u0002\u0008\u000e2\u0013\u0008\u0002\u0010\u000f\u001a\r\u0012\u0004\u0012\u00020\u00100\u0007\u00a2\u0006\u0002\u0008\u000e2\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u00122\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u00142\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u00142\u0008\u0008\u0002\u0010\u0016\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0017\u001a\u00020\t2\u001c\u0010\u0018\u001a\u0018\u0012\u0004\u0012\u00020\u001a\u0012\u0004\u0012\u00020\u00010\u0019\u00a2\u0006\u0002\u0008\u000e\u00a2\u0006\u0002\u0008\u001bH\u0007\u00a2\u0006\u0004\u0008\u001c\u0010\u001d\u001a\u00cb\u0001\u0010\u001e\u001a\u00020\u00012\u0006\u0010\u001f\u001a\u00020 2\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u00122\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u00142\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u00142\u0008\u0008\u0002\u0010\u0016\u001a\u00020\t2\u0008\u0008\u0002\u0010\u0017\u001a\u00020\t2\u0015\u0008\u0002\u0010\r\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0007\u00a2\u0006\u0002\u0008\u000e2\u0013\u0008\u0002\u0010\u000f\u001a\r\u0012\u0004\u0012\u00020\u00100\u0007\u00a2\u0006\u0002\u0008\u000e2\u001c\u0010\u0018\u001a\u0018\u0012\u0004\u0012\u00020\u001a\u0012\u0004\u0012\u00020\u00010\u0019\u00a2\u0006\u0002\u0008\u000e\u00a2\u0006\u0002\u0008\u001bH\u0001\u00a2\u0006\u0004\u0008!\u0010\"\u001a \u0010#\u001a\u00020\u000b2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010$\u001a\u00020 2\u0006\u0010%\u001a\u00020 H\u0000\u001a \u0010&\u001a\u00020 2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010$\u001a\u00020 2\u0006\u0010%\u001a\u00020 H\u0000\u001a\u001e\u0010\'\u001a\u00020\u000b2\u0006\u0010\u0004\u001a\u00020\u00052\u000c\u0010(\u001a\u0008\u0012\u0004\u0012\u00020*0)H\u0000\u001a\u0014\u0010+\u001a\u00020 *\u00020,2\u0006\u0010-\u001a\u00020 H\u0000\u001a\u0014\u0010.\u001a\u00020 *\u00020,2\u0006\u0010-\u001a\u00020 H\u0000\u001a\u001c\u0010/\u001a\u00020\u0003*\u00020\u00032\u0006\u00100\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020 H\u0000\u001a\u0014\u00101\u001a\u00020\u0003*\u00020\u00032\u0006\u0010\u001f\u001a\u00020 H\u0000\"\u0014\u00102\u001a\u00020\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u00083\u00104\"\u0014\u00105\u001a\u00020\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u00086\u00104\"\u0014\u00107\u001a\u0002088@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u00089\u0010:\u00a8\u0006;"
    }
    d2 = {
        "BottomSheet",
        "",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "state",
        "Landroidx/compose/material3/SheetState;",
        "onDismissRequest",
        "Lkotlin/Function0;",
        "maxWidth",
        "Landroidx/compose/ui/unit/Dp;",
        "gesturesEnabled",
        "",
        "backHandlerEnabled",
        "dragHandle",
        "Landroidx/compose/runtime/Composable;",
        "contentWindowInsets",
        "Landroidx/compose/foundation/layout/WindowInsets;",
        "shape",
        "Landroidx/compose/ui/graphics/Shape;",
        "containerColor",
        "Landroidx/compose/ui/graphics/Color;",
        "contentColor",
        "tonalElevation",
        "shadowElevation",
        "content",
        "Lkotlin/Function1;",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "Lkotlin/ExtensionFunctionType;",
        "BottomSheet-jyqLk6I",
        "(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V",
        "BottomSheetImpl",
        "predictiveBackProgress",
        "",
        "BottomSheetImpl-l84tTqM",
        "(FLandroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZLandroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V",
        "isPartiallyExpandedAnchorAvailable",
        "fullHeight",
        "sheetHeight",
        "calculatePartiallyExpandedOffset",
        "shouldPromoteToExpanded",
        "newAnchors",
        "Landroidx/compose/foundation/gestures/DraggableAnchors;",
        "Landroidx/compose/material3/SheetValue;",
        "calculateSheetPredictiveBackScaleX",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "progress",
        "calculateSheetPredictiveBackScaleY",
        "sheetPredictiveBackScaling",
        "sheetState",
        "contentPredictiveBackScaling",
        "PredictiveBackMaxScaleXDistance",
        "getPredictiveBackMaxScaleXDistance",
        "()F",
        "PredictiveBackMaxScaleYDistance",
        "getPredictiveBackMaxScaleYDistance",
        "PredictiveBackChildTransformOrigin",
        "Landroidx/compose/ui/graphics/TransformOrigin;",
        "getPredictiveBackChildTransformOrigin",
        "()J",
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


# direct methods
.method public static synthetic $r8$lambda$4sMrdBqQ6DTu-6nMn4_1c81oQVs()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Landroidx/compose/material3/BottomSheetKt;->BottomSheet_jyqLk6I$lambda$0$0()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$Ey-AInFE7IYWKzQcwKRXGGUIClw(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Landroidx/compose/material3/BottomSheetKt;->BottomSheet_jyqLk6I$lambda$4$0(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Gw7rTklT0LIFgjqvEXNw9gFJ-HM(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/material3/SheetState;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$8$0$1$0$0$1(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/material3/SheetState;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$JJ6sEKxP_0zAzeI-U492k_SFCjU()Lkotlin/Unit;
    .locals 1

    invoke-static {}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$0$0()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$PbybIwpjWZwz24pUJKXnfybppZc(Landroidx/compose/material3/SheetState;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/animation/core/FiniteAnimationSpec;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Landroidx/compose/material3/BottomSheetKt;->BottomSheet_jyqLk6I$lambda$2$0(Landroidx/compose/material3/SheetState;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/animation/core/FiniteAnimationSpec;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Qmdoku11okhh_31Dh0qUPAzakTk(FLandroidx/compose/material3/SheetState;FLandroidx/compose/foundation/gestures/DraggableAnchorsConfig;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$6$0$0(FLandroidx/compose/material3/SheetState;FLandroidx/compose/foundation/gestures/DraggableAnchorsConfig;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UyIUPyOqPKJz_SeVxAbFRX3MvbE(ZLandroidx/compose/material3/SheetState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$8$0$1$0(ZLandroidx/compose/material3/SheetState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YDRFugaokuZSumhNssZk2B0zhh4(Landroidx/compose/material3/SheetState;Landroidx/compose/ui/unit/IntSize;Landroidx/compose/ui/unit/Constraints;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$6$0(Landroidx/compose/material3/SheetState;Landroidx/compose/ui/unit/IntSize;Landroidx/compose/ui/unit/Constraints;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Z8Rhc9SdV3FyYXsLHqR1cApN-KQ(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Ljava/lang/Throwable;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/compose/material3/BottomSheetKt;->BottomSheet_jyqLk6I$lambda$4$0$0(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Ljava/lang/Throwable;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$dA0zqa9oXiyNqC55c9LOdQ42KiM(Landroidx/compose/material3/SheetState;F)F
    .locals 0

    invoke-static {p0, p1}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$2$0(Landroidx/compose/material3/SheetState;F)F

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$fZez5UllOKVM6MWvh0lejnkCm6Y(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;)Z
    .locals 0

    invoke-static {p0, p1}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$8$0$1$0$0$2(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$l53bvBsBYqeMTl4HlTC1WCvKuZs(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Ljava/lang/Throwable;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$4$0$0(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Ljava/lang/Throwable;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$u7SLA6u6uzrEx3o6TE3Zz6L2xfk(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$4$0(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vdGmok7YXNKcXl7Tis55wFNoCOU(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$8$0$0$0(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yFRgKp9jS4mXzUxFJY8xTlQBqyM(Ljava/lang/String;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$7$0(Ljava/lang/String;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zxe4_B-QdB3SRYMS564Xi1cyXT0(Lkotlin/jvm/functions/Function0;)Z
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl_l84tTqM$lambda$8$0$1$0$0$0(Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    return p0
.end method

.method public static final BottomSheet-jyqLk6I(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "Landroidx/compose/material3/SheetState;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;FZZ",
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
            "+",
            "Landroidx/compose/foundation/layout/WindowInsets;",
            ">;",
            "Landroidx/compose/ui/graphics/Shape;",
            "JJFF",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/ColumnScope;",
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

    move/from16 v0, p17

    move/from16 v1, p18

    move/from16 v2, p19

    const v3, 0x365c173

    move-object/from16 v4, p16

    .line 134
    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v7

    const-string v4, "C(BottomSheet)N(modifier,state,onDismissRequest,maxWidth:c#ui.unit.Dp,gesturesEnabled,backHandlerEnabled,dragHandle,contentWindowInsets,shape,containerColor:c#ui.graphics.Color,contentColor:c#ui.graphics.Color,tonalElevation:c#ui.unit.Dp,shadowElevation:c#ui.unit.Dp,content)134@6555L12,135@6631L12,136@6717L12,137@6773L159,137@6762L170,143@6967L42,144@7026L24,145@7089L372,156@7538L317,156@7467L388,166@7860L550:BottomSheet.kt#uh7d8r"

    invoke-static {v7, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v4, v2, 0x1

    if-eqz v4, :cond_0

    or-int/lit8 v6, v0, 0x6

    move v8, v6

    goto :goto_1

    :cond_0
    and-int/lit8 v6, v0, 0x6

    if-nez v6, :cond_2

    move-object/from16 v6, p0

    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    const/4 v8, 0x4

    goto :goto_0

    :cond_1
    const/4 v8, 0x2

    :goto_0
    or-int/2addr v8, v0

    goto :goto_1

    :cond_2
    move v8, v0

    :goto_1
    and-int/lit8 v9, v0, 0x30

    if-nez v9, :cond_5

    and-int/lit8 v9, v2, 0x2

    if-nez v9, :cond_3

    move-object/from16 v9, p1

    invoke-interface {v7, v9}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    const/16 v13, 0x20

    goto :goto_2

    :cond_3
    move-object/from16 v9, p1

    :cond_4
    const/16 v13, 0x10

    :goto_2
    or-int/2addr v8, v13

    goto :goto_3

    :cond_5
    move-object/from16 v9, p1

    :goto_3
    and-int/lit8 v13, v2, 0x4

    if-eqz v13, :cond_6

    or-int/lit16 v8, v8, 0x180

    goto :goto_5

    :cond_6
    and-int/lit16 v5, v0, 0x180

    if-nez v5, :cond_8

    move-object/from16 v5, p2

    invoke-interface {v7, v5}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_7

    const/16 v16, 0x100

    goto :goto_4

    :cond_7
    const/16 v16, 0x80

    :goto_4
    or-int v8, v8, v16

    :cond_8
    :goto_5
    and-int/lit16 v11, v0, 0xc00

    const/16 v17, 0x800

    const/16 v18, 0x400

    if-nez v11, :cond_b

    and-int/lit8 v11, v2, 0x8

    if-nez v11, :cond_9

    move/from16 v11, p3

    invoke-interface {v7, v11}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v19

    if-eqz v19, :cond_a

    move/from16 v19, v17

    goto :goto_6

    :cond_9
    move/from16 v11, p3

    :cond_a
    move/from16 v19, v18

    :goto_6
    or-int v8, v8, v19

    goto :goto_7

    :cond_b
    move/from16 v11, p3

    :goto_7
    and-int/lit8 v19, v2, 0x10

    if-eqz v19, :cond_c

    or-int/lit16 v8, v8, 0x6000

    goto :goto_9

    :cond_c
    and-int/lit16 v14, v0, 0x6000

    if-nez v14, :cond_e

    move/from16 v14, p4

    invoke-interface {v7, v14}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v21

    if-eqz v21, :cond_d

    const/16 v21, 0x4000

    goto :goto_8

    :cond_d
    const/16 v21, 0x2000

    :goto_8
    or-int v8, v8, v21

    goto :goto_a

    :cond_e
    :goto_9
    move/from16 v14, p4

    :goto_a
    and-int/lit8 v21, v2, 0x20

    const/high16 v22, 0x30000

    if-eqz v21, :cond_f

    or-int v8, v8, v22

    move/from16 v15, p5

    goto :goto_c

    :cond_f
    and-int v22, v0, v22

    move/from16 v15, p5

    if-nez v22, :cond_11

    invoke-interface {v7, v15}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v23

    if-eqz v23, :cond_10

    const/high16 v23, 0x20000

    goto :goto_b

    :cond_10
    const/high16 v23, 0x10000

    :goto_b
    or-int v8, v8, v23

    :cond_11
    :goto_c
    and-int/lit8 v23, v2, 0x40

    const/high16 v24, 0x180000

    if-eqz v23, :cond_12

    or-int v8, v8, v24

    move-object/from16 v10, p6

    goto :goto_e

    :cond_12
    and-int v24, v0, v24

    move-object/from16 v10, p6

    if-nez v24, :cond_14

    invoke-interface {v7, v10}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_13

    const/high16 v25, 0x100000

    goto :goto_d

    :cond_13
    const/high16 v25, 0x80000

    :goto_d
    or-int v8, v8, v25

    :cond_14
    :goto_e
    const/high16 v25, 0xc00000

    and-int v25, v0, v25

    if-nez v25, :cond_17

    and-int/lit16 v12, v2, 0x80

    if-nez v12, :cond_15

    move-object/from16 v12, p7

    invoke-interface {v7, v12}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_16

    const/high16 v26, 0x800000

    goto :goto_f

    :cond_15
    move-object/from16 v12, p7

    :cond_16
    const/high16 v26, 0x400000

    :goto_f
    or-int v8, v8, v26

    goto :goto_10

    :cond_17
    move-object/from16 v12, p7

    :goto_10
    const/high16 v26, 0x6000000

    and-int v26, v0, v26

    if-nez v26, :cond_1a

    and-int/lit16 v3, v2, 0x100

    if-nez v3, :cond_18

    move-object/from16 v3, p8

    invoke-interface {v7, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_19

    const/high16 v27, 0x4000000

    goto :goto_11

    :cond_18
    move-object/from16 v3, p8

    :cond_19
    const/high16 v27, 0x2000000

    :goto_11
    or-int v8, v8, v27

    goto :goto_12

    :cond_1a
    move-object/from16 v3, p8

    :goto_12
    const/high16 v27, 0x30000000

    and-int v27, v0, v27

    if-nez v27, :cond_1c

    and-int/lit16 v0, v2, 0x200

    if-nez v0, :cond_1b

    move-wide/from16 v5, p9

    invoke-interface {v7, v5, v6}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/high16 v0, 0x20000000

    goto :goto_13

    :cond_1b
    const/high16 v0, 0x10000000

    :goto_13
    or-int/2addr v8, v0

    :cond_1c
    move v0, v8

    and-int/lit8 v8, v1, 0x6

    if-nez v8, :cond_1e

    and-int/lit16 v8, v2, 0x400

    if-nez v8, :cond_1d

    move-wide/from16 v5, p11

    invoke-interface {v7, v5, v6}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v8

    if-eqz v8, :cond_1d

    const/4 v8, 0x4

    goto :goto_14

    :cond_1d
    const/4 v8, 0x2

    :goto_14
    or-int/2addr v8, v1

    goto :goto_15

    :cond_1e
    move v8, v1

    :goto_15
    and-int/lit8 v27, v1, 0x30

    if-nez v27, :cond_20

    move/from16 p16, v0

    and-int/lit16 v0, v2, 0x800

    if-nez v0, :cond_1f

    move/from16 v0, p13

    invoke-interface {v7, v0}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v27

    if-eqz v27, :cond_1f

    const/16 v16, 0x20

    goto :goto_16

    :cond_1f
    const/16 v16, 0x10

    :goto_16
    or-int v8, v8, v16

    goto :goto_17

    :cond_20
    move/from16 p16, v0

    :goto_17
    and-int/lit16 v5, v2, 0x1000

    if-eqz v5, :cond_21

    or-int/lit16 v8, v8, 0x180

    goto :goto_19

    :cond_21
    and-int/lit16 v6, v1, 0x180

    if-nez v6, :cond_23

    move/from16 v6, p14

    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v16

    if-eqz v16, :cond_22

    const/16 v20, 0x100

    goto :goto_18

    :cond_22
    const/16 v20, 0x80

    :goto_18
    or-int v8, v8, v20

    goto :goto_1a

    :cond_23
    :goto_19
    move/from16 v6, p14

    :goto_1a
    and-int/lit16 v0, v1, 0xc00

    if-nez v0, :cond_25

    move-object/from16 v0, p15

    invoke-interface {v7, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_24

    move/from16 v17, v18

    :cond_24
    or-int v8, v8, v17

    :cond_25
    const v16, 0x12492493

    and-int v0, p16, v16

    const v1, 0x12492492

    move/from16 v16, v5

    const/16 v17, 0x1

    if-ne v0, v1, :cond_26

    and-int/lit16 v0, v8, 0x493

    const/16 v1, 0x492

    if-ne v0, v1, :cond_26

    const/4 v0, 0x0

    goto :goto_1b

    :cond_26
    move/from16 v0, v17

    :goto_1b
    and-int/lit8 v1, p16, 0x1

    invoke-interface {v7, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v0, "118@5785L47,119@5869L2,127@6241L13,128@6304L14,129@6346L31"

    invoke-static {v7, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p17, 0x1

    const/16 v18, 0x0

    const-string v1, "CC(remember):BottomSheet.kt#9igjgp"

    const/4 v5, 0x6

    if-eqz v0, :cond_2e

    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v0

    if-nez v0, :cond_2e

    .line 117
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v0, v2, 0x2

    if-eqz v0, :cond_27

    and-int/lit8 v0, p16, -0x71

    goto :goto_1c

    :cond_27
    move/from16 v0, p16

    :goto_1c
    and-int/lit8 v4, v2, 0x8

    if-eqz v4, :cond_28

    and-int/lit16 v0, v0, -0x1c01

    :cond_28
    and-int/lit16 v4, v2, 0x80

    if-eqz v4, :cond_29

    const v4, -0x1c00001

    and-int/2addr v0, v4

    :cond_29
    and-int/lit16 v4, v2, 0x100

    if-eqz v4, :cond_2a

    const v4, -0xe000001

    and-int/2addr v0, v4

    :cond_2a
    and-int/lit16 v4, v2, 0x200

    if-eqz v4, :cond_2b

    const v4, -0x70000001

    and-int/2addr v0, v4

    :cond_2b
    and-int/lit16 v4, v2, 0x400

    if-eqz v4, :cond_2c

    and-int/lit8 v8, v8, -0xf

    :cond_2c
    and-int/lit16 v4, v2, 0x800

    if-eqz v4, :cond_2d

    and-int/lit8 v8, v8, -0x71

    :cond_2d
    move-object/from16 v5, p0

    move v4, v0

    move/from16 v16, v6

    move v2, v8

    move-object v6, v9

    move v8, v11

    move v9, v14

    move/from16 v23, v17

    move/from16 v21, v18

    move-object/from16 v0, p2

    move-wide/from16 v13, p11

    move-object/from16 v17, v10

    move-object/from16 v18, v12

    move-wide/from16 v11, p9

    move-object v10, v3

    move v3, v15

    move/from16 v15, p13

    goto/16 :goto_26

    :cond_2e
    if-eqz v4, :cond_2f

    .line 118
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    goto :goto_1d

    :cond_2f
    move-object/from16 v0, p0

    :goto_1d
    and-int/lit8 v4, v2, 0x2

    if-eqz v4, :cond_30

    .line 119
    sget-object v4, Landroidx/compose/material3/SheetValue;->Hidden:Landroidx/compose/material3/SheetValue;

    move v9, v8

    const/4 v8, 0x6

    move/from16 v27, v9

    const/4 v9, 0x6

    move/from16 v28, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 p0, v0

    move/from16 v0, v28

    invoke-static/range {v4 .. v9}, Landroidx/compose/material3/SheetDefaultsKt;->rememberBottomSheetState(Landroidx/compose/material3/SheetValue;Ljava/util/Set;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)Landroidx/compose/material3/SheetState;

    move-result-object v4

    and-int/lit8 v5, p16, -0x71

    goto :goto_1e

    :cond_30
    move-object/from16 p0, v0

    move v0, v5

    move/from16 v27, v8

    move/from16 v5, p16

    move-object v4, v9

    :goto_1e
    if-eqz v13, :cond_32

    const v6, -0x3f04bb4b

    .line 120
    invoke-static {v7, v6, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 508
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    .line 509
    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_31

    .line 120
    new-instance v6, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda16;

    invoke-direct {v6}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda16;-><init>()V

    .line 511
    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 120
    :cond_31
    check-cast v6, Lkotlin/jvm/functions/Function0;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    goto :goto_1f

    :cond_32
    move-object/from16 v6, p2

    :goto_1f
    and-int/lit8 v8, v2, 0x8

    if-eqz v8, :cond_33

    .line 121
    sget-object v8, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    invoke-virtual {v8}, Landroidx/compose/material3/BottomSheetDefaults;->getSheetMaxWidth-D9Ej5fM()F

    move-result v8

    and-int/lit16 v5, v5, -0x1c01

    goto :goto_20

    :cond_33
    move v8, v11

    :goto_20
    if-eqz v19, :cond_34

    move/from16 v14, v17

    :cond_34
    if-eqz v21, :cond_35

    move/from16 v15, v17

    :cond_35
    if-eqz v23, :cond_36

    .line 123
    sget-object v9, Landroidx/compose/material3/ComposableSingletons$BottomSheetKt;->INSTANCE:Landroidx/compose/material3/ComposableSingletons$BottomSheetKt;

    invoke-virtual {v9}, Landroidx/compose/material3/ComposableSingletons$BottomSheetKt;->getLambda$-1568572631$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    goto :goto_21

    :cond_36
    move-object v9, v10

    :goto_21
    and-int/lit16 v10, v2, 0x80

    if-eqz v10, :cond_37

    .line 125
    new-instance v10, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda17;

    invoke-direct {v10}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda17;-><init>()V

    const v11, -0x1c00001

    and-int/2addr v5, v11

    move-object v12, v10

    :cond_37
    and-int/lit16 v10, v2, 0x100

    if-eqz v10, :cond_38

    .line 128
    sget-object v3, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    invoke-virtual {v3, v7, v0}, Landroidx/compose/material3/BottomSheetDefaults;->getExpandedShape(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v3

    const v10, -0xe000001

    and-int/2addr v5, v10

    :cond_38
    and-int/lit16 v10, v2, 0x200

    if-eqz v10, :cond_39

    .line 129
    sget-object v10, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    invoke-virtual {v10, v7, v0}, Landroidx/compose/material3/BottomSheetDefaults;->getContainerColor(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v10

    const v13, -0x70000001

    and-int/2addr v5, v13

    goto :goto_22

    :cond_39
    move-wide/from16 v10, p9

    :goto_22
    and-int/lit16 v13, v2, 0x400

    if-eqz v13, :cond_3a

    shr-int/lit8 v13, v5, 0x1b

    and-int/lit8 v13, v13, 0xe

    .line 130
    invoke-static {v10, v11, v7, v13}, Landroidx/compose/material3/ColorSchemeKt;->contentColorFor-ek8zF_U(JLandroidx/compose/runtime/Composer;I)J

    move-result-wide v28

    and-int/lit8 v13, v27, -0xf

    goto :goto_23

    :cond_3a
    move-wide/from16 v28, p11

    move/from16 v13, v27

    :goto_23
    and-int/lit16 v0, v2, 0x800

    if-eqz v0, :cond_3b

    .line 131
    sget-object v0, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    invoke-virtual {v0}, Landroidx/compose/material3/BottomSheetDefaults;->getElevation-D9Ej5fM()F

    move-result v0

    and-int/lit8 v13, v13, -0x71

    goto :goto_24

    :cond_3b
    move/from16 v0, p13

    :goto_24
    if-eqz v16, :cond_3c

    .line 514
    invoke-static/range {v18 .. v18}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v16

    goto :goto_25

    :cond_3c
    move/from16 v16, p14

    :goto_25
    move v2, v13

    move/from16 v23, v17

    move/from16 v21, v18

    move-object/from16 v17, v9

    move-object/from16 v18, v12

    move v9, v14

    move-wide/from16 v13, v28

    move-wide v11, v10

    move-object v10, v3

    move v3, v15

    move v15, v0

    move-object v0, v6

    move-object v6, v4

    move v4, v5

    move-object/from16 v5, p0

    .line 117
    :goto_26
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v27

    move/from16 p0, v3

    if-eqz v27, :cond_3d

    const-string v3, "androidx.compose.material3.BottomSheet (BottomSheet.kt:133)"

    move-object/from16 p1, v5

    const v5, 0x365c173

    invoke-static {v5, v4, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    goto :goto_27

    :cond_3d
    move-object/from16 p1, v5

    .line 135
    :goto_27
    sget-object v3, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    const/4 v5, 0x6

    invoke-virtual {v3, v7, v5}, Landroidx/compose/material3/MaterialTheme;->getMotionScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/MotionScheme;

    move-result-object v3

    invoke-interface {v3}, Landroidx/compose/material3/MotionScheme;->defaultSpatialSpec()Landroidx/compose/animation/core/FiniteAnimationSpec;

    move-result-object v3

    move/from16 p2, v8

    .line 136
    sget-object v8, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    invoke-virtual {v8, v7, v5}, Landroidx/compose/material3/MaterialTheme;->getMotionScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/MotionScheme;

    move-result-object v8

    invoke-interface {v8}, Landroidx/compose/material3/MotionScheme;->fastEffectsSpec()Landroidx/compose/animation/core/FiniteAnimationSpec;

    move-result-object v8

    move/from16 p3, v9

    .line 137
    sget-object v9, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    invoke-virtual {v9, v7, v5}, Landroidx/compose/material3/MaterialTheme;->getMotionScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/MotionScheme;

    move-result-object v5

    invoke-interface {v5}, Landroidx/compose/material3/MotionScheme;->defaultSpatialSpec()Landroidx/compose/animation/core/FiniteAnimationSpec;

    move-result-object v5

    const v9, -0x3f0449ae

    .line 138
    invoke-static {v7, v9, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v9, v4, 0x70

    xor-int/lit8 v9, v9, 0x30

    move-object/from16 p4, v10

    const/16 v10, 0x20

    if-le v9, v10, :cond_3e

    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_3e

    move-wide/from16 p5, v11

    goto :goto_28

    :cond_3e
    move-wide/from16 p5, v11

    and-int/lit8 v11, v4, 0x30

    if-ne v11, v10, :cond_3f

    :goto_28
    move/from16 v10, v23

    goto :goto_29

    :cond_3f
    const/4 v10, 0x0

    :goto_29
    invoke-interface {v7, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-interface {v7, v8}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-interface {v7, v5}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    .line 515
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_40

    .line 516
    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v11, v10, :cond_41

    .line 138
    :cond_40
    new-instance v11, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda18;

    invoke-direct {v11, v6, v3, v8, v5}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda18;-><init>(Landroidx/compose/material3/SheetState;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/animation/core/FiniteAnimationSpec;)V

    .line 518
    invoke-interface {v7, v11}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 138
    :cond_41
    check-cast v11, Lkotlin/jvm/functions/Function0;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/4 v3, 0x0

    invoke-static {v11, v7, v3}, Landroidx/compose/runtime/EffectsKt;->SideEffect(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    const v3, -0x3f0431e3

    .line 144
    invoke-static {v7, v3, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 521
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    .line 522
    sget-object v5, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v5}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v5

    if-ne v3, v5, :cond_42

    const/4 v3, 0x0

    move/from16 v5, v21

    const/4 v8, 0x2

    .line 144
    invoke-static {v5, v5, v8, v3}, Landroidx/compose/animation/core/AnimatableKt;->Animatable$default(FFILjava/lang/Object;)Landroidx/compose/animation/core/Animatable;

    move-result-object v3

    .line 524
    invoke-interface {v7, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 144
    :cond_42
    check-cast v3, Landroidx/compose/animation/core/Animatable;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v5, 0x2e20b340

    .line 145
    const-string v8, "CC(rememberCoroutineScope)N(getContext)763@35102L68:Effects.kt#9igjgp"

    .line 527
    invoke-static {v7, v5, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const v5, 0x28c0fdc4

    .line 532
    const-string v8, "CC(remember):Effects.kt#9igjgp"

    .line 533
    invoke-static {v7, v5, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 534
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    .line 535
    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v5, v8, :cond_43

    .line 537
    sget-object v5, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    .line 533
    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v5, v7}, Landroidx/compose/runtime/EffectsKt;->createCompositionCoroutineScope(Lkotlin/coroutines/CoroutineContext;Landroidx/compose/runtime/Composer;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    .line 538
    invoke-interface {v7, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 533
    :cond_43
    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 527
    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v8, -0x3f042159

    .line 146
    invoke-static {v7, v8, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/16 v10, 0x20

    if-le v9, v10, :cond_44

    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_45

    :cond_44
    and-int/lit8 v8, v4, 0x30

    if-ne v8, v10, :cond_46

    :cond_45
    move/from16 v8, v23

    goto :goto_2a

    :cond_46
    const/4 v8, 0x0

    :goto_2a
    invoke-interface {v7, v5}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    invoke-interface {v7, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    and-int/lit16 v9, v4, 0x380

    const/16 v10, 0x100

    if-ne v9, v10, :cond_47

    move/from16 v9, v23

    goto :goto_2b

    :cond_47
    const/4 v9, 0x0

    :goto_2b
    or-int/2addr v8, v9

    .line 541
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_48

    .line 542
    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v9, v8, :cond_49

    .line 146
    :cond_48
    new-instance v9, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda19;

    invoke-direct {v9, v6, v5, v3, v0}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda19;-><init>(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;)V

    .line 544
    invoke-interface {v7, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 146
    :cond_49
    check-cast v9, Lkotlin/jvm/functions/Function0;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    if-eqz p0, :cond_4a

    .line 157
    invoke-virtual {v6}, Landroidx/compose/material3/SheetState;->isVisible()Z

    move-result v5

    if-eqz v5, :cond_4a

    move/from16 v5, v23

    goto :goto_2c

    :cond_4a
    const/4 v5, 0x0

    :goto_2c
    const v8, -0x3f03e970

    invoke-static {v7, v8, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v7, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    invoke-interface {v7, v9}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v1, v8

    .line 547
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v8

    if-nez v1, :cond_4b

    .line 548
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v8, v1, :cond_4c

    .line 157
    :cond_4b
    new-instance v1, Landroidx/compose/material3/BottomSheetKt$BottomSheet$4$1;

    const/4 v8, 0x0

    invoke-direct {v1, v9, v3, v8}, Landroidx/compose/material3/BottomSheetKt$BottomSheet$4$1;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v8, v1

    check-cast v8, Lkotlin/jvm/functions/Function2;

    .line 550
    invoke-interface {v7, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 157
    :cond_4c
    check-cast v8, Lkotlin/jvm/functions/Function2;

    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/4 v1, 0x0

    invoke-static {v5, v8, v7, v1, v1}, Landroidx/compose/material3/internal/BackHandler_androidKt;->PredictiveBackHandler(ZLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    .line 168
    invoke-virtual {v3}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    shl-int/lit8 v3, v4, 0x3

    const v5, 0x7fff0

    and-int/2addr v3, v5

    shr-int/lit8 v5, v4, 0x6

    const/high16 v8, 0x380000

    and-int/2addr v8, v5

    or-int/2addr v3, v8

    const/high16 v8, 0x1c00000

    and-int/2addr v5, v8

    or-int/2addr v3, v5

    shl-int/lit8 v5, v2, 0x18

    const/high16 v8, 0xe000000

    and-int/2addr v8, v5

    or-int/2addr v3, v8

    const/high16 v8, 0x70000000

    and-int/2addr v5, v8

    or-int v21, v3, v5

    shr-int/lit8 v3, v2, 0x6

    and-int/lit8 v3, v3, 0xe

    shr-int/lit8 v4, v4, 0xf

    and-int/lit8 v5, v4, 0x70

    or-int/2addr v3, v5

    and-int/lit16 v4, v4, 0x380

    or-int/2addr v3, v4

    and-int/lit16 v2, v2, 0x1c00

    or-int v22, v3, v2

    const/16 v23, 0x0

    move-object/from16 v5, p1

    move/from16 v8, p2

    move/from16 v9, p3

    move-object/from16 v10, p4

    move-wide/from16 v11, p5

    move-object/from16 v19, p15

    move v4, v1

    move-object/from16 v20, v7

    move-object v7, v0

    .line 167
    invoke-static/range {v4 .. v23}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl-l84tTqM(FLandroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZLandroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    move-object/from16 v7, v20

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_4d
    move-object v3, v0

    move-object v1, v5

    move-object v2, v6

    move-object/from16 v20, v7

    move v4, v8

    move v5, v9

    move-object v9, v10

    move-wide v10, v11

    move-wide v12, v13

    move v14, v15

    move/from16 v15, v16

    move-object/from16 v7, v17

    move-object/from16 v8, v18

    move/from16 v6, p0

    goto :goto_2d

    .line 117
    :cond_4e
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v1, p0

    move-object/from16 v20, v7

    move-object v2, v9

    move-object v7, v10

    move v4, v11

    move-object v8, v12

    move v5, v14

    move v6, v15

    move-wide/from16 v10, p9

    move-wide/from16 v12, p11

    move/from16 v14, p13

    move/from16 v15, p14

    move-object v9, v3

    move-object/from16 v3, p2

    .line 183
    :goto_2d
    invoke-interface/range {v20 .. v20}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v0

    if-eqz v0, :cond_4f

    move-object/from16 v16, v0

    new-instance v0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda20;

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    move-object/from16 v30, v16

    move-object/from16 v16, p15

    invoke-direct/range {v0 .. v19}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda20;-><init>(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function3;III)V

    move-object v1, v0

    move-object/from16 v0, v30

    invoke-interface {v0, v1}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_4f
    return-void
.end method

.method public static final BottomSheetImpl-l84tTqM(FLandroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZLandroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V
    .locals 36
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroidx/compose/ui/Modifier;",
            "Landroidx/compose/material3/SheetState;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;FZ",
            "Landroidx/compose/ui/graphics/Shape;",
            "JJFF",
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
            "+",
            "Landroidx/compose/foundation/layout/WindowInsets;",
            ">;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/ColumnScope;",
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

    move/from16 v1, p0

    move/from16 v0, p17

    move/from16 v2, p18

    move/from16 v3, p19

    const v4, -0x2e81c039

    move-object/from16 v5, p16

    .line 205
    invoke-interface {v5, v4}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v8

    const-string v5, "C(BottomSheetImpl)N(predictiveBackProgress,modifier,state,onDismissRequest,maxWidth:c#ui.unit.Dp,gesturesEnabled,shape,containerColor:c#ui.graphics.Color,contentColor:c#ui.graphics.Color,tonalElevation:c#ui.unit.Dp,shadowElevation:c#ui.unit.Dp,dragHandle,contentWindowInsets,content)205@9378L48,206@9478L7,207@9527L12,208@9599L7,213@9782L43,211@9683L199,218@9932L2189,261@12139L24,262@12203L289,292@13307L1678,334@15327L112,349@16117L3002,274@12498L6621:BottomSheet.kt#uh7d8r"

    invoke-static {v8, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v5, v0, 0x6

    if-nez v5, :cond_1

    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v0

    goto :goto_1

    :cond_1
    move v5, v0

    :goto_1
    and-int/lit8 v7, v3, 0x2

    if-eqz v7, :cond_2

    or-int/lit8 v5, v5, 0x30

    goto :goto_3

    :cond_2
    and-int/lit8 v12, v0, 0x30

    if-nez v12, :cond_4

    move-object/from16 v12, p1

    invoke-interface {v8, v12}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    const/16 v13, 0x20

    goto :goto_2

    :cond_3
    const/16 v13, 0x10

    :goto_2
    or-int/2addr v5, v13

    goto :goto_4

    :cond_4
    :goto_3
    move-object/from16 v12, p1

    :goto_4
    and-int/lit16 v13, v0, 0x180

    if-nez v13, :cond_7

    and-int/lit8 v13, v3, 0x4

    if-nez v13, :cond_5

    move-object/from16 v13, p2

    invoke-interface {v8, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_6

    const/16 v16, 0x100

    goto :goto_5

    :cond_5
    move-object/from16 v13, p2

    :cond_6
    const/16 v16, 0x80

    :goto_5
    or-int v5, v5, v16

    goto :goto_6

    :cond_7
    move-object/from16 v13, p2

    :goto_6
    and-int/lit8 v16, v3, 0x8

    const/16 v17, 0x400

    if-eqz v16, :cond_8

    or-int/lit16 v5, v5, 0xc00

    goto :goto_8

    :cond_8
    and-int/lit16 v6, v0, 0xc00

    if-nez v6, :cond_a

    move-object/from16 v6, p3

    invoke-interface {v8, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_9

    const/16 v19, 0x800

    goto :goto_7

    :cond_9
    move/from16 v19, v17

    :goto_7
    or-int v5, v5, v19

    :cond_a
    :goto_8
    and-int/lit16 v9, v0, 0x6000

    if-nez v9, :cond_d

    and-int/lit8 v9, v3, 0x10

    if-nez v9, :cond_b

    move/from16 v9, p4

    invoke-interface {v8, v9}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v20

    if-eqz v20, :cond_c

    const/16 v20, 0x4000

    goto :goto_9

    :cond_b
    move/from16 v9, p4

    :cond_c
    const/16 v20, 0x2000

    :goto_9
    or-int v5, v5, v20

    goto :goto_a

    :cond_d
    move/from16 v9, p4

    :goto_a
    and-int/lit8 v20, v3, 0x20

    const/high16 v21, 0x30000

    if-eqz v20, :cond_e

    or-int v5, v5, v21

    move/from16 v11, p5

    goto :goto_c

    :cond_e
    and-int v21, v0, v21

    move/from16 v11, p5

    if-nez v21, :cond_10

    invoke-interface {v8, v11}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v22

    if-eqz v22, :cond_f

    const/high16 v22, 0x20000

    goto :goto_b

    :cond_f
    const/high16 v22, 0x10000

    :goto_b
    or-int v5, v5, v22

    :cond_10
    :goto_c
    const/high16 v22, 0x180000

    and-int v22, v0, v22

    if-nez v22, :cond_12

    and-int/lit8 v22, v3, 0x40

    move-object/from16 v14, p6

    if-nez v22, :cond_11

    invoke-interface {v8, v14}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_11

    const/high16 v23, 0x100000

    goto :goto_d

    :cond_11
    const/high16 v23, 0x80000

    :goto_d
    or-int v5, v5, v23

    goto :goto_e

    :cond_12
    move-object/from16 v14, p6

    :goto_e
    const/high16 v23, 0xc00000

    and-int v23, v0, v23

    if-nez v23, :cond_15

    and-int/lit16 v10, v3, 0x80

    if-nez v10, :cond_13

    move v10, v5

    move-wide/from16 v4, p7

    invoke-interface {v8, v4, v5}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v25

    if-eqz v25, :cond_14

    const/high16 v25, 0x800000

    goto :goto_f

    :cond_13
    move v10, v5

    move-wide/from16 v4, p7

    :cond_14
    const/high16 v25, 0x400000

    :goto_f
    or-int v10, v10, v25

    goto :goto_10

    :cond_15
    move v10, v5

    move-wide/from16 v4, p7

    :goto_10
    const/high16 v25, 0x6000000

    and-int v25, v0, v25

    if-nez v25, :cond_18

    and-int/lit16 v15, v3, 0x100

    if-nez v15, :cond_16

    move v15, v7

    move-wide/from16 v6, p9

    invoke-interface {v8, v6, v7}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v26

    if-eqz v26, :cond_17

    const/high16 v26, 0x4000000

    goto :goto_11

    :cond_16
    move v15, v7

    :cond_17
    const/high16 v26, 0x2000000

    :goto_11
    or-int v10, v10, v26

    goto :goto_12

    :cond_18
    move v15, v7

    :goto_12
    const/high16 v26, 0x30000000

    and-int v26, v0, v26

    if-nez v26, :cond_1a

    and-int/lit16 v0, v3, 0x200

    if-nez v0, :cond_19

    move/from16 v0, p11

    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v26

    if-eqz v26, :cond_19

    const/high16 v26, 0x20000000

    goto :goto_13

    :cond_19
    const/high16 v26, 0x10000000

    :goto_13
    or-int v10, v10, v26

    :cond_1a
    and-int/lit16 v6, v3, 0x400

    if-eqz v6, :cond_1b

    or-int/lit8 v7, v2, 0x6

    move/from16 v18, v7

    goto :goto_15

    :cond_1b
    and-int/lit8 v7, v2, 0x6

    if-nez v7, :cond_1d

    move/from16 v7, p12

    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->changed(F)Z

    move-result v26

    if-eqz v26, :cond_1c

    const/16 v18, 0x4

    goto :goto_14

    :cond_1c
    const/16 v18, 0x2

    :goto_14
    or-int v18, v2, v18

    goto :goto_15

    :cond_1d
    move/from16 v18, v2

    :goto_15
    move/from16 v26, v6

    and-int/lit16 v6, v3, 0x800

    if-eqz v6, :cond_1e

    or-int/lit8 v18, v18, 0x30

    goto :goto_17

    :cond_1e
    and-int/lit8 v27, v2, 0x30

    if-nez v27, :cond_20

    move/from16 v27, v6

    move-object/from16 v6, p13

    invoke-interface {v8, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v28

    if-eqz v28, :cond_1f

    const/16 v19, 0x20

    goto :goto_16

    :cond_1f
    const/16 v19, 0x10

    :goto_16
    or-int v18, v18, v19

    goto :goto_18

    :cond_20
    :goto_17
    move/from16 v27, v6

    :goto_18
    and-int/lit16 v0, v2, 0x180

    if-nez v0, :cond_22

    and-int/lit16 v0, v3, 0x1000

    if-nez v0, :cond_21

    move-object/from16 v0, p14

    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_21

    const/16 v19, 0x100

    goto :goto_19

    :cond_21
    const/16 v19, 0x80

    :goto_19
    or-int v18, v18, v19

    :cond_22
    and-int/lit16 v0, v2, 0xc00

    if-nez v0, :cond_24

    move-object/from16 v0, p15

    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_23

    const/16 v17, 0x800

    :cond_23
    or-int v18, v18, v17

    :cond_24
    move/from16 v6, v18

    const v17, 0x12492493

    and-int v0, v10, v17

    const v2, 0x12492492

    if-ne v0, v2, :cond_25

    and-int/lit16 v0, v6, 0x493

    const/16 v2, 0x492

    if-ne v0, v2, :cond_25

    const/4 v0, 0x0

    goto :goto_1a

    :cond_25
    const/4 v0, 0x1

    :goto_1a
    and-int/lit8 v2, v10, 0x1

    invoke-interface {v8, v0, v2}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->startDefaults()V

    const-string v0, "190@8652L47,191@8736L2,194@8870L13,195@8933L14,196@8975L31"

    invoke-static {v8, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p17, 0x1

    const/16 v17, 0x0

    const-string v2, "CC(remember):BottomSheet.kt#9igjgp"

    const/4 v7, 0x6

    if-eqz v0, :cond_2d

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getDefaultsInvalid()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 188
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    and-int/lit8 v0, v3, 0x4

    if-eqz v0, :cond_26

    and-int/lit16 v10, v10, -0x381

    :cond_26
    and-int/lit8 v0, v3, 0x10

    if-eqz v0, :cond_27

    const v0, -0xe001

    and-int/2addr v10, v0

    :cond_27
    and-int/lit8 v0, v3, 0x40

    if-eqz v0, :cond_28

    const v0, -0x380001

    and-int/2addr v10, v0

    :cond_28
    and-int/lit16 v0, v3, 0x80

    if-eqz v0, :cond_29

    const v0, -0x1c00001

    and-int/2addr v10, v0

    :cond_29
    and-int/lit16 v0, v3, 0x100

    if-eqz v0, :cond_2a

    const v0, -0xe000001

    and-int/2addr v10, v0

    :cond_2a
    and-int/lit16 v0, v3, 0x200

    if-eqz v0, :cond_2b

    const v0, -0x70000001

    and-int/2addr v10, v0

    :cond_2b
    and-int/lit16 v0, v3, 0x1000

    if-eqz v0, :cond_2c

    and-int/lit16 v6, v6, -0x381

    :cond_2c
    move-object/from16 v7, p3

    move-wide/from16 v15, p9

    move/from16 p10, p11

    move/from16 v19, p12

    move-object/from16 v20, p13

    move v0, v10

    move v10, v6

    :goto_1b
    move-object/from16 v6, p14

    goto/16 :goto_24

    :cond_2d
    if-eqz v15, :cond_2e

    .line 190
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    move-object v12, v0

    :cond_2e
    and-int/lit8 v0, v3, 0x4

    if-eqz v0, :cond_2f

    .line 191
    sget-object v5, Landroidx/compose/material3/SheetValue;->Hidden:Landroidx/compose/material3/SheetValue;

    const/4 v9, 0x6

    move v0, v10

    const/4 v10, 0x6

    move v4, v6

    const/4 v6, 0x0

    move v13, v7

    const/4 v7, 0x0

    move v15, v0

    const/16 v18, 0x1

    invoke-static/range {v5 .. v10}, Landroidx/compose/material3/SheetDefaultsKt;->rememberBottomSheetState(Landroidx/compose/material3/SheetValue;Ljava/util/Set;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)Landroidx/compose/material3/SheetState;

    move-result-object v5

    and-int/lit16 v10, v15, -0x381

    move v6, v13

    move-object v13, v5

    move/from16 v5, v18

    goto :goto_1c

    :cond_2f
    move v4, v6

    move v6, v7

    const/4 v5, 0x1

    :goto_1c
    if-eqz v16, :cond_31

    const v7, 0x6aed82e9

    .line 192
    invoke-static {v8, v7, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 553
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .line 554
    sget-object v9, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v9}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v9

    if-ne v7, v9, :cond_30

    .line 192
    new-instance v7, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda3;

    invoke-direct {v7}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda3;-><init>()V

    .line 556
    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 192
    :cond_30
    check-cast v7, Lkotlin/jvm/functions/Function0;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    goto :goto_1d

    :cond_31
    move-object/from16 v7, p3

    :goto_1d
    and-int/lit8 v9, v3, 0x10

    if-eqz v9, :cond_32

    .line 193
    sget-object v9, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    invoke-virtual {v9}, Landroidx/compose/material3/BottomSheetDefaults;->getSheetMaxWidth-D9Ej5fM()F

    move-result v9

    const v15, -0xe001

    and-int/2addr v10, v15

    goto :goto_1e

    :cond_32
    move/from16 v9, p4

    :goto_1e
    if-eqz v20, :cond_33

    move v11, v5

    :cond_33
    and-int/lit8 v15, v3, 0x40

    if-eqz v15, :cond_34

    .line 195
    sget-object v14, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    invoke-virtual {v14, v8, v6}, Landroidx/compose/material3/BottomSheetDefaults;->getExpandedShape(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v14

    const v15, -0x380001

    and-int/2addr v10, v15

    :cond_34
    and-int/lit16 v15, v3, 0x80

    if-eqz v15, :cond_35

    .line 196
    sget-object v15, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    invoke-virtual {v15, v8, v6}, Landroidx/compose/material3/BottomSheetDefaults;->getContainerColor(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v15

    const v18, -0x1c00001

    and-int v10, v10, v18

    move-wide v5, v15

    goto :goto_1f

    :cond_35
    move-wide/from16 v5, p7

    :goto_1f
    and-int/lit16 v15, v3, 0x100

    if-eqz v15, :cond_36

    shr-int/lit8 v15, v10, 0x15

    and-int/lit8 v15, v15, 0xe

    .line 197
    invoke-static {v5, v6, v8, v15}, Landroidx/compose/material3/ColorSchemeKt;->contentColorFor-ek8zF_U(JLandroidx/compose/runtime/Composer;I)J

    move-result-wide v15

    const v19, -0xe000001

    and-int v10, v10, v19

    goto :goto_20

    :cond_36
    move-wide/from16 v15, p9

    :goto_20
    and-int/lit16 v0, v3, 0x200

    if-eqz v0, :cond_37

    .line 198
    sget-object v0, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    invoke-virtual {v0}, Landroidx/compose/material3/BottomSheetDefaults;->getElevation-D9Ej5fM()F

    move-result v0

    const v19, -0x70000001

    and-int v10, v10, v19

    goto :goto_21

    :cond_37
    move/from16 v0, p11

    :goto_21
    if-eqz v26, :cond_38

    .line 559
    invoke-static/range {v17 .. v17}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v19

    goto :goto_22

    :cond_38
    move/from16 v19, p12

    :goto_22
    if-eqz v27, :cond_39

    sget-object v20, Landroidx/compose/material3/ComposableSingletons$BottomSheetKt;->INSTANCE:Landroidx/compose/material3/ComposableSingletons$BottomSheetKt;

    invoke-virtual/range {v20 .. v20}, Landroidx/compose/material3/ComposableSingletons$BottomSheetKt;->getLambda$412247037$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function2;

    move-result-object v20

    goto :goto_23

    :cond_39
    move-object/from16 v20, p13

    :goto_23
    move/from16 p2, v0

    and-int/lit16 v0, v3, 0x1000

    if-eqz v0, :cond_3a

    .line 201
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda4;-><init>()V

    and-int/lit16 v4, v4, -0x381

    move-wide/from16 v34, v5

    move-object v6, v0

    move v0, v10

    move v10, v4

    move-wide/from16 v4, v34

    move/from16 p10, p2

    goto :goto_24

    :cond_3a
    move/from16 p10, p2

    move v0, v10

    move v10, v4

    move-wide v4, v5

    goto/16 :goto_1b

    .line 188
    :goto_24
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->endDefaults()V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v23

    if-eqz v23, :cond_3b

    const-string v3, "androidx.compose.material3.BottomSheetImpl (BottomSheet.kt:204)"

    move-wide/from16 p11, v4

    const v4, -0x2e81c039

    invoke-static {v4, v0, v10, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    goto :goto_25

    :cond_3b
    move-wide/from16 p11, v4

    .line 206
    :goto_25
    sget-object v3, Landroidx/compose/material3/internal/Strings;->Companion:Landroidx/compose/material3/internal/Strings$Companion;

    .line 560
    sget v3, Landroidx/compose/material3/R$string;->m3c_bottom_sheet_pane_title:I

    invoke-static {v3}, Landroidx/compose/material3/internal/Strings;->constructor-impl(I)I

    move-result v3

    const/4 v4, 0x0

    .line 206
    invoke-static {v3, v8, v4}, Landroidx/compose/material3/internal/Strings_androidKt;->getString-2EP1pXo(ILandroidx/compose/runtime/Composer;I)Ljava/lang/String;

    move-result-object v3

    .line 207
    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalViewConfiguration()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v4

    check-cast v4, Landroidx/compose/runtime/CompositionLocal;

    const v5, 0x789c5f52

    move-object/from16 p8, v6

    const-string v6, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    .line 561
    invoke-static {v8, v5, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v8, v4}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 207
    check-cast v4, Landroidx/compose/ui/platform/ViewConfiguration;

    .line 208
    sget-object v5, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    const/4 v6, 0x6

    invoke-virtual {v5, v8, v6}, Landroidx/compose/material3/MaterialTheme;->getMotionScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/MotionScheme;

    move-result-object v5

    invoke-interface {v5}, Landroidx/compose/material3/MotionScheme;->defaultSpatialSpec()Landroidx/compose/animation/core/FiniteAnimationSpec;

    move-result-object v5

    .line 209
    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalDensity()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v6

    check-cast v6, Landroidx/compose/runtime/CompositionLocal;

    move-object/from16 p1, v5

    const v5, 0x789c5f52

    move-object/from16 p9, v7

    const-string v7, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    .line 562
    invoke-static {v8, v5, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v8, v6}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 209
    check-cast v5, Landroidx/compose/ui/unit/Density;

    .line 212
    sget-object v6, Landroidx/compose/foundation/gestures/AnchoredDraggableDefaults;->INSTANCE:Landroidx/compose/foundation/gestures/AnchoredDraggableDefaults;

    .line 213
    invoke-virtual {v13}, Landroidx/compose/material3/SheetState;->getAnchoredDraggableState$androidx_compose_material3_material3()Landroidx/compose/foundation/gestures/AnchoredDraggableState;

    move-result-object v7

    move-object/from16 p2, v6

    const v6, 0x6aee05d2

    .line 214
    invoke-static {v8, v6, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit16 v6, v0, 0x380

    xor-int/lit16 v6, v6, 0x180

    move-object/from16 p3, v7

    const/16 v7, 0x100

    if-le v6, v7, :cond_3c

    invoke-interface {v8, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_3c

    move/from16 v23, v10

    goto :goto_26

    :cond_3c
    move/from16 v23, v10

    and-int/lit16 v10, v0, 0x180

    if-ne v10, v7, :cond_3d

    :goto_26
    const/4 v7, 0x1

    goto :goto_27

    :cond_3d
    const/4 v7, 0x0

    .line 563
    :goto_27
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v10

    if-nez v7, :cond_3e

    .line 564
    sget-object v7, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v7}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    if-ne v10, v7, :cond_3f

    .line 214
    :cond_3e
    new-instance v10, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda5;

    invoke-direct {v10, v13}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda5;-><init>(Landroidx/compose/material3/SheetState;)V

    .line 566
    invoke-interface {v8, v10}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 214
    :cond_3f
    check-cast v10, Lkotlin/jvm/functions/Function1;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 215
    move-object/from16 v7, p1

    check-cast v7, Landroidx/compose/animation/core/AnimationSpec;

    const/16 v24, 0xc00

    const/16 v26, 0x0

    move-object/from16 p1, p2

    move-object/from16 p2, p3

    move-object/from16 p4, v7

    move-object/from16 p5, v8

    move-object/from16 p3, v10

    move/from16 p6, v24

    move/from16 p7, v26

    .line 212
    invoke-virtual/range {p1 .. p7}, Landroidx/compose/foundation/gestures/AnchoredDraggableDefaults;->flingBehavior(Landroidx/compose/foundation/gestures/AnchoredDraggableState;Lkotlin/jvm/functions/Function1;Landroidx/compose/animation/core/AnimationSpec;Landroidx/compose/runtime/Composer;II)Landroidx/compose/foundation/gestures/TargetedFlingBehavior;

    move-result-object v7

    const v10, 0x6aee20f4

    .line 219
    invoke-static {v8, v10, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v10

    move-object/from16 p6, v7

    const/16 v7, 0x100

    if-le v6, v7, :cond_40

    invoke-interface {v8, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_40

    move/from16 p1, v10

    goto :goto_28

    :cond_40
    move/from16 p1, v10

    and-int/lit16 v10, v0, 0x180

    if-ne v10, v7, :cond_41

    :goto_28
    const/4 v7, 0x1

    goto :goto_29

    :cond_41
    const/4 v7, 0x0

    :goto_29
    or-int v10, p1, v7

    invoke-interface {v8, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v10, v7

    invoke-interface {v8, v5}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v10, v7

    .line 569
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    if-nez v10, :cond_42

    .line 570
    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-eq v7, v10, :cond_42

    move-object/from16 v4, p9

    goto :goto_2a

    .line 220
    :cond_42
    new-instance v7, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$modalBottomSheetFlingBehavior$1$1;

    move-object/from16 p7, p9

    move-object/from16 p3, v4

    move-object/from16 p5, v5

    move-object/from16 p2, v7

    move-object/from16 p4, v13

    invoke-direct/range {p2 .. p7}, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$modalBottomSheetFlingBehavior$1$1;-><init>(Landroidx/compose/ui/platform/ViewConfiguration;Landroidx/compose/material3/SheetState;Landroidx/compose/ui/unit/Density;Landroidx/compose/foundation/gestures/TargetedFlingBehavior;Lkotlin/jvm/functions/Function0;)V

    move-object/from16 v4, p7

    .line 572
    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 219
    :goto_2a
    check-cast v7, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$modalBottomSheetFlingBehavior$1$1;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v5, 0x2e20b340

    .line 262
    const-string v10, "CC(rememberCoroutineScope)N(getContext)763@35102L68:Effects.kt#9igjgp"

    .line 575
    invoke-static {v8, v5, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const v5, 0x28c0fdc4

    .line 580
    const-string v10, "CC(remember):Effects.kt#9igjgp"

    .line 581
    invoke-static {v8, v5, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 582
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    .line 583
    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v5, v10, :cond_43

    .line 585
    sget-object v5, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    .line 581
    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v5, v8}, Landroidx/compose/runtime/EffectsKt;->createCompositionCoroutineScope(Lkotlin/coroutines/CoroutineContext;Landroidx/compose/runtime/Composer;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    .line 586
    invoke-interface {v8, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 581
    :cond_43
    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 575
    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v10, 0x6aef3568

    .line 263
    invoke-static {v8, v10, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/16 v10, 0x100

    if-le v6, v10, :cond_44

    invoke-interface {v8, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_44

    move-object/from16 p1, v7

    goto :goto_2b

    :cond_44
    move-object/from16 p1, v7

    and-int/lit16 v7, v0, 0x180

    if-ne v7, v10, :cond_45

    :goto_2b
    const/4 v7, 0x1

    goto :goto_2c

    :cond_45
    const/4 v7, 0x0

    :goto_2c
    invoke-interface {v8, v5}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v7, v10

    and-int/lit16 v10, v0, 0x1c00

    move/from16 p2, v7

    const/16 v7, 0x800

    if-ne v10, v7, :cond_46

    const/4 v7, 0x1

    goto :goto_2d

    :cond_46
    const/4 v7, 0x0

    :goto_2d
    or-int v7, p2, v7

    .line 589
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v10

    if-nez v7, :cond_47

    .line 590
    sget-object v7, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v7}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    if-ne v10, v7, :cond_48

    .line 263
    :cond_47
    new-instance v10, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda6;

    invoke-direct {v10, v13, v5, v4}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda6;-><init>(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function0;)V

    .line 592
    invoke-interface {v8, v10}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 263
    :cond_48
    check-cast v10, Lkotlin/jvm/functions/Function0;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/4 v7, 0x0

    move-object/from16 v22, v4

    move-object/from16 p7, v5

    move-object/from16 p6, v10

    move/from16 v4, v17

    const/4 v5, 0x1

    .line 278
    invoke-static {v12, v4, v9, v5, v7}, Landroidx/compose/foundation/layout/SizeKt;->widthIn-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v10

    .line 279
    invoke-static {v10, v4, v5, v7}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    if-eqz v11, :cond_4e

    const v5, 0x6aef764a

    .line 282
    invoke-interface {v8, v5}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v5, "282@12759L383"

    invoke-static {v8, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v5, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v5, Landroidx/compose/ui/Modifier;

    const v10, 0x6aef7b46

    .line 283
    invoke-static {v8, v10, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/16 v10, 0x100

    if-le v6, v10, :cond_49

    invoke-interface {v8, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_4a

    :cond_49
    and-int/lit16 v7, v0, 0x180

    if-ne v7, v10, :cond_4b

    :cond_4a
    const/4 v7, 0x1

    goto :goto_2e

    :cond_4b
    const/4 v7, 0x0

    .line 595
    :goto_2e
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v10

    if-nez v7, :cond_4c

    .line 596
    sget-object v7, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v7}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    if-ne v10, v7, :cond_4d

    .line 286
    :cond_4c
    sget-object v7, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    .line 287
    move-object/from16 v10, p1

    check-cast v10, Landroidx/compose/foundation/gestures/FlingBehavior;

    .line 284
    invoke-static {v13, v7, v10}, Landroidx/compose/material3/SheetDefaultsKt;->ConsumeSwipeWithinBottomSheetBoundsNestedScrollConnection(Landroidx/compose/material3/SheetState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/foundation/gestures/FlingBehavior;)Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;

    move-result-object v10

    .line 598
    invoke-interface {v8, v10}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 283
    :cond_4d
    check-cast v10, Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    move/from16 v17, v9

    const/4 v7, 0x2

    const/4 v9, 0x0

    .line 282
    invoke-static {v5, v10, v9, v7, v9}, Landroidx/compose/ui/input/nestedscroll/NestedScrollModifierKt;->nestedScroll$default(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;Landroidx/compose/ui/input/nestedscroll/NestedScrollDispatcher;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v5

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_2f

    :cond_4e
    move/from16 v17, v9

    const v5, 0x6aefb02f

    .line 291
    invoke-interface {v8, v5}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v5, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v5, Landroidx/compose/ui/Modifier;

    .line 280
    :goto_2f
    invoke-interface {v4, v5}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 293
    invoke-virtual {v13}, Landroidx/compose/material3/SheetState;->getAnchoredDraggableState$androidx_compose_material3_material3()Landroidx/compose/foundation/gestures/AnchoredDraggableState;

    move-result-object v5

    sget-object v7, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    const v9, 0x6aefc4d5

    invoke-static {v8, v9, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/16 v10, 0x100

    if-le v6, v10, :cond_4f

    invoke-interface {v8, v13}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_50

    :cond_4f
    and-int/lit16 v6, v0, 0x180

    if-ne v6, v10, :cond_51

    :cond_50
    const/4 v6, 0x1

    goto :goto_30

    :cond_51
    const/4 v6, 0x0

    .line 601
    :goto_30
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v9

    if-nez v6, :cond_52

    .line 602
    sget-object v6, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v6}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    if-ne v9, v6, :cond_53

    .line 293
    :cond_52
    new-instance v9, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda7;

    invoke-direct {v9, v13}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda7;-><init>(Landroidx/compose/material3/SheetState;)V

    .line 604
    invoke-interface {v8, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 293
    :cond_53
    check-cast v9, Lkotlin/jvm/functions/Function2;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v4, v5, v7, v9}, Landroidx/compose/material3/internal/DraggableAnchorsKt;->draggableAnchors(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/gestures/AnchoredDraggableState;Landroidx/compose/foundation/gestures/Orientation;Lkotlin/jvm/functions/Function2;)Landroidx/compose/ui/Modifier;

    move-result-object v24

    .line 330
    invoke-virtual {v13}, Landroidx/compose/material3/SheetState;->getAnchoredDraggableState$androidx_compose_material3_material3()Landroidx/compose/foundation/gestures/AnchoredDraggableState;

    move-result-object v25

    .line 331
    sget-object v26, Landroidx/compose/foundation/gestures/Orientation;->Vertical:Landroidx/compose/foundation/gestures/Orientation;

    if-eqz v11, :cond_54

    .line 332
    invoke-virtual {v13}, Landroidx/compose/material3/SheetState;->getCurrentValue()Landroidx/compose/material3/SheetValue;

    move-result-object v4

    sget-object v5, Landroidx/compose/material3/SheetValue;->Hidden:Landroidx/compose/material3/SheetValue;

    if-eq v4, v5, :cond_54

    const/16 v27, 0x1

    goto :goto_31

    :cond_54
    const/16 v27, 0x0

    .line 333
    :goto_31
    move-object/from16 v30, p1

    check-cast v30, Landroidx/compose/foundation/gestures/FlingBehavior;

    const/16 v31, 0x18

    const/16 v32, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    .line 329
    invoke-static/range {v24 .. v32}, Landroidx/compose/foundation/gestures/AnchoredDraggableKt;->anchoredDraggable$default(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/gestures/AnchoredDraggableState;Landroidx/compose/foundation/gestures/Orientation;ZLandroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/OverscrollEffect;Landroidx/compose/foundation/gestures/FlingBehavior;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    const v5, 0x6af0bb37

    .line 335
    invoke-static {v8, v5, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v8, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    .line 607
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_55

    .line 608
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v5, v2, :cond_56

    .line 335
    :cond_55
    new-instance v5, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda8;

    invoke-direct {v5, v3}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;)V

    .line 610
    invoke-interface {v8, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 335
    :cond_56
    check-cast v5, Lkotlin/jvm/functions/Function1;

    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v9, 0x0

    invoke-static {v4, v2, v5, v3, v9}, Landroidx/compose/ui/semantics/SemanticsModifierKt;->semantics$default(Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 339
    invoke-static {v2, v13, v1}, Landroidx/compose/material3/BottomSheetKt;->sheetPredictiveBackScaling(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 344
    invoke-static {v2, v13}, Landroidx/compose/material3/SheetDefaultsKt;->verticalScaleUp(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .line 350
    new-instance v4, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda9;

    move-object/from16 p2, p8

    move-object/from16 p9, p15

    move/from16 p3, v1

    move-object/from16 p1, v4

    move/from16 p8, v11

    move-object/from16 p4, v13

    move-object/from16 p5, v20

    invoke-direct/range {p1 .. p9}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda9;-><init>(Lkotlin/jvm/functions/Function2;FLandroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;ZLkotlin/jvm/functions/Function3;)V

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    const/16 v5, 0x36

    const v6, 0x5867c98c

    invoke-static {v6, v3, v1, v8, v5}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function2;

    shr-int/lit8 v0, v0, 0xf

    and-int/lit8 v3, v0, 0x70

    const/high16 v5, 0xc00000

    or-int/2addr v3, v5

    and-int/lit16 v5, v0, 0x380

    or-int/2addr v3, v5

    and-int/lit16 v5, v0, 0x1c00

    or-int/2addr v3, v5

    const v5, 0xe000

    and-int/2addr v0, v5

    or-int/2addr v3, v0

    shl-int/lit8 v10, v23, 0xf

    const/high16 v0, 0x70000

    and-int/2addr v10, v0

    or-int/2addr v3, v10

    const/16 v0, 0x40

    const/4 v5, 0x0

    move/from16 p7, p10

    move-wide/from16 p3, p11

    move/from16 p13, v0

    move-object/from16 p10, v1

    move-object/from16 p1, v2

    move/from16 p12, v3

    move-object/from16 p9, v5

    move-object/from16 p11, v8

    move-object/from16 p2, v14

    move-wide/from16 p5, v15

    move/from16 p8, v19

    .line 275
    invoke-static/range {p1 .. p13}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    move-wide/from16 v5, p3

    move/from16 v0, p7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_57
    move-object v2, v12

    move-object v3, v13

    move-object v7, v14

    move/from16 v13, v19

    move-object/from16 v14, v20

    move v12, v0

    move-object v0, v8

    move-wide v8, v5

    move v6, v11

    move-wide v10, v15

    move/from16 v5, v17

    move-object v15, v4

    move-object/from16 v4, v22

    goto :goto_32

    .line 188
    :cond_58
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v15, p14

    move-object v0, v8

    move v6, v11

    move-object v2, v12

    move-object v3, v13

    move-object v7, v14

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v14, p13

    .line 406
    :goto_32
    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object v0

    if-eqz v0, :cond_59

    move-object v1, v0

    new-instance v0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda10;

    move-object/from16 v16, p15

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    move-object/from16 v33, v1

    move/from16 v1, p0

    invoke-direct/range {v0 .. v19}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda10;-><init>(FLandroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZLandroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;III)V

    move-object/from16 v1, v33

    invoke-interface {v1, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_59
    return-void
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$0$0()Lkotlin/Unit;
    .locals 1

    .line 192
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final BottomSheetImpl_l84tTqM$lambda$1(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;
    .locals 3

    const v0, 0x7ca40192

    .line 202
    invoke-interface {p0, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "C201@9266L20:BottomSheet.kt#uh7d8r"

    invoke-static {p0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    const-string v2, "androidx.compose.material3.BottomSheetImpl.<anonymous> (BottomSheet.kt:201)"

    invoke-static {v0, p1, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    sget-object p1, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    const/4 v0, 0x6

    invoke-virtual {p1, p0, v0}, Landroidx/compose/material3/BottomSheetDefaults;->getStandardWindowInsets(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object p1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    return-object p1
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$2$0(Landroidx/compose/material3/SheetState;F)F
    .locals 0

    .line 214
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getPositionalThreshold$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function0;

    move-result-object p0

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$4$0(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 8

    .line 264
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getConfirmValueChange$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    sget-object v1, Landroidx/compose/material3/SheetValue;->Hidden:Landroidx/compose/material3/SheetValue;

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 266
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$animateToDismiss$1$1$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$animateToDismiss$1$1$1;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    .line 267
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p2}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda12;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;)V

    invoke-interface {p1, v0}, Lkotlinx/coroutines/Job;->invokeOnCompletion(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/DisposableHandle;

    .line 273
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$4$0$0(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Ljava/lang/Throwable;)Lkotlin/Unit;
    .locals 0

    .line 268
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->isVisible()Z

    move-result p0

    if-nez p0, :cond_0

    .line 269
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 271
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$6$0(Landroidx/compose/material3/SheetState;Landroidx/compose/ui/unit/IntSize;Landroidx/compose/ui/unit/Constraints;)Lkotlin/Pair;
    .locals 4

    .line 296
    invoke-virtual {p2}, Landroidx/compose/ui/unit/Constraints;->unbox-impl()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result p2

    int-to-float p2, p2

    .line 297
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntSize;->unbox-impl()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int p1, v0

    int-to-float p1, p1

    .line 299
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;

    invoke-direct {v0, p2, p0, p1}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda14;-><init>(FLandroidx/compose/material3/SheetState;F)V

    invoke-static {v0}, Landroidx/compose/foundation/gestures/AnchoredDraggableKt;->DraggableAnchors(Lkotlin/jvm/functions/Function1;)Landroidx/compose/foundation/gestures/DraggableAnchors;

    move-result-object p1

    .line 311
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getTargetValue()Landroidx/compose/material3/SheetValue;

    move-result-object p2

    sget-object v0, Landroidx/compose/material3/BottomSheetKt$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Landroidx/compose/material3/SheetValue;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_6

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2

    const/4 p0, 0x3

    if-ne p2, p0, :cond_1

    .line 324
    sget-object p0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p1, p0}, Landroidx/compose/foundation/gestures/DraggableAnchors;->hasPositionFor(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    goto :goto_0

    :cond_0
    sget-object p0, Landroidx/compose/material3/SheetValue;->Hidden:Landroidx/compose/material3/SheetValue;

    goto :goto_0

    .line 311
    :cond_1
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 315
    :cond_2
    invoke-static {p0, p1}, Landroidx/compose/material3/BottomSheetKt;->shouldPromoteToExpanded(Landroidx/compose/material3/SheetState;Landroidx/compose/foundation/gestures/DraggableAnchors;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    goto :goto_0

    .line 316
    :cond_3
    sget-object p0, Landroidx/compose/material3/SheetValue;->PartiallyExpanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p1, p0}, Landroidx/compose/foundation/gestures/DraggableAnchors;->hasPositionFor(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 317
    sget-object p0, Landroidx/compose/material3/SheetValue;->PartiallyExpanded:Landroidx/compose/material3/SheetValue;

    goto :goto_0

    .line 318
    :cond_4
    sget-object p0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p1, p0}, Landroidx/compose/foundation/gestures/DraggableAnchors;->hasPositionFor(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    sget-object p0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    goto :goto_0

    .line 319
    :cond_5
    sget-object p0, Landroidx/compose/material3/SheetValue;->Hidden:Landroidx/compose/material3/SheetValue;

    goto :goto_0

    .line 312
    :cond_6
    sget-object p0, Landroidx/compose/material3/SheetValue;->Hidden:Landroidx/compose/material3/SheetValue;

    .line 327
    :goto_0
    invoke-static {p1, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$6$0$0(FLandroidx/compose/material3/SheetState;FLandroidx/compose/foundation/gestures/DraggableAnchorsConfig;)Lkotlin/Unit;
    .locals 1

    .line 300
    sget-object v0, Landroidx/compose/material3/SheetValue;->Hidden:Landroidx/compose/material3/SheetValue;

    invoke-virtual {p3, v0, p0}, Landroidx/compose/foundation/gestures/DraggableAnchorsConfig;->at(Ljava/lang/Object;F)V

    .line 301
    invoke-static {p1, p0, p2}, Landroidx/compose/material3/BottomSheetKt;->isPartiallyExpandedAnchorAvailable(Landroidx/compose/material3/SheetState;FF)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    sget-object v0, Landroidx/compose/material3/SheetValue;->PartiallyExpanded:Landroidx/compose/material3/SheetValue;

    .line 303
    invoke-static {p1, p0, p2}, Landroidx/compose/material3/BottomSheetKt;->calculatePartiallyExpandedOffset(Landroidx/compose/material3/SheetState;FF)F

    move-result p1

    .line 302
    invoke-virtual {p3, v0, p1}, Landroidx/compose/foundation/gestures/DraggableAnchorsConfig;->at(Ljava/lang/Object;F)V

    :cond_0
    const/4 p1, 0x0

    cmpg-float v0, p2, p1

    if-eqz v0, :cond_1

    .line 306
    sget-object v0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    sub-float/2addr p0, p2

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-virtual {p3, v0, p0}, Landroidx/compose/foundation/gestures/DraggableAnchorsConfig;->at(Ljava/lang/Object;F)V

    .line 308
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$7$0(Ljava/lang/String;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;
    .locals 0

    .line 336
    invoke-static {p1, p0}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->setPaneTitle(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 337
    invoke-static {p1, p0}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->setTraversalIndex(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;F)V

    .line 338
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final BottomSheetImpl_l84tTqM$lambda$8(Lkotlin/jvm/functions/Function2;FLandroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 21

    move-object/from16 v2, p2

    move-object/from16 v8, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v9, p8

    move/from16 v0, p9

    const-string v1, "C352@16208L21,350@16127L2986:BottomSheet.kt#uh7d8r"

    invoke-static {v9, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v0, 0x3

    const/4 v3, 0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eq v1, v3, :cond_0

    move v1, v10

    goto :goto_0

    :cond_0
    move v1, v11

    :goto_0
    and-int/lit8 v3, v0, 0x1

    invoke-interface {v9, v1, v3}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, -0x1

    const-string v3, "androidx.compose.material3.BottomSheetImpl.<anonymous> (BottomSheet.kt:350)"

    const v4, 0x5867c98c

    invoke-static {v4, v0, v1, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 352
    :cond_1
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v10, v3}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 353
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v3, p0

    invoke-interface {v3, v9, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/foundation/layout/WindowInsets;

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/WindowInsetsPaddingKt;->windowInsetsPadding(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/WindowInsets;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    move/from16 v1, p1

    .line 354
    invoke-static {v0, v1}, Landroidx/compose/material3/BottomSheetKt;->contentPredictiveBackScaling(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 358
    invoke-static {v0, v2}, Landroidx/compose/material3/SheetDefaultsKt;->verticalScaleDown(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const v1, 0x4ff7456f

    .line 351
    const-string v3, "CC(Column)N(modifier,verticalArrangement,horizontalAlignment,content)87@4443L61,88@4509L134:Column.kt#2w3rfo"

    .line 623
    invoke-static {v9, v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 624
    sget-object v1, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v1}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v1

    .line 625
    sget-object v3, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v3

    .line 628
    invoke-static {v1, v3, v9, v11}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v1

    const v3, -0x451e1427

    .line 629
    const-string v4, "CC(Layout)N(content,modifier,measurePolicy)81@3355L27,84@3521L415:Layout.kt#80mrfh"

    .line 633
    invoke-static {v9, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 634
    invoke-static {v9, v11}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHashCode(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    .line 635
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v4

    .line 636
    invoke-static {v9, v0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 638
    sget-object v5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v5

    const v12, -0x20f7d59c

    .line 637
    const-string v13, "CC(ReusableComposeNode)N(factory,update,content)410@16216L9:Composables.kt#9igjgp"

    .line 639
    invoke-static {v9, v12, v13}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 640
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v12

    instance-of v12, v12, Landroidx/compose/runtime/Applier;

    if-nez v12, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 641
    :cond_2
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 642
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v12

    if-eqz v12, :cond_3

    .line 643
    invoke-interface {v9, v5}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 645
    :cond_3
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 647
    :goto_1
    invoke-static {v9}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    .line 648
    sget-object v12, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v12}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v12

    invoke-static {v5, v1, v12}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 649
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v5, v4, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 650
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v3, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v3

    invoke-static {v5, v1, v3}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 651
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getApplyOnDeactivatedNodeAssertion()Lkotlin/jvm/functions/Function1;

    move-result-object v1

    invoke-static {v5, v1}, Landroidx/compose/runtime/Updater;->reconcile-impl(Landroidx/compose/runtime/Composer;Lkotlin/jvm/functions/Function1;)V

    .line 652
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v5, v0, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    const v0, 0x7cc0ae6e

    .line 654
    const-string v1, "C89@4557L9:Column.kt#2w3rfo"

    .line 630
    invoke-static {v9, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    move-object v12, v0

    check-cast v12, Landroidx/compose/foundation/layout/ColumnScope;

    const v0, -0x1a7a01cb

    const-string v1, "C402@19094L9:BottomSheet.kt#uh7d8r"

    .line 360
    invoke-static {v9, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    if-eqz v8, :cond_8

    const v0, -0x1a79aa5e

    invoke-interface {v9, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "360@16663L54,361@16759L48,362@16848L47,365@17009L355,372@17429L1577,363@16912L2155"

    invoke-static {v9, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 361
    sget-object v0, Landroidx/compose/material3/internal/Strings;->Companion:Landroidx/compose/material3/internal/Strings$Companion;

    .line 655
    sget v0, Landroidx/compose/material3/R$string;->m3c_bottom_sheet_collapse_description:I

    invoke-static {v0}, Landroidx/compose/material3/internal/Strings;->constructor-impl(I)I

    move-result v0

    .line 361
    invoke-static {v0, v9, v11}, Landroidx/compose/material3/internal/Strings_androidKt;->getString-2EP1pXo(ILandroidx/compose/runtime/Composer;I)Ljava/lang/String;

    move-result-object v5

    .line 362
    sget-object v0, Landroidx/compose/material3/internal/Strings;->Companion:Landroidx/compose/material3/internal/Strings$Companion;

    .line 656
    sget v0, Landroidx/compose/material3/R$string;->m3c_bottom_sheet_dismiss_description:I

    invoke-static {v0}, Landroidx/compose/material3/internal/Strings;->constructor-impl(I)I

    move-result v0

    .line 362
    invoke-static {v0, v9, v11}, Landroidx/compose/material3/internal/Strings_androidKt;->getString-2EP1pXo(ILandroidx/compose/runtime/Composer;I)Ljava/lang/String;

    move-result-object v3

    .line 363
    sget-object v0, Landroidx/compose/material3/internal/Strings;->Companion:Landroidx/compose/material3/internal/Strings$Companion;

    .line 657
    sget v0, Landroidx/compose/material3/R$string;->m3c_bottom_sheet_expand_description:I

    invoke-static {v0}, Landroidx/compose/material3/internal/Strings;->constructor-impl(I)I

    move-result v0

    .line 363
    invoke-static {v0, v9, v11}, Landroidx/compose/material3/internal/Strings_androidKt;->getString-2EP1pXo(ILandroidx/compose/runtime/Composer;I)Ljava/lang/String;

    move-result-object v4

    .line 366
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object v13, v0

    check-cast v13, Landroidx/compose/ui/Modifier;

    const v0, -0x7477611b

    const-string v1, "CC(remember):BottomSheet.kt#9igjgp"

    invoke-static {v9, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v9, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v0

    invoke-interface {v9, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v0, v14

    invoke-interface {v9, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v0, v14

    .line 658
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v14

    if-nez v0, :cond_4

    .line 659
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v14, v0, :cond_5

    .line 366
    :cond_4
    new-instance v14, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda22;

    invoke-direct {v14, v2, v6, v7}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda22;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;)V

    .line 661
    invoke-interface {v9, v14}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 366
    :cond_5
    move-object/from16 v18, v14

    check-cast v18, Lkotlin/jvm/functions/Function0;

    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/16 v19, 0xf

    const/16 v20, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v13 .. v20}, Landroidx/compose/foundation/ClickableKt;->clickable-oSLSa3U$default(Landroidx/compose/ui/Modifier;ZLjava/lang/String;Landroidx/compose/ui/semantics/Role;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v13

    const v0, -0x747727d5

    .line 373
    invoke-static {v9, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    move/from16 v1, p6

    invoke-interface {v9, v1}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v0

    invoke-interface {v9, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v0, v14

    invoke-interface {v9, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v0, v14

    invoke-interface {v9, v6}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v0, v14

    invoke-interface {v9, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v0, v14

    invoke-interface {v9, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v0, v14

    invoke-interface {v9, v5}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v0, v14

    .line 664
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v14

    if-nez v0, :cond_6

    .line 665
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v14, v0, :cond_7

    .line 373
    :cond_6
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda1;

    invoke-direct/range {v0 .. v7}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda1;-><init>(ZLandroidx/compose/material3/SheetState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;)V

    .line 667
    invoke-interface {v9, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    move-object v14, v0

    .line 373
    :cond_7
    check-cast v14, Lkotlin/jvm/functions/Function1;

    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v13, v10, v14}, Landroidx/compose/ui/semantics/SemanticsModifierKt;->semantics(Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 364
    invoke-static {v0, v8, v9, v11}, Landroidx/compose/material3/SheetDefaultsKt;->DragHandleWithTooltip(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    .line 360
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_2

    :cond_8
    const v0, -0x1a559040

    .line 402
    invoke-interface {v9, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_2
    const/4 v0, 0x6

    .line 403
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v1, p7

    invoke-interface {v1, v12, v9, v0}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 630
    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 670
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 639
    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 633
    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 623
    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 673
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_3

    .line 350
    :cond_9
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 405
    :cond_a
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$8$0$0$0(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;)Lkotlin/Unit;
    .locals 9

    .line 367
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getCurrentValue()Landroidx/compose/material3/SheetValue;

    move-result-object v0

    sget-object v1, Landroidx/compose/material3/BottomSheetKt$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Landroidx/compose/material3/SheetValue;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 370
    new-instance p1, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$6$1$1$1$2;

    invoke-direct {p1, p0, v2}, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$6$1$1$1$2;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/coroutines/Continuation;)V

    move-object v6, p1

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p2

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    .line 368
    :cond_0
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_1
    move-object v0, p2

    .line 369
    new-instance p1, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$6$1$1$1$1;

    invoke-direct {p1, p0, v2}, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$6$1$1$1$1;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/coroutines/Continuation;)V

    move-object v3, p1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 372
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$8$0$1$0(ZLandroidx/compose/material3/SheetState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)Lkotlin/Unit;
    .locals 0

    if-eqz p0, :cond_1

    .line 378
    new-instance p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda0;

    invoke-direct {p0, p5}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-static {p7, p2, p0}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->dismiss(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    .line 382
    invoke-virtual {p1}, Landroidx/compose/material3/SheetState;->getCurrentValue()Landroidx/compose/material3/SheetValue;

    move-result-object p0

    sget-object p2, Landroidx/compose/material3/SheetValue;->PartiallyExpanded:Landroidx/compose/material3/SheetValue;

    if-ne p0, p2, :cond_0

    .line 383
    new-instance p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda11;

    invoke-direct {p0, p1, p6, p1}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda11;-><init>(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/material3/SheetState;)V

    invoke-static {p7, p3, p0}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->expand(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    .line 389
    :cond_0
    invoke-virtual {p1}, Landroidx/compose/material3/SheetState;->getHasPartiallyExpandedState()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 390
    new-instance p0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda15;

    invoke-direct {p0, p1, p6}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda15;-><init>(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;)V

    invoke-static {p7, p4, p0}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->collapse(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    .line 399
    :cond_1
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$8$0$1$0$0$0(Lkotlin/jvm/functions/Function0;)Z
    .locals 0

    .line 379
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$8$0$1$0$0$1(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/material3/SheetState;)Z
    .locals 7

    .line 384
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getConfirmValueChange$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function1;

    move-result-object p0

    sget-object v0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 385
    new-instance p0, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$6$1$2$1$1$2$1;

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0}, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$6$1$2$1$1$2$1;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/coroutines/Continuation;)V

    move-object v4, p0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static final BottomSheetImpl_l84tTqM$lambda$8$0$1$0$0$2(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;)Z
    .locals 8

    .line 391
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getConfirmValueChange$androidx_compose_material3_material3()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    sget-object v1, Landroidx/compose/material3/SheetValue;->PartiallyExpanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 392
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$6$1$2$1$1$3$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/compose/material3/BottomSheetKt$BottomSheetImpl$6$1$2$1$1$3$1;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static final BottomSheetImpl_l84tTqM$lambda$9(FLandroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZLandroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;IIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 21

    or-int/lit8 v0, p16, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v18

    invoke-static/range {p17 .. p17}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v19

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    move/from16 v20, p18

    move-object/from16 v17, p19

    invoke-static/range {v1 .. v20}, Landroidx/compose/material3/BottomSheetKt;->BottomSheetImpl-l84tTqM(FLandroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZLandroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final BottomSheet_jyqLk6I$lambda$0$0()Lkotlin/Unit;
    .locals 1

    .line 120
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final BottomSheet_jyqLk6I$lambda$1(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;
    .locals 3

    const v0, 0x141779fe

    .line 126
    invoke-interface {p0, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "C125@6174L20:BottomSheet.kt#uh7d8r"

    invoke-static {p0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    const-string v2, "androidx.compose.material3.BottomSheet.<anonymous> (BottomSheet.kt:125)"

    invoke-static {v0, p1, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    sget-object p1, Landroidx/compose/material3/BottomSheetDefaults;->INSTANCE:Landroidx/compose/material3/BottomSheetDefaults;

    const/4 v0, 0x6

    invoke-virtual {p1, p0, v0}, Landroidx/compose/material3/BottomSheetDefaults;->getStandardWindowInsets(Landroidx/compose/runtime/Composer;I)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object p1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    return-object p1
.end method

.method private static final BottomSheet_jyqLk6I$lambda$2$0(Landroidx/compose/material3/SheetState;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/animation/core/FiniteAnimationSpec;Landroidx/compose/animation/core/FiniteAnimationSpec;)Lkotlin/Unit;
    .locals 0

    .line 139
    invoke-virtual {p0, p1}, Landroidx/compose/material3/SheetState;->setShowMotionSpec$androidx_compose_material3_material3(Landroidx/compose/animation/core/FiniteAnimationSpec;)V

    .line 140
    invoke-virtual {p0, p2}, Landroidx/compose/material3/SheetState;->setHideMotionSpec$androidx_compose_material3_material3(Landroidx/compose/animation/core/FiniteAnimationSpec;)V

    .line 141
    check-cast p3, Landroidx/compose/animation/core/AnimationSpec;

    invoke-virtual {p0, p3}, Landroidx/compose/material3/SheetState;->setAnchoredDraggableMotionSpec$androidx_compose_material3_material3(Landroidx/compose/animation/core/AnimationSpec;)V

    .line 142
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final BottomSheet_jyqLk6I$lambda$4$0(Landroidx/compose/material3/SheetState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;)Lkotlin/Unit;
    .locals 16

    move-object/from16 v0, p0

    .line 147
    invoke-virtual {v0}, Landroidx/compose/material3/SheetState;->getCurrentValue()Landroidx/compose/material3/SheetValue;

    move-result-object v1

    sget-object v2, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Landroidx/compose/material3/SheetState;->getHasPartiallyExpandedState()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 148
    new-instance v1, Landroidx/compose/material3/BottomSheetKt$BottomSheet$settleToDismiss$1$1$1;

    invoke-direct {v1, v0, v3}, Landroidx/compose/material3/BottomSheetKt$BottomSheet$settleToDismiss$1$1$1;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v4, p1

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 149
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$BottomSheet$settleToDismiss$1$1$2;

    move-object/from16 v1, p2

    invoke-direct {v0, v1, v3}, Landroidx/compose/material3/BottomSheetKt$BottomSheet$settleToDismiss$1$1$2;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v13, v0

    check-cast v13, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v10, p1

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    .line 152
    :cond_0
    new-instance v1, Landroidx/compose/material3/BottomSheetKt$BottomSheet$settleToDismiss$1$1$3;

    invoke-direct {v1, v0, v3}, Landroidx/compose/material3/BottomSheetKt$BottomSheet$settleToDismiss$1$1$3;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/coroutines/Continuation;)V

    move-object v13, v1

    check-cast v13, Lkotlin/jvm/functions/Function2;

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v10, p1

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    .line 153
    new-instance v2, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda21;

    move-object/from16 v3, p3

    invoke-direct {v2, v0, v3}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda21;-><init>(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;)V

    invoke-interface {v1, v2}, Lkotlinx/coroutines/Job;->invokeOnCompletion(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/DisposableHandle;

    .line 155
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final BottomSheet_jyqLk6I$lambda$4$0$0(Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;Ljava/lang/Throwable;)Lkotlin/Unit;
    .locals 0

    .line 153
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->isVisible()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final BottomSheet_jyqLk6I$lambda$6(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function3;IIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 21

    or-int/lit8 v0, p16, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v18

    invoke-static/range {p17 .. p17}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v19

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-wide/from16 v10, p9

    move-wide/from16 v12, p11

    move/from16 v14, p13

    move/from16 v15, p14

    move-object/from16 v16, p15

    move/from16 v20, p18

    move-object/from16 v17, p19

    invoke-static/range {v1 .. v20}, Landroidx/compose/material3/BottomSheetKt;->BottomSheet-jyqLk6I(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;Lkotlin/jvm/functions/Function0;FZZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJFFLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static final calculatePartiallyExpandedOffset(Landroidx/compose/material3/SheetState;FF)F
    .locals 1

    .line 433
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->isBottomSheetPartiallyExpandedDeterministicEnabled$androidx_compose_material3_material3()Z

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    if-eqz p0, :cond_0

    div-float p0, p1, v0

    .line 437
    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_0

    :cond_0
    div-float p0, p1, v0

    :goto_0
    sub-float/2addr p1, p0

    return p1
.end method

.method public static final calculateSheetPredictiveBackScaleX(Landroidx/compose/ui/graphics/GraphicsLayerScope;F)F
    .locals 4

    .line 463
    invoke-interface {p0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v0

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    .line 615
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 464
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v1, :cond_0

    const/4 v1, 0x0

    cmpg-float v3, v0, v1

    if-eqz v3, :cond_0

    .line 467
    invoke-static {}, Landroidx/compose/material3/BottomSheetKt;->getPredictiveBackMaxScaleXDistance()F

    move-result v3

    invoke-interface {p0, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result p0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v1, p0, p1}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result p0

    div-float/2addr p0, v0

    sub-float/2addr v2, p0

    :cond_0
    return v2
.end method

.method public static final calculateSheetPredictiveBackScaleY(Landroidx/compose/ui/graphics/GraphicsLayerScope;F)F
    .locals 4

    .line 472
    invoke-interface {p0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    .line 618
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 473
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v1, :cond_0

    const/4 v1, 0x0

    cmpg-float v3, v0, v1

    if-eqz v3, :cond_0

    .line 476
    invoke-static {}, Landroidx/compose/material3/BottomSheetKt;->getPredictiveBackMaxScaleYDistance()F

    move-result v3

    invoke-interface {p0, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result p0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v1, p0, p1}, Landroidx/compose/ui/util/MathHelpersKt;->lerp(FFF)F

    move-result p0

    div-float/2addr p0, v0

    sub-float/2addr v2, p0

    :cond_0
    return v2
.end method

.method public static final contentPredictiveBackScaling(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;
    .locals 1

    .line 494
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda2;-><init>(F)V

    invoke-static {p0, v0}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method

.method static final contentPredictiveBackScaling$lambda$0(FLandroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;
    .locals 2

    .line 495
    invoke-static {p1, p0}, Landroidx/compose/material3/BottomSheetKt;->calculateSheetPredictiveBackScaleX(Landroidx/compose/ui/graphics/GraphicsLayerScope;F)F

    move-result v0

    .line 496
    invoke-static {p1, p0}, Landroidx/compose/material3/BottomSheetKt;->calculateSheetPredictiveBackScaleY(Landroidx/compose/ui/graphics/GraphicsLayerScope;F)F

    move-result p0

    const/4 v1, 0x0

    cmpg-float v1, p0, v1

    if-nez v1, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    div-float p0, v0, p0

    .line 497
    :goto_0
    invoke-interface {p1, p0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 498
    invoke-static {}, Landroidx/compose/material3/BottomSheetKt;->getPredictiveBackChildTransformOrigin()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTransformOrigin-__ExYCQ(J)V

    .line 499
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final getPredictiveBackChildTransformOrigin()J
    .locals 2

    const/high16 v0, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    .line 506
    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/TransformOriginKt;->TransformOrigin(FF)J

    move-result-wide v0

    return-wide v0
.end method

.method private static final getPredictiveBackMaxScaleXDistance()F
    .locals 1

    const/high16 v0, 0x42400000    # 48.0f

    .line 619
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    return v0
.end method

.method private static final getPredictiveBackMaxScaleYDistance()F
    .locals 1

    const/high16 v0, 0x41c00000    # 24.0f

    .line 620
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    return v0
.end method

.method public static final isPartiallyExpandedAnchorAvailable(Landroidx/compose/material3/SheetState;FF)Z
    .locals 1

    .line 422
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getSkipPartiallyExpanded$androidx_compose_material3_material3()Z

    move-result v0

    if-nez v0, :cond_1

    .line 423
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->isBottomSheetPartiallyExpandedDeterministicEnabled$androidx_compose_material3_material3()Z

    move-result p0

    if-nez p0, :cond_0

    const/high16 p0, 0x40000000    # 2.0f

    div-float/2addr p1, p0

    cmpl-float p0, p2, p1

    if-lez p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static final sheetPredictiveBackScaling(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/SheetState;F)Landroidx/compose/ui/Modifier;
    .locals 1

    .line 484
    new-instance v0, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda13;

    invoke-direct {v0, p1, p2}, Landroidx/compose/material3/BottomSheetKt$$ExternalSyntheticLambda13;-><init>(Landroidx/compose/material3/SheetState;F)V

    invoke-static {p0, v0}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method

.method static final sheetPredictiveBackScaling$lambda$0(Landroidx/compose/material3/SheetState;FLandroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;
    .locals 4

    .line 485
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getAnchoredDraggableState$androidx_compose_material3_material3()Landroidx/compose/foundation/gestures/AnchoredDraggableState;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/compose/foundation/gestures/AnchoredDraggableState;->getOffset()F

    move-result p0

    .line 486
    invoke-interface {p2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    .line 676
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 487
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-eqz v1, :cond_0

    .line 488
    invoke-static {p2, p1}, Landroidx/compose/material3/BottomSheetKt;->calculateSheetPredictiveBackScaleX(Landroidx/compose/ui/graphics/GraphicsLayerScope;F)F

    move-result v1

    invoke-interface {p2, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 489
    invoke-static {p2, p1}, Landroidx/compose/material3/BottomSheetKt;->calculateSheetPredictiveBackScaleY(Landroidx/compose/ui/graphics/GraphicsLayerScope;F)F

    move-result p1

    invoke-interface {p2, p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    add-float/2addr p0, v0

    div-float/2addr p0, v0

    const/high16 p1, 0x3f000000    # 0.5f

    .line 490
    invoke-static {p1, p0}, Landroidx/compose/ui/graphics/TransformOriginKt;->TransformOrigin(FF)J

    move-result-wide p0

    invoke-interface {p2, p0, p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTransformOrigin-__ExYCQ(J)V

    .line 492
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final shouldPromoteToExpanded(Landroidx/compose/material3/SheetState;Landroidx/compose/foundation/gestures/DraggableAnchors;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/material3/SheetState;",
            "Landroidx/compose/foundation/gestures/DraggableAnchors<",
            "Landroidx/compose/material3/SheetValue;",
            ">;)Z"
        }
    .end annotation

    .line 451
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->isBottomSheetPartiallyExpandedDeterministicEnabled$androidx_compose_material3_material3()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 454
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/material3/SheetState;->getAnchoredDraggableState$androidx_compose_material3_material3()Landroidx/compose/foundation/gestures/AnchoredDraggableState;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/compose/foundation/gestures/AnchoredDraggableState;->getAnchors()Landroidx/compose/foundation/gestures/DraggableAnchors;

    move-result-object p0

    .line 455
    sget-object v0, Landroidx/compose/material3/SheetValue;->PartiallyExpanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p0, v0}, Landroidx/compose/foundation/gestures/DraggableAnchors;->hasPositionFor(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 456
    sget-object v0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p0, v0}, Landroidx/compose/foundation/gestures/DraggableAnchors;->hasPositionFor(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 457
    sget-object v0, Landroidx/compose/material3/SheetValue;->PartiallyExpanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p0, v0}, Landroidx/compose/foundation/gestures/DraggableAnchors;->positionOf(Ljava/lang/Object;)F

    move-result v0

    sget-object v2, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p0, v2}, Landroidx/compose/foundation/gestures/DraggableAnchors;->positionOf(Ljava/lang/Object;)F

    move-result p0

    cmpg-float p0, v0, p0

    if-nez p0, :cond_1

    .line 459
    sget-object p0, Landroidx/compose/material3/SheetValue;->Expanded:Landroidx/compose/material3/SheetValue;

    invoke-interface {p1, p0}, Landroidx/compose/foundation/gestures/DraggableAnchors;->hasPositionFor(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method
