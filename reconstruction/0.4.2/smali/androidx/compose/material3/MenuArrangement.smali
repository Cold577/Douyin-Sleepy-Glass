.class public final Landroidx/compose/material3/MenuArrangement;
.super Ljava/lang/Object;
.source "Menu.kt"

# interfaces
.implements Landroidx/compose/foundation/layout/Arrangement$Horizontal;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMenu.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Menu.kt\nandroidx/compose/material3/MenuArrangement\n+ 2 Dp.kt\nandroidx/compose/ui/unit/Dp\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,2406:1\n49#2:2407\n60#2:2408\n13900#3,3:2409\n*S KotlinDebug\n*F\n+ 1 Menu.kt\nandroidx/compose/material3/MenuArrangement\n*L\n2333#1:2407\n2333#1:2408\n2352#1:2409,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u000f\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0001\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\tB\u0011\u0008\u0016\u0012\u0006\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\u000bB!\u0008\u0016\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\u000cJ,\u0010\u0015\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001bH\u0016R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\r\u0010\u000eR\u0013\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0012R\u0016\u0010\n\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\u0014\u0010\u000e\u00a8\u0006\u001f"
    }
    d2 = {
        "Landroidx/compose/material3/MenuArrangement;",
        "Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
        "leadingSpacing",
        "Landroidx/compose/ui/unit/Dp;",
        "trailingSpacing",
        "hasLeadingIcon",
        "",
        "hasTrailingIcon",
        "<init>",
        "(FFZZLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "spacing",
        "(FLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "(FZZLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getLeadingSpacing-D9Ej5fM",
        "()F",
        "F",
        "getTrailingSpacing-D9Ej5fM",
        "getHasLeadingIcon",
        "()Z",
        "getHasTrailingIcon",
        "getSpacing-D9Ej5fM",
        "arrange",
        "",
        "Landroidx/compose/ui/unit/Density;",
        "totalSize",
        "",
        "sizes",
        "",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "outPositions",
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
.field private final hasLeadingIcon:Z

.field private final hasTrailingIcon:Z

.field private final leadingSpacing:F

.field private final spacing:F

.field private final trailingSpacing:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(F)V
    .locals 7

    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v2, p1

    move-object v0, p0

    move v1, p1

    .line 2335
    invoke-direct/range {v0 .. v6}, Landroidx/compose/material3/MenuArrangement;-><init>(FFZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method private constructor <init>(FFZZ)V
    .locals 0

    .line 2327
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2328
    iput p1, p0, Landroidx/compose/material3/MenuArrangement;->leadingSpacing:F

    .line 2329
    iput p2, p0, Landroidx/compose/material3/MenuArrangement;->trailingSpacing:F

    .line 2330
    iput-boolean p3, p0, Landroidx/compose/material3/MenuArrangement;->hasLeadingIcon:Z

    .line 2331
    iput-boolean p4, p0, Landroidx/compose/material3/MenuArrangement;->hasTrailingIcon:Z

    add-float/2addr p1, p2

    .line 2407
    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    .line 2408
    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p1

    .line 2333
    iput p1, p0, Landroidx/compose/material3/MenuArrangement;->spacing:F

    return-void
.end method

.method public synthetic constructor <init>(FFZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x1

    if-eqz p6, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move p4, v0

    :cond_1
    const/4 p5, 0x0

    .line 2327
    invoke-direct/range {p0 .. p5}, Landroidx/compose/material3/MenuArrangement;-><init>(FFZZLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public synthetic constructor <init>(FFZZLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/material3/MenuArrangement;-><init>(FFZZ)V

    return-void
.end method

.method public synthetic constructor <init>(FLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1}, Landroidx/compose/material3/MenuArrangement;-><init>(F)V

    return-void
.end method

.method private constructor <init>(FZZ)V
    .locals 6

    const/4 v5, 0x0

    move v2, p1

    move-object v0, p0

    move v1, p1

    move v3, p2

    move v4, p3

    .line 2341
    invoke-direct/range {v0 .. v5}, Landroidx/compose/material3/MenuArrangement;-><init>(FFZZLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public synthetic constructor <init>(FZZLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/material3/MenuArrangement;-><init>(FZZ)V

    return-void
.end method


# virtual methods
.method public arrange(Landroidx/compose/ui/unit/Density;I[ILandroidx/compose/ui/unit/LayoutDirection;[I)V
    .locals 8

    .line 2349
    array-length v0, p3

    if-nez v0, :cond_0

    return-void

    .line 2350
    :cond_0
    iget v0, p0, Landroidx/compose/material3/MenuArrangement;->leadingSpacing:F

    invoke-interface {p1, v0}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result p1

    .line 2410
    array-length v0, p3

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_6

    aget v4, p3, v2

    add-int/lit8 v5, v3, 0x1

    if-eqz v3, :cond_4

    const/4 v6, 0x1

    if-ne v3, v6, :cond_1

    .line 2356
    iget-boolean v7, p0, Landroidx/compose/material3/MenuArrangement;->hasLeadingIcon:Z

    if-eqz v7, :cond_1

    aget v6, p3, v1

    add-int/2addr v6, p1

    goto :goto_1

    :cond_1
    if-ne v3, v6, :cond_2

    .line 2357
    iget-boolean v6, p0, Landroidx/compose/material3/MenuArrangement;->hasLeadingIcon:Z

    if-nez v6, :cond_2

    iget-boolean v6, p0, Landroidx/compose/material3/MenuArrangement;->hasTrailingIcon:Z

    if-nez v6, :cond_3

    :cond_2
    const/4 v6, 0x2

    if-ne v3, v6, :cond_4

    :cond_3
    sub-int v6, p2, v4

    goto :goto_1

    :cond_4
    move v6, v1

    .line 2363
    :goto_1
    sget-object v7, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-eq p4, v7, :cond_5

    sub-int v6, p2, v6

    sub-int/2addr v6, v4

    .line 2366
    :cond_5
    aput v6, p5, v3

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    goto :goto_0

    :cond_6
    return-void
.end method

.method public final getHasLeadingIcon()Z
    .locals 0

    .line 2330
    iget-boolean p0, p0, Landroidx/compose/material3/MenuArrangement;->hasLeadingIcon:Z

    return p0
.end method

.method public final getHasTrailingIcon()Z
    .locals 0

    .line 2331
    iget-boolean p0, p0, Landroidx/compose/material3/MenuArrangement;->hasTrailingIcon:Z

    return p0
.end method

.method public final getLeadingSpacing-D9Ej5fM()F
    .locals 0

    .line 2328
    iget p0, p0, Landroidx/compose/material3/MenuArrangement;->leadingSpacing:F

    return p0
.end method

.method public getSpacing-D9Ej5fM()F
    .locals 0

    .line 2333
    iget p0, p0, Landroidx/compose/material3/MenuArrangement;->spacing:F

    return p0
.end method

.method public final getTrailingSpacing-D9Ej5fM()F
    .locals 0

    .line 2329
    iget p0, p0, Landroidx/compose/material3/MenuArrangement;->trailingSpacing:F

    return p0
.end method
