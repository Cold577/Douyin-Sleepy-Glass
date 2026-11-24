.class public final Landroidx/compose/material3/AppBarWithSearchStyle$Companion;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/compose/material3/AppBarWithSearchStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComponentStyles.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/AppBarWithSearchStyle$Companion\n+ 2 SearchBarTokens.kt\nandroidx/compose/material3/tokens/SearchBarTokens\n+ 3 AppBarTokens.kt\nandroidx/compose/material3/tokens/AppBarTokens\n+ 4 ElevationTokens.kt\nandroidx/compose/material3/tokens/ElevationTokens\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,1050:1\n31#2:1051\n40#2:1056\n29#3:1052\n50#3:1053\n44#3:1054\n62#3:1055\n25#4:1057\n25#4:1059\n123#5:1058\n123#5:1060\n118#5:1061\n*S KotlinDebug\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/AppBarWithSearchStyle$Companion\n*L\n559#1:1051\n566#1:1056\n562#1:1052\n563#1:1053\n564#1:1054\n565#1:1055\n567#1:1057\n568#1:1059\n567#1:1058\n568#1:1060\n569#1:1061\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Landroidx/compose/material3/AppBarWithSearchStyle$Companion;",
        "",
        "<init>",
        "()V",
        "Default",
        "Landroidx/compose/material3/AppBarWithSearchStyle;",
        "getDefault",
        "()Landroidx/compose/material3/AppBarWithSearchStyle;",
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
.field static final synthetic $$INSTANCE:Landroidx/compose/material3/AppBarWithSearchStyle$Companion;

.field private static final Default:Landroidx/compose/material3/AppBarWithSearchStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/AppBarWithSearchStyle$Companion;

    invoke-direct {v0}, Landroidx/compose/material3/AppBarWithSearchStyle$Companion;-><init>()V

    sput-object v0, Landroidx/compose/material3/AppBarWithSearchStyle$Companion;->$$INSTANCE:Landroidx/compose/material3/AppBarWithSearchStyle$Companion;

    .line 558
    new-instance v0, Landroidx/compose/material3/AppBarWithSearchStyle$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/compose/material3/AppBarWithSearchStyle$Companion$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Landroidx/compose/material3/AppBarWithSearchStyle$Companion;->Default:Landroidx/compose/material3/AppBarWithSearchStyle;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 557
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final Default$lambda$0(Landroidx/compose/material3/AppBarWithSearchStyleScope;)V
    .locals 4

    .line 559
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1051
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerHigh-NyzneTY()I

    move-result v0

    .line 559
    invoke-virtual {p0, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->searchBarContainerColor-8_81llA(J)V

    .line 560
    invoke-virtual {p0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->searchBarContentColor-8_81llA(J)V

    .line 561
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerHighest-NyzneTY()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->scrolledSearchBarContainerColor-8_81llA(J)V

    .line 562
    sget-object v0, Landroidx/compose/material3/tokens/AppBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/AppBarTokens;

    .line 1052
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurface-NyzneTY()I

    move-result v0

    .line 562
    invoke-virtual {p0, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->appBarContainerColor-8_81llA(J)V

    .line 563
    sget-object v0, Landroidx/compose/material3/tokens/AppBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/AppBarTokens;

    .line 1053
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainer-NyzneTY()I

    move-result v0

    .line 563
    invoke-virtual {p0, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->scrolledAppBarContainerColor-8_81llA(J)V

    .line 564
    sget-object v0, Landroidx/compose/material3/tokens/AppBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/AppBarTokens;

    .line 1054
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurface-NyzneTY()I

    move-result v0

    .line 564
    invoke-virtual {p0, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->appBarNavigationIconColor-8_81llA(J)V

    .line 565
    sget-object v0, Landroidx/compose/material3/tokens/AppBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/AppBarTokens;

    .line 1055
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurfaceVariant-NyzneTY()I

    move-result v0

    .line 565
    invoke-virtual {p0, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->appBarActionIconColor-8_81llA(J)V

    .line 566
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1056
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerFull-9JTCj0c()I

    move-result v0

    .line 566
    invoke-virtual {p0, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    .line 567
    sget-object v0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/4 v0, 0x0

    .line 1058
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 567
    invoke-virtual {p0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->tonalElevation-0680j_4(F)V

    .line 568
    sget-object v1, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    .line 1060
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 568
    invoke-virtual {p0, v1}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->shadowElevation-0680j_4(F)V

    .line 1061
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 569
    invoke-virtual {p0, v1, v2, v3, v0}, Landroidx/compose/material3/AppBarWithSearchStyleScope;->contentPadding-a9UjIt4(FFFF)V

    return-void
.end method


# virtual methods
.method public final getDefault()Landroidx/compose/material3/AppBarWithSearchStyle;
    .locals 0

    .line 558
    sget-object p0, Landroidx/compose/material3/AppBarWithSearchStyle$Companion;->Default:Landroidx/compose/material3/AppBarWithSearchStyle;

    return-object p0
.end method
