.class public final Lcom/kyant/shapes/RoundedRectangularShape$DefaultImpls;
.super Ljava/lang/Object;
.source "RoundedRectangularShape.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kyant/shapes/RoundedRectangularShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static getStyle(Lcom/kyant/shapes/RoundedRectangularShape;)Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 13
    invoke-static {p0}, Lcom/kyant/shapes/RoundedRectangularShape;->access$getStyle$jd(Lcom/kyant/shapes/RoundedRectangularShape;)Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p0

    return-object p0
.end method
