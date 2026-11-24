.class public final Landroidx/compose/material3/ScrollbarKt;
.super Ljava/lang/Object;
.source "Scrollbar.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nScrollbar.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Scrollbar.kt\nandroidx/compose/material3/ScrollbarKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,585:1\n1#2:586\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001a\u0087\u0001\u0010\u0000\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\n2\u0008\u0008\u0003\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0013\u001a\u00020\n2\u0008\u0008\u0002\u0010\u0014\u001a\u00020\nH\u0007\u00a2\u0006\u0004\u0008\u0015\u0010\u0016\u001aw\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00192\u0006\u0010\u0008\u001a\u00020\u00192\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0008\u0008\u0001\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u000c\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\r0\u001b2\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\n2\u0006\u0010\u0014\u001a\u00020\nH\u0000\u00a2\u0006\u0004\u0008\u001c\u0010\u001d\u00a8\u0006\u001e"
    }
    d2 = {
        "nonInteractiveScrollbar",
        "Landroidx/compose/ui/Modifier;",
        "state",
        "Landroidx/compose/foundation/ScrollIndicatorState;",
        "orientation",
        "Landroidx/compose/foundation/gestures/Orientation;",
        "thumbColor",
        "Landroidx/compose/ui/graphics/Color;",
        "trackColor",
        "thickness",
        "Landroidx/compose/ui/unit/Dp;",
        "thumbMinLength",
        "thumbMaxLengthFraction",
        "",
        "isFadeEnabled",
        "",
        "fadeDurationMillis",
        "",
        "fadeDelayMillis",
        "mainAxisTrackInset",
        "crossAxisTrackInset",
        "nonInteractiveScrollbar-TYlY6FY",
        "(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;JJFFFZIIFFLandroidx/compose/runtime/Composer;III)Landroidx/compose/ui/Modifier;",
        "createNonInteractiveScrollbarModifierNode",
        "Landroidx/compose/ui/node/DelegatableNode;",
        "Landroidx/compose/ui/graphics/ColorProducer;",
        "fadeAnimationSpec",
        "Landroidx/compose/animation/core/FiniteAnimationSpec;",
        "createNonInteractiveScrollbarModifierNode-ZphLt-A",
        "(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/graphics/ColorProducer;Landroidx/compose/ui/graphics/ColorProducer;FFFZLandroidx/compose/animation/core/FiniteAnimationSpec;IFF)Landroidx/compose/ui/node/DelegatableNode;",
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
.method public static final createNonInteractiveScrollbarModifierNode-ZphLt-A(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/graphics/ColorProducer;Landroidx/compose/ui/graphics/ColorProducer;FFFZLandroidx/compose/animation/core/FiniteAnimationSpec;IFF)Landroidx/compose/ui/node/DelegatableNode;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/ScrollIndicatorState;",
            "Landroidx/compose/foundation/gestures/Orientation;",
            "Landroidx/compose/ui/graphics/ColorProducer;",
            "Landroidx/compose/ui/graphics/ColorProducer;",
            "FFFZ",
            "Landroidx/compose/animation/core/FiniteAnimationSpec<",
            "Ljava/lang/Float;",
            ">;IFF)",
            "Landroidx/compose/ui/node/DelegatableNode;"
        }
    .end annotation

    .line 376
    new-instance v0, Landroidx/compose/material3/NonInteractiveScrollbarNode;

    const/4 v13, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    invoke-direct/range {v0 .. v13}, Landroidx/compose/material3/NonInteractiveScrollbarNode;-><init>(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;Landroidx/compose/ui/graphics/ColorProducer;Landroidx/compose/ui/graphics/ColorProducer;FFFZLandroidx/compose/animation/core/FiniteAnimationSpec;IFFLkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v0, Landroidx/compose/ui/node/DelegatableNode;

    return-object v0
.end method

.method public static final nonInteractiveScrollbar-TYlY6FY(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;JJFFFZIIFFLandroidx/compose/runtime/Composer;III)Landroidx/compose/ui/Modifier;
    .locals 22

    move-object/from16 v0, p15

    move/from16 v1, p18

    const-string v2, "C(nonInteractiveScrollbar)N(state,orientation,thumbColor:c#ui.graphics.Color,trackColor:c#ui.graphics.Color,thickness:c#ui.unit.Dp,thumbMinLength:c#ui.unit.Dp,thumbMaxLengthFraction,isFadeEnabled,fadeDurationMillis,fadeDelayMillis,mainAxisTrackInset:c#ui.unit.Dp,crossAxisTrackInset:c#ui.unit.Dp)87@4398L10:Scrollbar.kt#uh7d8r"

    const v3, 0x65350921

    .line 99
    invoke-static {v0, v3, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v2, v1, 0x4

    if-eqz v2, :cond_0

    .line 88
    sget-object v2, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    const/4 v4, 0x6

    invoke-virtual {v2, v0, v4}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->getThumbColor(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v4

    move-wide v9, v4

    goto :goto_0

    :cond_0
    move-wide/from16 v9, p3

    :goto_0
    and-int/lit8 v2, v1, 0x8

    if-eqz v2, :cond_1

    .line 89
    sget-object v2, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v4

    move-wide v11, v4

    goto :goto_1

    :cond_1
    move-wide/from16 v11, p5

    :goto_1
    and-int/lit8 v2, v1, 0x10

    if-eqz v2, :cond_2

    .line 90
    sget-object v2, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    invoke-virtual {v2}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->getThickness-D9Ej5fM()F

    move-result v2

    move v13, v2

    goto :goto_2

    :cond_2
    move/from16 v13, p7

    :goto_2
    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_3

    .line 91
    sget-object v2, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    invoke-virtual {v2}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->getThumbMinLength-D9Ej5fM()F

    move-result v2

    move v14, v2

    goto :goto_3

    :cond_3
    move/from16 v14, p8

    :goto_3
    and-int/lit8 v2, v1, 0x40

    if-eqz v2, :cond_4

    .line 93
    sget-object v2, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    invoke-virtual {v2}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->getThumbMaxLengthFraction()F

    move-result v2

    move v15, v2

    goto :goto_4

    :cond_4
    move/from16 v15, p9

    :goto_4
    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_5

    const/4 v2, 0x1

    move/from16 v16, v2

    goto :goto_5

    :cond_5
    move/from16 v16, p10

    :goto_5
    and-int/lit16 v2, v1, 0x100

    if-eqz v2, :cond_6

    .line 95
    sget-object v2, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    invoke-virtual {v2}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->getThumbFadeDurationMillis()I

    move-result v2

    move/from16 v17, v2

    goto :goto_6

    :cond_6
    move/from16 v17, p11

    :goto_6
    and-int/lit16 v2, v1, 0x200

    if-eqz v2, :cond_7

    .line 96
    sget-object v2, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    invoke-virtual {v2}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->getThumbFadeDelayMillis()I

    move-result v2

    move/from16 v18, v2

    goto :goto_7

    :cond_7
    move/from16 v18, p12

    :goto_7
    and-int/lit16 v2, v1, 0x400

    if-eqz v2, :cond_8

    .line 97
    sget-object v2, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    invoke-virtual {v2}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->getMainAxisTrackInset-D9Ej5fM()F

    move-result v2

    move/from16 v19, v2

    goto :goto_8

    :cond_8
    move/from16 v19, p13

    :goto_8
    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_9

    .line 98
    sget-object v1, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    invoke-virtual {v1}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->getCrossAxisTrackInset-D9Ej5fM()F

    move-result v1

    move/from16 v20, v1

    goto :goto_9

    :cond_9
    move/from16 v20, p14

    :goto_9
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "androidx.compose.material3.nonInteractiveScrollbar (Scrollbar.kt:98)"

    move/from16 v2, p16

    move/from16 v4, p17

    invoke-static {v3, v2, v4, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_a
    const/4 v1, 0x0

    cmpg-float v1, v1, v15

    if-gtz v1, :cond_c

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, v15, v1

    if-gtz v1, :cond_c

    .line 102
    new-instance v6, Landroidx/compose/material3/NonInteractiveScrollbarElement;

    const/16 v21, 0x0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    invoke-direct/range {v6 .. v21}, Landroidx/compose/material3/NonInteractiveScrollbarElement;-><init>(Landroidx/compose/foundation/ScrollIndicatorState;Landroidx/compose/foundation/gestures/Orientation;JJFFFZIIFFLkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v6, Landroidx/compose/ui/Modifier;

    move-object/from16 v1, p0

    .line 101
    invoke-interface {v1, v6}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 99
    :cond_b
    invoke-static {v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object v1

    .line 100
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "thumbMaxLengthFraction must be between 0f and 1f"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
