.class public final Landroidx/compose/material3/tokens/FabSecondaryContainerTokens;
.super Ljava/lang/Object;
.source "FabSecondaryContainerTokens.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFabSecondaryContainerTokens.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FabSecondaryContainerTokens.kt\nandroidx/compose/material3/tokens/FabSecondaryContainerTokens\n+ 2 ElevationTokens.kt\nandroidx/compose/material3/tokens/ElevationTokens\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,49:1\n34#2:50\n34#2:52\n37#2:54\n34#2:56\n123#3:51\n123#3:53\n123#3:55\n123#3:57\n*S KotlinDebug\n*F\n+ 1 FabSecondaryContainerTokens.kt\nandroidx/compose/material3/tokens/FabSecondaryContainerTokens\n*L\n26#1:50\n29#1:52\n35#1:54\n44#1:56\n26#1:51\n29#1:53\n35#1:55\n44#1:57\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0011\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0012\u0010\u0004\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0007R\u0012\u0010\u0008\u001a\u00020\t8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u000bR\u0012\u0010\u000c\u001a\u00020\t8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000bR\u0012\u0010\u000e\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0007R\u0012\u0010\u0010\u001a\u00020\t8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0011\u0010\u000bR\u0012\u0010\u0012\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u0007R\u0012\u0010\u0014\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0007R\u0012\u0010\u0016\u001a\u00020\t8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u000bR\u0012\u0010\u0018\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\u0007\u00a8\u0006\u001a"
    }
    d2 = {
        "Landroidx/compose/material3/tokens/FabSecondaryContainerTokens;",
        "",
        "<init>",
        "()V",
        "ContainerColor",
        "Landroidx/compose/material3/tokens/ColorToken;",
        "getContainerColor-NyzneTY",
        "()I",
        "ContainerElevation",
        "Landroidx/compose/ui/unit/Dp;",
        "getContainerElevation-D9Ej5fM",
        "()F",
        "FocusedContainerElevation",
        "getFocusedContainerElevation-D9Ej5fM",
        "FocusedIconColor",
        "getFocusedIconColor-NyzneTY",
        "HoveredContainerElevation",
        "getHoveredContainerElevation-D9Ej5fM",
        "HoveredIconColor",
        "getHoveredIconColor-NyzneTY",
        "IconColor",
        "getIconColor-NyzneTY",
        "PressedContainerElevation",
        "getPressedContainerElevation-D9Ej5fM",
        "PressedIconColor",
        "getPressedIconColor-NyzneTY",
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

.field public static final INSTANCE:Landroidx/compose/material3/tokens/FabSecondaryContainerTokens;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/tokens/FabSecondaryContainerTokens;

    invoke-direct {v0}, Landroidx/compose/material3/tokens/FabSecondaryContainerTokens;-><init>()V

    sput-object v0, Landroidx/compose/material3/tokens/FabSecondaryContainerTokens;->INSTANCE:Landroidx/compose/material3/tokens/FabSecondaryContainerTokens;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getContainerColor-NyzneTY()I
    .locals 0

    .line 23
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSecondaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getContainerElevation-D9Ej5fM()F
    .locals 0

    .line 26
    sget-object p0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/high16 p0, 0x40c00000    # 6.0f

    .line 51
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getFocusedContainerElevation-D9Ej5fM()F
    .locals 0

    .line 29
    sget-object p0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/high16 p0, 0x40c00000    # 6.0f

    .line 53
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getFocusedIconColor-NyzneTY()I
    .locals 0

    .line 32
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSecondaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getHoveredContainerElevation-D9Ej5fM()F
    .locals 0

    .line 35
    sget-object p0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/high16 p0, 0x41000000    # 8.0f

    .line 55
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getHoveredIconColor-NyzneTY()I
    .locals 0

    .line 38
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSecondaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getIconColor-NyzneTY()I
    .locals 0

    .line 41
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSecondaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getPressedContainerElevation-D9Ej5fM()F
    .locals 0

    .line 44
    sget-object p0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/high16 p0, 0x40c00000    # 6.0f

    .line 57
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getPressedIconColor-NyzneTY()I
    .locals 0

    .line 47
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSecondaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method
