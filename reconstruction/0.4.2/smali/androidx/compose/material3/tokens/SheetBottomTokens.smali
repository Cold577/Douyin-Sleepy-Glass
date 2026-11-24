.class public final Landroidx/compose/material3/tokens/SheetBottomTokens;
.super Ljava/lang/Object;
.source "SheetBottomTokens.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSheetBottomTokens.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SheetBottomTokens.kt\nandroidx/compose/material3/tokens/SheetBottomTokens\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 ElevationTokens.kt\nandroidx/compose/material3/tokens/ElevationTokens\n*L\n1#1,51:1\n123#2:52\n123#2:53\n123#2:55\n123#2:57\n28#3:54\n28#3:56\n*S KotlinDebug\n*F\n+ 1 SheetBottomTokens.kt\nandroidx/compose/material3/tokens/SheetBottomTokens\n*L\n34#1:52\n37#1:53\n43#1:55\n46#1:57\n43#1:54\n46#1:56\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\r\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0012\u0010\u0004\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0007R\u0012\u0010\u0008\u001a\u00020\t8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u0007R\u0012\u0010\u000b\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\u0007R\u0012\u0010\r\u001a\u00020\u000e8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0010R\u0012\u0010\u0011\u001a\u00020\u000e8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0012\u0010\u0010R\u0012\u0010\u0013\u001a\u00020\t8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0007R\u0012\u0010\u0015\u001a\u00020\u000e8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0010R\u0012\u0010\u0017\u001a\u00020\u000e8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0018\u0010\u0010R\u0012\u0010\u0019\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u001a\u0010\u0007\u00a8\u0006\u001b"
    }
    d2 = {
        "Landroidx/compose/material3/tokens/SheetBottomTokens;",
        "",
        "<init>",
        "()V",
        "DockedContainerColor",
        "Landroidx/compose/material3/tokens/ColorToken;",
        "getDockedContainerColor-NyzneTY",
        "()I",
        "DockedContainerShape",
        "Landroidx/compose/material3/tokens/ShapeToken;",
        "getDockedContainerShape-9JTCj0c",
        "DockedDragHandleColor",
        "getDockedDragHandleColor-NyzneTY",
        "DockedDragHandleHeight",
        "Landroidx/compose/ui/unit/Dp;",
        "getDockedDragHandleHeight-D9Ej5fM",
        "()F",
        "DockedDragHandleWidth",
        "getDockedDragHandleWidth-D9Ej5fM",
        "DockedMinimizedContainerShape",
        "getDockedMinimizedContainerShape-9JTCj0c",
        "DockedModalContainerElevation",
        "getDockedModalContainerElevation-D9Ej5fM",
        "DockedStandardContainerElevation",
        "getDockedStandardContainerElevation-D9Ej5fM",
        "FocusIndicatorColor",
        "getFocusIndicatorColor-NyzneTY",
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

.field public static final INSTANCE:Landroidx/compose/material3/tokens/SheetBottomTokens;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/tokens/SheetBottomTokens;

    invoke-direct {v0}, Landroidx/compose/material3/tokens/SheetBottomTokens;-><init>()V

    sput-object v0, Landroidx/compose/material3/tokens/SheetBottomTokens;->INSTANCE:Landroidx/compose/material3/tokens/SheetBottomTokens;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDockedContainerColor-NyzneTY()I
    .locals 0

    .line 25
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerLow-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getDockedContainerShape-9JTCj0c()I
    .locals 0

    .line 28
    sget-object p0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerExtraLargeTop-9JTCj0c()I

    move-result p0

    return p0
.end method

.method public final getDockedDragHandleColor-NyzneTY()I
    .locals 0

    .line 31
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurfaceVariant-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getDockedDragHandleHeight-D9Ej5fM()F
    .locals 0

    const/high16 p0, 0x40800000    # 4.0f

    .line 52
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getDockedDragHandleWidth-D9Ej5fM()F
    .locals 0

    const/high16 p0, 0x42000000    # 32.0f

    .line 53
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getDockedMinimizedContainerShape-9JTCj0c()I
    .locals 0

    .line 40
    sget-object p0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerNone-9JTCj0c()I

    move-result p0

    return p0
.end method

.method public final getDockedModalContainerElevation-D9Ej5fM()F
    .locals 0

    .line 43
    sget-object p0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/high16 p0, 0x3f800000    # 1.0f

    .line 55
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getDockedStandardContainerElevation-D9Ej5fM()F
    .locals 0

    .line 46
    sget-object p0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/high16 p0, 0x3f800000    # 1.0f

    .line 57
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getFocusIndicatorColor-NyzneTY()I
    .locals 0

    .line 49
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSecondary-NyzneTY()I

    move-result p0

    return p0
.end method
