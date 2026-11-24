.class public final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas$Companion;
.super Ljava/lang/Object;
.source "BackdropAwareForeground.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackdropAwareForeground.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BackdropAwareForeground.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas$Companion\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 IntSize.kt\nandroidx/compose/ui/unit/IntSizeKt\n*L\n1#1,245:1\n57#2:246\n61#2:249\n57#2:251\n61#2:254\n60#3:247\n70#3:250\n60#3:252\n70#3:255\n80#3:258\n80#3:260\n23#4:248\n23#4:253\n23#4:256\n30#5:257\n30#5:259\n*S KotlinDebug\n*F\n+ 1 BackdropAwareForeground.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas$Companion\n*L\n81#1:246\n81#1:249\n82#1:251\n83#1:254\n81#1:247\n81#1:250\n82#1:252\n83#1:255\n89#1:258\n90#1:260\n81#1:248\n82#1:253\n83#1:256\n89#1:257\n90#1:259\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0015\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas$Companion;",
        "",
        "<init>",
        "()V",
        "create",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;",
        "sizePx",
        "Landroidx/compose/ui/geometry/Size;",
        "create-uvyYCjk",
        "(J)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;",
        "SleepyDYYT:runtime"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final create-uvyYCjk(J)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;
    .locals 16

    const/16 v0, 0x20

    shr-long v1, p1, v0

    long-to-int v1, v1

    .line 248
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 81
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v2, v2, v3

    const-string v4, "Failed requirement."

    if-gtz v2, :cond_4

    const-wide v5, 0xffffffffL

    and-long v7, p1, v5

    long-to-int v2, v7

    .line 248
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 81
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpg-float v3, v7, v3

    if-gtz v3, :cond_4

    .line 248
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const/4 v7, 0x0

    cmpl-float v3, v3, v7

    if-lez v3, :cond_4

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_4

    .line 253
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    float-to-double v1, v1

    .line 82
    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-long v1, v1

    and-long v8, p1, v5

    long-to-int v3, v8

    .line 256
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    float-to-double v8, v3

    .line 83
    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-float v3, v8

    float-to-long v8, v3

    const-wide/32 v10, 0x3fffffff

    cmp-long v3, v1, v10

    if-gtz v3, :cond_3

    cmp-long v3, v8, v10

    if-gtz v3, :cond_3

    long-to-int v1, v1

    long-to-int v2, v8

    if-gt v1, v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 88
    :goto_0
    new-instance v8, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;

    int-to-long v9, v1

    shl-long/2addr v9, v0

    int-to-long v11, v2

    and-long/2addr v11, v5

    or-long v13, v9, v11

    .line 257
    invoke-static {v13, v14}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v13

    if-eqz v3, :cond_1

    shl-int/lit8 v4, v1, 0x1

    int-to-long v4, v4

    shl-long/2addr v4, v0

    or-long/2addr v4, v11

    .line 259
    invoke-static {v4, v5}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v4

    goto :goto_1

    :cond_1
    shl-int/lit8 v0, v2, 0x1

    int-to-long v11, v0

    and-long/2addr v11, v5

    or-long/2addr v9, v11

    invoke-static {v9, v10}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v4

    :goto_1
    move-wide v11, v4

    move-wide v9, v13

    .line 91
    new-instance v13, Landroidx/compose/ui/geometry/Rect;

    int-to-float v0, v1

    int-to-float v1, v2

    invoke-direct {v13, v7, v7, v0, v1}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v3, :cond_2

    .line 92
    new-instance v3, Landroidx/compose/ui/geometry/Rect;

    mul-float/2addr v2, v0

    invoke-direct {v3, v0, v7, v2, v1}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    goto :goto_2

    .line 93
    :cond_2
    new-instance v3, Landroidx/compose/ui/geometry/Rect;

    mul-float/2addr v2, v1

    invoke-direct {v3, v7, v1, v0, v2}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    :goto_2
    move-object v14, v3

    const/4 v15, 0x0

    .line 88
    invoke-direct/range {v8 .. v15}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundAtlas;-><init>(JJLandroidx/compose/ui/geometry/Rect;Landroidx/compose/ui/geometry/Rect;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v8

    .line 84
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
