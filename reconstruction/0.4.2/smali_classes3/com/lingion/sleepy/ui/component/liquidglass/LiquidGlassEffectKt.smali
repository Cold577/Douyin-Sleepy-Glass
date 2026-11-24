.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;
.super Ljava/lang/Object;
.source "LiquidGlassEffect.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassEffect.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassEffect.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 6 Size.kt\nandroidx/compose/ui/geometry/SizeKt\n+ 7 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 8 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 9 CornerRadius.kt\nandroidx/compose/ui/geometry/CornerRadius\n+ 10 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 11 Rect.kt\nandroidx/compose/ui/geometry/Rect\n+ 12 Offset.kt\nandroidx/compose/ui/geometry/Offset\n*L\n1#1,322:1\n57#2:323\n61#2:326\n57#2:328\n61#2:331\n57#2:334\n61#2:337\n57#2:347\n61#2:350\n57#2:352\n61#2:355\n60#3:324\n70#3:327\n60#3:329\n70#3:332\n60#3:335\n70#3:338\n53#3,3:340\n53#3,3:344\n60#3:348\n70#3:351\n60#3:353\n70#3:356\n53#3,3:359\n60#3:365\n60#3:370\n70#3:373\n60#3:382\n70#3:385\n23#4:325\n23#4:330\n23#4:336\n23#4:349\n23#4:354\n23#4:357\n23#4:366\n23#4:371\n23#4:383\n23#4:386\n1#5:333\n33#6:339\n33#6:358\n30#7:343\n221#8,2:362\n48#9:364\n48#9:369\n53#9:372\n2091#10,2:367\n2093#10:374\n57#11,6:375\n65#12:381\n69#12:384\n*S KotlinDebug\n*F\n+ 1 LiquidGlassEffect.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt\n*L\n55#1:323\n55#1:326\n56#1:328\n56#1:331\n90#1:334\n90#1:337\n127#1:347\n127#1:350\n129#1:352\n130#1:355\n55#1:324\n55#1:327\n56#1:329\n56#1:332\n90#1:335\n90#1:338\n90#1:340,3\n116#1:344,3\n127#1:348\n127#1:351\n129#1:353\n130#1:356\n128#1:359,3\n234#1:365\n236#1:370\n236#1:373\n259#1:382\n260#1:385\n55#1:325\n56#1:330\n90#1:336\n127#1:349\n129#1:354\n130#1:357\n234#1:366\n236#1:371\n259#1:383\n260#1:386\n90#1:339\n128#1:358\n116#1:343\n170#1:362,2\n234#1:364\n236#1:369\n236#1:372\n236#1:367,2\n236#1:374\n258#1:375,6\n259#1:381\n260#1:384\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000~\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001a\u0093\u0001\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\u0016\u0008\u0002\u0010\u000b\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n\u0018\u00010\u000c2\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u00122\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u00142\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\n\u0008\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u0014\u00a2\u0006\u0004\u0008\u0018\u0010\u0019\u001a\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\t\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0014\u001aD\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020#2\n\u0008\u0002\u0010%\u001a\u0004\u0018\u00010\u001f2\u0008\u0008\u0002\u0010&\u001a\u00020\'H\u0007b\u000c\u0008(\u0012\u0008\u0008)\u0012\u0004\u0008\u0003\u0010B\u001a\u001b\u0010*\u001a\u00020\u001b*\u00020\u00022\u0006\u0010+\u001a\u00020,H\u0002\u00a2\u0006\u0004\u0008-\u0010.\u00a8\u0006/"
    }
    d2 = {
        "liquidGlass",
        "",
        "Lcom/kyant/backdrop/BackdropEffectScope;",
        "context",
        "Landroid/content/Context;",
        "style",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;",
        "glow",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;",
        "outline",
        "Landroidx/compose/ui/graphics/Path;",
        "dualContours",
        "Lkotlin/Pair;",
        "goo",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;",
        "rim",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;",
        "veil",
        "Landroidx/compose/ui/graphics/Color;",
        "sampledBlurPx",
        "",
        "cachedOutlineProfile",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;",
        "inputBlurPx",
        "liquidGlass-VRxQTpk",
        "(Lcom/kyant/backdrop/BackdropEffectScope;Landroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;Landroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JFLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;Ljava/lang/Float;)V",
        "circularGlassCornerRadii",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;",
        "Landroidx/compose/ui/graphics/Outline;",
        "density",
        "createLiquidGlassHazeAtlasEffect",
        "Landroid/graphics/RenderEffect;",
        "atlas",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;",
        "clearShader",
        "Landroid/graphics/RuntimeShader;",
        "hazeShader",
        "prefilter",
        "sigmaUnits",
        "",
        "Landroidx/annotation/RequiresApi;",
        "value",
        "extractCornerRadii",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "extractCornerRadii-d16Qtg0",
        "(Lcom/kyant/backdrop/BackdropEffectScope;J)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;",
        "SleepyDYYT:runtime"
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
.method public static final circularGlassCornerRadii(Landroidx/compose/ui/graphics/Outline;F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;
    .locals 11

    const-string v0, "outline"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 231
    instance-of v0, p0, Landroidx/compose/ui/graphics/Outline$Rounded;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/compose/ui/graphics/Outline$Rounded;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroidx/compose/ui/graphics/Outline$Rounded;->getRoundRect()Landroidx/compose/ui/geometry/RoundRect;

    move-result-object p0

    if-eqz p0, :cond_3

    const/4 v0, 0x4

    .line 232
    new-array v0, v0, [Landroidx/compose/ui/geometry/CornerRadius;

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/RoundRect;->getTopLeftCornerRadius-kKHJgLs()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/CornerRadius;->box-impl(J)Landroidx/compose/ui/geometry/CornerRadius;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/RoundRect;->getTopRightCornerRadius-kKHJgLs()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/CornerRadius;->box-impl(J)Landroidx/compose/ui/geometry/CornerRadius;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    .line 233
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/RoundRect;->getBottomRightCornerRadius-kKHJgLs()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/CornerRadius;->box-impl(J)Landroidx/compose/ui/geometry/CornerRadius;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/RoundRect;->getBottomLeftCornerRadius-kKHJgLs()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/CornerRadius;->box-impl(J)Landroidx/compose/ui/geometry/CornerRadius;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v0, v3

    .line 232
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 234
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/geometry/CornerRadius;

    invoke-virtual {v2}, Landroidx/compose/ui/geometry/CornerRadius;->unbox-impl()J

    move-result-wide v2

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    .line 366
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v5, p1, v3

    if-lez v5, :cond_3

    .line 235
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_3

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/RoundRect;->getWidth()F

    move-result v5

    cmpg-float v5, v5, v3

    if-lez v5, :cond_3

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/RoundRect;->getHeight()F

    move-result v5

    cmpg-float v5, v5, v3

    if-lez v5, :cond_3

    .line 236
    check-cast v0, Ljava/lang/Iterable;

    .line 367
    instance-of v5, v0, Ljava/util/Collection;

    if-eqz v5, :cond_1

    move-object v5, v0

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 368
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/geometry/CornerRadius;

    invoke-virtual {v5}, Landroidx/compose/ui/geometry/CornerRadius;->unbox-impl()J

    move-result-wide v7

    shr-long v9, v7, v4

    long-to-int v5, v9

    .line 371
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 236
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v6

    if-gtz v9, :cond_3

    const-wide v9, 0xffffffffL

    and-long/2addr v7, v9

    long-to-int v7, v7

    .line 371
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 236
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v6

    if-gtz v8, :cond_3

    .line 371
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    cmpg-float v8, v8, v3

    if-ltz v8, :cond_3

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    cmpg-float v7, v8, v7

    if-nez v7, :cond_3

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    cmpg-float v5, v5, v2

    if-nez v5, :cond_3

    goto :goto_1

    .line 239
    :cond_2
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/RoundRect;->getWidth()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/RoundRect;->getHeight()F

    move-result p0

    div-float/2addr p0, v1

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    div-float/2addr p0, p1

    .line 240
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;

    invoke-direct {p1, p0, p0, p0, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;-><init>(FFFF)V

    return-object p1

    :cond_3
    return-object v1
.end method

.method public static final createLiquidGlassHazeAtlasEffect(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroid/graphics/RuntimeShader;Landroid/graphics/RenderEffect;Z)Landroid/graphics/RenderEffect;
    .locals 2

    const-string v0, "atlas"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clearShader"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hazeShader"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 269
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getClearBoundsPx()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    invoke-static {p0, p1, v0, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;->createLiquidGlassHazeAtlasEffect$packed(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroidx/compose/ui/geometry/Rect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p4, :cond_1

    .line 273
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getRemainingBlurPx()F

    move-result p4

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float p4, p4, v1

    if-lez p4, :cond_0

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getRemainingBlurPx()F

    move-result p4

    invoke-static {p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->androidBlurSigmaToRadius(F)F

    move-result p4

    goto :goto_0

    :cond_0
    move p4, v0

    goto :goto_0

    .line 274
    :cond_1
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getRemainingBlurPx()F

    move-result p4

    :goto_0
    cmpl-float v0, p4, v0

    if-lez v0, :cond_2

    .line 276
    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 275
    invoke-static {p4, p4, v0}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p4

    goto :goto_1

    :cond_2
    const/4 p4, 0x0

    :goto_1
    if-eqz p4, :cond_4

    if-eqz p3, :cond_3

    .line 279
    invoke-static {p4, p3}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p3

    goto :goto_2

    :cond_3
    move-object p3, p4

    .line 280
    :cond_4
    :goto_2
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getHazeBoundsPx()Landroidx/compose/ui/geometry/Rect;

    move-result-object p4

    invoke-static {p0, p2, p4, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;->createLiquidGlassHazeAtlasEffect$packed(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroidx/compose/ui/geometry/Rect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p0

    .line 282
    sget-object p2, Landroid/graphics/BlendMode;->SRC_OVER:Landroid/graphics/BlendMode;

    invoke-static {p1, p0, p2}, Landroid/graphics/RenderEffect;->createBlendModeEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;Landroid/graphics/BlendMode;)Landroid/graphics/RenderEffect;

    move-result-object p0

    const-string p1, "createBlendModeEffect(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic createLiquidGlassHazeAtlasEffect$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroid/graphics/RuntimeShader;Landroid/graphics/RenderEffect;ZILjava/lang/Object;)Landroid/graphics/RenderEffect;
    .locals 0

    and-int/lit8 p6, p5, 0x8

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x10

    if-eqz p5, :cond_1

    const/4 p4, 0x0

    .line 245
    :cond_1
    invoke-static {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;->createLiquidGlassHazeAtlasEffect(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroid/graphics/RuntimeShader;Landroid/graphics/RenderEffect;Z)Landroid/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method private static final createLiquidGlassHazeAtlasEffect$packed(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroidx/compose/ui/geometry/Rect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;
    .locals 6

    .line 258
    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v2

    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v3

    .line 375
    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v0

    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v1

    sub-float v4, v0, v1

    .line 380
    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v0

    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v1

    sub-float v5, v0, v1

    .line 258
    const-string/jumbo v1, "uSlot"

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    .line 259
    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result p1

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getSourceOriginPx-F1C5BW0()J

    move-result-wide v1

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    .line 383
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    sub-float/2addr p1, v1

    .line 260
    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result p2

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getSourceOriginPx-F1C5BW0()J

    move-result-wide v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    long-to-int p0, v1

    .line 386
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    sub-float/2addr p2, p0

    if-eqz p3, :cond_0

    .line 263
    invoke-static {p1, p2, p3}, Landroid/graphics/RenderEffect;->createOffsetEffect(FFLandroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p0

    goto :goto_0

    .line 264
    :cond_0
    invoke-static {p1, p2}, Landroid/graphics/RenderEffect;->createOffsetEffect(FF)Landroid/graphics/RenderEffect;

    move-result-object p0

    .line 263
    :goto_0
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 266
    const-string/jumbo p1, "uTexture"

    invoke-static {v0, p1}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p1

    .line 265
    invoke-static {p1, p0}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p0

    const-string p1, "createChainEffect(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method static synthetic createLiquidGlassHazeAtlasEffect$packed$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroidx/compose/ui/geometry/Rect;Landroid/graphics/RenderEffect;ILjava/lang/Object;)Landroid/graphics/RenderEffect;
    .locals 0

    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 253
    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;->createLiquidGlassHazeAtlasEffect$packed(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroidx/compose/ui/geometry/Rect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object p0

    return-object p0
.end method

.method private static final extractCornerRadii-d16Qtg0(Lcom/kyant/backdrop/BackdropEffectScope;J)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;
    .locals 8

    .line 286
    invoke-static {p1, p2}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 287
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v1

    .line 288
    instance-of v2, v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashGlassShape;

    if-eqz v2, :cond_0

    .line 289
    check-cast v1, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashGlassShape;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashGlassShape;->getRadiusDp()F

    move-result p1

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result p0

    div-float/2addr v0, p0

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result p0

    .line 290
    new-instance p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;

    invoke-direct {p1, p0, p0, p0, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;-><init>(FFFF)V

    return-object p1

    .line 292
    :cond_0
    instance-of v2, v1, Lcom/kyant/shapes/RoundedRectangularShape;

    if-eqz v2, :cond_1

    .line 293
    check-cast v1, Lcom/kyant/shapes/RoundedRectangularShape;

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v0

    move-object v2, p0

    check-cast v2, Landroidx/compose/ui/unit/Density;

    invoke-interface {v1, p1, p2, v0, v2}, Lcom/kyant/shapes/RoundedRectangularShape;->corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    move-result-object p1

    .line 294
    new-instance p2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;

    .line 295
    invoke-virtual {p1}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopLeft()F

    move-result v0

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v1

    div-float/2addr v0, v1

    .line 296
    invoke-virtual {p1}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getTopRight()F

    move-result v1

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v2

    div-float/2addr v1, v2

    .line 297
    invoke-virtual {p1}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomRight()F

    move-result v2

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v3

    div-float/2addr v2, v3

    .line 298
    invoke-virtual {p1}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;->getBottomLeft()F

    move-result p1

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result p0

    div-float/2addr p1, p0

    .line 294
    invoke-direct {p2, v0, v1, v2, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;-><init>(FFFF)V

    return-object p2

    .line 301
    :cond_1
    instance-of v2, v1, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;

    if-eqz v2, :cond_2

    .line 302
    check-cast v1, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;

    invoke-virtual {v1}, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;->getTopStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v2

    move-object v3, p0

    check-cast v3, Landroidx/compose/ui/unit/Density;

    invoke-interface {v2, p1, p2, v3}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v2

    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v2

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v4

    div-float/2addr v2, v4

    .line 303
    invoke-virtual {v1}, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;->getTopEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v4

    invoke-interface {v4, p1, p2, v3}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v4

    invoke-static {v4, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v4

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v5

    div-float/2addr v4, v5

    .line 304
    invoke-virtual {v1}, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;->getBottomEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v5

    invoke-interface {v5, p1, p2, v3}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v5

    invoke-static {v5, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v5

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v6

    div-float/2addr v5, v6

    .line 305
    invoke-virtual {v1}, Landroidx/compose/foundation/shape/AbsoluteRoundedCornerShape;->getBottomStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v1

    invoke-interface {v1, p1, p2, v3}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result p1

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result p1

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result p0

    div-float/2addr p1, p0

    .line 306
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;

    invoke-direct {p0, v2, v4, v5, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;-><init>(FFFF)V

    return-object p0

    .line 308
    :cond_2
    instance-of v2, v1, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz v2, :cond_8

    .line 309
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v2

    sget-object v3, Landroidx/compose/ui/unit/LayoutDirection;->Ltr:Landroidx/compose/ui/unit/LayoutDirection;

    if-ne v2, v3, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 310
    :goto_0
    move-object v3, v1

    check-cast v3, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz v2, :cond_4

    invoke-virtual {v3}, Landroidx/compose/foundation/shape/CornerBasedShape;->getTopStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v3

    goto :goto_1

    :cond_4
    invoke-virtual {v3}, Landroidx/compose/foundation/shape/CornerBasedShape;->getTopEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v3

    :goto_1
    move-object v4, p0

    check-cast v4, Landroidx/compose/ui/unit/Density;

    invoke-interface {v3, p1, p2, v4}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v3

    invoke-static {v3, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v3

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v5

    div-float/2addr v3, v5

    .line 311
    move-object v5, v1

    check-cast v5, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz v2, :cond_5

    invoke-virtual {v5}, Landroidx/compose/foundation/shape/CornerBasedShape;->getTopEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v5

    goto :goto_2

    :cond_5
    invoke-virtual {v5}, Landroidx/compose/foundation/shape/CornerBasedShape;->getTopStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v5

    :goto_2
    invoke-interface {v5, p1, p2, v4}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v5

    invoke-static {v5, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v5

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v6

    div-float/2addr v5, v6

    .line 312
    move-object v6, v1

    check-cast v6, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz v2, :cond_6

    invoke-virtual {v6}, Landroidx/compose/foundation/shape/CornerBasedShape;->getBottomEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v6

    goto :goto_3

    :cond_6
    invoke-virtual {v6}, Landroidx/compose/foundation/shape/CornerBasedShape;->getBottomStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v6

    :goto_3
    invoke-interface {v6, p1, p2, v4}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result v6

    invoke-static {v6, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v6

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v7

    div-float/2addr v6, v7

    .line 313
    check-cast v1, Landroidx/compose/foundation/shape/CornerBasedShape;

    if-eqz v2, :cond_7

    invoke-virtual {v1}, Landroidx/compose/foundation/shape/CornerBasedShape;->getBottomStart()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v1

    goto :goto_4

    :cond_7
    invoke-virtual {v1}, Landroidx/compose/foundation/shape/CornerBasedShape;->getBottomEnd()Landroidx/compose/foundation/shape/CornerSize;

    move-result-object v1

    :goto_4
    invoke-interface {v1, p1, p2, v4}, Landroidx/compose/foundation/shape/CornerSize;->toPx-TmRCtEA(JLandroidx/compose/ui/unit/Density;)F

    move-result p1

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result p1

    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result p0

    div-float/2addr p1, p0

    .line 314
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;

    invoke-direct {p0, v3, v5, v6, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;-><init>(FFFF)V

    return-object p0

    .line 317
    :cond_8
    invoke-interface {p0}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result p0

    div-float/2addr v0, p0

    .line 318
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;

    invoke-direct {p0, v0, v0, v0, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;-><init>(FFFF)V

    return-object p0
.end method

.method public static final liquidGlass-VRxQTpk(Lcom/kyant/backdrop/BackdropEffectScope;Landroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;Landroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JFLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;Ljava/lang/Float;)V
    .locals 46
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/BackdropEffectScope;",
            "Landroid/content/Context;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;",
            "Landroidx/compose/ui/graphics/Path;",
            "Lkotlin/Pair<",
            "+",
            "Landroidx/compose/ui/graphics/Path;",
            "+",
            "Landroidx/compose/ui/graphics/Path;",
            ">;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;",
            "JF",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;",
            "Ljava/lang/Float;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v6, p2

    move/from16 v2, p10

    const-string v3, "\n        uniform shader uTexture;\n        uniform float4 uSlot;\n\n        half4 main(float2 point) {\n            float2 local = point - uSlot.xy;\n            if (local.x < 0.0 || local.y < 0.0 ||\n                local.x >= uSlot.z || local.y >= uSlot.w) {\n                return half4(0.0);\n            }\n            return uTexture.eval(point);\n        }\n    "

    const-string v4, "$this$liquidGlass"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "context"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v4, "style"

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "glow"

    move-object/from16 v7, p3

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getSize-NH-jbRc()J

    move-result-wide v9

    const/16 v4, 0x20

    shr-long v11, v9, v4

    long-to-int v5, v11

    .line 325
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 55
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v11, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v8, v8, v11

    if-gtz v8, :cond_2c

    const-wide v16, 0xffffffffL

    and-long v12, v9, v16

    long-to-int v8, v12

    .line 325
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 55
    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpg-float v12, v12, v11

    if-gtz v12, :cond_2c

    .line 330
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    const/4 v13, 0x0

    cmpg-float v12, v12, v13

    if-lez v12, :cond_2c

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    cmpg-float v12, v12, v13

    if-lez v12, :cond_2c

    .line 57
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v12

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpg-float v11, v12, v11

    if-gtz v11, :cond_2c

    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v11

    cmpg-float v11, v11, v13

    if-lez v11, :cond_2c

    .line 59
    invoke-static {}, Lcom/kyant/backdrop/PlatformKt;->isRuntimeShaderSupported()Z

    move-result v11

    const-wide/16 v27, 0x0

    const/4 v12, 0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    if-nez v11, :cond_2

    .line 60
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle$Companion;

    invoke-virtual {v0, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle$Companion;->standard(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBlur()D

    move-result-wide v3

    cmpl-double v3, v3, v27

    if-lez v3, :cond_1

    if-nez p12, :cond_0

    .line 63
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBlur()D

    move-result-wide v3

    double-to-float v0, v3

    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v3

    mul-float/2addr v0, v3

    mul-float/2addr v0, v0

    mul-float/2addr v2, v2

    sub-float/2addr v0, v2

    .line 64
    invoke-static {v0, v13}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    cmpl-float v2, v0, v13

    if-lez v2, :cond_1

    .line 65
    invoke-static {v1, v0, v14, v12, v15}, Lcom/kyant/backdrop/effects/BlurKt;->blur-3YTHUZs$default(Lcom/kyant/backdrop/BackdropEffectScope;FIILjava/lang/Object;)V

    goto :goto_0

    .line 67
    :cond_0
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBlur()D

    move-result-wide v3

    double-to-float v0, v3

    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v3

    mul-float/2addr v0, v3

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->androidBlurRadiusToSigma(F)F

    move-result v0

    .line 68
    invoke-static {v2, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->liquidGlassInputBlur(FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    move-result-object v0

    .line 69
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->getAdditionalBlurPx()F

    move-result v2

    cmpl-float v2, v2, v13

    if-lez v2, :cond_1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->getAdditionalBlurPx()F

    move-result v0

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->androidBlurSigmaToRadius(F)F

    move-result v0

    invoke-static {v1, v0, v14, v12, v15}, Lcom/kyant/backdrop/effects/BlurKt;->blur-3YTHUZs$default(Lcom/kyant/backdrop/BackdropEffectScope;FIILjava/lang/Object;)V

    .line 72
    :cond_1
    :goto_0
    invoke-static {v1}, Lcom/kyant/backdrop/effects/ColorFilterKt;->vibrancy(Lcom/kyant/backdrop/BackdropEffectScope;)V

    return-void

    :cond_2
    if-eqz p12, :cond_3

    .line 78
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getInputRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v11

    .line 79
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getRenderEffect()Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v18

    .line 80
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v19

    move-object/from16 v29, v18

    move/from16 v30, v19

    goto :goto_1

    :cond_3
    move/from16 v30, v13

    move-object v11, v15

    move-object/from16 v29, v11

    :goto_1
    if-eqz p12, :cond_4

    .line 82
    :try_start_0
    move-object/from16 v18, p12

    check-cast v18, Ljava/lang/Number;

    move/from16 v19, v4

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v2, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->liquidGlassInputBlur(FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    move-result-object v4

    goto :goto_2

    :cond_4
    move/from16 v19, v4

    move-object v4, v15

    :goto_2
    if-eqz v4, :cond_5

    .line 83
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->getHeldBlurPx()F

    move-result v18

    goto :goto_3

    :cond_5
    move/from16 v18, v2

    :goto_3
    if-eqz v4, :cond_6

    .line 84
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->getAdditionalBlurPx()F

    move-result v20

    move/from16 v31, v20

    goto :goto_4

    :cond_6
    move/from16 v31, v13

    .line 85
    :goto_4
    sget-object v12, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;

    invoke-virtual {v12, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->shaderSource(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 86
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    :try_start_1
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getLayoutDirection()Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v13

    move-object v14, v1

    check-cast v14, Landroidx/compose/ui/unit/Density;

    invoke-interface {v12, v9, v10, v13, v14}, Landroidx/compose/ui/graphics/Shape;->createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;

    move-result-object v12

    .line 87
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v13

    invoke-static {v12, v13}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;->circularGlassCornerRadii(Landroidx/compose/ui/graphics/Outline;F)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;

    move-result-object v23

    .line 88
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getShape()Landroidx/compose/ui/graphics/Shape;

    move-result-object v13

    instance-of v14, v13, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContourShape;

    if-eqz v14, :cond_7

    check-cast v13, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContourShape;

    goto :goto_5

    :cond_7
    move-object v13, v15

    :goto_5
    if-eqz v13, :cond_8

    invoke-interface {v13, v12}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContourShape;->exactContoursFor(Landroidx/compose/ui/graphics/Outline;)Ljava/util/List;

    move-result-object v12

    move-object/from16 v24, v12

    goto :goto_6

    :cond_8
    move-object/from16 v24, v15

    :goto_6
    if-nez v23, :cond_9

    .line 89
    invoke-static {v1, v9, v10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;->extractCornerRadii-d16Qtg0(Lcom/kyant/backdrop/BackdropEffectScope;J)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;

    move-result-object v12

    move/from16 v25, v5

    move-object v5, v12

    goto :goto_7

    :cond_9
    move/from16 v25, v5

    move-object/from16 v5, v23

    .line 336
    :goto_7
    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 90
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v13

    div-float/2addr v12, v13

    .line 336
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    .line 90
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v14

    div-float/2addr v13, v14

    .line 340
    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    move-object/from16 v26, v3

    int-to-long v2, v12

    .line 341
    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    int-to-long v12, v12

    shl-long v2, v2, v19

    and-long v12, v12, v16

    or-long/2addr v2, v12

    .line 339
    invoke-static {v2, v3}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v2

    .line 91
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getHaze()D

    move-result-wide v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    cmpl-double v12, v12, v27

    const-string v32, "Required value was null."

    if-lez v12, :cond_e

    if-eqz p12, :cond_a

    .line 93
    :try_start_2
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getHazeBlur()D

    move-result-wide v12

    double-to-float v12, v12

    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v13

    mul-float/2addr v12, v13

    invoke-static {v12}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->androidBlurRadiusToSigma(F)F

    move-result v12

    goto :goto_8

    .line 94
    :cond_a
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getHazeBlur()D

    move-result-wide v12

    double-to-float v12, v12

    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v13

    mul-float/2addr v12, v13

    :goto_8
    move v13, v12

    move v12, v8

    .line 95
    sget-object v8, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    move-object/from16 v33, v11

    move v14, v12

    .line 97
    :try_start_3
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getEffectOffset-F1C5BW0()J

    move-result-wide v11

    move-object/from16 v34, v15

    .line 100
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move/from16 v20, v18

    move/from16 v18, v14

    move/from16 v14, v20

    move-wide/from16 v20, v2

    move-object/from16 v35, v33

    move-object/from16 v3, v34

    const/4 v2, 0x0

    const/16 v22, 0x0

    .line 95
    :try_start_4
    invoke-virtual/range {v8 .. v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->hazeAtlas-PncvROg(JJFFF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;

    move-result-object v8

    cmpl-float v11, v31, v2

    if-lez v11, :cond_c

    if-eqz v4, :cond_b

    .line 103
    invoke-virtual {v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getRemainingBlurPx()F

    move-result v11

    invoke-virtual {v4, v11}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->capturePaddingPx(F)F

    move-result v11

    move v15, v11

    goto :goto_9

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v32 .. v32}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    move v15, v2

    .line 104
    :goto_9
    invoke-virtual {v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getPaddingPx()F

    move-result v11

    cmpl-float v11, v15, v11

    if-lez v11, :cond_d

    sget-object v8, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;

    .line 106
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getEffectOffset-F1C5BW0()J

    move-result-wide v11

    .line 104
    invoke-virtual/range {v8 .. v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->hazeAtlas-PncvROg(JJFFF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;

    move-result-object v8

    :cond_d
    move-object v15, v8

    .line 110
    invoke-virtual {v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getPaddingPx()F

    move-result v8

    invoke-interface {v1, v8}, Lcom/kyant/backdrop/BackdropEffectScope;->setPadding(F)V

    goto :goto_b

    :catchall_0
    move-exception v0

    move-object/from16 v35, v33

    const/4 v2, 0x0

    :goto_a
    move-object/from16 v11, v35

    goto/16 :goto_1f

    :cond_e
    move-wide/from16 v20, v2

    move-object/from16 v35, v11

    move-object v3, v15

    move/from16 v14, v18

    const/4 v2, 0x0

    const/16 v22, 0x0

    move/from16 v18, v8

    :goto_b
    const/4 v8, 0x1

    if-nez v15, :cond_10

    cmpl-float v11, v31, v2

    if-lez v11, :cond_10

    .line 113
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v11

    if-eqz v4, :cond_f

    invoke-static {v4, v2, v8, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->capturePaddingPx$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;FILjava/lang/Object;)F

    move-result v4

    invoke-static {v11, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-interface {v1, v4}, Lcom/kyant/backdrop/BackdropEffectScope;->setPadding(F)V

    .line 114
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v13

    goto :goto_c

    .line 113
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual/range {v32 .. v32}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_10
    move v13, v2

    :goto_c
    cmpl-float v4, v13, v2

    if-lez v4, :cond_11

    .line 116
    :try_start_5
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getEffectOffset-F1C5BW0()J

    move-result-wide v11

    .line 344
    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    move/from16 v32, v4

    int-to-long v3, v2

    .line 345
    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    move-wide/from16 v36, v9

    int-to-long v8, v2

    shl-long v3, v3, v19

    and-long v8, v8, v16

    or-long/2addr v3, v8

    .line 343
    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v2

    .line 116
    invoke-static {v11, v12, v2, v3}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v2

    goto :goto_d

    :cond_11
    move/from16 v32, v4

    move-wide/from16 v36, v9

    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getEffectOffset-F1C5BW0()J

    move-result-wide v2

    :goto_d
    if-eqz p12, :cond_12

    if-nez v15, :cond_12

    .line 120
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getEffectOffset-F1C5BW0()J

    move-result-wide v38

    .line 121
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getCaptureSize-NH-jbRc()J

    move-result-wide v40

    .line 122
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getPadding()F

    move-result v42

    .line 123
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getCaptureAllocationPadding()Ljava/lang/Float;

    move-result-object v43

    .line 119
    invoke-static/range {v38 .. v43}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometryKt;->liquidGlassInputGeometry-fk0IrS8(JJFLjava/lang/Float;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;

    move-result-object v4

    goto :goto_e

    :cond_12
    const/4 v4, 0x0

    :goto_e
    if-eqz v15, :cond_13

    .line 125
    invoke-virtual {v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getSourceOriginPx-F1C5BW0()J

    move-result-wide v8

    goto :goto_f

    :cond_13
    if-eqz v4, :cond_14

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;->getOriginPx-F1C5BW0()J

    move-result-wide v8

    goto :goto_f

    :cond_14
    move-wide v8, v2

    .line 126
    :goto_f
    new-instance v11, Landroidx/compose/ui/geometry/Rect;

    .line 349
    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    add-float/2addr v12, v13

    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v33

    add-float v10, v13, v33

    .line 126
    invoke-direct {v11, v13, v13, v12, v10}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    if-lez v32, :cond_15

    .line 354
    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v13, v12

    add-float/2addr v10, v13

    move-wide/from16 v32, v2

    float-to-double v2, v10

    .line 129
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 357
    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    add-float/2addr v3, v13

    float-to-double v12, v3

    .line 130
    invoke-static {v12, v13}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-float v3, v12

    .line 359
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v12, v2

    .line 360
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    shl-long v12, v12, v19

    and-long v2, v2, v16

    or-long/2addr v12, v2

    .line 358
    invoke-static {v12, v13}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v2

    move-wide/from16 v36, v2

    goto :goto_10

    :cond_15
    move-wide/from16 v32, v2

    .line 133
    :goto_10
    sget-object v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;

    if-eqz v15, :cond_16

    .line 134
    sget-object v3, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v12

    goto :goto_11

    :cond_16
    if-eqz v4, :cond_17

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;->getOriginPx-F1C5BW0()J

    move-result-wide v12

    goto :goto_11

    :cond_17
    move-wide/from16 v12, v32

    .line 135
    :goto_11
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v3

    if-eqz v15, :cond_18

    .line 136
    invoke-virtual {v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getClearBoundsPx()Landroidx/compose/ui/geometry/Rect;

    move-result-object v10

    if-eqz v10, :cond_18

    move-object v11, v10

    goto :goto_12

    :cond_18
    if-eqz v4, :cond_19

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;->getClampPx()Landroidx/compose/ui/geometry/Rect;

    move-result-object v11

    .line 133
    :cond_19
    :goto_12
    invoke-virtual {v2, v12, v13, v3, v11}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->sampling-9KIMszo(JFLandroidx/compose/ui/geometry/Rect;)[F

    move-result-object v2

    if-eqz v15, :cond_1a

    .line 139
    sget-object v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;

    .line 140
    invoke-virtual {v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getHazeBoundsPx()Landroidx/compose/ui/geometry/Rect;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/compose/ui/geometry/Rect;->getTopLeft-F1C5BW0()J

    move-result-wide v10

    .line 141
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v12

    .line 142
    invoke-virtual {v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getHazeBoundsPx()Landroidx/compose/ui/geometry/Rect;

    move-result-object v13

    .line 139
    invoke-virtual {v3, v10, v11, v12, v13}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->sampling-9KIMszo(JFLandroidx/compose/ui/geometry/Rect;)[F

    move-result-object v3

    move-object/from16 v16, v3

    goto :goto_13

    :cond_1a
    const/16 v16, 0x0

    :goto_13
    move-object v3, v15

    move v15, v14

    move-object v14, v2

    .line 146
    sget-object v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;

    .line 151
    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v10

    if-eqz v3, :cond_1b

    .line 153
    invoke-virtual {v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;->getSizePx-NH-jbRc()J

    move-result-wide v36

    goto :goto_14

    :cond_1b
    if-eqz v4, :cond_1c

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputGeometry;->getSizePx-NH-jbRc()J

    move-result-wide v36

    :cond_1c
    :goto_14
    move-wide/from16 v12, v36

    move-object/from16 v4, v26

    if-eqz p12, :cond_1d

    const/16 v26, 0x1

    goto :goto_15

    :cond_1d
    move/from16 v26, v22

    :goto_15
    if-eqz v23, :cond_1e

    const/16 v23, 0x1

    goto :goto_16

    :cond_1e
    move/from16 v23, v22

    :goto_16
    const/high16 v11, 0x3f800000    # 1.0f

    move-object/from16 v17, p4

    move-object/from16 v18, p5

    move-object/from16 v19, p6

    move-object/from16 v25, p11

    move-object/from16 v44, v3

    move-object/from16 v45, v4

    move-wide/from16 v3, v20

    const/16 v38, 0x1

    move-object/from16 v20, p7

    move-wide/from16 v21, p8

    .line 146
    invoke-virtual/range {v2 .. v26}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build-MEW4od4(JLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;JFFJ[FF[FLandroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JZLjava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;Z)Ljava/util/Map;

    move-result-object v2

    .line 169
    const-string v3, "LiquidGlassShader"

    invoke-interface {v1, v3, v0}, Lcom/kyant/backdrop/BackdropEffectScope;->obtainRuntimeShader(Ljava/lang/String;Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;

    move-result-object v0

    .line 362
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 171
    invoke-interface {v0, v4, v3}, Lcom/kyant/backdrop/RuntimeShader;->setFloatUniform(Ljava/lang/String;[F)V

    goto :goto_17

    .line 176
    :cond_1f
    invoke-static {v0}, Lcom/kyant/backdrop/RuntimeShaderKt;->asAndroidRuntimeShader(Lcom/kyant/backdrop/RuntimeShader;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    .line 177
    const-string/jumbo v2, "uTexture"

    .line 175
    invoke-static {v0, v2}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v0

    const-string v2, "createRuntimeShaderEffect(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    const/4 v2, 0x0

    cmpl-float v3, v31, v2

    if-lez v3, :cond_20

    .line 180
    :try_start_6
    invoke-static/range {v31 .. v31}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->androidBlurSigmaToRadius(F)F

    move-result v13

    goto :goto_18

    :cond_20
    move v13, v2

    :goto_18
    cmpl-float v3, v13, v2

    if-lez v3, :cond_21

    .line 182
    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 181
    invoke-static {v13, v13, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v15

    goto :goto_19

    :cond_21
    const/4 v15, 0x0

    :goto_19
    move-object/from16 v3, v44

    if-eqz v3, :cond_23

    .line 187
    const-string v4, "LiquidGlassClearAtlas"

    move-object/from16 v5, v45

    invoke-interface {v1, v4, v5}, Lcom/kyant/backdrop/BackdropEffectScope;->obtainRuntimeShader(Ljava/lang/String;Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;

    move-result-object v4

    invoke-static {v4}, Lcom/kyant/backdrop/RuntimeShaderKt;->asAndroidRuntimeShader(Lcom/kyant/backdrop/RuntimeShader;)Landroid/graphics/RuntimeShader;

    move-result-object v4

    .line 188
    const-string v7, "LiquidGlassHazeAtlas"

    invoke-interface {v1, v7, v5}, Lcom/kyant/backdrop/BackdropEffectScope;->obtainRuntimeShader(Ljava/lang/String;Ljava/lang/String;)Lcom/kyant/backdrop/RuntimeShader;

    move-result-object v5

    invoke-static {v5}, Lcom/kyant/backdrop/RuntimeShaderKt;->asAndroidRuntimeShader(Lcom/kyant/backdrop/RuntimeShader;)Landroid/graphics/RuntimeShader;

    move-result-object v5

    if-eqz p12, :cond_22

    move/from16 v14, v38

    goto :goto_1a

    :cond_22
    const/4 v14, 0x0

    .line 185
    :goto_1a
    invoke-static {v3, v4, v5, v15, v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;->createLiquidGlassHazeAtlasEffect(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;Landroid/graphics/RuntimeShader;Landroid/graphics/RuntimeShader;Landroid/graphics/RenderEffect;Z)Landroid/graphics/RenderEffect;

    move-result-object v15
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1b

    :catchall_1
    move-exception v0

    goto/16 :goto_a

    :cond_23
    :goto_1b
    move-object/from16 v11, v35

    if-eqz p12, :cond_27

    if-eqz v15, :cond_25

    if-eqz v11, :cond_24

    .line 198
    :try_start_7
    invoke-virtual {v11}, Landroidx/compose/ui/graphics/RenderEffect;->asAndroidRenderEffect()Landroid/graphics/RenderEffect;

    move-result-object v3

    .line 197
    invoke-static {v15, v3}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v3

    .line 198
    const-string v4, "createChainEffect(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    invoke-static {v3}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v3

    goto :goto_1c

    .line 200
    :cond_24
    invoke-static {v15}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v3

    if-nez v3, :cond_26

    :cond_25
    move-object v3, v11

    .line 196
    :cond_26
    :goto_1c
    invoke-interface {v1, v3}, Lcom/kyant/backdrop/BackdropEffectScope;->setInputRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    goto :goto_1d

    :cond_27
    if-eqz v15, :cond_28

    .line 202
    invoke-static {v15}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/kyant/backdrop/BackdropEffectScope;->setInputRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    .line 204
    :cond_28
    :goto_1d
    invoke-static {v0}, Landroidx/compose/ui/graphics/AndroidRenderEffect_androidKt;->asComposeRenderEffect(Landroid/graphics/RenderEffect;)Landroidx/compose/ui/graphics/RenderEffect;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/kyant/backdrop/effects/RenderEffectKt;->effect(Lcom/kyant/backdrop/BackdropEffectScope;Landroidx/compose/ui/graphics/RenderEffect;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    return-void

    :catchall_2
    move-exception v0

    goto :goto_1f

    :catchall_3
    move-exception v0

    move-object/from16 v11, v35

    goto :goto_1e

    :catchall_4
    move-exception v0

    :goto_1e
    const/4 v2, 0x0

    goto :goto_1f

    :catchall_5
    move-exception v0

    move v2, v13

    .line 207
    :goto_1f
    const-string v3, "LiquidGlassEffect"

    const-string v4, "RuntimeShader fallback to blur+vibrancy"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz p12, :cond_29

    .line 209
    invoke-interface {v1, v11}, Lcom/kyant/backdrop/BackdropEffectScope;->setInputRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    move-object/from16 v15, v29

    .line 210
    invoke-interface {v1, v15}, Lcom/kyant/backdrop/BackdropEffectScope;->setRenderEffect(Landroidx/compose/ui/graphics/RenderEffect;)V

    move/from16 v13, v30

    .line 211
    invoke-interface {v1, v13}, Lcom/kyant/backdrop/BackdropEffectScope;->setPadding(F)V

    .line 213
    :cond_29
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle$Companion;

    invoke-virtual {v0, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle$Companion;->standard(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBlur()D

    move-result-wide v3

    cmpl-double v3, v3, v27

    if-lez v3, :cond_2b

    if-nez p12, :cond_2a

    .line 216
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBlur()D

    move-result-wide v3

    double-to-float v0, v3

    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v3

    mul-float/2addr v0, v3

    mul-float/2addr v0, v0

    move/from16 v3, p10

    mul-float/2addr v3, v3

    sub-float/2addr v0, v3

    .line 217
    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v0

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v0, v3

    cmpl-float v2, v0, v2

    if-lez v2, :cond_2b

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 218
    invoke-static {v1, v0, v5, v4, v6}, Lcom/kyant/backdrop/effects/BlurKt;->blur-3YTHUZs$default(Lcom/kyant/backdrop/BackdropEffectScope;FIILjava/lang/Object;)V

    goto :goto_20

    :cond_2a
    move/from16 v3, p10

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 220
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBlur()D

    move-result-wide v7

    double-to-float v0, v7

    invoke-interface {v1}, Lcom/kyant/backdrop/BackdropEffectScope;->getDensity()F

    move-result v7

    mul-float/2addr v0, v7

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->androidBlurRadiusToSigma(F)F

    move-result v0

    .line 221
    invoke-static {v3, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->liquidGlassInputBlur(FF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;

    move-result-object v0

    .line 222
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->getAdditionalBlurPx()F

    move-result v3

    cmpl-float v2, v3, v2

    if-lez v2, :cond_2b

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlur;->getAdditionalBlurPx()F

    move-result v0

    invoke-static {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassInputBlurKt;->androidBlurSigmaToRadius(F)F

    move-result v0

    invoke-static {v1, v0, v5, v4, v6}, Lcom/kyant/backdrop/effects/BlurKt;->blur-3YTHUZs$default(Lcom/kyant/backdrop/BackdropEffectScope;FIILjava/lang/Object;)V

    .line 225
    :cond_2b
    :goto_20
    invoke-static {v1}, Lcom/kyant/backdrop/effects/ColorFilterKt;->vibrancy(Lcom/kyant/backdrop/BackdropEffectScope;)V

    :cond_2c
    return-void
.end method

.method public static synthetic liquidGlass-VRxQTpk$default(Lcom/kyant/backdrop/BackdropEffectScope;Landroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;Landroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JFLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;Ljava/lang/Float;ILjava/lang/Object;)V
    .locals 15

    move/from16 v0, p13

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    .line 41
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow$Companion;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow$Companion;->getNone()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;

    move-result-object v1

    move-object v5, v1

    goto :goto_0

    :cond_0
    move-object/from16 v5, p3

    :goto_0
    and-int/lit8 v1, v0, 0x8

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v6, v2

    goto :goto_1

    :cond_1
    move-object/from16 v6, p4

    :goto_1
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_2

    move-object v7, v2

    goto :goto_2

    :cond_2
    move-object/from16 v7, p5

    :goto_2
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_3

    move-object v8, v2

    goto :goto_3

    :cond_3
    move-object/from16 v8, p6

    :goto_3
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_4

    move-object v9, v2

    goto :goto_4

    :cond_4
    move-object/from16 v9, p7

    :goto_4
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_5

    .line 46
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v3

    move-wide v10, v3

    goto :goto_5

    :cond_5
    move-wide/from16 v10, p8

    :goto_5
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_6

    const/4 v1, 0x0

    move v12, v1

    goto :goto_6

    :cond_6
    move/from16 v12, p10

    :goto_6
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_7

    move-object v13, v2

    goto :goto_7

    :cond_7
    move-object/from16 v13, p11

    :goto_7
    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_8

    move-object v14, v2

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v2, p0

    goto :goto_8

    :cond_8
    move-object/from16 v14, p12

    move-object v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    .line 38
    :goto_8
    invoke-static/range {v2 .. v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassEffectKt;->liquidGlass-VRxQTpk(Lcom/kyant/backdrop/BackdropEffectScope;Landroid/content/Context;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;Landroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JFLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;Ljava/lang/Float;)V

    return-void
.end method
