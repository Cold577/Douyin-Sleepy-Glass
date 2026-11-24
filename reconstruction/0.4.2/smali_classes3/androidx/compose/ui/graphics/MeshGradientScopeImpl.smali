.class final Landroidx/compose/ui/graphics/MeshGradientScopeImpl;
.super Ljava/lang/Object;
.source "MeshGradientConfig.kt"

# interfaces
.implements Landroidx/compose/ui/graphics/MeshGradientScope;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMeshGradientConfig.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MeshGradientConfig.kt\nandroidx/compose/ui/graphics/MeshGradientScopeImpl\n+ 2 InlineClassHelper.kt\nandroidx/compose/ui/internal/InlineClassHelperKt\n*L\n1#1,223:1\n103#2,4:224\n103#2,4:228\n*S KotlinDebug\n*F\n+ 1 MeshGradientConfig.kt\nandroidx/compose/ui/graphics/MeshGradientScopeImpl\n*L\n192#1:224,4\n193#1:228,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u0015\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006JO\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u00032\u0006\u0010\u001f\u001a\u00020\u00032\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020!2\u0006\u0010%\u001a\u00020!2\u0006\u0010&\u001a\u00020!2\u0006\u0010\'\u001a\u00020!H\u0016\u00a2\u0006\u0004\u0008(\u0010)R\u0014\u0010\u0002\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0014\u0010\u0004\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u0008R\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0014\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u000fR\u0011\u0010\u0016\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u000fR\u0011\u0010\u0018\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u000fR\u0011\u0010\u001a\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u000f\u00a8\u0006*"
    }
    d2 = {
        "Landroidx/compose/ui/graphics/MeshGradientScopeImpl;",
        "Landroidx/compose/ui/graphics/MeshGradientScope;",
        "rows",
        "",
        "columns",
        "<init>",
        "(II)V",
        "getRows",
        "()I",
        "getColumns",
        "numberOfPoints",
        "getNumberOfPoints",
        "positions",
        "",
        "getPositions",
        "()[F",
        "colors",
        "",
        "getColors",
        "()[I",
        "leftBezierOffsets",
        "getLeftBezierOffsets",
        "rightBezierOffsets",
        "getRightBezierOffsets",
        "topBezierOffsets",
        "getTopBezierOffsets",
        "bottomBezierOffsets",
        "getBottomBezierOffsets",
        "setVertex",
        "",
        "row",
        "column",
        "position",
        "Landroidx/compose/ui/geometry/Offset;",
        "color",
        "Landroidx/compose/ui/graphics/Color;",
        "leftControlPoint",
        "topControlPoint",
        "rightControlPoint",
        "bottomControlPoint",
        "setVertex-6uS4IUQ",
        "(IIJJJJJJ)V",
        "ui"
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
.field private final bottomBezierOffsets:[F

.field private final colors:[I

.field private final columns:I

.field private final leftBezierOffsets:[F

.field private final numberOfPoints:I

.field private final positions:[F

.field private final rightBezierOffsets:[F

.field private final rows:I

.field private final topBezierOffsets:[F


# direct methods
.method public constructor <init>(II)V
    .locals 3

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->rows:I

    iput p2, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->columns:I

    .line 158
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getRows()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getColumns()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    mul-int/2addr p1, p2

    iput p1, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->numberOfPoints:I

    shl-int/lit8 p2, p1, 0x1

    .line 159
    new-array p2, p2, [F

    iput-object p2, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->positions:[F

    .line 160
    new-array p2, p1, [I

    iput-object p2, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->colors:[I

    shl-int/lit8 p1, p1, 0x1

    .line 161
    new-array p2, p1, [F

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/high16 v2, 0x7fc00000    # Float.NaN

    if-ge v1, p1, :cond_0

    aput v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iput-object p2, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->leftBezierOffsets:[F

    .line 162
    iget p1, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->numberOfPoints:I

    shl-int/lit8 p1, p1, 0x1

    new-array p2, p1, [F

    move v1, v0

    :goto_1
    if-ge v1, p1, :cond_1

    aput v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    iput-object p2, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->rightBezierOffsets:[F

    .line 163
    iget p1, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->numberOfPoints:I

    shl-int/lit8 p1, p1, 0x1

    new-array p2, p1, [F

    move v1, v0

    :goto_2
    if-ge v1, p1, :cond_2

    aput v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    iput-object p2, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->topBezierOffsets:[F

    .line 164
    iget p1, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->numberOfPoints:I

    shl-int/lit8 p1, p1, 0x1

    new-array p2, p1, [F

    :goto_3
    if-ge v0, p1, :cond_3

    aput v2, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_3
    iput-object p2, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->bottomBezierOffsets:[F

    return-void
.end method


# virtual methods
.method public final getBottomBezierOffsets()[F
    .locals 0

    .line 164
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->bottomBezierOffsets:[F

    return-object p0
.end method

.method public final getColors()[I
    .locals 0

    .line 160
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->colors:[I

    return-object p0
.end method

.method public getColumns()I
    .locals 0

    .line 155
    iget p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->columns:I

    return p0
.end method

.method public final getLeftBezierOffsets()[F
    .locals 0

    .line 161
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->leftBezierOffsets:[F

    return-object p0
.end method

.method public final getNumberOfPoints()I
    .locals 0

    .line 158
    iget p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->numberOfPoints:I

    return p0
.end method

.method public final getPositions()[F
    .locals 0

    .line 159
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->positions:[F

    return-object p0
.end method

.method public final getRightBezierOffsets()[F
    .locals 0

    .line 162
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->rightBezierOffsets:[F

    return-object p0
.end method

.method public getRows()I
    .locals 0

    .line 155
    iget p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->rows:I

    return p0
.end method

.method public final getTopBezierOffsets()[F
    .locals 0

    .line 163
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->topBezierOffsets:[F

    return-object p0
.end method

.method public setVertex-6uS4IUQ(IIJJJJJJ)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p1, :cond_0

    .line 192
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getRows()I

    move-result v2

    if-gt p1, v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 224
    :goto_0
    const-string v3, ") must be in range 0.."

    if-nez v2, :cond_1

    .line 192
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getRows()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "row ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 225
    invoke-static {v2}, Landroidx/compose/ui/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    :cond_1
    if-ltz p2, :cond_2

    .line 193
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getColumns()I

    move-result v2

    if-gt p2, v2, :cond_2

    move v0, v1

    :cond_2
    if-nez v0, :cond_3

    .line 194
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getColumns()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "column ("

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 229
    invoke-static {v0}, Landroidx/compose/ui/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 197
    :cond_3
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getColumns()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/2addr v0, p1

    add-int/2addr v0, p2

    shl-int/2addr v0, v1

    .line 198
    iget-object v2, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->positions:[F

    invoke-static {v2, v0, p3, p4}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    .line 201
    iget-object p3, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->colors:[I

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->getColumns()I

    move-result p4

    add-int/2addr p4, v1

    mul-int/2addr p1, p4

    add-int/2addr p1, p2

    invoke-static {p5, p6}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result p2

    aput p2, p3, p1

    .line 203
    iget-object p1, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->leftBezierOffsets:[F

    invoke-static {p1, v0, p7, p8}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    .line 204
    iget-object p1, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->rightBezierOffsets:[F

    move-wide/from16 p2, p11

    invoke-static {p1, v0, p2, p3}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    .line 205
    iget-object p1, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->topBezierOffsets:[F

    move-wide p2, p9

    invoke-static {p1, v0, p2, p3}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    .line 206
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientScopeImpl;->bottomBezierOffsets:[F

    move-wide/from16 p1, p13

    invoke-static {p0, v0, p1, p2}, Landroidx/compose/ui/graphics/MeshGradientConfigKt;->access$setOffset-0AR0LA0([FIJ)V

    return-void
.end method
