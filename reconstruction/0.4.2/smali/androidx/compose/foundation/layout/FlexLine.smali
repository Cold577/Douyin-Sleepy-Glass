.class final Landroidx/compose/foundation/layout/FlexLine;
.super Ljava/lang/Object;
.source "FlexBox.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0014\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007\"\u0004\u0008\u000c\u0010\tR\u001a\u0010\r\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u0007\"\u0004\u0008\u000f\u0010\tR\u001a\u0010\u0010\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0007\"\u0004\u0008\u0012\u0010\tR\u001a\u0010\u0013\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0007\"\u0004\u0008\u0015\u0010\tR\u001a\u0010\u0016\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0007\"\u0004\u0008\u0018\u0010\t\u00a8\u0006\u0019"
    }
    d2 = {
        "Landroidx/compose/foundation/layout/FlexLine;",
        "",
        "<init>",
        "()V",
        "startIndex",
        "",
        "getStartIndex",
        "()I",
        "setStartIndex",
        "(I)V",
        "endIndex",
        "getEndIndex",
        "setEndIndex",
        "mainAxisSize",
        "getMainAxisSize",
        "setMainAxisSize",
        "crossAxisSize",
        "getCrossAxisSize",
        "setCrossAxisSize",
        "crossStart",
        "getCrossStart",
        "setCrossStart",
        "maxAboveBaseline",
        "getMaxAboveBaseline",
        "setMaxAboveBaseline",
        "foundation-layout"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private crossAxisSize:I

.field private crossStart:I

.field private endIndex:I

.field private mainAxisSize:I

.field private maxAboveBaseline:I

.field private startIndex:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2498
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getCrossAxisSize()I
    .locals 0

    .line 2502
    iget p0, p0, Landroidx/compose/foundation/layout/FlexLine;->crossAxisSize:I

    return p0
.end method

.method public final getCrossStart()I
    .locals 0

    .line 2503
    iget p0, p0, Landroidx/compose/foundation/layout/FlexLine;->crossStart:I

    return p0
.end method

.method public final getEndIndex()I
    .locals 0

    .line 2500
    iget p0, p0, Landroidx/compose/foundation/layout/FlexLine;->endIndex:I

    return p0
.end method

.method public final getMainAxisSize()I
    .locals 0

    .line 2501
    iget p0, p0, Landroidx/compose/foundation/layout/FlexLine;->mainAxisSize:I

    return p0
.end method

.method public final getMaxAboveBaseline()I
    .locals 0

    .line 2504
    iget p0, p0, Landroidx/compose/foundation/layout/FlexLine;->maxAboveBaseline:I

    return p0
.end method

.method public final getStartIndex()I
    .locals 0

    .line 2499
    iget p0, p0, Landroidx/compose/foundation/layout/FlexLine;->startIndex:I

    return p0
.end method

.method public final setCrossAxisSize(I)V
    .locals 0

    .line 2502
    iput p1, p0, Landroidx/compose/foundation/layout/FlexLine;->crossAxisSize:I

    return-void
.end method

.method public final setCrossStart(I)V
    .locals 0

    .line 2503
    iput p1, p0, Landroidx/compose/foundation/layout/FlexLine;->crossStart:I

    return-void
.end method

.method public final setEndIndex(I)V
    .locals 0

    .line 2500
    iput p1, p0, Landroidx/compose/foundation/layout/FlexLine;->endIndex:I

    return-void
.end method

.method public final setMainAxisSize(I)V
    .locals 0

    .line 2501
    iput p1, p0, Landroidx/compose/foundation/layout/FlexLine;->mainAxisSize:I

    return-void
.end method

.method public final setMaxAboveBaseline(I)V
    .locals 0

    .line 2504
    iput p1, p0, Landroidx/compose/foundation/layout/FlexLine;->maxAboveBaseline:I

    return-void
.end method

.method public final setStartIndex(I)V
    .locals 0

    .line 2499
    iput p1, p0, Landroidx/compose/foundation/layout/FlexLine;->startIndex:I

    return-void
.end method
