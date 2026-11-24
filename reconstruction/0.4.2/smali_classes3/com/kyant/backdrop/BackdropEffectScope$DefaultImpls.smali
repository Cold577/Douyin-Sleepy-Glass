.class public final Lcom/kyant/backdrop/BackdropEffectScope$DefaultImpls;
.super Ljava/lang/Object;
.source "BackdropEffectScope.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kyant/backdrop/BackdropEffectScope;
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
    xi = 0x330
.end annotation


# direct methods
.method public static getCaptureAllocationPadding(Lcom/kyant/backdrop/BackdropEffectScope;)Ljava/lang/Float;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 25
    invoke-static {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->access$getCaptureAllocationPadding$jd(Lcom/kyant/backdrop/BackdropEffectScope;)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public static getCaptureSize-NH-jbRc(Lcom/kyant/backdrop/BackdropEffectScope;)J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 22
    invoke-static {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->access$getCaptureSize-NH-jbRc$jd(Lcom/kyant/backdrop/BackdropEffectScope;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getEffectOffset-F1C5BW0(Lcom/kyant/backdrop/BackdropEffectScope;)J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 19
    invoke-static {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->access$getEffectOffset-F1C5BW0$jd(Lcom/kyant/backdrop/BackdropEffectScope;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static roundToPx--R2X_6o(Lcom/kyant/backdrop/BackdropEffectScope;J)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->access$roundToPx--R2X_6o$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)I

    move-result p0

    return p0
.end method

.method public static roundToPx-0680j_4(Lcom/kyant/backdrop/BackdropEffectScope;F)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->access$roundToPx-0680j_4$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)I

    move-result p0

    return p0
.end method

.method public static toDp-GaN1DYA(Lcom/kyant/backdrop/BackdropEffectScope;J)F
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toDp-GaN1DYA$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)F

    move-result p0

    return p0
.end method

.method public static toDp-u2uoSUM(Lcom/kyant/backdrop/BackdropEffectScope;F)F
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toDp-u2uoSUM$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)F

    move-result p0

    return p0
.end method

.method public static toDp-u2uoSUM(Lcom/kyant/backdrop/BackdropEffectScope;I)F
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toDp-u2uoSUM$jd(Lcom/kyant/backdrop/BackdropEffectScope;I)F

    move-result p0

    return p0
.end method

.method public static toDpSize-k-rfVVM(Lcom/kyant/backdrop/BackdropEffectScope;J)J
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toDpSize-k-rfVVM$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static toPx--R2X_6o(Lcom/kyant/backdrop/BackdropEffectScope;J)F
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toPx--R2X_6o$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)F

    move-result p0

    return p0
.end method

.method public static toPx-0680j_4(Lcom/kyant/backdrop/BackdropEffectScope;F)F
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toPx-0680j_4$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)F

    move-result p0

    return p0
.end method

.method public static toRect(Lcom/kyant/backdrop/BackdropEffectScope;Landroidx/compose/ui/unit/DpRect;)Landroidx/compose/ui/geometry/Rect;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "$receiver"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toRect$jd(Lcom/kyant/backdrop/BackdropEffectScope;Landroidx/compose/ui/unit/DpRect;)Landroidx/compose/ui/geometry/Rect;

    move-result-object p0

    return-object p0
.end method

.method public static toSize-XkaWNTQ(Lcom/kyant/backdrop/BackdropEffectScope;J)J
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toSize-XkaWNTQ$jd(Lcom/kyant/backdrop/BackdropEffectScope;J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static toSp-0xMU5do(Lcom/kyant/backdrop/BackdropEffectScope;F)J
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toSp-0xMU5do$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)J

    move-result-wide p0

    return-wide p0
.end method

.method public static toSp-kPz2Gy4(Lcom/kyant/backdrop/BackdropEffectScope;F)J
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toSp-kPz2Gy4$jd(Lcom/kyant/backdrop/BackdropEffectScope;F)J

    move-result-wide p0

    return-wide p0
.end method

.method public static toSp-kPz2Gy4(Lcom/kyant/backdrop/BackdropEffectScope;I)J
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/kyant/backdrop/BackdropEffectScope;->access$toSp-kPz2Gy4$jd(Lcom/kyant/backdrop/BackdropEffectScope;I)J

    move-result-wide p0

    return-wide p0
.end method
