.class final Landroidx/compose/material3/ChipArrangement;
.super Ljava/lang/Object;
.source "Chip.kt"

# interfaces
.implements Landroidx/compose/foundation/layout/Arrangement$Horizontal;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChip.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Chip.kt\nandroidx/compose/material3/ChipArrangement\n+ 2 Dp.kt\nandroidx/compose/ui/unit/Dp\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,4314:1\n49#2:4315\n60#2:4316\n13900#3,3:4317\n*S KotlinDebug\n*F\n+ 1 Chip.kt\nandroidx/compose/material3/ChipArrangement\n*L\n3149#1:4315\n3149#1:4316\n3163#1:4317,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006B\u0011\u0008\u0016\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0008J,\u0010\u000e\u001a\u00020\u000f*\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0014H\u0016R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\u000c\u0010\nR\u0016\u0010\u0007\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\r\u0010\n\u00a8\u0006\u0018"
    }
    d2 = {
        "Landroidx/compose/material3/ChipArrangement;",
        "Landroidx/compose/foundation/layout/Arrangement$Horizontal;",
        "leadingSpacing",
        "Landroidx/compose/ui/unit/Dp;",
        "trailingSpacing",
        "<init>",
        "(FFLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "spacing",
        "(FLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getLeadingSpacing-D9Ej5fM",
        "()F",
        "F",
        "getTrailingSpacing-D9Ej5fM",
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


# instance fields
.field private final leadingSpacing:F

.field private final spacing:F

.field private final trailingSpacing:F


# direct methods
.method private constructor <init>(F)V
    .locals 1

    const/4 v0, 0x0

    .line 3151
    invoke-direct {p0, p1, p1, v0}, Landroidx/compose/material3/ChipArrangement;-><init>(FFLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method private constructor <init>(FF)V
    .locals 0

    .line 3147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/material3/ChipArrangement;->leadingSpacing:F

    iput p2, p0, Landroidx/compose/material3/ChipArrangement;->trailingSpacing:F

    add-float/2addr p1, p2

    .line 4315
    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    .line 4316
    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p1

    .line 3149
    iput p1, p0, Landroidx/compose/material3/ChipArrangement;->spacing:F

    return-void
.end method

.method public synthetic constructor <init>(FFLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroidx/compose/material3/ChipArrangement;-><init>(FF)V

    return-void
.end method

.method public synthetic constructor <init>(FLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1}, Landroidx/compose/material3/ChipArrangement;-><init>(F)V

    return-void
.end method


# virtual methods
.method public arrange(Landroidx/compose/ui/unit/Density;I[ILandroidx/compose/ui/unit/LayoutDirection;[I)V
    .locals 8

    .line 3159
    array-length v0, p3

    if-nez v0, :cond_0

    return-void

    .line 3160
    :cond_0
    iget v0, p0, Landroidx/compose/material3/ChipArrangement;->leadingSpacing:F

    invoke-interface {p1, v0}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v0

    .line 3161
    iget p0, p0, Landroidx/compose/material3/ChipArrangement;->trailingSpacing:F

    invoke-interface {p1, p0}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result p0

    .line 4318
    array-length p1, p3

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, p1, :cond_5

    aget v4, p3, v2

    add-int/lit8 v5, v3, 0x1

    if-eqz v3, :cond_3

    const/4 v6, 0x1

    if-eq v3, v6, :cond_1

    const/4 v6, 0x2

    if-ne v3, v6, :cond_3

    sub-int v6, p2, v4

    goto :goto_2

    .line 3168
    :cond_1
    aget v6, p3, v1

    if-lez v6, :cond_2

    move v7, v0

    goto :goto_1

    :cond_2
    move v7, p0

    :goto_1
    add-int/2addr v6, v7

    goto :goto_2

    :cond_3
    move v6, v1

    .line 3176
    :goto_2
    sget-object v7, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-eq p4, v7, :cond_4

    sub-int v6, p2, v6

    sub-int/2addr v6, v4

    .line 3179
    :cond_4
    aput v6, p5, v3

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    goto :goto_0

    :cond_5
    return-void
.end method

.method public final getLeadingSpacing-D9Ej5fM()F
    .locals 0

    .line 3147
    iget p0, p0, Landroidx/compose/material3/ChipArrangement;->leadingSpacing:F

    return p0
.end method

.method public getSpacing-D9Ej5fM()F
    .locals 0

    .line 3149
    iget p0, p0, Landroidx/compose/material3/ChipArrangement;->spacing:F

    return p0
.end method

.method public final getTrailingSpacing-D9Ej5fM()F
    .locals 0

    .line 3147
    iget p0, p0, Landroidx/compose/material3/ChipArrangement;->trailingSpacing:F

    return p0
.end method
