.class public final Lcom/kyant/backdrop/effects/LensKt;
.super Ljava/lang/Object;
.source "Lens.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLens.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Lens.kt\ncom/kyant/backdrop/effects/LensKt\n+ 2 MathHelpers.kt\nandroidx/compose/ui/util/MathHelpersKt\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,121:1\n69#2:122\n74#2:128\n74#2:129\n74#2:130\n74#2:131\n74#2:132\n74#2:133\n74#2:134\n74#2:135\n57#3:123\n61#3:126\n60#4:124\n70#4:127\n23#5:125\n*S KotlinDebug\n*F\n+ 1 Lens.kt\ncom/kyant/backdrop/effects/LensKt\n*L\n26#1:122\n82#1:128\n83#1:129\n84#1:130\n85#1:131\n106#1:132\n107#1:133\n108#1:134\n109#1:135\n45#1:123\n45#1:126\n45#1:124\n45#1:127\n45#1:125\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u0001\n\u0000\u001a\\\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u001d\u0008\u0001\u0010\u0003\u001a\u00020\u0004:\u0013\u0008\u0005\u0012\u000f\u0008\u0006\u0012\u000b\u0008\u0006!\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u00002\u001d\u0008\u0001\u0010\u0007\u001a\u00020\u0004:\u0013\u0008\u0005\u0012\u000f\u0008\u0006\u0012\u000b\u0008\u0006!\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u00002\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\t\u001a\u0008\u0010\u000f\u001a\u00020\u0010H\u0002\"\u001a\u0010\u000b\u001a\u0004\u0018\u00010\u000c*\u00020\u00028BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0011"
    }
    d2 = {
        "lens",
        "",
        "Lcom/kyant/backdrop/BackdropEffectScope;",
        "refractionHeight",
        "",
        "Landroidx/annotation/FloatRange;",
        "from",
        "refractionAmount",
        "depthEffect",
        "",
        "chromaticAberration",
        "cornerRadii",
        "",
        "getCornerRadii",
        "(Lcom/kyant/backdrop/BackdropEffectScope;)[F",
        "throwUnsupportedSDFException",
        "",
        "SleepyDYYT:backdrop"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private static final getCornerRadii(Lcom/kyant/backdrop/BackdropEffectScope;)[F
    .locals 13

    .line 63
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v0

    .line 64
    instance-of v1, v0, Lcom/kyant/shapes/RoundedRectangularShape;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v1, :cond_0

    .line 65
    check-cast v0, Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getSize-NH-jbRc()J

    move-result-wide v7

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v1

    check-cast p0, Landroidx/compose/ui/unit/Density;

    invoke-interface {v0, v7, v8, v1, p0}, Lcom/kyant/shapes/RoundedRectangularShape;->corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    move-result-object p0

    .line 67
    new-array v0, v4, [F

    invoke-virtual {p0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result v1

    aput v1, v0, v6

    .line 68
    invoke-virtual {p0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result v1

    aput v1, v0, v5

    .line 69
    invoke-virtual {p0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result v1

    aput v1, v0, v3

    .line 70
    invoke-virtual {p0}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomLeft()F

    move-result p0

    aput p0, v0, v2

    return-object v0

    .line 74
    :cond_0
    instance-of v1, v0, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;

    const/high16 v7, 0x40000000    # 2.0f

    if-eqz v1, :cond_5

    .line 75
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getSize-NH-jbRc()J

    move-result-wide v8

    .line 76
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result v1

    div-float/2addr v1, v7

    .line 77
    check-cast v0, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;

    invoke-virtual {v0}, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;->getTopStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v7

    check-cast p0, Landroidx/compose/ui/unit/Density;

    invoke-interface {v7, v8, v9, p0}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v7

    .line 78
    invoke-virtual {v0}, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;->getTopEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v10

    invoke-interface {v10, v8, v9, p0}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v10

    .line 79
    invoke-virtual {v0}, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;->getBottomEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v11

    invoke-interface {v11, v8, v9, p0}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v11

    .line 80
    invoke-virtual {v0}, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;->getBottomStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v0

    invoke-interface {v0, v8, v9, p0}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result p0

    cmpl-float v0, v7, v1

    if-lez v0, :cond_1

    move v7, v1

    :cond_1
    cmpl-float v0, v10, v1

    if-lez v0, :cond_2

    move v10, v1

    :cond_2
    cmpl-float v0, v11, v1

    if-lez v0, :cond_3

    move v11, v1

    :cond_3
    cmpl-float v0, p0, v1

    if-gtz v0, :cond_4

    move v1, p0

    .line 131
    :cond_4
    new-array p0, v4, [F

    aput v7, p0, v6

    aput v10, p0, v5

    aput v11, p0, v3

    aput v1, p0, v2

    return-object p0

    .line 89
    :cond_5
    instance-of v1, v0, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz v1, :cond_c

    .line 90
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getSize-NH-jbRc()J

    move-result-wide v8

    .line 91
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result v1

    div-float/2addr v1, v7

    .line 92
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v7

    sget-object v10, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne v7, v10, :cond_6

    move v7, v5

    goto :goto_0

    :cond_6
    move v7, v6

    :goto_0
    if-eqz v7, :cond_7

    .line 94
    move-object v7, v0

    check-cast v7, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v7}, Landroidx/compose/foundation/shape/CornerBasedShape;->getTopStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v7

    move-object v10, p0

    check-cast v10, Landroidx/compose/ui/unit/Density;

    invoke-interface {v7, v8, v9, v10}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v7

    .line 97
    move-object v10, v0

    check-cast v10, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v10}, Landroidx/compose/foundation/shape/CornerBasedShape;->getTopEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v10

    move-object v11, p0

    check-cast v11, Landroidx/compose/ui/unit/Density;

    invoke-interface {v10, v8, v9, v11}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v10

    .line 100
    move-object v11, v0

    check-cast v11, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v11}, Landroidx/compose/foundation/shape/CornerBasedShape;->getBottomEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v11

    move-object v12, p0

    check-cast v12, Landroidx/compose/ui/unit/Density;

    invoke-interface {v11, v8, v9, v12}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v11

    .line 103
    check-cast v0, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v0}, Landroidx/compose/foundation/shape/CornerBasedShape;->getBottomStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v0

    check-cast p0, Landroidx/compose/ui/unit/Density;

    invoke-interface {v0, v8, v9, p0}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result p0

    goto :goto_1

    .line 95
    :cond_7
    move-object v7, v0

    check-cast v7, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v7}, Landroidx/compose/foundation/shape/CornerBasedShape;->getTopEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v7

    move-object v10, p0

    check-cast v10, Landroidx/compose/ui/unit/Density;

    invoke-interface {v7, v8, v9, v10}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v7

    .line 98
    move-object v10, v0

    check-cast v10, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v10}, Landroidx/compose/foundation/shape/CornerBasedShape;->getTopStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v10

    move-object v11, p0

    check-cast v11, Landroidx/compose/ui/unit/Density;

    invoke-interface {v10, v8, v9, v11}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v10

    .line 101
    move-object v11, v0

    check-cast v11, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v11}, Landroidx/compose/foundation/shape/CornerBasedShape;->getBottomStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v11

    move-object v12, p0

    check-cast v12, Landroidx/compose/ui/unit/Density;

    invoke-interface {v11, v8, v9, v12}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v11

    .line 104
    check-cast v0, Landroidx/compose/foundation/shape/CornerBasedShape;

    invoke-virtual {v0}, Landroidx/compose/foundation/shape/CornerBasedShape;->getBottomEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v0

    check-cast p0, Landroidx/compose/ui/unit/Density;

    invoke-interface {v0, v8, v9, p0}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result p0

    :goto_1
    cmpl-float v0, v7, v1

    if-lez v0, :cond_8

    move v7, v1

    :cond_8
    cmpl-float v0, v10, v1

    if-lez v0, :cond_9

    move v10, v1

    :cond_9
    cmpl-float v0, v11, v1

    if-lez v0, :cond_a

    move v11, v1

    :cond_a
    cmpl-float v0, p0, v1

    if-gtz v0, :cond_b

    move v1, p0

    .line 135
    :cond_b
    new-array p0, v4, [F

    aput v7, p0, v6

    aput v10, p0, v5

    aput v11, p0, v3

    aput v1, p0, v2

    return-object p0

    :cond_c
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final lens(Lcom/kyant/backdrop/BackdropEffectScope;FFZZ)V
    .locals 8

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-static {}, Lcom/kyant/backdrop/PlatformKt;->isRuntimeShaderSupported()Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_6

    cmpg-float v1, p2, v0

    if-lez v1, :cond_6

    .line 25
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v1

    cmpl-float v1, v1, v0

    if-lez v1, :cond_1

    .line 26
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v1

    sub-float/2addr v1, p1

    cmpg-float v2, v1, v0

    if-gez v2, :cond_0

    move v1, v0

    :cond_0
    invoke-interface {p0, v1}, Lcom/kyant/backdrop/BackdropEffectScope;->setPadding(F)V

    .line 29
    :cond_1
    invoke-static {p0}, Lcom/kyant/backdrop/effects/LensKt;->getCornerRadii(Lcom/kyant/backdrop/BackdropEffectScope;)[F

    move-result-object v1

    if-eqz v1, :cond_5

    if-nez p4, :cond_2

    .line 35
    const-string v2, "Refraction"

    .line 36
    const-string v3, "\nuniform shader content;\n\nuniform float2 size;\nuniform float2 offset;\nuniform float4 cornerRadii;\nuniform float refractionHeight;\nuniform float refractionAmount;\nuniform float depthEffect;\n\n\nfloat radiusAt(float2 coord, float4 radii) {\n    if (coord.x >= 0.0) {\n        if (coord.y <= 0.0) return radii.y;\n        else return radii.z;\n    } else {\n        if (coord.y <= 0.0) return radii.x;\n        else return radii.w;\n    }\n}\n\nfloat sdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    float outside = length(max(cornerCoord, 0.0)) - radius;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\n\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    if (cornerCoord.x >= 0.0 || cornerCoord.y >= 0.0) {\n        return sign(coord) * normalize(max(cornerCoord, 0.0));\n    } else {\n        float gradX = step(cornerCoord.y, cornerCoord.x);\n        return sign(coord) * float2(gradX, 1.0 - gradX);\n    }\n}\n\nfloat circleMap(float x) {\n    return 1.0 - sqrt(1.0 - x * x);\n}\n\nhalf4 main(float2 coord) {\n    float2 halfSize = size * 0.5;\n    float2 centeredCoord = (coord + offset) - halfSize;\n    float radius = radiusAt(coord, cornerRadii);\n    \n    float sd = sdRoundedRect(centeredCoord, halfSize, radius);\n    if (-sd >= refractionHeight) {\n        return content.eval(coord);\n    }\n    sd = min(sd, 0.0);\n    \n    float d = circleMap(1.0 - -sd / refractionHeight) * refractionAmount;\n    float gradRadius = min(radius * 1.5, min(halfSize.x, halfSize.y));\n    float2 grad = normalize(gradSdRoundedRect(centeredCoord, halfSize, gradRadius) + depthEffect * normalize(centeredCoord));\n    \n    float2 refractedCoord = coord + d * grad;\n    return content.eval(refractedCoord);\n}"

    .line 34
    invoke-interface {p0, v2, v3}, Lcom/kyant/backdrop/BackdropEffectScope;->obtainRuntimeShader(Ljava/lang/String;Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;

    move-result-object v2

    goto :goto_0

    .line 40
    :cond_2
    const-string v2, "RefractionWithDispersion"

    .line 41
    invoke-static {}, Lcom/kyant/backdrop/internal/ShadersKt;->getRoundedRectRefractionWithDispersionShaderString()Ljava/lang/String;

    move-result-object v3

    .line 39
    invoke-interface {p0, v2, v3}, Lcom/kyant/backdrop/BackdropEffectScope;->obtainRuntimeShader(Ljava/lang/String;Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;

    move-result-object v2

    .line 45
    :goto_0
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getSize-NH-jbRc()J

    move-result-wide v3

    const/16 v5, 0x20

    shr-long/2addr v3, v5

    long-to-int v3, v3

    .line 125
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    .line 45
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getSize-NH-jbRc()J

    move-result-wide v4

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    long-to-int v4, v4

    .line 125
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 45
    const-string v5, "size"

    invoke-interface {v2, v5, v3, v4}, Lcom/kyant/backdrop/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 46
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v3

    neg-float v3, v3

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v4

    neg-float v4, v4

    const-string v5, "offset"

    invoke-interface {v2, v5, v3, v4}, Lcom/kyant/backdrop/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    .line 47
    const-string v3, "cornerRadii"

    invoke-interface {v2, v3, v1}, Lcom/kyant/backdrop/RuntimeShader;->setFloatUniform(Ljava/lang/String;[F)V

    .line 48
    const-string v1, "refractionHeight"

    invoke-interface {v2, v1, p1}, Lcom/kyant/backdrop/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 49
    const-string p1, "refractionAmount"

    neg-float p2, p2

    invoke-interface {v2, p1, p2}, Lcom/kyant/backdrop/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz p3, :cond_3

    move v0, p1

    .line 50
    :cond_3
    const-string p2, "depthEffect"

    invoke-interface {v2, p2, v0}, Lcom/kyant/backdrop/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    if-eqz p4, :cond_4

    .line 52
    const-string p2, "chromaticAberration"

    invoke-interface {v2, p2, p1}, Lcom/kyant/backdrop/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    .line 55
    :cond_4
    const-string p1, "content"

    invoke-static {v2, p1}, Lcom/kyant/backdrop/internal/RenderEffectKt;->RuntimeShaderEffect(Lcom/kyant/backdrop/RuntimeShader;Ljava/lang/String;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object p1

    .line 59
    invoke-static {p0, p1}, Lcom/kyant/backdrop/effects/RenderEffectKt;->effect(Lcom/kyant/backdrop/BackdropEffectScope;Landroidx/compose/ui/graphics/RenderEffect;)V

    return-void

    .line 57
    :cond_5
    invoke-static {}, Lcom/kyant/backdrop/effects/LensKt;->throwUnsupportedSDFException()Ljava/lang/Void;

    new-instance p0, Lkotlin/KotlinNothingValueException;

    invoke-direct {p0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p0

    :cond_6
    return-void
.end method

.method public static synthetic lens$default(Lcom/kyant/backdrop/BackdropEffectScope;FFZZILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move p4, v0

    .line 16
    :cond_1
    invoke-static {p0, p1, p2, p3, p4}, Lcom/kyant/backdrop/effects/LensKt;->lens(Lcom/kyant/backdrop/BackdropEffectScope;FFZZ)V

    return-void
.end method

.method private static final throwUnsupportedSDFException()Ljava/lang/Void;
    .locals 2

    .line 117
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 118
    const-string v1, "Only RoundedRectangularShape or CornerBasedShape is supported in lens effects."

    .line 117
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
