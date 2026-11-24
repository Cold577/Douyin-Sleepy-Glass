.class public final Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/compose/material3/ExpandedDockedSearchBarStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComponentStyles.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion\n+ 2 SearchViewTokens.kt\nandroidx/compose/material3/tokens/SearchViewTokens\n+ 3 SearchBarTokens.kt\nandroidx/compose/material3/tokens/SearchBarTokens\n+ 4 ElevationTokens.kt\nandroidx/compose/material3/tokens/ElevationTokens\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 6 ScrimTokens.kt\nandroidx/compose/material3/tokens/ScrimTokens\n*L\n1#1,1050:1\n34#2:1051\n31#2:1053\n34#2:1058\n31#2:1063\n31#3:1052\n31#3:1062\n25#4:1054\n25#4:1056\n25#4:1064\n25#4:1066\n123#5:1055\n123#5:1057\n118#5:1059\n118#5:1060\n123#5:1065\n123#5:1067\n23#6:1061\n*S KotlinDebug\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion\n*L\n676#1:1051\n679#1:1053\n685#1:1058\n691#1:1063\n677#1:1052\n689#1:1062\n680#1:1054\n681#1:1056\n692#1:1064\n693#1:1066\n680#1:1055\n681#1:1057\n686#1:1059\n687#1:1060\n692#1:1065\n693#1:1067\n688#1:1061\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;",
        "",
        "<init>",
        "()V",
        "Default",
        "Landroidx/compose/material3/ExpandedDockedSearchBarStyle;",
        "getDefault",
        "()Landroidx/compose/material3/ExpandedDockedSearchBarStyle;",
        "WithGap",
        "getWithGap",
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
.field static final synthetic $$INSTANCE:Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;

.field private static final Default:Landroidx/compose/material3/ExpandedDockedSearchBarStyle;

.field private static final WithGap:Landroidx/compose/material3/ExpandedDockedSearchBarStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;

    invoke-direct {v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;-><init>()V

    sput-object v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;->$$INSTANCE:Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;

    .line 675
    new-instance v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;->Default:Landroidx/compose/material3/ExpandedDockedSearchBarStyle;

    .line 684
    new-instance v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;->WithGap:Landroidx/compose/material3/ExpandedDockedSearchBarStyle;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 674
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final Default$lambda$0(Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;)V
    .locals 2

    .line 676
    sget-object v0, Landroidx/compose/material3/tokens/SearchViewTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchViewTokens;

    .line 1051
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerExtraLarge-9JTCj0c()I

    move-result v0

    .line 676
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    .line 677
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1052
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerHigh-NyzneTY()I

    move-result v0

    .line 677
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->containerColor-8_81llA(J)V

    .line 678
    invoke-virtual {p0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->contentColor-8_81llA(J)V

    .line 679
    sget-object v0, Landroidx/compose/material3/tokens/SearchViewTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchViewTokens;

    .line 1053
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOutline-NyzneTY()I

    move-result v0

    .line 679
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->dividerColor-8_81llA(J)V

    .line 680
    sget-object v0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/4 v0, 0x0

    .line 1055
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 680
    invoke-virtual {p0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->tonalElevation-0680j_4(F)V

    .line 681
    sget-object v1, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    .line 1057
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 681
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->shadowElevation-0680j_4(F)V

    return-void
.end method

.method static final WithGap$lambda$0(Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;)V
    .locals 2

    .line 685
    sget-object v0, Landroidx/compose/material3/tokens/SearchViewTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchViewTokens;

    .line 1058
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerExtraLarge-9JTCj0c()I

    move-result v0

    .line 685
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    const/high16 v0, 0x41400000    # 12.0f

    .line 1059
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 686
    invoke-static {v0}, Landroidx/compose/foundation/shape/CornerSizeKt;->CornerSize-0680j_4(F)Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v0

    invoke-static {v0}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape(Landroidx/compose/foundation/shape/CornerSize;)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/graphics/Shape;

    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->dropdownShape(Landroidx/compose/ui/graphics/Shape;)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 1060
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 687
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->dropdownGapSize-0680j_4(F)V

    .line 688
    sget-object v0, Landroidx/compose/material3/tokens/ScrimTokens;->INSTANCE:Landroidx/compose/material3/tokens/ScrimTokens;

    .line 1061
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getScrim-NyzneTY()I

    move-result v0

    .line 688
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->dropdownScrimColor-8_81llA(J)V

    .line 689
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1062
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerHigh-NyzneTY()I

    move-result v0

    .line 689
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->containerColor-8_81llA(J)V

    .line 690
    invoke-virtual {p0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->contentColor-8_81llA(J)V

    .line 691
    sget-object v0, Landroidx/compose/material3/tokens/SearchViewTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchViewTokens;

    .line 1063
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOutline-NyzneTY()I

    move-result v0

    .line 691
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->dividerColor-8_81llA(J)V

    .line 692
    sget-object v0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/4 v0, 0x0

    .line 1065
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 692
    invoke-virtual {p0, v1}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->tonalElevation-0680j_4(F)V

    .line 693
    sget-object v1, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    .line 1067
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 693
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ExpandedDockedSearchBarStyleScope;->shadowElevation-0680j_4(F)V

    return-void
.end method


# virtual methods
.method public final getDefault()Landroidx/compose/material3/ExpandedDockedSearchBarStyle;
    .locals 0

    .line 675
    sget-object p0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;->Default:Landroidx/compose/material3/ExpandedDockedSearchBarStyle;

    return-object p0
.end method

.method public final getWithGap()Landroidx/compose/material3/ExpandedDockedSearchBarStyle;
    .locals 0

    .line 684
    sget-object p0, Landroidx/compose/material3/ExpandedDockedSearchBarStyle$Companion;->WithGap:Landroidx/compose/material3/ExpandedDockedSearchBarStyle;

    return-object p0
.end method
