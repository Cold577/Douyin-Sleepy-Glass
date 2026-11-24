.class final Landroidx/compose/foundation/layout/GridTrackSizes;
.super Ljava/lang/Object;
.source "Grid.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000e\u0008\u0002\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0006\u0012\u0006\u0010\t\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R\u0011\u0010\t\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0010\u00a8\u0006\u0014"
    }
    d2 = {
        "Landroidx/compose/foundation/layout/GridTrackSizes;",
        "",
        "columnWidths",
        "",
        "rowHeights",
        "totalWidth",
        "",
        "totalHeight",
        "columnGapPx",
        "rowGapPx",
        "<init>",
        "([I[IIIII)V",
        "getColumnWidths",
        "()[I",
        "getRowHeights",
        "getTotalWidth",
        "()I",
        "getTotalHeight",
        "getColumnGapPx",
        "getRowGapPx",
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
.field private final columnGapPx:I

.field private final columnWidths:[I

.field private final rowGapPx:I

.field private final rowHeights:[I

.field private final totalHeight:I

.field private final totalWidth:I


# direct methods
.method public constructor <init>([I[IIIII)V
    .locals 0

    .line 1079
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1080
    iput-object p1, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->columnWidths:[I

    .line 1081
    iput-object p2, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->rowHeights:[I

    .line 1082
    iput p3, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->totalWidth:I

    .line 1083
    iput p4, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->totalHeight:I

    .line 1084
    iput p5, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->columnGapPx:I

    .line 1085
    iput p6, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->rowGapPx:I

    return-void
.end method


# virtual methods
.method public final getColumnGapPx()I
    .locals 0

    .line 1084
    iget p0, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->columnGapPx:I

    return p0
.end method

.method public final getColumnWidths()[I
    .locals 0

    .line 1080
    iget-object p0, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->columnWidths:[I

    return-object p0
.end method

.method public final getRowGapPx()I
    .locals 0

    .line 1085
    iget p0, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->rowGapPx:I

    return p0
.end method

.method public final getRowHeights()[I
    .locals 0

    .line 1081
    iget-object p0, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->rowHeights:[I

    return-object p0
.end method

.method public final getTotalHeight()I
    .locals 0

    .line 1083
    iget p0, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->totalHeight:I

    return p0
.end method

.method public final getTotalWidth()I
    .locals 0

    .line 1082
    iget p0, p0, Landroidx/compose/foundation/layout/GridTrackSizes;->totalWidth:I

    return p0
.end method
