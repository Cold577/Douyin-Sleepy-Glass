.class public final Landroidx/compose/material3/ModalNavigationRailProperties;
.super Ljava/lang/Object;
.source "ComponentProperties.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/ModalNavigationRailProperties$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0008\u0001\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B/\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\u0017"
    }
    d2 = {
        "Landroidx/compose/material3/ModalNavigationRailProperties;",
        "",
        "style",
        "Landroidx/compose/material3/NavigationRailStyle;",
        "windowInsets",
        "Landroidx/compose/foundation/layout/WindowInsets;",
        "arrangement",
        "Landroidx/compose/foundation/layout/Arrangement$Vertical;",
        "expandedProperties",
        "Landroidx/compose/material3/ModalWideNavigationRailProperties;",
        "<init>",
        "(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/material3/ModalWideNavigationRailProperties;)V",
        "getStyle",
        "()Landroidx/compose/material3/NavigationRailStyle;",
        "getWindowInsets",
        "()Landroidx/compose/foundation/layout/WindowInsets;",
        "setWindowInsets",
        "(Landroidx/compose/foundation/layout/WindowInsets;)V",
        "getArrangement",
        "()Landroidx/compose/foundation/layout/Arrangement$Vertical;",
        "getExpandedProperties",
        "()Landroidx/compose/material3/ModalWideNavigationRailProperties;",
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

.field public static final Companion:Landroidx/compose/material3/ModalNavigationRailProperties$Companion;

.field private static final Default:Landroidx/compose/material3/ModalNavigationRailProperties;


# instance fields
.field private final arrangement:Landroidx/compose/foundation/layout/Arrangement$Vertical;

.field private final expandedProperties:Landroidx/compose/material3/ModalWideNavigationRailProperties;

.field private final style:Landroidx/compose/material3/NavigationRailStyle;

.field private windowInsets:Landroidx/compose/foundation/layout/WindowInsets;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Landroidx/compose/material3/ModalNavigationRailProperties$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/ModalNavigationRailProperties$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/ModalNavigationRailProperties;->Companion:Landroidx/compose/material3/ModalNavigationRailProperties$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/compose/material3/ModalNavigationRailProperties;->$stable:I

    .line 96
    new-instance v1, Landroidx/compose/material3/ModalNavigationRailProperties;

    const/16 v6, 0xf

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Landroidx/compose/material3/ModalNavigationRailProperties;-><init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/material3/ModalWideNavigationRailProperties;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v1, Landroidx/compose/material3/ModalNavigationRailProperties;->Default:Landroidx/compose/material3/ModalNavigationRailProperties;

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Landroidx/compose/material3/ModalNavigationRailProperties;-><init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/material3/ModalWideNavigationRailProperties;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/material3/ModalWideNavigationRailProperties;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->style:Landroidx/compose/material3/NavigationRailStyle;

    .line 90
    iput-object p2, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    .line 91
    iput-object p3, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->arrangement:Landroidx/compose/foundation/layout/Arrangement$Vertical;

    .line 92
    iput-object p4, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->expandedProperties:Landroidx/compose/material3/ModalWideNavigationRailProperties;

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/material3/ModalWideNavigationRailProperties;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    .line 89
    sget-object p1, Landroidx/compose/material3/NavigationRailStyle;->Companion:Landroidx/compose/material3/NavigationRailStyle$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/NavigationRailStyle$Companion;->getModal()Landroidx/compose/material3/NavigationRailStyle;

    move-result-object p1

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    .line 90
    sget-object p2, Landroidx/compose/foundation/layout/WindowInsets;->Companion:Landroidx/compose/foundation/layout/WindowInsets$Companion;

    invoke-static {p2}, Landroidx/compose/material3/ComponentPropertiesKt;->getUnspecified(Landroidx/compose/foundation/layout/WindowInsets$Companion;)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object p2

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    .line 91
    sget-object p3, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {p3}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object p3

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    .line 93
    invoke-static {}, Landroidx/compose/material3/WideNavigationRail_androidKt;->createDefaultModalWideNavigationRailProperties()Landroidx/compose/material3/ModalWideNavigationRailProperties;

    move-result-object p4

    .line 88
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/material3/ModalNavigationRailProperties;-><init>(Landroidx/compose/material3/NavigationRailStyle;Landroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/material3/ModalWideNavigationRailProperties;)V

    return-void
.end method

.method public static final synthetic access$getDefault$cp()Landroidx/compose/material3/ModalNavigationRailProperties;
    .locals 1

    .line 88
    sget-object v0, Landroidx/compose/material3/ModalNavigationRailProperties;->Default:Landroidx/compose/material3/ModalNavigationRailProperties;

    return-object v0
.end method


# virtual methods
.method public final getArrangement()Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .locals 0

    .line 91
    iget-object p0, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->arrangement:Landroidx/compose/foundation/layout/Arrangement$Vertical;

    return-object p0
.end method

.method public final getExpandedProperties()Landroidx/compose/material3/ModalWideNavigationRailProperties;
    .locals 0

    .line 92
    iget-object p0, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->expandedProperties:Landroidx/compose/material3/ModalWideNavigationRailProperties;

    return-object p0
.end method

.method public final getStyle()Landroidx/compose/material3/NavigationRailStyle;
    .locals 0

    .line 89
    iget-object p0, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->style:Landroidx/compose/material3/NavigationRailStyle;

    return-object p0
.end method

.method public final getWindowInsets()Landroidx/compose/foundation/layout/WindowInsets;
    .locals 0

    .line 90
    iget-object p0, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    return-object p0
.end method

.method public final setWindowInsets(Landroidx/compose/foundation/layout/WindowInsets;)V
    .locals 0

    .line 90
    iput-object p1, p0, Landroidx/compose/material3/ModalNavigationRailProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    return-void
.end method
