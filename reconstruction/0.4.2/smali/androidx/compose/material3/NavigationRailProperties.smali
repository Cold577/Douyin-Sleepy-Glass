.class public final Landroidx/compose/material3/NavigationRailProperties;
.super Ljava/lang/Object;
.source "ComponentProperties.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/NavigationRailProperties$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u0001\u0018\u0000 \u00122\u00020\u0001:\u0001\u0012B%\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u0013"
    }
    d2 = {
        "Landroidx/compose/material3/NavigationRailProperties;",
        "",
        "style",
        "Landroidx/compose/material3/NavigationRailStyle;",
        "windowInsets",
        "Landroidx/compose/foundation/layout/WindowInsets;",
        "arrangement",
        "Landroidx/compose/foundation/layout/Arrangement$Vertical;",
        "<init>",
        "(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;)V",
        "getStyle",
        "()Landroidx/compose/material3/NavigationRailStyle;",
        "getWindowInsets",
        "()Landroidx/compose/foundation/layout/WindowInsets;",
        "setWindowInsets",
        "(Landroidx/compose/foundation/layout/WindowInsets;)V",
        "getArrangement",
        "()Landroidx/compose/foundation/layout/Arrangement$Vertical;",
        "Companion",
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

.field public static final Companion:Landroidx/compose/material3/NavigationRailProperties$Companion;

.field private static final Default:Landroidx/compose/material3/NavigationRailProperties;


# instance fields
.field private final arrangement:Landroidx/compose/foundation/layout/Arrangement$Vertical;

.field private final style:Landroidx/compose/material3/NavigationRailStyle;

.field private windowInsets:Landroidx/compose/foundation/layout/WindowInsets;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Landroidx/compose/material3/NavigationRailProperties$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/NavigationRailProperties$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/NavigationRailProperties;->Companion:Landroidx/compose/material3/NavigationRailProperties$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/compose/material3/NavigationRailProperties;->$stable:I

    .line 106
    new-instance v1, Landroidx/compose/material3/NavigationRailProperties;

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Landroidx/compose/material3/NavigationRailProperties;-><init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v1, Landroidx/compose/material3/NavigationRailProperties;->Default:Landroidx/compose/material3/NavigationRailProperties;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Landroidx/compose/material3/NavigationRailProperties;-><init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    iput-object p1, p0, Landroidx/compose/material3/NavigationRailProperties;->style:Landroidx/compose/material3/NavigationRailStyle;

    .line 102
    iput-object p2, p0, Landroidx/compose/material3/NavigationRailProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    .line 103
    iput-object p3, p0, Landroidx/compose/material3/NavigationRailProperties;->arrangement:Landroidx/compose/foundation/layout/Arrangement$Vertical;

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 101
    sget-object p1, Landroidx/compose/material3/NavigationRailStyle;->Companion:Landroidx/compose/material3/NavigationRailStyle$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/NavigationRailStyle$Companion;->getDefault()Landroidx/compose/material3/NavigationRailStyle;

    move-result-object p1

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    .line 102
    sget-object p2, Landroidx/compose/foundation/layout/WindowInsets;->Companion:Landroidx/compose/foundation/layout/WindowInsets$Companion;

    invoke-static {p2}, Landroidx/compose/material3/ComponentPropertiesKt;->getUnspecified(Landroidx/compose/foundation/layout/WindowInsets$Companion;)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object p2

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    .line 103
    sget-object p3, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {p3}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object p3

    .line 100
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/material3/NavigationRailProperties;-><init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;)V

    return-void
.end method

.method public static final synthetic access$getDefault$cp()Landroidx/compose/material3/NavigationRailProperties;
    .locals 1

    .line 100
    sget-object v0, Landroidx/compose/material3/NavigationRailProperties;->Default:Landroidx/compose/material3/NavigationRailProperties;

    return-object v0
.end method


# virtual methods
.method public final getArrangement()Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .locals 0

    .line 103
    iget-object p0, p0, Landroidx/compose/material3/NavigationRailProperties;->arrangement:Landroidx/compose/foundation/layout/Arrangement$Vertical;

    return-object p0
.end method

.method public final getStyle()Landroidx/compose/material3/NavigationRailStyle;
    .locals 0

    .line 101
    iget-object p0, p0, Landroidx/compose/material3/NavigationRailProperties;->style:Landroidx/compose/material3/NavigationRailStyle;

    return-object p0
.end method

.method public final getWindowInsets()Landroidx/compose/foundation/layout/WindowInsets;
    .locals 0

    .line 102
    iget-object p0, p0, Landroidx/compose/material3/NavigationRailProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    return-object p0
.end method

.method public final setWindowInsets(Landroidx/compose/foundation/layout/WindowInsets;)V
    .locals 0

    .line 102
    iput-object p1, p0, Landroidx/compose/material3/NavigationRailProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    return-void
.end method
