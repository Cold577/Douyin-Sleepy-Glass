.class public final Landroidx/compose/material3/NavigationRailStyle$Companion;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/compose/material3/NavigationRailStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComponentStyles.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/NavigationRailStyle$Companion\n+ 2 NavigationRailCollapsedTokens.kt\nandroidx/compose/material3/tokens/NavigationRailCollapsedTokens\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 NavigationRailExpandedTokens.kt\nandroidx/compose/material3/tokens/NavigationRailExpandedTokens\n+ 5 ScrimTokens.kt\nandroidx/compose/material3/tokens/ScrimTokens\n*L\n1#1,1050:1\n41#2:1051\n28#2:1052\n37#2:1054\n41#2:1058\n28#2:1060\n37#2:1062\n118#3:1053\n123#3:1055\n118#3:1061\n123#3:1063\n47#4:1056\n40#4:1057\n23#5:1059\n*S KotlinDebug\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/NavigationRailStyle$Companion\n*L\n870#1:1051\n872#1:1052\n873#1:1054\n876#1:1058\n879#1:1060\n880#1:1062\n873#1:1053\n873#1:1055\n880#1:1061\n880#1:1063\n882#1:1056\n883#1:1057\n878#1:1059\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "Landroidx/compose/material3/NavigationRailStyle$Companion;",
        "",
        "<init>",
        "()V",
        "Default",
        "Landroidx/compose/material3/NavigationRailStyle;",
        "getDefault",
        "()Landroidx/compose/material3/NavigationRailStyle;",
        "Modal",
        "getModal",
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
.field static final synthetic $$INSTANCE:Landroidx/compose/material3/NavigationRailStyle$Companion;

.field private static final Default:Landroidx/compose/material3/NavigationRailStyle;

.field private static final Modal:Landroidx/compose/material3/NavigationRailStyle;


# direct methods
.method public static synthetic $r8$lambda$n3yYfiGGgzw2LkgzxWbkCy10aRU(Landroidx/compose/material3/NavigationRailStyleScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/NavigationRailStyle$Companion;->Modal$lambda$0$0(Landroidx/compose/material3/NavigationRailStyleScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/NavigationRailStyle$Companion;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationRailStyle$Companion;-><init>()V

    sput-object v0, Landroidx/compose/material3/NavigationRailStyle$Companion;->$$INSTANCE:Landroidx/compose/material3/NavigationRailStyle$Companion;

    .line 869
    new-instance v0, Landroidx/compose/material3/NavigationRailStyle$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationRailStyle$Companion$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Landroidx/compose/material3/NavigationRailStyle$Companion;->Default:Landroidx/compose/material3/NavigationRailStyle;

    .line 875
    new-instance v0, Landroidx/compose/material3/NavigationRailStyle$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationRailStyle$Companion$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Landroidx/compose/material3/NavigationRailStyle$Companion;->Modal:Landroidx/compose/material3/NavigationRailStyle;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 868
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final Default$lambda$0(Landroidx/compose/material3/NavigationRailStyleScope;)V
    .locals 4

    .line 870
    sget-object v0, Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;

    .line 1051
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurface-NyzneTY()I

    move-result v0

    .line 870
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationRailStyleScope;->containerColor-8_81llA(J)V

    .line 871
    invoke-virtual {p0}, Landroidx/compose/material3/NavigationRailStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationRailStyleScope;->contentColor-8_81llA(J)V

    .line 872
    sget-object v0, Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;

    .line 1052
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerNone-9JTCj0c()I

    move-result v0

    .line 872
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    const/4 v0, 0x0

    .line 1053
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 873
    sget-object v2, Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;

    const/high16 v2, 0x42300000    # 44.0f

    .line 1055
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 1053
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 873
    invoke-virtual {p0, v1, v2, v3, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->contentPadding-a9UjIt4(FFFF)V

    return-void
.end method

.method static final Modal$lambda$0(Landroidx/compose/material3/NavigationRailStyleScope;)V
    .locals 9

    .line 876
    sget-object v0, Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;

    .line 1058
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurface-NyzneTY()I

    move-result v0

    .line 876
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationRailStyleScope;->containerColor-8_81llA(J)V

    .line 877
    invoke-virtual {p0}, Landroidx/compose/material3/NavigationRailStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationRailStyleScope;->contentColor-8_81llA(J)V

    .line 878
    sget-object v0, Landroidx/compose/material3/tokens/ScrimTokens;->INSTANCE:Landroidx/compose/material3/tokens/ScrimTokens;

    .line 1059
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getScrim-NyzneTY()I

    move-result v0

    .line 878
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v1

    const/16 v7, 0xe

    const/4 v8, 0x0

    const v3, 0x3ea3d70a    # 0.32f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationRailStyleScope;->modalScrimColor-8_81llA(J)V

    .line 879
    sget-object v0, Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;

    .line 1060
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerNone-9JTCj0c()I

    move-result v0

    .line 879
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    const/4 v0, 0x0

    .line 1061
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 880
    sget-object v2, Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationRailCollapsedTokens;

    const/high16 v2, 0x42300000    # 44.0f

    .line 1063
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 1061
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 880
    invoke-virtual {p0, v1, v2, v3, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->contentPadding-a9UjIt4(FFFF)V

    .line 881
    new-instance v0, Landroidx/compose/material3/NavigationRailStyle$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationRailStyle$Companion$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->expanded(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final Modal$lambda$0$0(Landroidx/compose/material3/NavigationRailStyleScope;)Lkotlin/Unit;
    .locals 2

    .line 882
    sget-object v0, Landroidx/compose/material3/tokens/NavigationRailExpandedTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationRailExpandedTokens;

    .line 1056
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainer-NyzneTY()I

    move-result v0

    .line 882
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationRailStyleScope;->containerColor-8_81llA(J)V

    .line 883
    sget-object v0, Landroidx/compose/material3/tokens/NavigationRailExpandedTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationRailExpandedTokens;

    .line 1057
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerLarge-9JTCj0c()I

    move-result v0

    .line 883
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationRailStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    .line 884
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final getDefault()Landroidx/compose/material3/NavigationRailStyle;
    .locals 0

    .line 869
    sget-object p0, Landroidx/compose/material3/NavigationRailStyle$Companion;->Default:Landroidx/compose/material3/NavigationRailStyle;

    return-object p0
.end method

.method public final getModal()Landroidx/compose/material3/NavigationRailStyle;
    .locals 0

    .line 875
    sget-object p0, Landroidx/compose/material3/NavigationRailStyle$Companion;->Modal:Landroidx/compose/material3/NavigationRailStyle;

    return-object p0
.end method
