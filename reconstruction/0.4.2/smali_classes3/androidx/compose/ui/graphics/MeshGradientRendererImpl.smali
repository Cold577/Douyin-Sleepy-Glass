.class public final Landroidx/compose/ui/graphics/MeshGradientRendererImpl;
.super Ljava/lang/Object;
.source "MeshGradientRendererImpl.android.kt"

# interfaces
.implements Landroidx/compose/ui/graphics/MeshGradientRenderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/ui/graphics/MeshGradientRendererImpl$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMeshGradientRendererImpl.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MeshGradientRendererImpl.android.kt\nandroidx/compose/ui/graphics/MeshGradientRendererImpl\n+ 2 IntSize.kt\nandroidx/compose/ui/unit/IntSize\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 5 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 IntSize.kt\nandroidx/compose/ui/unit/IntSizeKt\n*L\n1#1,697:1\n61#2:698\n54#2:699\n63#2:701\n59#2:702\n85#3:700\n90#3:703\n60#3:705\n70#3:708\n60#3:711\n70#3:714\n60#3:717\n70#3:720\n60#3:723\n70#3:726\n60#3:729\n70#3:732\n60#3:735\n70#3:738\n60#3:741\n70#3:744\n60#3:747\n70#3:750\n60#3:753\n70#3:756\n60#3:759\n70#3:762\n60#3:765\n70#3:768\n60#3:771\n70#3:774\n80#3:777\n57#4:704\n61#4:707\n57#4:710\n61#4:713\n57#4:716\n61#4:719\n57#4:722\n61#4:725\n57#4:728\n61#4:731\n57#4:734\n61#4:737\n57#4:740\n61#4:743\n57#4:746\n61#4:749\n57#4:752\n61#4:755\n57#4:758\n61#4:761\n57#4:764\n61#4:767\n57#4:770\n61#4:773\n23#5:706\n23#5:709\n23#5:712\n23#5:715\n23#5:718\n23#5:721\n23#5:724\n23#5:727\n23#5:730\n23#5:733\n23#5:736\n23#5:739\n23#5:742\n23#5:745\n23#5:748\n23#5:751\n23#5:754\n23#5:757\n23#5:760\n23#5:763\n23#5:766\n23#5:769\n23#5:772\n23#5:775\n30#6:776\n*S KotlinDebug\n*F\n+ 1 MeshGradientRendererImpl.android.kt\nandroidx/compose/ui/graphics/MeshGradientRendererImpl\n*L\n70#1:698\n70#1:699\n70#1:701\n70#1:702\n70#1:700\n70#1:703\n524#1:705\n525#1:708\n526#1:711\n527#1:714\n528#1:717\n529#1:720\n530#1:723\n531#1:726\n649#1:729\n650#1:732\n651#1:735\n652#1:738\n655#1:741\n656#1:744\n657#1:747\n658#1:750\n662#1:753\n663#1:756\n664#1:759\n665#1:762\n668#1:765\n669#1:768\n670#1:771\n671#1:774\n682#1:777\n524#1:704\n525#1:707\n526#1:710\n527#1:713\n528#1:716\n529#1:719\n530#1:722\n531#1:725\n649#1:728\n650#1:731\n651#1:734\n652#1:737\n655#1:740\n656#1:743\n657#1:746\n658#1:749\n662#1:752\n663#1:755\n664#1:758\n665#1:761\n668#1:764\n669#1:767\n670#1:770\n671#1:773\n524#1:706\n525#1:709\n526#1:712\n527#1:715\n528#1:718\n529#1:721\n530#1:724\n531#1:727\n649#1:730\n650#1:733\n651#1:736\n652#1:739\n655#1:742\n656#1:745\n657#1:748\n658#1:751\n662#1:754\n663#1:757\n664#1:760\n665#1:763\n668#1:766\n669#1:769\n670#1:772\n671#1:775\n682#1:776\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0017\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0006\n\u0002\u0010\u0015\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0019\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0006\u0008\u0001\u0018\u0000 S2\u00020\u0001:\u0001SB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\u001c\u001a\u00020\u001d*\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 H\u0016J\u009f\u0001\u0010!\u001a\u00020\u001d2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020\t2\u0006\u0010%\u001a\u00020\t2\u0006\u0010&\u001a\u00020\t2\u0006\u0010\'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u000c2\u0006\u0010*\u001a\u00020\u00132\u0008\u0010+\u001a\u0004\u0018\u00010\u000c2\u0008\u0010,\u001a\u0004\u0018\u00010\u000c2\u0008\u0010-\u001a\u0004\u0018\u00010\u000c2\u0008\u0010.\u001a\u0004\u0018\u00010\u000c2\u0006\u0010/\u001a\u0002002\u0006\u00101\u001a\u00020\t2\u0006\u00102\u001a\u00020\t2\u0006\u00103\u001a\u00020\u000c2\u0006\u00104\u001a\u00020\u00132\u0006\u00105\u001a\u00020\u0007H\u0002\u00a2\u0006\u0004\u00086\u00107J8\u00108\u001a\u00020\u001d2\u0006\u0010\u0014\u001a\u00020\u000c2\u0006\u0010+\u001a\u00020\u000c2\u0006\u0010-\u001a\u00020\u000c2\u0006\u0010,\u001a\u00020\u000c2\u0006\u0010.\u001a\u00020\u000c2\u0006\u00109\u001a\u00020\u000cH\u0002J(\u0010:\u001a\u00020\u001d2\u0006\u0010\u001b\u001a\u00020\u000c2\u0006\u00101\u001a\u00020\t2\u0006\u00102\u001a\u00020\t2\u0006\u0010;\u001a\u00020\u000cH\u0002J(\u0010<\u001a\u00020\u001d2\u0006\u0010\u0019\u001a\u00020\u00132\u0006\u00101\u001a\u00020\t2\u0006\u00102\u001a\u00020\t2\u0006\u0010=\u001a\u00020\u0013H\u0002J(\u0010>\u001a\u00020\u001d2\u0006\u0010\u0019\u001a\u00020\u00132\u0006\u00101\u001a\u00020\t2\u0006\u00102\u001a\u00020\t2\u0006\u0010=\u001a\u00020\u0013H\u0002J \u0010?\u001a\u00020\t2\u0006\u0010@\u001a\u00020\t2\u0006\u0010A\u001a\u00020\t2\u0006\u0010&\u001a\u00020\tH\u0002J9\u0010B\u001a\u00020\u001d2\u0006\u0010$\u001a\u00020\t2\u0006\u0010&\u001a\u00020\t2\u0008\u0010C\u001a\u0004\u0018\u00010\u000c2\u0006\u0010/\u001a\u0002002\u0006\u00109\u001a\u00020\u000cH\u0002\u00a2\u0006\u0004\u0008D\u0010EJ0\u0010F\u001a\u00020\u001d2\u0006\u0010$\u001a\u00020\t2\u0006\u0010%\u001a\u00020\t2\u0006\u0010&\u001a\u00020\t2\u0006\u0010*\u001a\u00020\u00132\u0006\u00109\u001a\u00020\u0013H\u0002J\u0018\u0010G\u001a\u00020\u001d2\u0006\u00101\u001a\u00020\t2\u0006\u00102\u001a\u00020\tH\u0002J\u0010\u0010H\u001a\u00020\u001d2\u0006\u00102\u001a\u00020\tH\u0002J/\u0010I\u001a\u00020J2\u0006\u0010%\u001a\u00020\t2\u0006\u0010&\u001a\u00020\t2\u0006\u0010)\u001a\u00020\u000c2\u0006\u0010/\u001a\u000200H\u0002\u00a2\u0006\u0004\u0008K\u0010LJ(\u0010M\u001a\u00020N2\u0006\u0010O\u001a\u00020N2\u0006\u0010P\u001a\u00020N2\u0006\u0010Q\u001a\u00020N2\u0006\u0010R\u001a\u00020NH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006T"
    }
    d2 = {
        "Landroidx/compose/ui/graphics/MeshGradientRendererImpl;",
        "Landroidx/compose/ui/graphics/MeshGradientRenderer;",
        "<init>",
        "()V",
        "paint",
        "Landroid/graphics/Paint;",
        "indexBuffer",
        "",
        "lastSubdivisionU",
        "",
        "lastSubdivisionV",
        "vBernsteinBasis",
        "",
        "vCatmullRomBasis",
        "forwardDifferenceRowResultsX",
        "forwardDifferenceRowResultsY",
        "colorForwardDifferenceRowResults",
        "positionsBuffer",
        "colorsBuffer",
        "",
        "patchPositions",
        "patchLeftBezierOffsets",
        "patchRightBezierOffsets",
        "patchTopBezierOffsets",
        "patchBottomBezierOffsets",
        "patchColors",
        "okLabPatchColors",
        "controlPoints",
        "draw",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "config",
        "Landroidx/compose/ui/graphics/MeshGradientConfig;",
        "drawPatch",
        "canvas",
        "Landroidx/compose/ui/graphics/Canvas;",
        "patchIdx",
        "rows",
        "columns",
        "hasBicubicColor",
        "",
        "positions",
        "colors",
        "leftBezierOffsets",
        "topBezierOffsets",
        "rightBezierOffsets",
        "bottomBezierOffsets",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "subdivisionsU",
        "subdivisionsV",
        "surfacePositions",
        "surfaceColors",
        "indices",
        "drawPatch-W8bZRI4",
        "(Landroidx/compose/ui/graphics/Canvas;IIIZ[F[I[F[F[F[FJII[F[I[S)V",
        "buildControlPointMatrix",
        "out",
        "computeBezierSurfacePoints",
        "outPositions",
        "computeCatmullRomSurfaceColors",
        "outColors",
        "computeBilinearSurfaceColors",
        "getPointIndex",
        "row",
        "col",
        "readPatchPositions",
        "inArray",
        "readPatchPositions-yzxVdVo",
        "(II[FJ[F)V",
        "readPatchColors",
        "buildIndexBuffer",
        "precomputeBasisArrays",
        "calculateSubdivisions",
        "Landroidx/compose/ui/unit/IntSize;",
        "calculateSubdivisions-2kb6nC0",
        "(II[FJ)J",
        "dist",
        "",
        "x1",
        "y1",
        "x2",
        "y2",
        "Companion",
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


# static fields
.field public static final $stable:I

.field public static final Companion:Landroidx/compose/ui/graphics/MeshGradientRendererImpl$Companion;

.field private static final MaxSubdivision:I = 0x40

.field private static final MinSubdivision:I = 0x4

.field private static final TargetPxPerSegment:F = 8.0f


# instance fields
.field private colorForwardDifferenceRowResults:[F

.field private colorsBuffer:[I

.field private final controlPoints:[F

.field private forwardDifferenceRowResultsX:[F

.field private forwardDifferenceRowResultsY:[F

.field private indexBuffer:[S

.field private lastSubdivisionU:I

.field private lastSubdivisionV:I

.field private final okLabPatchColors:[F

.field private final paint:Landroid/graphics/Paint;

.field private final patchBottomBezierOffsets:[F

.field private final patchColors:[I

.field private final patchLeftBezierOffsets:[F

.field private final patchPositions:[F

.field private final patchRightBezierOffsets:[F

.field private final patchTopBezierOffsets:[F

.field private positionsBuffer:[F

.field private vBernsteinBasis:[F

.field private vCatmullRomBasis:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->Companion:Landroidx/compose/ui/graphics/MeshGradientRendererImpl$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->paint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 38
    iput v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->lastSubdivisionU:I

    .line 39
    iput v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->lastSubdivisionV:I

    const/16 v0, 0x8

    .line 50
    new-array v1, v0, [F

    iput-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchPositions:[F

    .line 51
    new-array v1, v0, [F

    iput-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchLeftBezierOffsets:[F

    .line 52
    new-array v1, v0, [F

    iput-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchRightBezierOffsets:[F

    .line 53
    new-array v1, v0, [F

    iput-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchTopBezierOffsets:[F

    .line 54
    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchBottomBezierOffsets:[F

    const/16 v0, 0x10

    .line 55
    new-array v0, v0, [I

    iput-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchColors:[I

    const/16 v0, 0x40

    .line 56
    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->okLabPatchColors:[F

    const/16 v0, 0x20

    .line 57
    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->controlPoints:[F

    return-void
.end method

.method private final buildControlPointMatrix([F[F[F[F[F[F)V
    .locals 9

    const/4 p0, 0x0

    .line 191
    invoke-static {p0, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v0

    aget v1, p1, p0

    aput v1, p6, v0

    const/4 v0, 0x1

    .line 192
    invoke-static {p0, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v1

    aget v2, p1, v0

    aput v2, p6, v1

    const/4 v1, 0x3

    .line 193
    invoke-static {p0, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    const/4 v3, 0x2

    aget v4, p1, v3

    aput v4, p6, v2

    .line 194
    invoke-static {p0, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    aget v4, p1, v1

    aput v4, p6, v2

    .line 195
    invoke-static {v1, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    const/4 v4, 0x4

    aget v5, p1, v4

    aput v5, p6, v2

    .line 196
    invoke-static {v1, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    const/4 v5, 0x5

    aget v6, p1, v5

    aput v6, p6, v2

    .line 197
    invoke-static {v1, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    const/4 v6, 0x6

    aget v7, p1, v6

    aput v7, p6, v2

    .line 198
    invoke-static {v1, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    const/4 v7, 0x7

    aget p1, p1, v7

    aput p1, p6, v2

    .line 201
    invoke-static {p0, v0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    aget v2, p6, v2

    aget v8, p3, p0

    add-float/2addr v2, v8

    aput v2, p6, p1

    .line 202
    invoke-static {p0, v0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    aget v2, p6, v2

    aget v8, p3, v0

    add-float/2addr v2, v8

    aput v2, p6, p1

    .line 203
    invoke-static {p0, v3, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    aget v2, p6, v2

    aget v8, p2, v3

    add-float/2addr v2, v8

    aput v2, p6, p1

    .line 204
    invoke-static {p0, v3, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    aget v2, p6, v2

    aget v8, p2, v1

    add-float/2addr v2, v8

    aput v2, p6, p1

    .line 205
    invoke-static {v1, v0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v1, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    aget v2, p6, v2

    aget v8, p3, v4

    add-float/2addr v2, v8

    aput v2, p6, p1

    .line 206
    invoke-static {v1, v0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v1, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result v2

    aget v2, p6, v2

    aget p3, p3, v5

    add-float/2addr v2, p3

    aput v2, p6, p1

    .line 207
    invoke-static {v1, v3, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v1, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    aget v2, p2, v6

    add-float/2addr p3, v2

    aput p3, p6, p1

    .line 208
    invoke-static {v1, v3, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v1, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    aget p2, p2, v7

    add-float/2addr p3, p2

    aput p3, p6, p1

    .line 211
    invoke-static {v0, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    aget p3, p5, p0

    add-float/2addr p2, p3

    aput p2, p6, p1

    .line 212
    invoke-static {v0, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    aget p3, p5, v0

    add-float/2addr p2, p3

    aput p2, p6, p1

    .line 213
    invoke-static {v3, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v1, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    aget p3, p4, v4

    add-float/2addr p2, p3

    aput p2, p6, p1

    .line 214
    invoke-static {v3, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v1, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    aget p3, p4, v5

    add-float/2addr p2, p3

    aput p2, p6, p1

    .line 215
    invoke-static {v0, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    aget p3, p5, v3

    add-float/2addr p2, p3

    aput p2, p6, p1

    .line 216
    invoke-static {v0, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    aget p3, p5, v1

    add-float/2addr p2, p3

    aput p2, p6, p1

    .line 217
    invoke-static {v3, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v1, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    aget p3, p4, v6

    add-float/2addr p2, p3

    aput p2, p6, p1

    .line 218
    invoke-static {v3, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v1, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    aget p3, p4, v7

    add-float/2addr p2, p3

    aput p2, p6, p1

    .line 221
    invoke-static {v0, v0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, v0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    invoke-static {v0, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    add-float/2addr p2, p3

    invoke-static {p0, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    sub-float/2addr p2, p3

    aput p2, p6, p1

    .line 222
    invoke-static {v0, v0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, v0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    invoke-static {v0, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    add-float/2addr p2, p3

    invoke-static {p0, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    sub-float/2addr p2, p3

    aput p2, p6, p1

    .line 223
    invoke-static {v0, v3, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, v3, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    invoke-static {v0, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    add-float/2addr p2, p3

    invoke-static {p0, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    sub-float/2addr p2, p3

    aput p2, p6, p1

    .line 224
    invoke-static {v0, v3, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {p0, v3, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    invoke-static {v0, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    add-float/2addr p2, p3

    invoke-static {p0, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    sub-float/2addr p2, p3

    aput p2, p6, p1

    .line 225
    invoke-static {v3, v0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v3, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    invoke-static {v1, v0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    add-float/2addr p2, p3

    invoke-static {v1, p0, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    sub-float/2addr p2, p3

    aput p2, p6, p1

    .line 226
    invoke-static {v3, v0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v3, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    invoke-static {v1, v0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    add-float/2addr p2, p3

    invoke-static {v1, p0, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    sub-float/2addr p2, p3

    aput p2, p6, p1

    .line 227
    invoke-static {v3, v3, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    invoke-static {v3, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    invoke-static {v1, v3, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p3

    aget p3, p6, p3

    add-float/2addr p2, p3

    invoke-static {v1, v1, p0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p0

    aget p0, p6, p0

    sub-float/2addr p2, p0

    aput p2, p6, p1

    .line 228
    invoke-static {v3, v3, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p0

    invoke-static {v3, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p1

    aget p1, p6, p1

    invoke-static {v1, v3, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    add-float/2addr p1, p2

    invoke-static {v1, v1, v0}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix$idx(III)I

    move-result p2

    aget p2, p6, p2

    sub-float/2addr p1, p2

    aput p1, p6, p0

    return-void
.end method

.method private static final buildControlPointMatrix$idx(III)I
    .locals 0

    shl-int/lit8 p0, p0, 0x2

    add-int/2addr p0, p1

    shl-int/lit8 p0, p0, 0x1

    add-int/2addr p0, p2

    return p0
.end method

.method private final buildIndexBuffer(II)V
    .locals 11

    .line 565
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->indexBuffer:[S

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    add-int/lit8 p1, p1, -0x1

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    if-ge v1, p1, :cond_1

    add-int/lit8 v3, p2, -0x1

    move v4, v0

    :goto_1
    if-ge v4, v3, :cond_0

    mul-int v5, v1, p2

    add-int/2addr v5, v4

    int-to-short v6, v5

    add-int/lit8 v5, v5, 0x1

    int-to-short v5, v5

    add-int/lit8 v7, v1, 0x1

    mul-int/2addr v7, p2

    add-int/2addr v7, v4

    int-to-short v8, v7

    add-int/lit8 v7, v7, 0x1

    int-to-short v7, v7

    add-int/lit8 v9, v2, 0x1

    .line 573
    aput-short v6, p0, v2

    add-int/lit8 v10, v2, 0x2

    .line 574
    aput-short v8, p0, v9

    add-int/lit8 v8, v2, 0x3

    .line 575
    aput-short v7, p0, v10

    add-int/lit8 v9, v2, 0x4

    .line 576
    aput-short v6, p0, v8

    add-int/lit8 v6, v2, 0x5

    .line 577
    aput-short v7, p0, v9

    add-int/lit8 v2, v2, 0x6

    .line 578
    aput-short v5, p0, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private final calculateSubdivisions-2kb6nC0(II[FJ)J
    .locals 21

    move-object/from16 v0, p0

    move/from16 v1, p2

    mul-int v2, p1, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v4

    move v4, v3

    :goto_0
    const-wide v6, 0xffffffffL

    const/16 v8, 0x20

    if-ge v5, v2, :cond_0

    .line 640
    div-int v9, v5, v1

    .line 641
    rem-int v10, v5, v1

    .line 642
    invoke-direct {v0, v9, v10, v1}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result v11

    shl-int/lit8 v11, v11, 0x1

    add-int/lit8 v12, v10, 0x1

    .line 643
    invoke-direct {v0, v9, v12, v1}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result v13

    shl-int/lit8 v13, v13, 0x1

    add-int/lit8 v9, v9, 0x1

    .line 644
    invoke-direct {v0, v9, v10, v1}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result v10

    shl-int/lit8 v10, v10, 0x1

    .line 645
    invoke-direct {v0, v9, v12, v1}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result v9

    shl-int/lit8 v9, v9, 0x1

    .line 649
    aget v12, p3, v11

    shr-long v14, p4, v8

    long-to-int v8, v14

    .line 730
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    mul-float/2addr v12, v14

    add-int/lit8 v14, v11, 0x1

    .line 650
    aget v15, p3, v14

    and-long v6, p4, v6

    long-to-int v6, v6

    .line 733
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    mul-float/2addr v15, v7

    .line 651
    aget v7, p3, v13

    .line 736
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v16

    mul-float v7, v7, v16

    add-int/lit8 v16, v13, 0x1

    .line 652
    aget v17, p3, v16

    .line 739
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v18

    mul-float v1, v17, v18

    .line 648
    invoke-direct {v0, v12, v15, v7, v1}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->dist(FFFF)F

    move-result v1

    .line 655
    aget v7, p3, v10

    .line 742
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    mul-float/2addr v7, v12

    add-int/lit8 v12, v10, 0x1

    .line 656
    aget v15, p3, v12

    .line 745
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v17

    mul-float v15, v15, v17

    .line 657
    aget v17, p3, v9

    .line 748
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v18

    move/from16 p1, v1

    mul-float v1, v17, v18

    add-int/lit8 v17, v9, 0x1

    .line 658
    aget v18, p3, v17

    .line 751
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v19

    move/from16 v20, v2

    mul-float v2, v18, v19

    .line 654
    invoke-direct {v0, v7, v15, v1, v2}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->dist(FFFF)F

    move-result v1

    add-float v1, p1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    .line 662
    aget v7, p3, v11

    .line 754
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    mul-float/2addr v7, v11

    .line 663
    aget v11, p3, v14

    .line 757
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    mul-float/2addr v11, v14

    .line 664
    aget v10, p3, v10

    .line 760
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    mul-float/2addr v10, v14

    .line 665
    aget v12, p3, v12

    .line 763
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    mul-float/2addr v12, v14

    .line 661
    invoke-direct {v0, v7, v11, v10, v12}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->dist(FFFF)F

    move-result v7

    .line 668
    aget v10, p3, v13

    .line 766
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    mul-float/2addr v10, v11

    .line 669
    aget v11, p3, v16

    .line 769
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    mul-float/2addr v11, v12

    .line 670
    aget v9, p3, v9

    .line 772
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    mul-float/2addr v9, v8

    .line 671
    aget v8, p3, v17

    .line 775
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    mul-float/2addr v8, v6

    .line 667
    invoke-direct {v0, v10, v11, v9, v8}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->dist(FFFF)F

    move-result v6

    add-float/2addr v7, v6

    mul-float/2addr v7, v2

    .line 674
    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 675
    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-int/lit8 v5, v5, 0x1

    move/from16 v1, p2

    move/from16 v2, v20

    goto/16 :goto_0

    :cond_0
    const/high16 v0, 0x41000000    # 8.0f

    div-float/2addr v3, v0

    float-to-double v1, v3

    .line 679
    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v1, v1

    const/4 v2, 0x4

    const/16 v3, 0x40

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    div-float/2addr v4, v0

    float-to-double v4, v4

    .line 681
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-float v0, v4

    float-to-int v0, v0

    invoke-static {v0, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    int-to-long v1, v1

    shl-long/2addr v1, v8

    int-to-long v3, v0

    and-long/2addr v3, v6

    or-long/2addr v1, v3

    .line 776
    invoke-static {v1, v2}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v0

    return-wide v0
.end method

.method private final computeBezierSurfacePoints([FII[F)V
    .locals 24

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    .line 248
    iget-object v3, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->forwardDifferenceRowResultsX:[F

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 249
    iget-object v4, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->forwardDifferenceRowResultsY:[F

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    add-int/lit8 v5, v1, -0x1

    int-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    div-float/2addr v6, v5

    mul-float v5, v6, v6

    mul-float v7, v5, v6

    const/4 v9, 0x0

    :goto_0
    const/4 v10, 0x4

    if-ge v9, v10, :cond_1

    shl-int/lit8 v10, v9, 0x3

    .line 258
    aget v12, p1, v10

    neg-float v13, v12

    add-int/lit8 v14, v10, 0x2

    aget v14, p1, v14

    const/high16 v15, 0x40400000    # 3.0f

    mul-float v16, v14, v15

    add-float v13, v13, v16

    add-int/lit8 v16, v10, 0x4

    .line 259
    aget v16, p1, v16

    mul-float v17, v16, v15

    sub-float v13, v13, v17

    add-int/lit8 v17, v10, 0x6

    aget v17, p1, v17

    add-float v13, v13, v17

    mul-float/2addr v13, v7

    mul-float v17, v12, v15

    const/high16 v18, 0x40c00000    # 6.0f

    mul-float v19, v14, v18

    sub-float v17, v17, v19

    mul-float v16, v16, v15

    add-float v17, v17, v16

    mul-float v17, v17, v5

    add-float v16, v13, v17

    const/high16 v19, -0x3fc00000    # -3.0f

    mul-float v20, v12, v19

    mul-float/2addr v14, v15

    add-float v20, v20, v14

    mul-float v20, v20, v6

    add-float v16, v16, v20

    mul-float v13, v13, v18

    const/high16 v14, 0x40000000    # 2.0f

    mul-float v17, v17, v14

    add-float v17, v13, v17

    add-int/lit8 v20, v10, 0x1

    .line 272
    aget v8, p1, v20

    const/16 v20, 0x1

    neg-float v11, v8

    add-int/lit8 v21, v10, 0x3

    aget v21, p1, v21

    mul-float v22, v21, v15

    add-float v11, v11, v22

    add-int/lit8 v22, v10, 0x5

    .line 273
    aget v22, p1, v22

    mul-float v23, v22, v15

    sub-float v11, v11, v23

    add-int/lit8 v10, v10, 0x7

    aget v10, p1, v10

    add-float/2addr v11, v10

    mul-float/2addr v11, v7

    mul-float v10, v8, v15

    mul-float v23, v21, v18

    sub-float v10, v10, v23

    mul-float v22, v22, v15

    add-float v10, v10, v22

    mul-float/2addr v10, v5

    add-float v22, v11, v10

    mul-float v19, v19, v8

    mul-float v21, v21, v15

    add-float v19, v19, v21

    mul-float v19, v19, v6

    add-float v22, v22, v19

    mul-float v11, v11, v18

    mul-float/2addr v10, v14

    add-float/2addr v10, v11

    mul-int v14, v9, v1

    .line 288
    aput v12, v3, v14

    .line 289
    aput v8, v4, v14

    move v15, v12

    move/from16 v12, v20

    :goto_1
    if-ge v12, v1, :cond_0

    add-float v15, v15, v16

    add-float v16, v16, v17

    add-float v17, v17, v13

    add-float v8, v8, v22

    add-float v22, v22, v10

    add-float/2addr v10, v11

    add-int v18, v14, v12

    .line 298
    aput v15, v3, v18

    .line 299
    aput v8, v4, v18

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    :cond_1
    const/16 v20, 0x1

    .line 303
    iget-object v0, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->vBernsteinBasis:[F

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v2, :cond_3

    shl-int/lit8 v6, v5, 0x2

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v1, :cond_2

    mul-int v8, v7, v2

    add-int/2addr v8, v5

    shl-int/lit8 v8, v8, 0x1

    .line 310
    aget v9, v0, v6

    aget v10, v3, v7

    mul-float/2addr v9, v10

    add-int/lit8 v10, v6, 0x1

    .line 311
    aget v11, v0, v10

    add-int v12, v1, v7

    aget v13, v3, v12

    mul-float/2addr v11, v13

    add-float/2addr v9, v11

    add-int/lit8 v11, v6, 0x2

    .line 312
    aget v13, v0, v11

    shl-int/lit8 v14, v1, 0x1

    add-int/2addr v14, v7

    aget v15, v3, v14

    mul-float/2addr v13, v15

    add-float/2addr v9, v13

    add-int/lit8 v13, v6, 0x3

    .line 313
    aget v15, v0, v13

    mul-int/lit8 v16, v1, 0x3

    add-int v16, v16, v7

    aget v17, v3, v16

    mul-float v15, v15, v17

    add-float/2addr v9, v15

    .line 310
    aput v9, p4, v8

    add-int/lit8 v8, v8, 0x1

    .line 315
    aget v9, v0, v6

    aget v15, v4, v7

    mul-float/2addr v9, v15

    .line 316
    aget v10, v0, v10

    aget v12, v4, v12

    mul-float/2addr v10, v12

    add-float/2addr v9, v10

    .line 317
    aget v10, v0, v11

    aget v11, v4, v14

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    .line 318
    aget v10, v0, v13

    aget v11, v4, v16

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    .line 315
    aput v9, p4, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method private final computeBilinearSurfaceColors([III[I)V
    .locals 21

    move/from16 v0, p2

    move/from16 v1, p3

    add-int/lit8 v2, v0, -0x1

    int-to-float v2, v2

    add-int/lit8 v3, v1, -0x1

    int-to-float v3, v3

    const/4 v4, 0x1

    .line 469
    invoke-static {v4, v4}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->computeBilinearSurfaceColors$colorIdx(II)I

    move-result v5

    aget v5, p1, v5

    invoke-static {v5}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v5

    const/4 v7, 0x2

    .line 470
    invoke-static {v4, v7}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->computeBilinearSurfaceColors$colorIdx(II)I

    move-result v8

    aget v8, p1, v8

    invoke-static {v8}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v8

    .line 471
    invoke-static {v7, v4}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->computeBilinearSurfaceColors$colorIdx(II)I

    move-result v4

    aget v4, p1, v4

    invoke-static {v4}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v10

    .line 472
    invoke-static {v7, v7}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->computeBilinearSurfaceColors$colorIdx(II)I

    move-result v4

    aget v4, p1, v4

    invoke-static {v4}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v12

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v0, :cond_1

    int-to-float v14, v7

    div-float/2addr v14, v2

    move/from16 p0, v2

    move v15, v3

    .line 476
    invoke-static {v5, v6, v8, v9, v14}, Landroidx/compose/ui/graphics/ColorKt;->lerp-jxsXWHM(JJF)J

    move-result-wide v2

    move-wide/from16 v16, v5

    .line 477
    invoke-static {v10, v11, v12, v13, v14}, Landroidx/compose/ui/graphics/ColorKt;->lerp-jxsXWHM(JJF)J

    move-result-wide v4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v1, :cond_0

    int-to-float v14, v6

    div-float/2addr v14, v15

    mul-int v18, v7, v1

    add-int v18, v18, v6

    .line 480
    invoke-static {v2, v3, v4, v5, v14}, Landroidx/compose/ui/graphics/ColorKt;->lerp-jxsXWHM(JJF)J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v14

    aput v14, p4, v18

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, p0

    move v3, v15

    move-wide/from16 v5, v16

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static final computeBilinearSurfaceColors$colorIdx(II)I
    .locals 0

    shl-int/lit8 p0, p0, 0x2

    add-int/2addr p0, p1

    return p0
.end method

.method private final computeCatmullRomSurfaceColors([III[I)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x10

    const/4 v6, 0x3

    if-ge v4, v5, :cond_0

    .line 342
    aget v5, p1, v4

    invoke-static {v5}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v7

    sget-object v5, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->INSTANCE:Landroidx/compose/ui/graphics/colorspace/ColorSpaces;

    invoke-virtual {v5}, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->getOklab()Landroidx/compose/ui/graphics/colorspace/ColorSpace;

    move-result-object v5

    invoke-static {v7, v8, v5}, Landroidx/compose/ui/graphics/Color;->convert-vNxB06k(JLandroidx/compose/ui/graphics/colorspace/ColorSpace;)J

    move-result-wide v7

    .line 343
    iget-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->okLabPatchColors:[F

    shl-int/lit8 v9, v4, 0x2

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/Color;->getRed-impl(J)F

    move-result v10

    aput v10, v5, v9

    .line 344
    iget-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->okLabPatchColors:[F

    add-int/lit8 v10, v9, 0x1

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/Color;->getGreen-impl(J)F

    move-result v11

    aput v11, v5, v10

    .line 345
    iget-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->okLabPatchColors:[F

    add-int/lit8 v10, v9, 0x2

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/Color;->getBlue-impl(J)F

    move-result v11

    aput v11, v5, v10

    .line 346
    iget-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->okLabPatchColors:[F

    add-int/2addr v9, v6

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/Color;->getAlpha-impl(J)F

    move-result v6

    aput v6, v5, v9

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 349
    :cond_0
    iget-object v4, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->colorForwardDifferenceRowResults:[F

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    add-int/lit8 v5, v1, -0x1

    int-to-float v5, v5

    const/high16 v7, 0x3f800000    # 1.0f

    div-float v5, v7, v5

    mul-float v8, v5, v5

    mul-float v9, v8, v5

    const/4 v10, 0x0

    :goto_1
    const/4 v11, 0x4

    if-ge v10, v11, :cond_5

    shl-int/lit8 v12, v10, 0x4

    const/4 v13, 0x0

    :goto_2
    if-ge v13, v11, :cond_4

    .line 359
    iget-object v14, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->okLabPatchColors:[F

    add-int v15, v12, v13

    aget v15, v14, v15

    neg-float v3, v15

    add-int/lit8 v16, v12, 0x4

    add-int v16, v16, v13

    .line 360
    aget v7, v14, v16

    const/high16 v16, 0x40400000    # 3.0f

    mul-float v17, v7, v16

    add-float v3, v3, v17

    add-int/lit8 v17, v12, 0x8

    add-int v17, v17, v13

    .line 361
    aget v17, v14, v17

    mul-float v16, v16, v17

    sub-float v3, v3, v16

    add-int/lit8 v16, v12, 0xc

    add-int v16, v16, v13

    .line 362
    aget v14, v14, v16

    add-float/2addr v3, v14

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v3, v3, v16

    mul-float/2addr v3, v9

    const/high16 v18, 0x40000000    # 2.0f

    mul-float v19, v15, v18

    const/high16 v20, 0x40a00000    # 5.0f

    mul-float v20, v20, v7

    sub-float v19, v19, v20

    const/high16 v20, 0x40800000    # 4.0f

    mul-float v20, v20, v17

    add-float v19, v19, v20

    sub-float v19, v19, v14

    mul-float v19, v19, v16

    mul-float v19, v19, v8

    add-float v14, v3, v19

    neg-float v15, v15

    add-float v15, v15, v17

    mul-float v15, v15, v16

    mul-float/2addr v15, v5

    add-float/2addr v14, v15

    const/high16 v15, 0x40c00000    # 6.0f

    mul-float/2addr v3, v15

    mul-float v19, v19, v18

    add-float v19, v3, v19

    mul-int v15, v10, v1

    shl-int/lit8 v15, v15, 0x2

    if-ge v13, v6, :cond_1

    .line 385
    sget-object v16, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->INSTANCE:Landroidx/compose/ui/graphics/colorspace/ColorSpaces;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->getOklab()Landroidx/compose/ui/graphics/colorspace/ColorSpace;

    move-result-object v11

    invoke-virtual {v11, v13}, Landroidx/compose/ui/graphics/colorspace/ColorSpace;->getMinValue(I)F

    move-result v11

    goto :goto_3

    :cond_1
    const/4 v11, 0x0

    :goto_3
    if-ge v13, v6, :cond_2

    .line 386
    sget-object v16, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->INSTANCE:Landroidx/compose/ui/graphics/colorspace/ColorSpaces;

    move/from16 v18, v6

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->getOklab()Landroidx/compose/ui/graphics/colorspace/ColorSpace;

    move-result-object v6

    invoke-virtual {v6, v13}, Landroidx/compose/ui/graphics/colorspace/ColorSpace;->getMaxValue(I)F

    move-result v6

    goto :goto_4

    :cond_2
    move/from16 v18, v6

    const/high16 v6, 0x3f800000    # 1.0f

    :goto_4
    add-int v16, v15, v13

    .line 389
    invoke-static {v7, v11, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v20

    aput v20, v4, v16

    const/16 v16, 0x1

    move/from16 v22, v16

    move/from16 v16, v3

    move/from16 v3, v22

    :goto_5
    if-ge v3, v1, :cond_3

    add-float/2addr v7, v14

    add-float v14, v14, v19

    add-float v19, v19, v16

    shl-int/lit8 v20, v3, 0x2

    add-int v20, v15, v20

    add-int v20, v20, v13

    .line 396
    invoke-static {v7, v11, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v21

    aput v21, v4, v20

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_3
    add-int/lit8 v13, v13, 0x1

    move/from16 v6, v18

    const/4 v11, 0x4

    goto/16 :goto_2

    :cond_4
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_1

    :cond_5
    move/from16 v18, v6

    .line 401
    iget-object v0, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->vCatmullRomBasis:[F

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_7

    shl-int/lit8 v5, v3, 0x2

    shl-int/lit8 v6, v1, 0x2

    add-int/2addr v6, v5

    shl-int/lit8 v7, v1, 0x3

    add-int/2addr v7, v5

    mul-int/lit8 v8, v1, 0xc

    add-int/2addr v8, v5

    const/4 v9, 0x0

    :goto_7
    if-ge v9, v2, :cond_6

    shl-int/lit8 v10, v9, 0x2

    .line 412
    aget v11, v0, v10

    aget v12, v4, v5

    mul-float/2addr v12, v11

    add-int/lit8 v13, v10, 0x1

    .line 413
    aget v13, v0, v13

    aget v14, v4, v6

    mul-float/2addr v14, v13

    add-float/2addr v12, v14

    add-int/lit8 v14, v10, 0x2

    .line 414
    aget v14, v0, v14

    aget v15, v4, v7

    mul-float/2addr v15, v14

    add-float/2addr v12, v15

    add-int/lit8 v10, v10, 0x3

    .line 415
    aget v10, v0, v10

    aget v15, v4, v8

    mul-float/2addr v15, v10

    add-float/2addr v12, v15

    add-int/lit8 v15, v5, 0x1

    .line 417
    aget v15, v4, v15

    mul-float/2addr v15, v11

    add-int/lit8 v16, v6, 0x1

    .line 418
    aget v16, v4, v16

    mul-float v16, v16, v13

    add-float v15, v15, v16

    add-int/lit8 v16, v7, 0x1

    .line 419
    aget v16, v4, v16

    mul-float v16, v16, v14

    add-float v15, v15, v16

    add-int/lit8 v16, v8, 0x1

    .line 420
    aget v16, v4, v16

    mul-float v16, v16, v10

    add-float v15, v15, v16

    add-int/lit8 v16, v5, 0x2

    .line 422
    aget v16, v4, v16

    mul-float v16, v16, v11

    add-int/lit8 v17, v6, 0x2

    .line 423
    aget v17, v4, v17

    mul-float v17, v17, v13

    add-float v16, v16, v17

    add-int/lit8 v17, v7, 0x2

    .line 424
    aget v17, v4, v17

    mul-float v17, v17, v14

    add-float v16, v16, v17

    add-int/lit8 v17, v8, 0x2

    .line 425
    aget v17, v4, v17

    mul-float v17, v17, v10

    move-object/from16 v19, v0

    add-float v0, v16, v17

    add-int/lit8 v16, v5, 0x3

    .line 427
    aget v16, v4, v16

    mul-float v11, v11, v16

    add-int/lit8 v16, v6, 0x3

    .line 428
    aget v16, v4, v16

    mul-float v13, v13, v16

    add-float/2addr v11, v13

    add-int/lit8 v13, v7, 0x3

    .line 429
    aget v13, v4, v13

    mul-float/2addr v14, v13

    add-float/2addr v11, v14

    add-int/lit8 v13, v8, 0x3

    .line 430
    aget v13, v4, v13

    mul-float/2addr v10, v13

    add-float/2addr v11, v10

    mul-int v10, v3, v2

    add-int/2addr v10, v9

    .line 438
    sget-object v13, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->INSTANCE:Landroidx/compose/ui/graphics/colorspace/ColorSpaces;

    invoke-virtual {v13}, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->getOklab()Landroidx/compose/ui/graphics/colorspace/ColorSpace;

    move-result-object v13

    .line 433
    invoke-static {v12, v15, v0, v11, v13}, Landroidx/compose/ui/graphics/ColorKt;->Color(FFFFLandroidx/compose/ui/graphics/colorspace/ColorSpace;)J

    move-result-wide v11

    .line 440
    sget-object v0, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->INSTANCE:Landroidx/compose/ui/graphics/colorspace/ColorSpaces;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/colorspace/ColorSpaces;->getSrgb()Landroidx/compose/ui/graphics/colorspace/Rgb;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/graphics/colorspace/ColorSpace;

    invoke-static {v11, v12, v0}, Landroidx/compose/ui/graphics/Color;->convert-vNxB06k(JLandroidx/compose/ui/graphics/colorspace/ColorSpace;)J

    move-result-wide v11

    .line 441
    invoke-static {v11, v12}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v0

    aput v0, p4, v10

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v19

    goto/16 :goto_7

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_6

    :cond_7
    return-void
.end method

.method private final dist(FFFF)F
    .locals 0

    sub-float/2addr p3, p1

    sub-float/2addr p4, p2

    mul-float/2addr p3, p3

    mul-float/2addr p4, p4

    add-float/2addr p3, p4

    float-to-double p0, p3

    .line 688
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private final drawPatch-W8bZRI4(Landroidx/compose/ui/graphics/Canvas;IIIZ[F[I[F[F[F[FJII[F[I[S)V
    .locals 13

    move/from16 v7, p14

    move/from16 v8, p15

    move-object/from16 v9, p16

    move-object/from16 v10, p17

    .line 140
    iget-object v6, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchPositions:[F

    move-object v0, p0

    move v1, p2

    move/from16 v2, p4

    move-object/from16 v3, p6

    move-wide/from16 v4, p12

    invoke-direct/range {v0 .. v6}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->readPatchPositions-yzxVdVo(II[FJ[F)V

    .line 141
    iget-object v6, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchLeftBezierOffsets:[F

    move-object/from16 v3, p8

    invoke-direct/range {v0 .. v6}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->readPatchPositions-yzxVdVo(II[FJ[F)V

    .line 142
    iget-object v6, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchRightBezierOffsets:[F

    move-object/from16 v3, p10

    invoke-direct/range {v0 .. v6}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->readPatchPositions-yzxVdVo(II[FJ[F)V

    .line 143
    iget-object v6, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchTopBezierOffsets:[F

    move-object/from16 v3, p9

    invoke-direct/range {v0 .. v6}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->readPatchPositions-yzxVdVo(II[FJ[F)V

    .line 144
    iget-object v6, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchBottomBezierOffsets:[F

    move-object/from16 v3, p11

    invoke-direct/range {v0 .. v6}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->readPatchPositions-yzxVdVo(II[FJ[F)V

    .line 145
    iget-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchColors:[I

    move-object/from16 p8, p0

    move/from16 p9, p2

    move/from16 p10, p3

    move/from16 p11, p4

    move-object/from16 p12, p7

    move-object/from16 p13, v1

    invoke-direct/range {p8 .. p13}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->readPatchColors(III[I[I)V

    .line 148
    iget-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchPositions:[F

    .line 149
    iget-object v2, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchLeftBezierOffsets:[F

    .line 150
    iget-object v3, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchRightBezierOffsets:[F

    .line 151
    iget-object v4, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchTopBezierOffsets:[F

    .line 152
    iget-object v5, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchBottomBezierOffsets:[F

    .line 153
    iget-object v6, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->controlPoints:[F

    move-object/from16 p6, p0

    move-object/from16 p7, v1

    move-object/from16 p8, v2

    move-object/from16 p9, v3

    move-object/from16 p10, v4

    move-object/from16 p11, v5

    move-object/from16 p12, v6

    .line 147
    invoke-direct/range {p6 .. p12}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildControlPointMatrix([F[F[F[F[F[F)V

    .line 155
    iget-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->controlPoints:[F

    invoke-direct {p0, v1, v7, v8, v9}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->computeBezierSurfacePoints([FII[F)V

    .line 160
    iget-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->patchColors:[I

    if-eqz p5, :cond_0

    .line 158
    invoke-direct {p0, v1, v7, v8, v10}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->computeCatmullRomSurfaceColors([III[I)V

    goto :goto_0

    .line 160
    :cond_0
    invoke-direct {p0, v1, v7, v8, v10}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->computeBilinearSurfaceColors([III[I)V

    .line 163
    :goto_0
    invoke-static {p1}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v1

    .line 164
    sget-object v2, Landroid/graphics/Canvas$VertexMode;->TRIANGLES:Landroid/graphics/Canvas$VertexMode;

    .line 165
    array-length v3, v9

    move-object/from16 v4, p18

    .line 174
    array-length v5, v4

    .line 175
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 p12, v0

    move-object p0, v1

    move-object p1, v2

    move p2, v3

    move-object/from16 p9, v4

    move/from16 p11, v5

    move/from16 p4, v6

    move-object/from16 p5, v7

    move/from16 p6, v8

    move-object/from16 p3, v9

    move-object/from16 p7, v10

    move/from16 p8, v11

    move/from16 p10, v12

    .line 163
    invoke-virtual/range {p0 .. p12}, Landroid/graphics/Canvas;->drawVertices(Landroid/graphics/Canvas$VertexMode;I[FI[FI[II[SIILandroid/graphics/Paint;)V

    return-void
.end method

.method private final getPointIndex(III)I
    .locals 0

    add-int/lit8 p3, p3, 0x1

    mul-int/2addr p1, p3

    add-int/2addr p1, p2

    return p1
.end method

.method private final precomputeBasisArrays(I)V
    .locals 13

    .line 589
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->vBernsteinBasis:[F

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v0, v0

    shl-int/lit8 v1, p1, 0x2

    if-eq v0, v1, :cond_1

    :cond_0
    shl-int/lit8 v0, p1, 0x2

    .line 590
    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->vBernsteinBasis:[F

    .line 592
    :cond_1
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->vBernsteinBasis:[F

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    add-int/lit8 v1, p1, -0x1

    int-to-float v1, v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/high16 v4, -0x3fc00000    # -3.0f

    const/high16 v5, 0x40400000    # 3.0f

    if-ge v3, p1, :cond_2

    int-to-float v6, v3

    div-float/2addr v6, v1

    mul-float v7, v6, v6

    mul-float v8, v7, v6

    shl-int/lit8 v9, v3, 0x2

    neg-float v10, v8

    mul-float v11, v7, v5

    add-float/2addr v10, v11

    mul-float/2addr v6, v5

    sub-float/2addr v10, v6

    const/high16 v12, 0x3f800000    # 1.0f

    add-float/2addr v10, v12

    .line 599
    aput v10, v0, v9

    add-int/lit8 v10, v9, 0x1

    mul-float/2addr v5, v8

    const/high16 v12, 0x40c00000    # 6.0f

    mul-float/2addr v7, v12

    sub-float/2addr v5, v7

    add-float/2addr v5, v6

    .line 600
    aput v5, v0, v10

    add-int/lit8 v5, v9, 0x2

    mul-float/2addr v4, v8

    add-float/2addr v4, v11

    .line 601
    aput v4, v0, v5

    add-int/lit8 v9, v9, 0x3

    .line 602
    aput v8, v0, v9

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 605
    :cond_2
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->vCatmullRomBasis:[F

    if-eqz v0, :cond_3

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v0, v0

    shl-int/lit8 v3, p1, 0x2

    if-eq v0, v3, :cond_4

    :cond_3
    shl-int/lit8 v0, p1, 0x2

    .line 606
    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->vCatmullRomBasis:[F

    .line 608
    :cond_4
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->vCatmullRomBasis:[F

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_1
    if-ge v2, p1, :cond_5

    int-to-float v0, v2

    div-float/2addr v0, v1

    mul-float v3, v0, v0

    mul-float v6, v3, v0

    shl-int/lit8 v7, v2, 0x2

    neg-float v8, v6

    const/high16 v9, 0x40000000    # 2.0f

    mul-float v10, v3, v9

    add-float/2addr v8, v10

    sub-float/2addr v8, v0

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v8, v10

    .line 614
    aput v8, p0, v7

    add-int/lit8 v8, v7, 0x1

    mul-float v11, v6, v5

    const/high16 v12, 0x40a00000    # 5.0f

    mul-float/2addr v12, v3

    sub-float/2addr v11, v12

    add-float/2addr v11, v9

    mul-float/2addr v11, v10

    .line 615
    aput v11, p0, v8

    add-int/lit8 v8, v7, 0x2

    mul-float v9, v6, v4

    const/high16 v11, 0x40800000    # 4.0f

    mul-float/2addr v11, v3

    add-float/2addr v9, v11

    add-float/2addr v9, v0

    mul-float/2addr v9, v10

    .line 616
    aput v9, p0, v8

    add-int/lit8 v7, v7, 0x3

    sub-float/2addr v6, v3

    mul-float/2addr v6, v10

    .line 617
    aput v6, p0, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method private final readPatchColors(III[I[I)V
    .locals 8

    .line 550
    div-int v0, p1, p3

    .line 551
    rem-int/2addr p1, p3

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_0

    add-int/lit8 v5, v0, -0x1

    add-int/2addr v5, v2

    .line 554
    invoke-static {v5, v1, p2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    add-int/lit8 v6, p1, -0x1

    add-int/2addr v6, v4

    .line 555
    invoke-static {v6, v1, p3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    shl-int/lit8 v7, v2, 0x2

    add-int/2addr v7, v4

    .line 557
    invoke-direct {p0, v5, v6, p3}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result v5

    .line 558
    aget v5, p4, v5

    aput v5, p5, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private final readPatchPositions-yzxVdVo(II[FJ[F)V
    .locals 8

    const/4 v0, 0x0

    if-nez p3, :cond_1

    .line 513
    array-length p0, p6

    :goto_0
    if-ge v0, p0, :cond_0

    const/4 p1, 0x0

    .line 514
    aput p1, p6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void

    .line 518
    :cond_1
    div-int v1, p1, p2

    .line 519
    rem-int/2addr p1, p2

    .line 520
    invoke-direct {p0, v1, p1, p2}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result v2

    const/4 v3, 0x1

    shl-int/2addr v2, v3

    add-int/lit8 v4, p1, 0x1

    .line 521
    invoke-direct {p0, v1, v4, p2}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result v5

    shl-int/2addr v5, v3

    add-int/2addr v1, v3

    .line 522
    invoke-direct {p0, v1, p1, p2}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result p1

    shl-int/2addr p1, v3

    .line 523
    invoke-direct {p0, v1, v4, p2}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->getPointIndex(III)I

    move-result p0

    shl-int/2addr p0, v3

    .line 524
    aget p2, p3, v2

    const/16 v1, 0x20

    shr-long v6, p4, v1

    long-to-int v1, v6

    .line 706
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    mul-float/2addr p2, v4

    .line 524
    aput p2, p6, v0

    add-int/2addr v2, v3

    .line 525
    aget p2, p3, v2

    const-wide v6, 0xffffffffL

    and-long/2addr p4, v6

    long-to-int p4, p4

    .line 709
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p5

    mul-float/2addr p2, p5

    .line 525
    aput p2, p6, v3

    .line 526
    aget p2, p3, v5

    .line 712
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p5

    mul-float/2addr p2, p5

    const/4 p5, 0x2

    .line 526
    aput p2, p6, p5

    add-int/2addr v5, v3

    .line 527
    aget p2, p3, v5

    .line 715
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p5

    mul-float/2addr p2, p5

    const/4 p5, 0x3

    .line 527
    aput p2, p6, p5

    .line 528
    aget p2, p3, p1

    .line 718
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p5

    mul-float/2addr p2, p5

    const/4 p5, 0x4

    .line 528
    aput p2, p6, p5

    add-int/2addr p1, v3

    .line 529
    aget p1, p3, p1

    .line 721
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    mul-float/2addr p1, p2

    const/4 p2, 0x5

    .line 529
    aput p1, p6, p2

    .line 530
    aget p1, p3, p0

    .line 724
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    mul-float/2addr p1, p2

    const/4 p2, 0x6

    .line 530
    aput p1, p6, p2

    add-int/2addr p0, v3

    .line 531
    aget p0, p3, p0

    .line 727
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    mul-float/2addr p0, p1

    const/4 p1, 0x7

    .line 531
    aput p0, p6, p1

    return-void
.end method


# virtual methods
.method public draw(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/MeshGradientConfig;)V
    .locals 20

    .line 60
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->getRows()I

    move-result v1

    .line 61
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->getColumns()I

    move-result v2

    .line 62
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->getPositions()[F

    move-result-object v3

    .line 63
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->getColors()[I

    move-result-object v7

    .line 64
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->getLeftBezierOffsets()[F

    move-result-object v8

    .line 65
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->getTopBezierOffsets()[F

    move-result-object v9

    .line 66
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->getRightBezierOffsets()[F

    move-result-object v10

    .line 67
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->getBottomBezierOffsets()[F

    move-result-object v11

    .line 68
    invoke-virtual/range {p2 .. p2}, Landroidx/compose/ui/graphics/MeshGradientConfig;->hasBicubicColor()Z

    move-result v6

    .line 70
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->calculateSubdivisions-2kb6nC0(II[FJ)J

    move-result-wide v4

    const/16 v12, 0x20

    shr-long v12, v4, v12

    long-to-int v14, v12

    const-wide v12, 0xffffffffL

    and-long/2addr v4, v12

    long-to-int v15, v4

    mul-int v4, v14, v15

    .line 74
    iget-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->indexBuffer:[S

    if-eqz v5, :cond_0

    .line 75
    iget v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->lastSubdivisionU:I

    if-ne v5, v14, :cond_0

    .line 76
    iget v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->lastSubdivisionV:I

    if-eq v5, v15, :cond_1

    :cond_0
    add-int/lit8 v5, v14, -0x1

    add-int/lit8 v12, v15, -0x1

    mul-int/2addr v5, v12

    mul-int/lit8 v5, v5, 0x6

    .line 78
    new-array v5, v5, [S

    iput-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->indexBuffer:[S

    shl-int/lit8 v5, v14, 0x2

    .line 79
    new-array v12, v5, [F

    iput-object v12, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->forwardDifferenceRowResultsX:[F

    .line 80
    new-array v5, v5, [F

    iput-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->forwardDifferenceRowResultsY:[F

    shl-int/lit8 v5, v14, 0x4

    .line 81
    new-array v5, v5, [F

    iput-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->colorForwardDifferenceRowResults:[F

    shl-int/lit8 v5, v4, 0x1

    .line 82
    new-array v5, v5, [F

    iput-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->positionsBuffer:[F

    .line 84
    new-array v4, v4, [I

    .line 83
    iput-object v4, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->colorsBuffer:[I

    .line 86
    invoke-direct {v0, v14, v15}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->buildIndexBuffer(II)V

    .line 87
    invoke-direct {v0, v15}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->precomputeBasisArrays(I)V

    .line 88
    iput v14, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->lastSubdivisionU:I

    .line 89
    iput v15, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->lastSubdivisionV:I

    .line 92
    :cond_1
    iget-object v4, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->indexBuffer:[S

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 94
    iget-object v5, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->positionsBuffer:[F

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 96
    iget-object v12, v0, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->colorsBuffer:[I

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    mul-int v13, v1, v2

    const/16 v16, 0x0

    move/from16 v0, v16

    :goto_0
    if-ge v0, v13, :cond_2

    .line 100
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v16

    move-object/from16 v17, v12

    move/from16 v18, v13

    .line 111
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v12

    move-object/from16 v19, v3

    move v3, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v5

    move v5, v6

    move-object/from16 v6, v19

    move/from16 v19, v18

    move-object/from16 v18, v4

    move v4, v2

    move v2, v0

    move-object/from16 v0, p0

    .line 99
    invoke-direct/range {v0 .. v18}, Landroidx/compose/ui/graphics/MeshGradientRendererImpl;->drawPatch-W8bZRI4(Landroidx/compose/ui/graphics/Canvas;IIIZ[F[I[F[F[F[FJII[F[I[S)V

    move v0, v2

    move v1, v3

    move v2, v4

    move-object v3, v6

    add-int/lit8 v0, v0, 0x1

    move v6, v5

    move-object/from16 v5, v16

    move-object/from16 v12, v17

    move-object/from16 v4, v18

    move/from16 v13, v19

    goto :goto_0

    :cond_2
    return-void
.end method
