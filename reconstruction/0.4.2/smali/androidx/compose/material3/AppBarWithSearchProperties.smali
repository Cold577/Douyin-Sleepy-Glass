.class public final Landroidx/compose/material3/AppBarWithSearchProperties;
.super Ljava/lang/Object;
.source "ComponentProperties.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/AppBarWithSearchProperties$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0001\u0018\u0000 \u00082\u00020\u0001:\u0001\u0008B\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\t"
    }
    d2 = {
        "Landroidx/compose/material3/AppBarWithSearchProperties;",
        "",
        "style",
        "Landroidx/compose/material3/AppBarWithSearchStyle;",
        "<init>",
        "(Landroidx/compose/material3/AppBarWithSearchStyle;)V",
        "getStyle",
        "()Landroidx/compose/material3/AppBarWithSearchStyle;",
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

.field public static final Companion:Landroidx/compose/material3/AppBarWithSearchProperties$Companion;

.field private static final Default:Landroidx/compose/material3/AppBarWithSearchProperties;


# instance fields
.field private final style:Landroidx/compose/material3/AppBarWithSearchStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroidx/compose/material3/AppBarWithSearchProperties$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/AppBarWithSearchProperties$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/AppBarWithSearchProperties;->Companion:Landroidx/compose/material3/AppBarWithSearchProperties$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/compose/material3/AppBarWithSearchProperties;->$stable:I

    .line 66
    new-instance v0, Landroidx/compose/material3/AppBarWithSearchProperties;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v1}, Landroidx/compose/material3/AppBarWithSearchProperties;-><init>(Landroidx/compose/material3/AppBarWithSearchStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/AppBarWithSearchProperties;->Default:Landroidx/compose/material3/AppBarWithSearchProperties;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Landroidx/compose/material3/AppBarWithSearchProperties;-><init>(Landroidx/compose/material3/AppBarWithSearchStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroidx/compose/material3/AppBarWithSearchStyle;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Landroidx/compose/material3/AppBarWithSearchProperties;->style:Landroidx/compose/material3/AppBarWithSearchStyle;

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/AppBarWithSearchStyle;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 63
    sget-object p1, Landroidx/compose/material3/AppBarWithSearchStyle;->Companion:Landroidx/compose/material3/AppBarWithSearchStyle$Companion;

    invoke-virtual {p1}, Landroidx/compose/material3/AppBarWithSearchStyle$Companion;->getDefault()Landroidx/compose/material3/AppBarWithSearchStyle;

    move-result-object p1

    .line 62
    :cond_0
    invoke-direct {p0, p1}, Landroidx/compose/material3/AppBarWithSearchProperties;-><init>(Landroidx/compose/material3/AppBarWithSearchStyle;)V

    return-void
.end method

.method public static final synthetic access$getDefault$cp()Landroidx/compose/material3/AppBarWithSearchProperties;
    .locals 1

    .line 62
    sget-object v0, Landroidx/compose/material3/AppBarWithSearchProperties;->Default:Landroidx/compose/material3/AppBarWithSearchProperties;

    return-object v0
.end method


# virtual methods
.method public final getStyle()Landroidx/compose/material3/AppBarWithSearchStyle;
    .locals 0

    .line 63
    iget-object p0, p0, Landroidx/compose/material3/AppBarWithSearchProperties;->style:Landroidx/compose/material3/AppBarWithSearchStyle;

    return-object p0
.end method
