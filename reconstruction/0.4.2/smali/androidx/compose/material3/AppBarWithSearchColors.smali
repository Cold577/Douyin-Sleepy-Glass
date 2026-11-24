.class public final Landroidx/compose/material3/AppBarWithSearchColors;
.super Ljava/lang/Object;
.source "SearchBar.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\n\u0010\u000bB)\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\n\u0010\u000cJ\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u0096\u0002J\u0008\u0010\u0019\u001a\u00020\u001aH\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0013\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u0012\u0010\u0010R\u0013\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u0013\u0010\u0010R\u0013\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u0014\u0010\u0010R\u0013\u0010\t\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u0015\u0010\u0010\u00a8\u0006\u001b"
    }
    d2 = {
        "Landroidx/compose/material3/AppBarWithSearchColors;",
        "",
        "searchBarColors",
        "Landroidx/compose/material3/SearchBarColors;",
        "scrolledSearchBarContainerColor",
        "Landroidx/compose/ui/graphics/Color;",
        "appBarContainerColor",
        "scrolledAppBarContainerColor",
        "appBarNavigationIconColor",
        "appBarActionIconColor",
        "<init>",
        "(Landroidx/compose/material3/SearchBarColors;JJJJJLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "(Landroidx/compose/material3/SearchBarColors;JJJLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getSearchBarColors",
        "()Landroidx/compose/material3/SearchBarColors;",
        "getScrolledSearchBarContainerColor-0d7_KjU",
        "()J",
        "J",
        "getAppBarContainerColor-0d7_KjU",
        "getScrolledAppBarContainerColor-0d7_KjU",
        "getAppBarNavigationIconColor-0d7_KjU",
        "getAppBarActionIconColor-0d7_KjU",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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


# instance fields
.field private final appBarActionIconColor:J

.field private final appBarContainerColor:J

.field private final appBarNavigationIconColor:J

.field private final scrolledAppBarContainerColor:J

.field private final scrolledSearchBarContainerColor:J

.field private final searchBarColors:Landroidx/compose/material3/SearchBarColors;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroidx/compose/material3/SearchBarColors;JJJ)V
    .locals 14

    .line 3096
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide v3

    .line 3098
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide v7

    const/4 v13, 0x0

    move-object v1, p0

    move-object v2, p1

    move-wide/from16 v5, p2

    move-wide/from16 v9, p4

    move-wide/from16 v11, p6

    .line 3094
    invoke-direct/range {v1 .. v13}, Landroidx/compose/material3/AppBarWithSearchColors;-><init>(Landroidx/compose/material3/SearchBarColors;JJJJJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method private constructor <init>(Landroidx/compose/material3/SearchBarColors;JJJJJ)V
    .locals 0

    .line 3078
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3081
    iput-object p1, p0, Landroidx/compose/material3/AppBarWithSearchColors;->searchBarColors:Landroidx/compose/material3/SearchBarColors;

    .line 3082
    iput-wide p2, p0, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledSearchBarContainerColor:J

    .line 3083
    iput-wide p4, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarContainerColor:J

    .line 3084
    iput-wide p6, p0, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledAppBarContainerColor:J

    .line 3085
    iput-wide p8, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarNavigationIconColor:J

    .line 3086
    iput-wide p10, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarActionIconColor:J

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/SearchBarColors;JJJJJLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p11}, Landroidx/compose/material3/AppBarWithSearchColors;-><init>(Landroidx/compose/material3/SearchBarColors;JJJJJ)V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/material3/SearchBarColors;JJJLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Landroidx/compose/material3/AppBarWithSearchColors;-><init>(Landroidx/compose/material3/SearchBarColors;JJJ)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 3105
    :cond_0
    instance-of v1, p1, Landroidx/compose/material3/AppBarWithSearchColors;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 3107
    :cond_1
    iget-object v1, p0, Landroidx/compose/material3/AppBarWithSearchColors;->searchBarColors:Landroidx/compose/material3/SearchBarColors;

    check-cast p1, Landroidx/compose/material3/AppBarWithSearchColors;

    iget-object v3, p1, Landroidx/compose/material3/AppBarWithSearchColors;->searchBarColors:Landroidx/compose/material3/SearchBarColors;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 3108
    :cond_2
    iget-wide v3, p0, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledSearchBarContainerColor:J

    iget-wide v5, p1, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledSearchBarContainerColor:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    .line 3109
    :cond_3
    iget-wide v3, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarContainerColor:J

    iget-wide v5, p1, Landroidx/compose/material3/AppBarWithSearchColors;->appBarContainerColor:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    .line 3110
    :cond_4
    iget-wide v3, p0, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledAppBarContainerColor:J

    iget-wide v5, p1, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledAppBarContainerColor:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    .line 3111
    :cond_5
    iget-wide v3, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarNavigationIconColor:J

    iget-wide v5, p1, Landroidx/compose/material3/AppBarWithSearchColors;->appBarNavigationIconColor:J

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    .line 3112
    :cond_6
    iget-wide v3, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarActionIconColor:J

    iget-wide p0, p1, Landroidx/compose/material3/AppBarWithSearchColors;->appBarActionIconColor:J

    invoke-static {v3, v4, p0, p1}, Landroidx/compose/ui/graphics/Color;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAppBarActionIconColor-0d7_KjU()J
    .locals 2

    .line 3086
    iget-wide v0, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarActionIconColor:J

    return-wide v0
.end method

.method public final getAppBarContainerColor-0d7_KjU()J
    .locals 2

    .line 3083
    iget-wide v0, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarContainerColor:J

    return-wide v0
.end method

.method public final getAppBarNavigationIconColor-0d7_KjU()J
    .locals 2

    .line 3085
    iget-wide v0, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarNavigationIconColor:J

    return-wide v0
.end method

.method public final getScrolledAppBarContainerColor-0d7_KjU()J
    .locals 2

    .line 3084
    iget-wide v0, p0, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledAppBarContainerColor:J

    return-wide v0
.end method

.method public final getScrolledSearchBarContainerColor-0d7_KjU()J
    .locals 2

    .line 3082
    iget-wide v0, p0, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledSearchBarContainerColor:J

    return-wide v0
.end method

.method public final getSearchBarColors()Landroidx/compose/material3/SearchBarColors;
    .locals 0

    .line 3081
    iget-object p0, p0, Landroidx/compose/material3/AppBarWithSearchColors;->searchBarColors:Landroidx/compose/material3/SearchBarColors;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    .line 3118
    iget-object v0, p0, Landroidx/compose/material3/AppBarWithSearchColors;->searchBarColors:Landroidx/compose/material3/SearchBarColors;

    invoke-virtual {v0}, Landroidx/compose/material3/SearchBarColors;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 3119
    iget-wide v1, p0, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledSearchBarContainerColor:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->hashCode-impl(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 3120
    iget-wide v1, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarContainerColor:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->hashCode-impl(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 3121
    iget-wide v1, p0, Landroidx/compose/material3/AppBarWithSearchColors;->scrolledAppBarContainerColor:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->hashCode-impl(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 3122
    iget-wide v1, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarNavigationIconColor:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->hashCode-impl(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 3123
    iget-wide v1, p0, Landroidx/compose/material3/AppBarWithSearchColors;->appBarActionIconColor:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->hashCode-impl(J)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
