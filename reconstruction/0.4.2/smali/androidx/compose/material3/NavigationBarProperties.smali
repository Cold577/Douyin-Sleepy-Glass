.class public final Landroidx/compose/material3/NavigationBarProperties;
.super Ljava/lang/Object;
.source "ComponentProperties.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/NavigationBarProperties$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\u0008\u0001\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B%\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u0013\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\n\n\u0002\u0010\u0012\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u0014"
    }
    d2 = {
        "Landroidx/compose/material3/NavigationBarProperties;",
        "",
        "style",
        "Landroidx/compose/material3/NavigationBarStyle;",
        "windowInsets",
        "Landroidx/compose/foundation/layout/WindowInsets;",
        "arrangement",
        "Landroidx/compose/material3/ShortNavigationBarArrangement;",
        "<init>",
        "(Landroidx/compose/material3/NavigationBarStyle;Landroidx/compose/foundation/layout/WindowInsets;ILkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getStyle",
        "()Landroidx/compose/material3/NavigationBarStyle;",
        "getWindowInsets",
        "()Landroidx/compose/foundation/layout/WindowInsets;",
        "setWindowInsets",
        "(Landroidx/compose/foundation/layout/WindowInsets;)V",
        "getArrangement-LnnQw40",
        "()I",
        "I",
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

.field public static final Companion:Landroidx/compose/material3/NavigationBarProperties$Companion;

.field private static final Default:Landroidx/compose/material3/NavigationBarProperties;


# instance fields
.field private final arrangement:I

.field private final style:Landroidx/compose/material3/NavigationBarStyle;

.field private windowInsets:Landroidx/compose/foundation/layout/WindowInsets;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Landroidx/compose/material3/NavigationBarProperties$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/NavigationBarProperties$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/NavigationBarProperties;->Companion:Landroidx/compose/material3/NavigationBarProperties$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/compose/material3/NavigationBarProperties;->$stable:I

    .line 76
    new-instance v1, Landroidx/compose/material3/NavigationBarProperties;

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Landroidx/compose/material3/NavigationBarProperties;-><init>(Landroidx/compose/material3/NavigationBarStyle;Landroidx/compose/foundation/layout/WindowInsets;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v1, Landroidx/compose/material3/NavigationBarProperties;->Default:Landroidx/compose/material3/NavigationBarProperties;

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

    invoke-direct/range {v0 .. v5}, Landroidx/compose/material3/NavigationBarProperties;-><init>(Landroidx/compose/material3/NavigationBarStyle;Landroidx/compose/foundation/layout/WindowInsets;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method private constructor <init>(Landroidx/compose/material3/NavigationBarStyle;Landroidx/compose/foundation/layout/WindowInsets;I)V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Landroidx/compose/material3/NavigationBarProperties;->style:Landroidx/compose/material3/NavigationBarStyle;

    .line 72
    iput-object p2, p0, Landroidx/compose/material3/NavigationBarProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    .line 73
    iput p3, p0, Landroidx/compose/material3/NavigationBarProperties;->arrangement:I

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/NavigationBarStyle;Landroidx/compose/foundation/layout/WindowInsets;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 71
    sget-object p1, Landroidx/compose/material3/NavigationBarStyle;->Companion:Landroidx/compose/material3/NavigationBarStyle$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/NavigationBarStyle$Companion;->getDefault()Landroidx/compose/material3/NavigationBarStyle;

    move-result-object p1

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    .line 72
    sget-object p2, Landroidx/compose/foundation/layout/WindowInsets;->Companion:Landroidx/compose/foundation/layout/WindowInsets$Companion;

    invoke-static {p2}, Landroidx/compose/material3/ComponentPropertiesKt;->getUnspecified(Landroidx/compose/foundation/layout/WindowInsets$Companion;)Landroidx/compose/foundation/layout/WindowInsets;

    move-result-object p2

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    .line 73
    sget-object p3, Landroidx/compose/material3/ShortNavigationBarArrangement;->Companion:Landroidx/compose/material3/ShortNavigationBarArrangement$Companion;

    invoke-virtual {p3}, Landroidx/compose/material3/ShortNavigationBarArrangement$Companion;->getEqualWeight-LnnQw40()I

    move-result p3

    :cond_2
    const/4 p4, 0x0

    .line 70
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/material3/NavigationBarProperties;-><init>(Landroidx/compose/material3/NavigationBarStyle;Landroidx/compose/foundation/layout/WindowInsets;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/NavigationBarStyle;Landroidx/compose/foundation/layout/WindowInsets;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/material3/NavigationBarProperties;-><init>(Landroidx/compose/material3/NavigationBarStyle;Landroidx/compose/foundation/layout/WindowInsets;I)V

    return-void
.end method

.method public static final synthetic access$getDefault$cp()Landroidx/compose/material3/NavigationBarProperties;
    .locals 1

    .line 70
    sget-object v0, Landroidx/compose/material3/NavigationBarProperties;->Default:Landroidx/compose/material3/NavigationBarProperties;

    return-object v0
.end method


# virtual methods
.method public final getArrangement-LnnQw40()I
    .locals 0

    .line 73
    iget p0, p0, Landroidx/compose/material3/NavigationBarProperties;->arrangement:I

    return p0
.end method

.method public final getStyle()Landroidx/compose/material3/NavigationBarStyle;
    .locals 0

    .line 71
    iget-object p0, p0, Landroidx/compose/material3/NavigationBarProperties;->style:Landroidx/compose/material3/NavigationBarStyle;

    return-object p0
.end method

.method public final getWindowInsets()Landroidx/compose/foundation/layout/WindowInsets;
    .locals 0

    .line 72
    iget-object p0, p0, Landroidx/compose/material3/NavigationBarProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    return-object p0
.end method

.method public final setWindowInsets(Landroidx/compose/foundation/layout/WindowInsets;)V
    .locals 0

    .line 72
    iput-object p1, p0, Landroidx/compose/material3/NavigationBarProperties;->windowInsets:Landroidx/compose/foundation/layout/WindowInsets;

    return-void
.end method
