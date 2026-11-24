.class public final Landroidx/compose/material3/NavigationBarStyle$Companion;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/compose/material3/NavigationBarStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComponentStyles.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/NavigationBarStyle$Companion\n+ 2 NavigationBarTokens.kt\nandroidx/compose/material3/tokens/NavigationBarTokens\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,1050:1\n25#2:1051\n31#2:1052\n123#3:1053\n*S KotlinDebug\n*F\n+ 1 ComponentStyles.kt\nandroidx/compose/material3/NavigationBarStyle$Companion\n*L\n772#1:1051\n774#1:1052\n774#1:1053\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Landroidx/compose/material3/NavigationBarStyle$Companion;",
        "",
        "<init>",
        "()V",
        "Default",
        "Landroidx/compose/material3/NavigationBarStyle;",
        "getDefault",
        "()Landroidx/compose/material3/NavigationBarStyle;",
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
.field static final synthetic $$INSTANCE:Landroidx/compose/material3/NavigationBarStyle$Companion;

.field private static final Default:Landroidx/compose/material3/NavigationBarStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/NavigationBarStyle$Companion;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationBarStyle$Companion;-><init>()V

    sput-object v0, Landroidx/compose/material3/NavigationBarStyle$Companion;->$$INSTANCE:Landroidx/compose/material3/NavigationBarStyle$Companion;

    .line 771
    new-instance v0, Landroidx/compose/material3/NavigationBarStyle$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/compose/material3/NavigationBarStyle$Companion$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Landroidx/compose/material3/NavigationBarStyle$Companion;->Default:Landroidx/compose/material3/NavigationBarStyle;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 770
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final Default$lambda$0(Landroidx/compose/material3/NavigationBarStyleScope;)V
    .locals 2

    .line 772
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    .line 1051
    sget-object v0, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;

    invoke-virtual {v0}, Landroidx/compose/material3/tokens/ColorSchemeKeyTokens;->getSurfaceContainer-NyzneTY()I

    move-result v0

    .line 772
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarStyleScope;->getValue-7AMBjtE(I)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarStyleScope;->containerColor-8_81llA(J)V

    .line 773
    invoke-virtual {p0}, Landroidx/compose/material3/NavigationBarStyleScope;->getTheme()Landroidx/compose/material3/MaterialTheme$Values;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/MaterialTheme$Values;->getColorScheme()Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getOnSurface-0d7_KjU()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/NavigationBarStyleScope;->contentColor-8_81llA(J)V

    .line 774
    sget-object v0, Landroidx/compose/material3/tokens/NavigationBarTokens;->INSTANCE:Landroidx/compose/material3/tokens/NavigationBarTokens;

    const/high16 v0, 0x42800000    # 64.0f

    .line 1053
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 774
    invoke-virtual {p0, v0}, Landroidx/compose/material3/NavigationBarStyleScope;->containerHeight-0680j_4(F)V

    return-void
.end method


# virtual methods
.method public final getDefault()Landroidx/compose/material3/NavigationBarStyle;
    .locals 0

    .line 771
    sget-object p0, Landroidx/compose/material3/NavigationBarStyle$Companion;->Default:Landroidx/compose/material3/NavigationBarStyle;

    return-object p0
.end method
