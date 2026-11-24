.class public final Landroidx/compose/material3/NavigationRailItemProperties;
.super Ljava/lang/Object;
.source "ComponentProperties.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/NavigationRailItemProperties$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0001\u0018\u0000 \u00082\u00020\u0001:\u0001\u0008B\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\t"
    }
    d2 = {
        "Landroidx/compose/material3/NavigationRailItemProperties;",
        "",
        "style",
        "Landroidx/compose/material3/NavigationRailItemStyle;",
        "<init>",
        "(Landroidx/compose/material3/NavigationRailItemStyle;)V",
        "getStyle",
        "()Landroidx/compose/material3/NavigationRailItemStyle;",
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

.field public static final Companion:Landroidx/compose/material3/NavigationRailItemProperties$Companion;

.field private static final Default:Landroidx/compose/material3/NavigationRailItemProperties;


# instance fields
.field private final style:Landroidx/compose/material3/NavigationRailItemStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroidx/compose/material3/NavigationRailItemProperties$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/NavigationRailItemProperties$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/NavigationRailItemProperties;->Companion:Landroidx/compose/material3/NavigationRailItemProperties$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/compose/material3/NavigationRailItemProperties;->$stable:I

    .line 114
    new-instance v0, Landroidx/compose/material3/NavigationRailItemProperties;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v1}, Landroidx/compose/material3/NavigationRailItemProperties;-><init>(Landroidx/compose/material3/NavigationRailItemStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/NavigationRailItemProperties;->Default:Landroidx/compose/material3/NavigationRailItemProperties;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Landroidx/compose/material3/NavigationRailItemProperties;-><init>(Landroidx/compose/material3/NavigationRailItemStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroidx/compose/material3/NavigationRailItemStyle;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput-object p1, p0, Landroidx/compose/material3/NavigationRailItemProperties;->style:Landroidx/compose/material3/NavigationRailItemStyle;

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/NavigationRailItemStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 111
    sget-object p1, Landroidx/compose/material3/NavigationRailItemStyle;->Companion:Landroidx/compose/material3/NavigationRailItemStyle$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/NavigationRailItemStyle$Companion;->getDefault()Landroidx/compose/material3/NavigationRailItemStyle;

    move-result-object p1

    .line 110
    :cond_0
    invoke-direct {p0, p1}, Landroidx/compose/material3/NavigationRailItemProperties;-><init>(Landroidx/compose/material3/NavigationRailItemStyle;)V

    return-void
.end method

.method public static final synthetic access$getDefault$cp()Landroidx/compose/material3/NavigationRailItemProperties;
    .locals 1

    .line 110
    sget-object v0, Landroidx/compose/material3/NavigationRailItemProperties;->Default:Landroidx/compose/material3/NavigationRailItemProperties;

    return-object v0
.end method


# virtual methods
.method public final getStyle()Landroidx/compose/material3/NavigationRailItemStyle;
    .locals 0

    .line 111
    iget-object p0, p0, Landroidx/compose/material3/NavigationRailItemProperties;->style:Landroidx/compose/material3/NavigationRailItemStyle;

    return-object p0
.end method
