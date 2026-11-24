.class public final Landroidx/compose/foundation/text/selection/SelectionRegistrarImplKt;
.super Ljava/lang/Object;
.source "SelectionRegistrarImpl.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSelectionRegistrarImpl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SelectionRegistrarImpl.kt\nandroidx/compose/foundation/text/selection/SelectionRegistrarImplKt\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,324:1\n69#2:325\n65#2:328\n69#2:331\n65#2:334\n69#2:337\n69#2:340\n65#2:343\n65#2:346\n70#3:326\n60#3:329\n70#3:332\n60#3:335\n70#3:338\n70#3:341\n60#3:344\n60#3:347\n23#4:327\n23#4:330\n23#4:333\n23#4:336\n23#4:339\n23#4:342\n23#4:345\n23#4:348\n*S KotlinDebug\n*F\n+ 1 SelectionRegistrarImpl.kt\nandroidx/compose/foundation/text/selection/SelectionRegistrarImplKt\n*L\n286#1:325\n287#1:328\n289#1:331\n290#1:334\n294#1:337\n295#1:340\n299#1:343\n300#1:346\n286#1:326\n287#1:329\n289#1:332\n290#1:335\n294#1:338\n295#1:341\n299#1:344\n300#1:347\n286#1:327\n287#1:330\n289#1:333\n290#1:336\n294#1:339\n295#1:342\n299#1:345\n300#1:348\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a/\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0003H\u0000\u00a2\u0006\u0004\u0008\u0007\u0010\u0008\u001a\u0017\u0010\u000c\u001a\u00020\r2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\u000fH\u0082\u0008\"\u000e\u0010\t\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\n\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "inARow",
        "",
        "boxATopLeft",
        "Landroidx/compose/ui/geometry/Offset;",
        "boxABottomRight",
        "boxBTopLeft",
        "boxBBottomRight",
        "inARow-zwwh4xc",
        "(JJJJ)Z",
        "DEBUG",
        "DEBUG_TAG",
        "",
        "logDebug",
        "",
        "text",
        "Lkotlin/Function0;",
        "foundation"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DEBUG_TAG:Ljava/lang/String; = "SelectionRegistrarImpl"


# direct methods
.method public static final inARow-zwwh4xc(JJJJ)Z
    .locals 8

    const-wide v0, 0xffffffffL

    and-long v2, p2, v0

    long-to-int v2, v2

    .line 327
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    and-long v4, p0, v0

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float/2addr v3, v5

    const/16 v5, 0x20

    shr-long/2addr p2, v5

    long-to-int p2, p2

    .line 330
    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    shr-long/2addr p0, v5

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    sub-float/2addr p3, p1

    and-long v6, p6, v0

    long-to-int p1, v6

    .line 333
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    and-long/2addr v0, p4

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    sub-float/2addr v6, v1

    shr-long/2addr p6, v5

    long-to-int p6, p6

    .line 336
    invoke-static {p6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p7

    shr-long/2addr p4, v5

    long-to-int p4, p4

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p5

    sub-float/2addr p7, p5

    .line 339
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 294
    invoke-static {p5, v0}, Ljava/lang/Math;->max(FF)F

    move-result p5

    .line 342
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    .line 295
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    sub-float/2addr p1, p5

    const/4 p5, 0x0

    .line 296
    invoke-static {p5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 345
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    .line 299
    invoke-static {p0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 348
    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    invoke-static {p6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    .line 300
    invoke-static {p2, p4}, Ljava/lang/Math;->min(FF)F

    move-result p2

    sub-float/2addr p2, p0

    .line 301
    invoke-static {p5, p2}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr v3, p2

    cmpl-float p4, p1, v3

    const/4 p5, 0x0

    const/4 p6, 0x1

    if-gez p4, :cond_0

    mul-float/2addr v6, p2

    cmpl-float p1, p1, v6

    if-gez p1, :cond_0

    move p1, p5

    goto :goto_0

    :cond_0
    move p1, p6

    :goto_0
    mul-float/2addr p3, p2

    cmpg-float p3, p0, p3

    if-gez p3, :cond_1

    mul-float/2addr p7, p2

    cmpg-float p0, p0, p7

    if-gez p0, :cond_1

    move p0, p6

    goto :goto_1

    :cond_1
    move p0, p5

    :goto_1
    if-eqz p1, :cond_2

    if-eqz p0, :cond_2

    return p6

    :cond_2
    return p5
.end method

.method private static final logDebug(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
