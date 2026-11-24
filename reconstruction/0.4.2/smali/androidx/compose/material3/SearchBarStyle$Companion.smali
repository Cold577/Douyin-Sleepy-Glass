.class public final Landroidx/compose/material3/SearchBarStyle$Companion;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/compose/material3/SearchBarStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComponentStyles.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/SearchBarStyle$Companion\n+ 2 SearchBarTokens.kt\nandroidx/compose/material3/tokens/SearchBarTokens\n+ 3 ElevationTokens.kt\nandroidx/compose/material3/tokens/ElevationTokens\n+ 4 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 5 SearchViewTokens.kt\nandroidx/compose/material3/tokens/SearchViewTokens\n*L\n1#1,1050:1\n31#2:1051\n40#2:1052\n31#2:1057\n40#2:1058\n31#2:1063\n40#2:1064\n25#3:1053\n25#3:1055\n25#3:1059\n25#3:1061\n25#3:1065\n25#3:1067\n123#4:1054\n123#4:1056\n123#4:1060\n123#4:1062\n123#4:1066\n123#4:1068\n31#5:1069\n*S KotlinDebug\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/SearchBarStyle$Companion\n*L\n474#1:1051\n476#1:1052\n482#1:1057\n485#1:1058\n491#1:1063\n493#1:1064\n477#1:1053\n478#1:1055\n486#1:1059\n487#1:1061\n494#1:1065\n495#1:1067\n477#1:1054\n478#1:1056\n486#1:1060\n487#1:1062\n494#1:1066\n495#1:1068\n496#1:1069\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007R\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007\u00a8\u0006\u000c"
    }
    d2 = {
        "Landroidx/compose/material3/SearchBarStyle$Companion;",
        "",
        "<init>",
        "()V",
        "Default",
        "Landroidx/compose/material3/SearchBarStyle;",
        "getDefault",
        "()Landroidx/compose/material3/SearchBarStyle;",
        "ExpandedFullScreenContained",
        "getExpandedFullScreenContained",
        "ExpandedFullScreen",
        "getExpandedFullScreen",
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
.field static final synthetic $$INSTANCE:Landroidx/compose/material3/SearchBarStyle$Companion;

.field private static final Default:Landroidx/compose/material3/SearchBarStyle;

.field private static final ExpandedFullScreen:Landroidx/compose/material3/SearchBarStyle;

.field private static final ExpandedFullScreenContained:Landroidx/compose/material3/SearchBarStyle;


# direct methods
.method public static synthetic $r8$lambda$91ch4U4tfPjnNo1O0jN1ESngTzg(Landroidx/compose/material3/SearchBarStyleScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/SearchBarStyle$Companion;->ExpandedFullScreenContained$lambda$0$0(Landroidx/compose/material3/SearchBarStyleScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/SearchBarStyle$Companion;

    invoke-direct {v0}, Landroidx/compose/material3/SearchBarStyle$Companion;-><init>()V

    sput-object v0, Landroidx/compose/material3/SearchBarStyle$Companion;->$$INSTANCE:Landroidx/compose/material3/SearchBarStyle$Companion;

    .line 473
    new-instance v0, Landroidx/compose/material3/SearchBarStyle$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroidx/compose/material3/SearchBarStyle$Companion$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Landroidx/compose/material3/SearchBarStyle$Companion;->Default:Landroidx/compose/material3/SearchBarStyle;

    .line 481
    new-instance v0, Landroidx/compose/material3/SearchBarStyle$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroidx/compose/material3/SearchBarStyle$Companion$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Landroidx/compose/material3/SearchBarStyle$Companion;->ExpandedFullScreenContained:Landroidx/compose/material3/SearchBarStyle;

    .line 490
    new-instance v0, Landroidx/compose/material3/SearchBarStyle$Companion$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroidx/compose/material3/SearchBarStyle$Companion$$ExternalSyntheticLambda3;-><init>()V

    sput-object v0, Landroidx/compose/material3/SearchBarStyle$Companion;->ExpandedFullScreen:Landroidx/compose/material3/SearchBarStyle;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 472
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final Default$lambda$0(Landroidx/compose/material3/SearchBarStyleScope;)V
    .locals 2

    .line 474
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1051
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerHigh-NyzneTY()I

    move-result v0

    .line 474
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->containerColor-8_81llA(J)V

    .line 475
    invoke-virtual {p0}, Landroidx/compose/material3/SearchBarStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->contentColor-8_81llA(J)V

    .line 476
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1052
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerFull-9JTCj0c()I

    move-result v0

    .line 476
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    .line 477
    sget-object v0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/4 v0, 0x0

    .line 1054
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 477
    invoke-virtual {p0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->tonalElevation-0680j_4(F)V

    .line 478
    sget-object v1, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    .line 1056
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 478
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->shadowElevation-0680j_4(F)V

    return-void
.end method

.method static final ExpandedFullScreen$lambda$0(Landroidx/compose/material3/SearchBarStyleScope;)V
    .locals 2

    .line 491
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1063
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerHigh-NyzneTY()I

    move-result v0

    .line 491
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->containerColor-8_81llA(J)V

    .line 492
    invoke-virtual {p0}, Landroidx/compose/material3/SearchBarStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->contentColor-8_81llA(J)V

    .line 493
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1064
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerFull-9JTCj0c()I

    move-result v0

    .line 493
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    .line 494
    sget-object v0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/4 v0, 0x0

    .line 1066
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 494
    invoke-virtual {p0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->tonalElevation-0680j_4(F)V

    .line 495
    sget-object v1, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    .line 1068
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 495
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->shadowElevation-0680j_4(F)V

    .line 496
    sget-object v0, Landroidx/compose/material3/tokens/SearchViewTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchViewTokens;

    .line 1069
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOutline-NyzneTY()I

    move-result v0

    .line 496
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->dividerColor-8_81llA(J)V

    return-void
.end method

.method static final ExpandedFullScreenContained$lambda$0(Landroidx/compose/material3/SearchBarStyleScope;)V
    .locals 2

    .line 482
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1057
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerHigh-NyzneTY()I

    move-result v0

    .line 482
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->containerColor-8_81llA(J)V

    .line 483
    invoke-virtual {p0}, Landroidx/compose/material3/SearchBarStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->contentColor-8_81llA(J)V

    .line 484
    new-instance v0, Landroidx/compose/material3/SearchBarStyle$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/compose/material3/SearchBarStyle$Companion$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->expanded(Lkotlin/jvm/functions/Function1;)V

    .line 485
    sget-object v0, Landroidx/compose/material3/tokens/SearchBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/SearchBarTokens;

    .line 1058
    sget-object v0, Landroidx/compose/material3/tokens/ShapeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ShapeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ShapeKeyTokens;->getCornerFull-9JTCj0c()I

    move-result v0

    .line 485
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->getValue-VFbvJ3k(I)Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->shape(Landroidx/compose/ui/graphics/Shape;)V

    .line 486
    sget-object v0, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    const/4 v0, 0x0

    .line 1060
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 486
    invoke-virtual {p0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->tonalElevation-0680j_4(F)V

    .line 487
    sget-object v1, Landroidx/compose/material3/tokens/ElevationTokens;->INSTANCE:Landroidx/compose/material3/tokens/ElevationTokens;

    .line 1062
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 487
    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->shadowElevation-0680j_4(F)V

    return-void
.end method

.method private static final ExpandedFullScreenContained$lambda$0$0(Landroidx/compose/material3/SearchBarStyleScope;)Lkotlin/Unit;
    .locals 2

    .line 484
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainerLow-NyzneTY()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/compose/material3/SearchBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/SearchBarStyleScope;->containerColor-8_81llA(J)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final getDefault()Landroidx/compose/material3/SearchBarStyle;
    .locals 0

    .line 473
    sget-object p0, Landroidx/compose/material3/SearchBarStyle$Companion;->Default:Landroidx/compose/material3/SearchBarStyle;

    return-object p0
.end method

.method public final getExpandedFullScreen()Landroidx/compose/material3/SearchBarStyle;
    .locals 0

    .line 490
    sget-object p0, Landroidx/compose/material3/SearchBarStyle$Companion;->ExpandedFullScreen:Landroidx/compose/material3/SearchBarStyle;

    return-object p0
.end method

.method public final getExpandedFullScreenContained()Landroidx/compose/material3/SearchBarStyle;
    .locals 0

    .line 481
    sget-object p0, Landroidx/compose/material3/SearchBarStyle$Companion;->ExpandedFullScreenContained:Landroidx/compose/material3/SearchBarStyle;

    return-object p0
.end method
