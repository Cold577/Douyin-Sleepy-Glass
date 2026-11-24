.class final Landroidx/compose/material3/TooltipPositionProviderImpl;
.super Ljava/lang/Object;
.source "Tooltip.kt"

# interfaces
.implements Landroidx/compose/ui/window/PopupPositionProvider;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTooltip.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Tooltip.kt\nandroidx/compose/material3/TooltipPositionProviderImpl\n+ 2 IntSize.kt\nandroidx/compose/ui/unit/IntSize\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 IntOffset.kt\nandroidx/compose/ui/unit/IntOffsetKt\n*L\n1#1,1472:1\n54#2:1473\n54#2:1475\n59#2:1477\n59#2:1479\n54#2:1483\n54#2:1485\n54#2:1487\n59#2:1489\n59#2:1491\n54#2:1495\n54#2:1497\n59#2:1499\n59#2:1501\n54#2:1505\n54#2:1507\n59#2:1509\n59#2:1511\n59#2:1513\n85#3:1474\n85#3:1476\n90#3:1478\n90#3:1480\n80#3:1482\n85#3:1484\n85#3:1486\n85#3:1488\n90#3:1490\n90#3:1492\n80#3:1494\n85#3:1496\n85#3:1498\n90#3:1500\n90#3:1502\n80#3:1504\n85#3:1506\n85#3:1508\n90#3:1510\n90#3:1512\n90#3:1514\n80#3:1516\n32#4:1481\n32#4:1493\n32#4:1503\n32#4:1515\n*S KotlinDebug\n*F\n+ 1 Tooltip.kt\nandroidx/compose/material3/TooltipPositionProviderImpl\n*L\n941#1:1473\n948#1:1475\n951#1:1477\n952#1:1479\n967#1:1483\n970#1:1485\n972#1:1487\n975#1:1489\n976#1:1491\n989#1:1495\n991#1:1497\n996#1:1499\n998#1:1501\n1011#1:1505\n1013#1:1507\n1019#1:1509\n1020#1:1511\n1022#1:1513\n941#1:1474\n948#1:1476\n951#1:1478\n952#1:1480\n953#1:1482\n967#1:1484\n970#1:1486\n972#1:1488\n975#1:1490\n976#1:1492\n977#1:1494\n989#1:1496\n991#1:1498\n996#1:1500\n998#1:1502\n999#1:1504\n1011#1:1506\n1013#1:1508\n1019#1:1510\n1020#1:1512\n1022#1:1514\n1023#1:1516\n953#1:1481\n977#1:1493\n999#1:1503\n1023#1:1515\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0012\u0008\u0002\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ/\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0007H\u0016\u00a2\u0006\u0004\u0008\u0019\u0010\u001aJ%\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u001c\u0010\u001dJ%\u0010\u001e\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u001f\u0010\u001dJ%\u0010 \u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u0007\u00a2\u0006\u0004\u0008!\u0010\u001dJ%\u0010\"\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u0007\u00a2\u0006\u0004\u0008#\u0010\u001dJ-\u0010$\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u0007\u00a2\u0006\u0004\u0008%\u0010&J-\u0010\'\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u0007\u00a2\u0006\u0004\u0008(\u0010&R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\u000c\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0013\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006)"
    }
    d2 = {
        "Landroidx/compose/material3/TooltipPositionProviderImpl;",
        "Landroidx/compose/ui/window/PopupPositionProvider;",
        "type",
        "Landroidx/compose/material3/TooltipAnchorPosition;",
        "tooltipAnchorSpacing",
        "",
        "windowContainerSize",
        "Landroidx/compose/ui/unit/IntSize;",
        "<init>",
        "(IIJLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getType-lOKsHw4",
        "()I",
        "I",
        "getTooltipAnchorSpacing",
        "getWindowContainerSize-YbymL2g",
        "()J",
        "J",
        "calculatePosition",
        "Landroidx/compose/ui/unit/IntOffset;",
        "anchorBounds",
        "Landroidx/compose/ui/unit/IntRect;",
        "windowSize",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "popupContentSize",
        "calculatePosition-llwVHH4",
        "(Landroidx/compose/ui/unit/IntRect;JLandroidx/compose/ui/unit/LayoutDirection;J)J",
        "leftPositioning",
        "leftPositioning-uHY26d4",
        "(Landroidx/compose/ui/unit/IntRect;JJ)J",
        "rightPositioning",
        "rightPositioning-uHY26d4",
        "abovePositioning",
        "abovePositioning-uHY26d4",
        "belowPositioning",
        "belowPositioning-uHY26d4",
        "startPositioning",
        "startPositioning-_JLpSYE",
        "(Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/IntRect;JJ)J",
        "endPositioning",
        "endPositioning-_JLpSYE",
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
.field private final tooltipAnchorSpacing:I

.field private final type:I

.field private final windowContainerSize:J


# direct methods
.method private constructor <init>(IIJ)V
    .locals 0

    .line 898
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 900
    iput p1, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->type:I

    .line 901
    iput p2, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    .line 902
    iput-wide p3, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->windowContainerSize:J

    return-void
.end method

.method public synthetic constructor <init>(IIJLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/material3/TooltipPositionProviderImpl;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method public final abovePositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J
    .locals 6

    .line 989
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getLeft()I

    move-result v0

    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getWidth()I

    move-result v1

    const/16 v2, 0x20

    shr-long v3, p2, v2

    long-to-int v3, v3

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    shr-long v4, p4, v2

    long-to-int v1, v4

    sub-int/2addr v1, v3

    const/4 v3, 0x0

    .line 991
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v3, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 996
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getTop()I

    move-result v1

    const-wide v4, 0xffffffffL

    and-long/2addr p2, v4

    long-to-int p2, p2

    sub-int/2addr v1, p2

    iget p3, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    sub-int/2addr v1, p3

    if-gez v1, :cond_0

    .line 997
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getBottom()I

    move-result p1

    iget p0, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    add-int v1, p1, p0

    :cond_0
    and-long/2addr p4, v4

    long-to-int p0, p4

    sub-int/2addr p0, p2

    .line 998
    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v1, v3, p0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    int-to-long p1, v0

    shl-long/2addr p1, v2

    int-to-long p3, p0

    and-long/2addr p3, v4

    or-long/2addr p1, p3

    .line 1503
    invoke-static {p1, p2}, Landroidx/compose/ui/unit/IntOffset;->constructor-impl(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public final belowPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J
    .locals 6

    .line 1011
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getLeft()I

    move-result v0

    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getWidth()I

    move-result v1

    const/16 v2, 0x20

    shr-long v3, p2, v2

    long-to-int v3, v3

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    shr-long v4, p4, v2

    long-to-int v1, v4

    sub-int/2addr v1, v3

    const/4 v3, 0x0

    .line 1013
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v3, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 1018
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getBottom()I

    move-result v1

    iget v4, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    add-int/2addr v1, v4

    const-wide v4, 0xffffffffL

    and-long/2addr p2, v4

    long-to-int p2, p2

    add-int p3, v1, p2

    and-long/2addr p4, v4

    long-to-int p4, p4

    if-le p3, p4, :cond_0

    .line 1020
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getTop()I

    move-result p1

    sub-int/2addr p1, p2

    iget p0, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    sub-int v1, p1, p0

    :cond_0
    sub-int/2addr p4, p2

    .line 1022
    invoke-static {v3, p4}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v1, v3, p0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    int-to-long p1, v0

    shl-long/2addr p1, v2

    int-to-long p3, p0

    and-long/2addr p3, v4

    or-long/2addr p1, p3

    .line 1515
    invoke-static {p1, p2}, Landroidx/compose/ui/unit/IntOffset;->constructor-impl(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public calculatePosition-llwVHH4(Landroidx/compose/ui/unit/IntRect;JLandroidx/compose/ui/unit/LayoutDirection;J)J
    .locals 7

    .line 910
    iget p2, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->type:I

    .line 911
    sget-object p3, Landroidx/compose/material3/TooltipAnchorPosition;->Companion:Landroidx/compose/material3/TooltipAnchorPosition$Companion;

    invoke-virtual {p3}, Landroidx/compose/material3/TooltipAnchorPosition$Companion;->getLeft-lOKsHw4()I

    move-result p3

    invoke-static {p2, p3}, Landroidx/compose/material3/TooltipAnchorPosition;->equals-impl0(II)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 912
    iget-wide v4, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->windowContainerSize:J

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p5

    invoke-virtual/range {v0 .. v5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->leftPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-wide v2, p5

    .line 913
    sget-object p0, Landroidx/compose/material3/TooltipAnchorPosition;->Companion:Landroidx/compose/material3/TooltipAnchorPosition$Companion;

    invoke-virtual {p0}, Landroidx/compose/material3/TooltipAnchorPosition$Companion;->getRight-lOKsHw4()I

    move-result p0

    invoke-static {p2, p0}, Landroidx/compose/material3/TooltipAnchorPosition;->equals-impl0(II)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 914
    iget-wide v4, v0, Landroidx/compose/material3/TooltipPositionProviderImpl;->windowContainerSize:J

    invoke-virtual/range {v0 .. v5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->rightPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0

    .line 915
    :cond_1
    sget-object p0, Landroidx/compose/material3/TooltipAnchorPosition;->Companion:Landroidx/compose/material3/TooltipAnchorPosition$Companion;

    invoke-virtual {p0}, Landroidx/compose/material3/TooltipAnchorPosition$Companion;->getAbove-lOKsHw4()I

    move-result p0

    invoke-static {p2, p0}, Landroidx/compose/material3/TooltipAnchorPosition;->equals-impl0(II)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 916
    iget-wide v4, v0, Landroidx/compose/material3/TooltipPositionProviderImpl;->windowContainerSize:J

    invoke-virtual/range {v0 .. v5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->abovePositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0

    .line 917
    :cond_2
    sget-object p0, Landroidx/compose/material3/TooltipAnchorPosition;->Companion:Landroidx/compose/material3/TooltipAnchorPosition$Companion;

    invoke-virtual {p0}, Landroidx/compose/material3/TooltipAnchorPosition$Companion;->getBelow-lOKsHw4()I

    move-result p0

    invoke-static {p2, p0}, Landroidx/compose/material3/TooltipAnchorPosition;->equals-impl0(II)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 918
    iget-wide v4, v0, Landroidx/compose/material3/TooltipPositionProviderImpl;->windowContainerSize:J

    invoke-virtual/range {v0 .. v5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->belowPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0

    .line 919
    :cond_3
    sget-object p0, Landroidx/compose/material3/TooltipAnchorPosition;->Companion:Landroidx/compose/material3/TooltipAnchorPosition$Companion;

    invoke-virtual {p0}, Landroidx/compose/material3/TooltipAnchorPosition$Companion;->getStart-lOKsHw4()I

    move-result p0

    invoke-static {p2, p0}, Landroidx/compose/material3/TooltipAnchorPosition;->equals-impl0(II)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 924
    iget-wide v5, v0, Landroidx/compose/material3/TooltipPositionProviderImpl;->windowContainerSize:J

    move-wide v3, v2

    move-object v2, v1

    move-object v1, p4

    .line 920
    invoke-virtual/range {v0 .. v6}, Landroidx/compose/material3/TooltipPositionProviderImpl;->startPositioning-_JLpSYE(Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0

    :cond_4
    move-object p0, p4

    .line 926
    sget-object p1, Landroidx/compose/material3/TooltipAnchorPosition;->Companion:Landroidx/compose/material3/TooltipAnchorPosition$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/TooltipAnchorPosition$Companion;->getEnd-lOKsHw4()I

    move-result p1

    invoke-static {p2, p1}, Landroidx/compose/material3/TooltipAnchorPosition;->equals-impl0(II)Z

    move-result p1

    .line 928
    iget-wide v4, v0, Landroidx/compose/material3/TooltipPositionProviderImpl;->windowContainerSize:J

    if-eqz p1, :cond_5

    move-wide v5, v4

    move-wide v3, v2

    move-object v2, v1

    move-object v1, p0

    .line 927
    invoke-virtual/range {v0 .. v6}, Landroidx/compose/material3/TooltipPositionProviderImpl;->endPositioning-_JLpSYE(Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0

    .line 928
    :cond_5
    invoke-virtual/range {v0 .. v5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->abovePositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public final endPositioning-_JLpSYE(Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/IntRect;JJ)J
    .locals 1

    .line 1045
    sget-object v0, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne p1, v0, :cond_0

    move-object p1, p2

    move-wide p2, p3

    move-wide p4, p5

    .line 1046
    invoke-virtual/range {p0 .. p5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->rightPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0

    :cond_0
    move-object p1, p2

    move-wide p2, p3

    move-wide p4, p5

    .line 1048
    invoke-virtual/range {p0 .. p5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->leftPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public final getTooltipAnchorSpacing()I
    .locals 0

    .line 901
    iget p0, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    return p0
.end method

.method public final getType-lOKsHw4()I
    .locals 0

    .line 900
    iget p0, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->type:I

    return p0
.end method

.method public final getWindowContainerSize-YbymL2g()J
    .locals 2

    .line 902
    iget-wide v0, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->windowContainerSize:J

    return-wide v0
.end method

.method public final leftPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J
    .locals 5

    .line 941
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getLeft()I

    move-result v0

    const/16 v1, 0x20

    shr-long v2, p2, v1

    long-to-int v2, v2

    iget v3, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    add-int/2addr v3, v2

    sub-int/2addr v0, v3

    if-gez v0, :cond_0

    .line 946
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getRight()I

    move-result v0

    iget p0, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    add-int/2addr v0, p0

    :cond_0
    shr-long v3, p4, v1

    long-to-int p0, v3

    sub-int/2addr p0, v2

    const/4 v2, 0x0

    .line 948
    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v0, v2, p0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    .line 951
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getTop()I

    move-result v0

    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getBottom()I

    move-result p1

    add-int/2addr v0, p1

    const-wide v3, 0xffffffffL

    and-long/2addr p2, v3

    long-to-int p1, p2

    sub-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x2

    and-long/2addr p4, v3

    long-to-int p2, p4

    sub-int/2addr p2, p1

    .line 952
    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, v2, p1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    int-to-long p2, p0

    shl-long/2addr p2, v1

    int-to-long p0, p1

    and-long/2addr p0, v3

    or-long/2addr p2, p0

    .line 1481
    invoke-static {p2, p3}, Landroidx/compose/ui/unit/IntOffset;->constructor-impl(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public final rightPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J
    .locals 6

    .line 965
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getRight()I

    move-result v0

    iget v1, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    add-int/2addr v0, v1

    const/16 v1, 0x20

    shr-long v2, p2, v1

    long-to-int v2, v2

    add-int v3, v0, v2

    shr-long v4, p4, v1

    long-to-int v4, v4

    if-le v3, v4, :cond_0

    .line 970
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getLeft()I

    move-result v0

    iget p0, p0, Landroidx/compose/material3/TooltipPositionProviderImpl;->tooltipAnchorSpacing:I

    add-int/2addr p0, v2

    sub-int/2addr v0, p0

    :cond_0
    sub-int/2addr v4, v2

    const/4 p0, 0x0

    .line 972
    invoke-static {p0, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, p0, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 975
    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getTop()I

    move-result v2

    invoke-virtual {p1}, Landroidx/compose/ui/unit/IntRect;->getBottom()I

    move-result p1

    add-int/2addr v2, p1

    const-wide v3, 0xffffffffL

    and-long/2addr p2, v3

    long-to-int p1, p2

    sub-int/2addr v2, p1

    div-int/lit8 v2, v2, 0x2

    and-long/2addr p4, v3

    long-to-int p2, p4

    sub-int/2addr p2, p1

    .line 976
    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v2, p0, p1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    int-to-long p1, v0

    shl-long/2addr p1, v1

    int-to-long p3, p0

    and-long/2addr p3, v3

    or-long/2addr p1, p3

    .line 1493
    invoke-static {p1, p2}, Landroidx/compose/ui/unit/IntOffset;->constructor-impl(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public final startPositioning-_JLpSYE(Landroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/IntRect;JJ)J
    .locals 1

    .line 1032
    sget-object v0, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne p1, v0, :cond_0

    move-object p1, p2

    move-wide p2, p3

    move-wide p4, p5

    .line 1033
    invoke-virtual/range {p0 .. p5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->leftPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0

    :cond_0
    move-object p1, p2

    move-wide p2, p3

    move-wide p4, p5

    .line 1035
    invoke-virtual/range {p0 .. p5}, Landroidx/compose/material3/TooltipPositionProviderImpl;->rightPositioning-uHY26d4(Landroidx/compose/ui/unit/IntRect;JJ)J

    move-result-wide p0

    return-wide p0
.end method
