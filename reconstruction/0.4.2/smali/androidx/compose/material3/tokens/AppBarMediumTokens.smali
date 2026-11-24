.class public final Landroidx/compose/material3/tokens/AppBarMediumTokens;
.super Ljava/lang/Object;
.source "AppBarMediumTokens.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppBarMediumTokens.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppBarMediumTokens.kt\nandroidx/compose/material3/tokens/AppBarMediumTokens\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,31:1\n123#2:32\n*S KotlinDebug\n*F\n+ 1 AppBarMediumTokens.kt\nandroidx/compose/material3/tokens/AppBarMediumTokens\n*L\n26#1:32\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0012\u0010\u0004\u001a\u00020\u00058\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0007R\u0012\u0010\u0008\u001a\u00020\t8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Landroidx/compose/material3/tokens/AppBarMediumTokens;",
        "",
        "<init>",
        "()V",
        "ContainerHeight",
        "Landroidx/compose/ui/unit/Dp;",
        "getContainerHeight-D9Ej5fM",
        "()F",
        "TitleFont",
        "Landroidx/compose/material3/tokens/TypographyToken;",
        "getTitleFont-YW3gv-w",
        "()I",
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

.field public static final INSTANCE:Landroidx/compose/material3/tokens/AppBarMediumTokens;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/tokens/AppBarMediumTokens;

    invoke-direct {v0}, Landroidx/compose/material3/tokens/AppBarMediumTokens;-><init>()V

    sput-object v0, Landroidx/compose/material3/tokens/AppBarMediumTokens;->INSTANCE:Landroidx/compose/material3/tokens/AppBarMediumTokens;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getContainerHeight-D9Ej5fM()F
    .locals 0

    const/high16 p0, 0x42e00000    # 112.0f

    .line 32
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p0

    return p0
.end method

.method public final getTitleFont-YW3gv-w()I
    .locals 0

    .line 29
    sget-object p0, Landroidx/compose/material3/tokens/TypographyKeyTokens;->INSTANCE:Landroidx/compose/material3/tokens/TypographyKeyTokens;

    invoke-virtual {p0}, Landroidx/compose/material3/tokens/TypographyKeyTokens;->getHeadlineSmall-YW3gv-w()I

    move-result p0

    return p0
.end method
