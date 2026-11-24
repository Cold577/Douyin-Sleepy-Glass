.class public final Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;
.super Ljava/lang/Object;
.source "CarouselParallaxScrollEffect.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0013\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u0096\u0002J\u0008\u0010\u0013\u001a\u00020\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u0016H\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0013\u0010\u0006\u001a\u00020\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\nR\u0011\u0010\u000e\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\n\u00a8\u0006\u0017"
    }
    d2 = {
        "Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;",
        "",
        "maskStart",
        "",
        "maskEnd",
        "parallax",
        "maskProgress",
        "<init>",
        "(FFFF)V",
        "getMaskStart",
        "()F",
        "getMaskEnd",
        "getParallax",
        "getMaskProgress",
        "size",
        "getSize",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final maskEnd:F

.field private final maskProgress:F

.field private final maskStart:F

.field private final parallax:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 0

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    iput p1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskStart:F

    .line 222
    iput p2, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskEnd:F

    .line 225
    iput p3, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->parallax:F

    .line 228
    iput p4, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskProgress:F

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 241
    :cond_0
    instance-of v1, p1, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 243
    :cond_1
    iget v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskStart:F

    check-cast p1, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;

    iget v3, p1, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskStart:F

    cmpg-float v1, v1, v3

    if-nez v1, :cond_2

    .line 244
    iget v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskEnd:F

    iget v3, p1, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskEnd:F

    cmpg-float v1, v1, v3

    if-nez v1, :cond_2

    .line 245
    iget v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->parallax:F

    iget v3, p1, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->parallax:F

    cmpg-float v1, v1, v3

    if-nez v1, :cond_2

    .line 246
    iget p0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskProgress:F

    iget p1, p1, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskProgress:F

    cmpg-float p0, p0, p1

    if-nez p0, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public final getMaskEnd()F
    .locals 0

    .line 222
    iget p0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskEnd:F

    return p0
.end method

.method public final getMaskProgress()F
    .locals 0

    .line 230
    iget p0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskProgress:F

    return p0
.end method

.method public final getMaskStart()F
    .locals 0

    .line 219
    iget p0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskStart:F

    return p0
.end method

.method public final getParallax()F
    .locals 0

    .line 225
    iget p0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->parallax:F

    return p0
.end method

.method public final getSize()F
    .locals 1

    .line 237
    iget v0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskEnd:F

    iget p0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskStart:F

    sub-float/2addr v0, p0

    const/4 p0, 0x0

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 2

    .line 252
    iget v0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskStart:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 253
    iget v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskEnd:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 254
    iget v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->parallax:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 255
    iget p0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskProgress:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 261
    iget v0, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskStart:F

    .line 262
    iget v1, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskEnd:F

    .line 263
    iget v2, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->parallax:F

    .line 264
    iget v3, p0, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->maskProgress:F

    .line 265
    invoke-virtual {p0}, Landroidx/compose/material3/carousel/CarouselParallaxScrollEffectItemInfo;->getSize()F

    move-result p0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "CarouselParallaxScrollEffectItemInfo(maskStart="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", maskEnd="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", parallax="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maskProgress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
