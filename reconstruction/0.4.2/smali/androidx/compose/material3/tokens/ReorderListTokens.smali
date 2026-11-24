.class public final Landroidx/compose/material3/tokens/ReorderListTokens;
.super Ljava/lang/Object;
.source "ReorderListTokens.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0012\u0010\u0004\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0007R\u0012\u0010\u0008\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\u0007R\u0012\u0010\n\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u0007R\u0012\u0010\u000c\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u0007R\u0012\u0010\u000e\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0007R\u0012\u0010\u0010\u001a\u00020\u00118\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0012\u0010\u0007R\u0012\u0010\u0013\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0007R\u0012\u0010\u0015\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0007R\u0012\u0010\u0017\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0018\u0010\u0007\u00a8\u0006\u0019"
    }
    d2 = {
        "Landroidx/compose/material3/tokens/ReorderListTokens;",
        "",
        "<init>",
        "()V",
        "ItemContainerColor",
        "Landroidx/compose/material3/tokens/ColorToken;",
        "getItemContainerColor-NyzneTY",
        "()I",
        "ItemDropZoneColor",
        "getItemDropZoneColor-NyzneTY",
        "ItemLabelTextColor",
        "getItemLabelTextColor-NyzneTY",
        "ItemLeadingIconColor",
        "getItemLeadingIconColor-NyzneTY",
        "ItemOverlineColor",
        "getItemOverlineColor-NyzneTY",
        "ItemShape",
        "Landroidx/compose/material3/tokens/ShapeToken;",
        "getItemShape-9JTCj0c",
        "ItemSupportingTextColor",
        "getItemSupportingTextColor-NyzneTY",
        "ItemTrailingIconColor",
        "getItemTrailingIconColor-NyzneTY",
        "ItemTrailingSupportingTextColor",
        "getItemTrailingSupportingTextColor-NyzneTY",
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

.field public static final INSTANCE:Landroidx/compose/material3/tokens/ReorderListTokens;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/tokens/ReorderListTokens;

    invoke-direct {v0}, Landroidx/compose/material3/tokens/ReorderListTokens;-><init>()V

    sput-object v0, Landroidx/compose/material3/tokens/ReorderListTokens;->INSTANCE:Landroidx/compose/material3/tokens/ReorderListTokens;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getItemContainerColor-NyzneTY()I
    .locals 0

    .line 23
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getTertiaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getItemDropZoneColor-NyzneTY()I
    .locals 0

    .line 26
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerLow-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getItemLabelTextColor-NyzneTY()I
    .locals 0

    .line 29
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnTertiaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getItemLeadingIconColor-NyzneTY()I
    .locals 0

    .line 32
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnTertiaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getItemOverlineColor-NyzneTY()I
    .locals 0

    .line 35
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnTertiaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getItemShape-9JTCj0c()I
    .locals 0

    .line 38
    sget-object p0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerLarge-9JTCj0c()I

    move-result p0

    return p0
.end method

.method public final getItemSupportingTextColor-NyzneTY()I
    .locals 0

    .line 41
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnTertiaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getItemTrailingIconColor-NyzneTY()I
    .locals 0

    .line 44
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnTertiaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method

.method public final getItemTrailingSupportingTextColor-NyzneTY()I
    .locals 0

    .line 47
    sget-object p0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnTertiaryContainer-NyzneTY()I

    move-result p0

    return p0
.end method
