.class public final Landroidx/compose/material3/NavigationBarItemStyle$Companion;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/compose/material3/NavigationBarItemStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComponentStyles.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/NavigationBarItemStyle$Companion\n+ 2 NavigationBarTokens.kt\nandroidx/compose/material3/tokens/NavigationBarTokens\n*L\n1#1,1050:1\n52#2:1051\n55#2:1052\n46#2:1053\n34#2:1054\n34#2:1055\n52#2:1056\n55#2:1057\n37#2:1058\n*S KotlinDebug\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/NavigationBarItemStyle$Companion\n*L\n815#1:1051\n816#1:1052\n821#1:1053\n824#1:1054\n819#1:1055\n811#1:1056\n812#1:1057\n813#1:1058\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Landroidx/compose/material3/NavigationBarItemStyle$Companion;",
        "",
        "<init>",
        "()V",
        "Default",
        "Landroidx/compose/material3/NavigationBarItemStyle;",
        "getDefault",
        "()Landroidx/compose/material3/NavigationBarItemStyle;",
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
.field static final synthetic $$INSTANCE:Landroidx/compose/material3/NavigationBarItemStyle$Companion;

.field private static final Default:Landroidx/compose/material3/NavigationBarItemStyle;


# direct methods
.method public static synthetic $r8$lambda$88I0jpmI7L6IauM00WyvOfAitfo(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion;->Default$lambda$0$1$1(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Qno3P2MgCTdhJ_kRyQghqw2nUXA(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion;->Default$lambda$0$1(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Re0YHaG-YzaRSYPY5MYwh0SBOt8(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion;->Default$lambda$0$1$0(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jIvf8ALjAmxjpUgNtIQtZ4xxx0c(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion;->Default$lambda$0$0(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/NavigationBarItemStyle$Companion;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion;-><init>()V

    sput-object v0, Landroidx/compose/material3/NavigationBarItemStyle$Companion;->$$INSTANCE:Landroidx/compose/material3/NavigationBarItemStyle$Companion;

    .line 810
    new-instance v0, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda4;-><init>()V

    sput-object v0, Landroidx/compose/material3/NavigationBarItemStyle$Companion;->Default:Landroidx/compose/material3/NavigationBarItemStyle;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 809
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final Default$lambda$0(Landroidx/compose/material3/NavigationBarItemStyleScope;)V
    .locals 2

    .line 811
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1056
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurfaceVariant-NyzneTY()I

    move-result v0

    .line 811
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarItemStyleScope;->iconColor-8_81llA(J)V

    .line 812
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1057
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurfaceVariant-NyzneTY()I

    move-result v0

    .line 812
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarItemStyleScope;->textColor-8_81llA(J)V

    .line 813
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1058
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSecondaryContainer-NyzneTY()I

    move-result v0

    .line 813
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarItemStyleScope;->indicatorColor-8_81llA(J)V

    .line 814
    new-instance v0, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->disabled(Lkotlin/jvm/functions/Function1;)V

    .line 818
    new-instance v0, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->selected(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final Default$lambda$0$0(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;
    .locals 9

    .line 815
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1051
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurfaceVariant-NyzneTY()I

    move-result v0

    .line 815
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v1

    const/16 v7, 0xe

    const/4 v8, 0x0

    const v3, 0x3ec28f5c    # 0.38f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarItemStyleScope;->iconColor-8_81llA(J)V

    .line 816
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1052
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSurfaceVariant-NyzneTY()I

    move-result v0

    .line 816
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v1

    invoke-static/range {v1 .. v8}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarItemStyleScope;->textColor-8_81llA(J)V

    .line 817
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final Default$lambda$0$1(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;
    .locals 2

    .line 819
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1055
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSecondaryContainer-NyzneTY()I

    move-result v0

    .line 819
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarItemStyleScope;->iconColor-8_81llA(J)V

    .line 820
    new-instance v0, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->vertical(Lkotlin/jvm/functions/Function1;)V

    .line 823
    new-instance v0, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationBarItemStyle$Companion$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->horizontal(Lkotlin/jvm/functions/Function1;)V

    .line 826
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final Default$lambda$0$1$0(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;
    .locals 2

    .line 821
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1053
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSecondary-NyzneTY()I

    move-result v0

    .line 821
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarItemStyleScope;->textColor-8_81llA(J)V

    .line 822
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final Default$lambda$0$1$1(Landroidx/compose/material3/NavigationBarItemStyleScope;)Lkotlin/Unit;
    .locals 2

    .line 824
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1054
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getOnSecondaryContainer-NyzneTY()I

    move-result v0

    .line 824
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarItemStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarItemStyleScope;->textColor-8_81llA(J)V

    .line 825
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final getDefault()Landroidx/compose/material3/NavigationBarItemStyle;
    .locals 0

    .line 810
    sget-object p0, Landroidx/compose/material3/NavigationBarItemStyle$Companion;->Default:Landroidx/compose/material3/NavigationBarItemStyle;

    return-object p0
.end method
