.class public final Landroidx/compose/material3/TooltipDefaults;
.super Ljava/lang/Object;
.source "Tooltip.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTooltip.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Tooltip.kt\nandroidx/compose/material3/TooltipDefaults\n+ 2 PlainTooltipTokens.kt\nandroidx/compose/material3/tokens/PlainTooltipTokens\n+ 3 RichTooltipTokens.kt\nandroidx/compose/material3/tokens/RichTooltipTokens\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 5 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n+ 6 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 7 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,1472:1\n24#2:1473\n21#2:1474\n27#2:1475\n44#3:1476\n38#3:1477\n53#3:1478\n47#3:1479\n29#3:1480\n1#4:1481\n75#5:1482\n75#5:1489\n75#5:1496\n75#5:1503\n75#5:1504\n1047#6,6:1483\n1047#6,6:1490\n1047#6,6:1497\n1047#6,6:1505\n118#7:1511\n118#7:1512\n118#7:1513\n*S KotlinDebug\n*F\n+ 1 Tooltip.kt\nandroidx/compose/material3/TooltipDefaults\n*L\n517#1:1473\n521#1:1474\n525#1:1475\n529#1:1476\n581#1:1477\n582#1:1478\n583#1:1479\n584#1:1480\n606#1:1482\n645#1:1489\n698#1:1496\n748#1:1503\n749#1:1504\n607#1:1483,6\n646#1:1490,6\n699#1:1497,6\n750#1:1505,6\n532#1:1511\n535#1:1512\n538#1:1513\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u001c\u001a\u00020\u001dJ\u0017\u0010\u001c\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0004\u0008\u001e\u0010\u001fJ\r\u0010 \u001a\u00020!H\u0007\u00a2\u0006\u0002\u0010\"J7\u0010 \u001a\u00020!2\u0008\u0008\u0002\u0010#\u001a\u00020\t2\u0008\u0008\u0002\u0010$\u001a\u00020\t2\u0008\u0008\u0002\u0010%\u001a\u00020\t2\u0008\u0008\u0002\u0010&\u001a\u00020\tH\u0007\u00a2\u0006\u0004\u0008\'\u0010(J\u0019\u0010-\u001a\u00020.2\u0008\u0008\u0002\u0010/\u001a\u00020\u0016H\u0007\u00a2\u0006\u0004\u00080\u00101J\u0019\u00102\u001a\u00020.2\u0008\u0008\u0002\u0010/\u001a\u00020\u0016H\u0007\u00a2\u0006\u0004\u00083\u00101J\u0019\u00104\u001a\u00020.2\u0008\u0008\u0002\u0010/\u001a\u00020\u0016H\u0007\u00a2\u0006\u0004\u00085\u00101J!\u00104\u001a\u00020.2\u0006\u00106\u001a\u0002072\u0008\u0008\u0002\u0010/\u001a\u00020\u0016H\u0007\u00a2\u0006\u0004\u00088\u00109R\u0011\u0010\u0004\u001a\u00020\u00058G\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\t8G\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u000c\u001a\u00020\t8G\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u000e\u001a\u00020\u00058G\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0007R\u0013\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\n\n\u0002\u0010\u0014\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\u0015\u001a\u00020\u0016\u00a2\u0006\n\n\u0002\u0010\u0019\u001a\u0004\u0008\u0017\u0010\u0018R\u0013\u0010\u001a\u001a\u00020\u0016\u00a2\u0006\n\n\u0002\u0010\u0019\u001a\u0004\u0008\u001b\u0010\u0018R\u0018\u0010)\u001a\u00020!*\u00020*8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008+\u0010,R\u0014\u0010:\u001a\u00020\u001dX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008;\u0010<\u00a8\u0006="
    }
    d2 = {
        "Landroidx/compose/material3/TooltipDefaults;",
        "",
        "<init>",
        "()V",
        "plainTooltipContainerShape",
        "Landroidx/compose/ui/graphics/Shape;",
        "getPlainTooltipContainerShape",
        "(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;",
        "plainTooltipContainerColor",
        "Landroidx/compose/ui/graphics/Color;",
        "getPlainTooltipContainerColor",
        "(Landroidx/compose/runtime/Composer;I)J",
        "plainTooltipContentColor",
        "getPlainTooltipContentColor",
        "richTooltipContainerShape",
        "getRichTooltipContainerShape",
        "caretSize",
        "Landroidx/compose/ui/unit/DpSize;",
        "getCaretSize-MYxV2XQ",
        "()J",
        "J",
        "plainTooltipMaxWidth",
        "Landroidx/compose/ui/unit/Dp;",
        "getPlainTooltipMaxWidth-D9Ej5fM",
        "()F",
        "F",
        "richTooltipMaxWidth",
        "getRichTooltipMaxWidth-D9Ej5fM",
        "caretShape",
        "Landroidx/compose/material3/DefaultTooltipCaretShape;",
        "caretShape-EaSLcWc",
        "(J)Landroidx/compose/ui/graphics/Shape;",
        "richTooltipColors",
        "Landroidx/compose/material3/RichTooltipColors;",
        "(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/RichTooltipColors;",
        "containerColor",
        "contentColor",
        "titleContentColor",
        "actionContentColor",
        "richTooltipColors-ro_MJ88",
        "(JJJJLandroidx/compose/runtime/Composer;II)Landroidx/compose/material3/RichTooltipColors;",
        "defaultRichTooltipColors",
        "Landroidx/compose/material3/ColorScheme;",
        "getDefaultRichTooltipColors$androidx_compose_material3_material3",
        "(Landroidx/compose/material3/ColorScheme;)Landroidx/compose/material3/RichTooltipColors;",
        "rememberPlainTooltipPositionProvider",
        "Landroidx/compose/ui/window/PopupPositionProvider;",
        "spacingBetweenTooltipAndAnchor",
        "rememberPlainTooltipPositionProvider-kHDZbjc",
        "(FLandroidx/compose/runtime/Composer;II)Landroidx/compose/ui/window/PopupPositionProvider;",
        "rememberRichTooltipPositionProvider",
        "rememberRichTooltipPositionProvider-kHDZbjc",
        "rememberTooltipPositionProvider",
        "rememberTooltipPositionProvider-kHDZbjc",
        "positioning",
        "Landroidx/compose/material3/TooltipAnchorPosition;",
        "rememberTooltipPositionProvider-Hu5FAss",
        "(IFLandroidx/compose/runtime/Composer;II)Landroidx/compose/ui/window/PopupPositionProvider;",
        "DefaultCaretShape",
        "getDefaultCaretShape$androidx_compose_material3_material3",
        "()Landroidx/compose/material3/DefaultTooltipCaretShape;",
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


# static fields
.field public static final $stable:I

.field private static final DefaultCaretShape:Landroidx/compose/material3/DefaultTooltipCaretShape;

.field public static final INSTANCE:Landroidx/compose/material3/TooltipDefaults;

.field private static final caretSize:J

.field private static final plainTooltipMaxWidth:F

.field private static final richTooltipMaxWidth:F


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Landroidx/compose/material3/TooltipDefaults;

    invoke-direct {v0}, Landroidx/compose/material3/TooltipDefaults;-><init>()V

    sput-object v0, Landroidx/compose/material3/TooltipDefaults;->INSTANCE:Landroidx/compose/material3/TooltipDefaults;

    const/high16 v0, 0x41800000    # 16.0f

    .line 1511
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 532
    invoke-static {v0, v1}, Landroidx/compose/ui/unit/DpKt;->DpSize-YgX7TsA(FF)J

    move-result-wide v0

    sput-wide v0, Landroidx/compose/material3/TooltipDefaults;->caretSize:J

    const/high16 v2, 0x43480000    # 200.0f

    .line 1512
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 535
    sput v2, Landroidx/compose/material3/TooltipDefaults;->plainTooltipMaxWidth:F

    const/high16 v2, 0x43a00000    # 320.0f

    .line 1513
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 538
    sput v2, Landroidx/compose/material3/TooltipDefaults;->richTooltipMaxWidth:F

    .line 755
    new-instance v2, Landroidx/compose/material3/DefaultTooltipCaretShape;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Landroidx/compose/material3/DefaultTooltipCaretShape;-><init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v2, Landroidx/compose/material3/TooltipDefaults;->DefaultCaretShape:Landroidx/compose/material3/DefaultTooltipCaretShape;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 513
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic caretShape-EaSLcWc$default(Landroidx/compose/material3/TooltipDefaults;JILjava/lang/Object;)Landroidx/compose/ui/graphics/Shape;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 548
    sget-wide p1, Landroidx/compose/material3/TooltipDefaults;->caretSize:J

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/compose/material3/TooltipDefaults;->caretShape-EaSLcWc(J)Landroidx/compose/ui/graphics/Shape;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final caretShape()Landroidx/compose/material3/DefaultTooltipCaretShape;
    .locals 0

    .line 541
    sget-object p0, Landroidx/compose/material3/TooltipDefaults;->DefaultCaretShape:Landroidx/compose/material3/DefaultTooltipCaretShape;

    return-object p0
.end method

.method public final caretShape-EaSLcWc(J)Landroidx/compose/ui/graphics/Shape;
    .locals 1

    .line 549
    new-instance p0, Landroidx/compose/material3/DefaultTooltipCaretShape;

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/compose/material3/DefaultTooltipCaretShape;-><init>(JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast p0, Landroidx/compose/ui/graphics/Shape;

    return-object p0
.end method

.method public final getCaretSize-MYxV2XQ()J
    .locals 2

    .line 532
    sget-wide v0, Landroidx/compose/material3/TooltipDefaults;->caretSize:J

    return-wide v0
.end method

.method public final getDefaultCaretShape$androidx_compose_material3_material3()Landroidx/compose/material3/DefaultTooltipCaretShape;
    .locals 0

    .line 755
    sget-object p0, Landroidx/compose/material3/TooltipDefaults;->DefaultCaretShape:Landroidx/compose/material3/DefaultTooltipCaretShape;

    return-object p0
.end method

.method public final getDefaultRichTooltipColors$androidx_compose_material3_material3(Landroidx/compose/material3/ColorScheme;)Landroidx/compose/material3/RichTooltipColors;
    .locals 10

    .line 579
    invoke-virtual {p1}, Landroidx/compose/material3/ColorScheme;->getDefaultRichTooltipColorsCached$androidx_compose_material3_material3()Landroidx/compose/material3/RichTooltipColors;

    move-result-object p0

    if-nez p0, :cond_0

    .line 580
    new-instance v0, Landroidx/compose/material3/RichTooltipColors;

    .line 581
    sget-object p0, Landroidx/compose/material3/tokens/RichTooltipTokens;->INSTANCE:Landroidx/compose/material3/tokens/RichTooltipTokens;

    .line 1477
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainer-NyzneTY()I

    move-result p0

    .line 581
    invoke-static {p1, p0}, Landroidx/compose/material3/ColorSchemeKt;->fromToken-_Htp75A(Landroidx/compose/material3/ColorScheme;I)J

    move-result-wide v1

    .line 582
    sget-object p0, Landroidx/compose/material3/tokens/RichTooltipTokens;->INSTANCE:Landroidx/compose/material3/tokens/RichTooltipTokens;

    .line 1478
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurfaceVariant-NyzneTY()I

    move-result p0

    .line 582
    invoke-static {p1, p0}, Landroidx/compose/material3/ColorSchemeKt;->fromToken-_Htp75A(Landroidx/compose/material3/ColorScheme;I)J

    move-result-wide v3

    .line 583
    sget-object p0, Landroidx/compose/material3/tokens/RichTooltipTokens;->INSTANCE:Landroidx/compose/material3/tokens/RichTooltipTokens;

    .line 1479
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurfaceVariant-NyzneTY()I

    move-result p0

    .line 583
    invoke-static {p1, p0}, Landroidx/compose/material3/ColorSchemeKt;->fromToken-_Htp75A(Landroidx/compose/material3/ColorScheme;I)J

    move-result-wide v5

    .line 584
    sget-object p0, Landroidx/compose/material3/tokens/RichTooltipTokens;->INSTANCE:Landroidx/compose/material3/tokens/RichTooltipTokens;

    .line 1480
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getPrimary-NyzneTY()I

    move-result p0

    .line 584
    invoke-static {p1, p0}, Landroidx/compose/material3/ColorSchemeKt;->fromToken-_Htp75A(Landroidx/compose/material3/ColorScheme;I)J

    move-result-wide v7

    const/4 v9, 0x0

    .line 580
    invoke-direct/range {v0 .. v9}, Landroidx/compose/material3/RichTooltipColors;-><init>(JJJJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 586
    invoke-virtual {p1, v0}, Landroidx/compose/material3/ColorScheme;->setDefaultRichTooltipColorsCached$androidx_compose_material3_material3(Landroidx/compose/material3/RichTooltipColors;)V

    return-object v0

    :cond_0
    return-object p0
.end method

.method public final getPlainTooltipContainerColor(Landroidx/compose/runtime/Composer;I)J
    .locals 2

    const-string p0, "C(<get-plainTooltipContainerColor>)520@21733L5:Tooltip.kt#uh7d8r"

    const v0, 0x61f0517

    .line 521
    invoke-static {p1, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    const-string v1, "androidx.compose.material3.TooltipDefaults.<get-plainTooltipContainerColor> (Tooltip.kt:520)"

    invoke-static {v0, p2, p0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    sget-object p0, Landroidx/compose/material3/tokens/PlainTooltipTokens;->INSTANCE:Landroidx/compose/material3/tokens/PlainTooltipTokens;

    .line 1474
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getInverseSurface-NyzneTY()I

    move-result p0

    const/4 p2, 0x0

    .line 521
    invoke-static {p0, p1, p2}, Landroidx/compose/material3/ColorSchemeKt;->getValue(ILandroidx/compose/runtime/Composer;I)J

    move-result-wide v0

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-static {p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-wide v0
.end method

.method public final getPlainTooltipContainerShape(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;
    .locals 2

    const-string p0, "C(<get-plainTooltipContainerShape>)516@21550L5:Tooltip.kt#uh7d8r"

    const v0, 0x2f46215

    .line 517
    invoke-static {p1, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    const-string v1, "androidx.compose.material3.TooltipDefaults.<get-plainTooltipContainerShape> (Tooltip.kt:516)"

    invoke-static {v0, p2, p0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    sget-object p0, Landroidx/compose/material3/tokens/PlainTooltipTokens;->INSTANCE:Landroidx/compose/material3/tokens/PlainTooltipTokens;

    .line 1473
    sget-object p0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerExtraSmall-9JTCj0c()I

    move-result p0

    const/4 p2, 0x0

    .line 517
    invoke-static {p0, p1, p2}, Landroidx/compose/material3/ShapesKt;->getValue(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object p0

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-static {p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object p0
.end method

.method public final getPlainTooltipContentColor(Landroidx/compose/runtime/Composer;I)J
    .locals 2

    const-string p0, "C(<get-plainTooltipContentColor>)524@21928L5:Tooltip.kt#uh7d8r"

    const v0, -0x76311829

    .line 525
    invoke-static {p1, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    const-string v1, "androidx.compose.material3.TooltipDefaults.<get-plainTooltipContentColor> (Tooltip.kt:524)"

    invoke-static {v0, p2, p0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    sget-object p0, Landroidx/compose/material3/tokens/PlainTooltipTokens;->INSTANCE:Landroidx/compose/material3/tokens/PlainTooltipTokens;

    .line 1475
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getInverseOnSurface-NyzneTY()I

    move-result p0

    const/4 p2, 0x0

    .line 525
    invoke-static {p0, p1, p2}, Landroidx/compose/material3/ColorSchemeKt;->getValue(ILandroidx/compose/runtime/Composer;I)J

    move-result-wide v0

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-static {p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-wide v0
.end method

.method public final getPlainTooltipMaxWidth-D9Ej5fM()F
    .locals 0

    .line 535
    sget p0, Landroidx/compose/material3/TooltipDefaults;->plainTooltipMaxWidth:F

    return p0
.end method

.method public final getRichTooltipContainerShape(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;
    .locals 2

    const-string p0, "C(<get-richTooltipContainerShape>)528@22108L5:Tooltip.kt#uh7d8r"

    const v0, 0x43df5517

    .line 529
    invoke-static {p1, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    const-string v1, "androidx.compose.material3.TooltipDefaults.<get-richTooltipContainerShape> (Tooltip.kt:528)"

    invoke-static {v0, p2, p0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    sget-object p0, Landroidx/compose/material3/tokens/RichTooltipTokens;->INSTANCE:Landroidx/compose/material3/tokens/RichTooltipTokens;

    .line 1476
    sget-object p0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerMedium-9JTCj0c()I

    move-result p0

    const/4 p2, 0x0

    .line 529
    invoke-static {p0, p1, p2}, Landroidx/compose/material3/ShapesKt;->getValue(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/Shape;

    move-result-object p0

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-static {p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object p0
.end method

.method public final getRichTooltipMaxWidth-D9Ej5fM()F
    .locals 0

    .line 538
    sget p0, Landroidx/compose/material3/TooltipDefaults;->richTooltipMaxWidth:F

    return p0
.end method

.method public final rememberPlainTooltipPositionProvider-kHDZbjc(FLandroidx/compose/runtime/Composer;II)Landroidx/compose/ui/window/PopupPositionProvider;
    .locals 1
    .annotation runtime Lkotlin/Deprecated;
        level = .enum Lkotlin/DeprecationLevel;->WARNING:Lkotlin/DeprecationLevel;
        message = "Deprecated in favor of rememberTooltipPositionProvider API."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "rememberTooltipPositionProvider(spacingBetweenTooltipAndAnchor)"
            imports = {}
        .end subannotation
    .end annotation

    const-string p0, "C(rememberPlainTooltipPositionProvider)N(spacingBetweenTooltipAndAnchor:c#ui.unit.Dp)605@25215L7,606@25286L898:Tooltip.kt#uh7d8r"

    const v0, 0x3e752e1d

    .line 604
    invoke-static {p2, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 p4, p4, 0x1

    if-eqz p4, :cond_0

    .line 603
    invoke-static {}, Landroidx/compose/material3/TooltipKt;->getSpacingBetweenTooltipAndAnchor()F

    move-result p1

    :cond_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, -0x1

    const-string p4, "androidx.compose.material3.TooltipDefaults.rememberPlainTooltipPositionProvider (Tooltip.kt:603)"

    invoke-static {v0, p3, p0, p4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 606
    :cond_1
    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalDensity()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/CompositionLocal;

    const p3, 0x789c5f52

    const-string p4, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    .line 1482
    invoke-static {p2, p3, p4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, p0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 606
    check-cast p0, Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result p0

    const p1, 0x75e241ff

    .line 605
    const-string p3, "CC(remember):Tooltip.kt#9igjgp"

    .line 607
    invoke-static {p2, p1, p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, p0}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result p1

    .line 1483
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p3

    if-nez p1, :cond_2

    .line 1484
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne p3, p1, :cond_3

    .line 608
    :cond_2
    new-instance p3, Landroidx/compose/material3/TooltipDefaults$rememberPlainTooltipPositionProvider$1$1;

    invoke-direct {p3, p0}, Landroidx/compose/material3/TooltipDefaults$rememberPlainTooltipPositionProvider$1$1;-><init>(I)V

    .line 1486
    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 607
    :cond_3
    check-cast p3, Landroidx/compose/material3/TooltipDefaults$rememberPlainTooltipPositionProvider$1$1;

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 604
    :cond_4
    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    check-cast p3, Landroidx/compose/ui/window/PopupPositionProvider;

    return-object p3
.end method

.method public final rememberRichTooltipPositionProvider-kHDZbjc(FLandroidx/compose/runtime/Composer;II)Landroidx/compose/ui/window/PopupPositionProvider;
    .locals 1
    .annotation runtime Lkotlin/Deprecated;
        level = .enum Lkotlin/DeprecationLevel;->WARNING:Lkotlin/DeprecationLevel;
        message = "Deprecated in favor of rememberTooltipPositionProvider API."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "rememberTooltipPositionProvider(spacingBetweenTooltipAndAnchor)"
            imports = {}
        .end subannotation
    .end annotation

    const-string p0, "C(rememberRichTooltipPositionProvider)N(spacingBetweenTooltipAndAnchor:c#ui.unit.Dp)644@26953L7,645@27024L1458:Tooltip.kt#uh7d8r"

    const v0, -0x5bb8540b

    .line 643
    invoke-static {p2, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 p4, p4, 0x1

    if-eqz p4, :cond_0

    .line 642
    invoke-static {}, Landroidx/compose/material3/TooltipKt;->getSpacingBetweenTooltipAndAnchor()F

    move-result p1

    :cond_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, -0x1

    const-string p4, "androidx.compose.material3.TooltipDefaults.rememberRichTooltipPositionProvider (Tooltip.kt:642)"

    invoke-static {v0, p3, p0, p4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 645
    :cond_1
    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalDensity()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/CompositionLocal;

    const p3, 0x789c5f52

    const-string p4, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    .line 1489
    invoke-static {p2, p3, p4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, p0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 645
    check-cast p0, Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result p0

    const p1, -0x4ef35419

    .line 644
    const-string p3, "CC(remember):Tooltip.kt#9igjgp"

    .line 646
    invoke-static {p2, p1, p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, p0}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result p1

    .line 1490
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p3

    if-nez p1, :cond_2

    .line 1491
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne p3, p1, :cond_3

    .line 647
    :cond_2
    new-instance p3, Landroidx/compose/material3/TooltipDefaults$rememberRichTooltipPositionProvider$1$1;

    invoke-direct {p3, p0}, Landroidx/compose/material3/TooltipDefaults$rememberRichTooltipPositionProvider$1$1;-><init>(I)V

    .line 1493
    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 646
    :cond_3
    check-cast p3, Landroidx/compose/material3/TooltipDefaults$rememberRichTooltipPositionProvider$1$1;

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 643
    :cond_4
    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    check-cast p3, Landroidx/compose/ui/window/PopupPositionProvider;

    return-object p3
.end method

.method public final rememberTooltipPositionProvider-Hu5FAss(IFLandroidx/compose/runtime/Composer;II)Landroidx/compose/ui/window/PopupPositionProvider;
    .locals 7

    const-string p0, "C(rememberTooltipPositionProvider)N(positioning:c#material3.TooltipAnchorPosition,spacingBetweenTooltipAndAnchor:c#ui.unit.Dp)747@31911L7,748@32017L7,749@32054L172:Tooltip.kt#uh7d8r"

    const v0, -0x22338c3a

    .line 746
    invoke-static {p3, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_0

    .line 745
    invoke-static {}, Landroidx/compose/material3/TooltipKt;->getSpacingBetweenTooltipAndAnchor()F

    move-result p2

    :cond_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, -0x1

    const-string p5, "androidx.compose.material3.TooltipDefaults.rememberTooltipPositionProvider (Tooltip.kt:745)"

    invoke-static {v0, p4, p0, p5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 748
    :cond_1
    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalDensity()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/CompositionLocal;

    const p5, 0x789c5f52

    .line 1503
    const-string v0, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    invoke-static {p3, p5, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p3, p0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 748
    check-cast p0, Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p2}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v3

    .line 749
    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalWindowInfo()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/CompositionLocal;

    .line 1504
    invoke-static {p3, p5, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p3, p0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    check-cast p0, Landroidx/compose/ui/platform/WindowInfo;

    .line 749
    invoke-interface {p0}, Landroidx/compose/ui/platform/WindowInfo;->getContainerSize-YbymL2g()J

    move-result-wide v4

    const p0, -0x6381336e

    const-string p2, "CC(remember):Tooltip.kt#9igjgp"

    .line 750
    invoke-static {p3, p0, p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p3, v3}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result p0

    and-int/lit8 p2, p4, 0xe

    xor-int/lit8 p2, p2, 0x6

    const/4 p5, 0x4

    if-le p2, p5, :cond_2

    invoke-interface {p3, p1}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result p2

    if-nez p2, :cond_3

    :cond_2
    and-int/lit8 p4, p4, 0x6

    if-ne p4, p5, :cond_4

    :cond_3
    const/4 p2, 0x1

    goto :goto_0

    :cond_4
    const/4 p2, 0x0

    :goto_0
    or-int/2addr p0, p2

    invoke-interface {p3, v4, v5}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result p2

    or-int/2addr p0, p2

    .line 1505
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p2

    if-nez p0, :cond_5

    .line 1506
    sget-object p0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p0

    if-ne p2, p0, :cond_6

    .line 751
    :cond_5
    new-instance v1, Landroidx/compose/material3/TooltipPositionProviderImpl;

    const/4 v6, 0x0

    move v2, p1

    invoke-direct/range {v1 .. v6}, Landroidx/compose/material3/TooltipPositionProviderImpl;-><init>(IIJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1508
    invoke-interface {p3, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    move-object p2, v1

    .line 750
    :cond_6
    check-cast p2, Landroidx/compose/material3/TooltipPositionProviderImpl;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 746
    :cond_7
    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    check-cast p2, Landroidx/compose/ui/window/PopupPositionProvider;

    return-object p2
.end method

.method public final rememberTooltipPositionProvider-kHDZbjc(FLandroidx/compose/runtime/Composer;II)Landroidx/compose/ui/window/PopupPositionProvider;
    .locals 1
    .annotation runtime Lkotlin/Deprecated;
        level = .enum Lkotlin/DeprecationLevel;->WARNING:Lkotlin/DeprecationLevel;
        message = "Deprecated in favor of rememberTooltipPositionProvider API that takes a preferred positioning. Please use rememberTooltipPositionProvider with TooltipAnchorPosition.Above if this same behavior is desired."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "rememberTooltipPositionProvider(TooltipAnchorPosition.ABOVE, spacingBetweenTooltipAndAnchor)"
            imports = {}
        .end subannotation
    .end annotation

    const-string p0, "C(rememberTooltipPositionProvider)N(spacingBetweenTooltipAndAnchor:c#ui.unit.Dp)697@29510L7,698@29581L1618:Tooltip.kt#uh7d8r"

    const v0, -0x6032120f

    .line 696
    invoke-static {p2, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 p4, p4, 0x1

    if-eqz p4, :cond_0

    .line 695
    invoke-static {}, Landroidx/compose/material3/TooltipKt;->getSpacingBetweenTooltipAndAnchor()F

    move-result p1

    :cond_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, -0x1

    const-string p4, "androidx.compose.material3.TooltipDefaults.rememberTooltipPositionProvider (Tooltip.kt:695)"

    invoke-static {v0, p3, p0, p4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 698
    :cond_1
    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalDensity()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/CompositionLocal;

    const p3, 0x789c5f52

    const-string p4, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    .line 1496
    invoke-static {p2, p3, p4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, p0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 698
    check-cast p0, Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result p0

    const p1, -0x1bf5a0fd

    .line 697
    const-string p3, "CC(remember):Tooltip.kt#9igjgp"

    .line 699
    invoke-static {p2, p1, p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, p0}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result p1

    .line 1497
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p3

    if-nez p1, :cond_2

    .line 1498
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne p3, p1, :cond_3

    .line 700
    :cond_2
    new-instance p3, Landroidx/compose/material3/TooltipDefaults$rememberTooltipPositionProvider$1$1;

    invoke-direct {p3, p0}, Landroidx/compose/material3/TooltipDefaults$rememberTooltipPositionProvider$1$1;-><init>(I)V

    .line 1500
    invoke-interface {p2, p3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 699
    :cond_3
    check-cast p3, Landroidx/compose/material3/TooltipDefaults$rememberTooltipPositionProvider$1$1;

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 696
    :cond_4
    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    check-cast p3, Landroidx/compose/ui/window/PopupPositionProvider;

    return-object p3
.end method

.method public final richTooltipColors(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/RichTooltipColors;
    .locals 3

    const-string v0, "C(richTooltipColors)556@23085L11:Tooltip.kt#uh7d8r"

    const v1, -0x60b284cd

    .line 557
    invoke-static {p1, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const-string v2, "androidx.compose.material3.TooltipDefaults.richTooltipColors (Tooltip.kt:556)"

    invoke-static {v1, p2, v0, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    sget-object p2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    const/4 v0, 0x6

    invoke-virtual {p2, p1, v0}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroidx/compose/material3/TooltipDefaults;->getDefaultRichTooltipColors$androidx_compose_material3_material3(Landroidx/compose/material3/ColorScheme;)Landroidx/compose/material3/RichTooltipColors;

    move-result-object p0

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-static {p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object p0
.end method

.method public final richTooltipColors-ro_MJ88(JJJJLandroidx/compose/runtime/Composer;II)Landroidx/compose/material3/RichTooltipColors;
    .locals 12

    move-object/from16 v0, p9

    const-string v1, "C(richTooltipColors)N(containerColor:c#ui.graphics.Color,contentColor:c#ui.graphics.Color,titleContentColor:c#ui.graphics.Color,actionContentColor:c#ui.graphics.Color)569@23574L11:Tooltip.kt#uh7d8r"

    const v2, 0x595222c9

    .line 570
    invoke-static {v0, v2, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 v1, p11, 0x1

    if-eqz v1, :cond_0

    .line 565
    sget-object p1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide p1

    :cond_0
    move-wide v4, p1

    and-int/lit8 p1, p11, 0x2

    if-eqz p1, :cond_1

    .line 566
    sget-object p1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide p1

    move-wide v6, p1

    goto :goto_0

    :cond_1
    move-wide v6, p3

    :goto_0
    and-int/lit8 p1, p11, 0x4

    if-eqz p1, :cond_2

    .line 567
    sget-object p1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide p1

    move-wide v8, p1

    goto :goto_1

    :cond_2
    move-wide/from16 v8, p5

    :goto_1
    and-int/lit8 p1, p11, 0x8

    if-eqz p1, :cond_3

    .line 568
    sget-object p1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide p1

    move-wide v10, p1

    goto :goto_2

    :cond_3
    move-wide/from16 v10, p7

    :goto_2
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, -0x1

    const-string p2, "androidx.compose.material3.TooltipDefaults.richTooltipColors (Tooltip.kt:569)"

    move/from16 v1, p10

    invoke-static {v2, v1, p1, p2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 570
    :cond_4
    sget-object p1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    const/4 p2, 0x6

    invoke-virtual {p1, v0, p2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/compose/material3/TooltipDefaults;->getDefaultRichTooltipColors$androidx_compose_material3_material3(Landroidx/compose/material3/ColorScheme;)Landroidx/compose/material3/RichTooltipColors;

    move-result-object v3

    invoke-virtual/range {v3 .. v11}, Landroidx/compose/material3/RichTooltipColors;->copy-jRlVdoo(JJJJ)Landroidx/compose/material3/RichTooltipColors;

    move-result-object p0

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_5
    invoke-static {v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object p0
.end method
