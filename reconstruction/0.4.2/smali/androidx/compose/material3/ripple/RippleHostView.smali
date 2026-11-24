.class public final Landroidx/compose/material3/ripple/RippleHostView;
.super Landroid/view/View;
.source "RippleHostView.android.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/ripple/RippleHostView$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRippleHostView.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RippleHostView.android.kt\nandroidx/compose/material3/ripple/RippleHostView\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Size.kt\nandroidx/compose/ui/geometry/Size\n*L\n1#1,345:1\n65#2:346\n69#2:349\n60#3:347\n70#3:350\n60#3:352\n70#3:355\n23#4:348\n23#4:353\n57#5:351\n61#5:354\n*S KotlinDebug\n*F\n+ 1 RippleHostView.android.kt\nandroidx/compose/material3/ripple/RippleHostView\n*L\n145#1:346\n145#1:349\n145#1:347\n145#1:350\n178#1:352\n178#1:355\n145#1:348\n178#1:353\n178#1:351\n178#1:354\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u000b\u0008\u0001\u0018\u0000 82\u00020\u0001:\u00018B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0014J0\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\t2\u0006\u0010\u0011\u001a\u00020\tH\u0014J\u0010\u0010\u0012\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u0007H\u0016J\u0010\u0010\u001f\u001a\u00020\u00072\u0006\u0010\u0018\u001a\u00020\rH\u0002J\u0010\u0010\"\u001a\u00020\u00072\u0006\u0010#\u001a\u00020$H\u0016JK\u0010%\u001a\u00020\u00072\u0006\u0010&\u001a\u00020\'2\u0006\u0010\u0018\u001a\u00020\r2\u0006\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020\t2\u0006\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020.2\u000c\u0010 \u001a\u0008\u0012\u0004\u0012\u00020\u00070!\u00a2\u0006\u0004\u0008/\u00100J\u0006\u00101\u001a\u00020\u0007J-\u00102\u001a\u00020\u00072\u0006\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020\t2\u0006\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020.\u00a2\u0006\u0004\u00083\u00104J\u0006\u00105\u001a\u00020\u0007J\u0010\u00106\u001a\u00020\u00072\u0006\u00107\u001a\u00020\rH\u0002R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0018\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0019R\u0012\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u001cR\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010 \u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00069"
    }
    d2 = {
        "Landroidx/compose/material3/ripple/RippleHostView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "onMeasure",
        "",
        "widthMeasureSpec",
        "",
        "heightMeasureSpec",
        "onLayout",
        "changed",
        "",
        "l",
        "t",
        "r",
        "b",
        "draw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "refreshDrawableState",
        "ripple",
        "Landroidx/compose/material3/ripple/UnprojectedRipple;",
        "bounded",
        "Ljava/lang/Boolean;",
        "lastRippleStateChangeTimeMillis",
        "",
        "Ljava/lang/Long;",
        "resetRippleRunnable",
        "Ljava/lang/Runnable;",
        "createRipple",
        "onInvalidateRipple",
        "Lkotlin/Function0;",
        "invalidateDrawable",
        "who",
        "Landroid/graphics/drawable/Drawable;",
        "addRipple",
        "interaction",
        "Landroidx/compose/foundation/interaction/PressInteraction$Press;",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "radius",
        "color",
        "Landroidx/compose/ui/graphics/Color;",
        "alpha",
        "",
        "addRipple-KOepWvA",
        "(Landroidx/compose/foundation/interaction/PressInteraction$Press;ZJIJFLkotlin/jvm/functions/Function0;)V",
        "removeRipple",
        "setRippleProperties",
        "setRippleProperties-biQXAtU",
        "(JIJF)V",
        "disposeRipple",
        "setRippleState",
        "pressed",
        "Companion",
        "androidx.compose.material3:material3-ripple"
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

.field public static final Companion:Landroidx/compose/material3/ripple/RippleHostView$Companion;

.field private static final MinimumRippleStateChangeTime:J = 0x5L

.field private static final PressedState:[I

.field private static final ResetRippleDelayDuration:J = 0x32L

.field private static final RestingState:[I


# instance fields
.field private bounded:Ljava/lang/Boolean;

.field private lastRippleStateChangeTimeMillis:Ljava/lang/Long;

.field private onInvalidateRipple:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private resetRippleRunnable:Ljava/lang/Runnable;

.field private ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/compose/material3/ripple/RippleHostView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/ripple/RippleHostView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/ripple/RippleHostView;->Companion:Landroidx/compose/material3/ripple/RippleHostView$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/compose/material3/ripple/RippleHostView;->$stable:I

    const v0, 0x10100a7

    const v1, 0x101009e

    .line 260
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroidx/compose/material3/ripple/RippleHostView;->PressedState:[I

    const/4 v0, 0x0

    .line 261
    new-array v0, v0, [I

    sput-object v0, Landroidx/compose/material3/ripple/RippleHostView;->RestingState:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private final createRipple(Z)V
    .locals 1

    .line 95
    new-instance v0, Landroidx/compose/material3/ripple/UnprojectedRipple;

    invoke-direct {v0, p1}, Landroidx/compose/material3/ripple/UnprojectedRipple;-><init>(Z)V

    .line 100
    move-object p1, v0

    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroidx/compose/material3/ripple/RippleHostView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 94
    iput-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;

    return-void
.end method

.method private final setRippleState(Z)V
    .locals 6

    .line 210
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    .line 211
    iget-object v2, p0, Landroidx/compose/material3/ripple/RippleHostView;->resetRippleRunnable:Ljava/lang/Runnable;

    if-eqz v2, :cond_0

    .line 212
    invoke-virtual {p0, v2}, Landroidx/compose/material3/ripple/RippleHostView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 213
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 215
    :cond_0
    iget-object v2, p0, Landroidx/compose/material3/ripple/RippleHostView;->lastRippleStateChangeTimeMillis:Ljava/lang/Long;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x0

    :goto_0
    sub-long v2, v0, v2

    if-nez p1, :cond_3

    const-wide/16 v4, 0x5

    cmp-long p1, v2, v4

    if-gez p1, :cond_2

    .line 224
    new-instance p1, Landroidx/compose/material3/ripple/RippleHostView$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Landroidx/compose/material3/ripple/RippleHostView$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/material3/ripple/RippleHostView;)V

    iput-object p1, p0, Landroidx/compose/material3/ripple/RippleHostView;->resetRippleRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x32

    .line 228
    invoke-virtual {p0, p1, v2, v3}, Landroidx/compose/material3/ripple/RippleHostView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 230
    :cond_2
    sget-object p1, Landroidx/compose/material3/ripple/RippleHostView;->RestingState:[I

    goto :goto_1

    :cond_3
    sget-object p1, Landroidx/compose/material3/ripple/RippleHostView;->PressedState:[I

    .line 231
    :goto_1
    iget-object v2, p0, Landroidx/compose/material3/ripple/RippleHostView;->ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;

    if-eqz v2, :cond_4

    invoke-virtual {v2, p1}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setState([I)Z

    .line 233
    :cond_4
    :goto_2
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/material3/ripple/RippleHostView;->lastRippleStateChangeTimeMillis:Ljava/lang/Long;

    return-void
.end method

.method static final setRippleState$lambda$1(Landroidx/compose/material3/ripple/RippleHostView;)V
    .locals 2

    .line 225
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;

    if-eqz v0, :cond_0

    sget-object v1, Landroidx/compose/material3/ripple/RippleHostView;->RestingState:[I

    invoke-virtual {v0, v1}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setState([I)Z

    :cond_0
    const/4 v0, 0x0

    .line 226
    iput-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->resetRippleRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final addRipple-KOepWvA(Landroidx/compose/foundation/interaction/PressInteraction$Press;ZJIJFLkotlin/jvm/functions/Function0;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/interaction/PressInteraction$Press;",
            "ZJIJF",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;

    if-eqz v0, :cond_0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Landroidx/compose/material3/ripple/RippleHostView;->bounded:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 137
    :cond_0
    invoke-direct {p0, p2}, Landroidx/compose/material3/ripple/RippleHostView;->createRipple(Z)V

    .line 138
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->bounded:Ljava/lang/Boolean;

    .line 140
    :cond_1
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 141
    iput-object p9, p0, Landroidx/compose/material3/ripple/RippleHostView;->onInvalidateRipple:Lkotlin/jvm/functions/Function0;

    move p9, p8

    move-wide p7, p6

    move p6, p5

    move-wide p4, p3

    move-object p3, p0

    .line 142
    invoke-virtual/range {p3 .. p9}, Landroidx/compose/material3/ripple/RippleHostView;->setRippleProperties-biQXAtU(JIJF)V

    if-eqz p2, :cond_2

    .line 145
    invoke-virtual {p1}, Landroidx/compose/foundation/interaction/PressInteraction$Press;->getPressPosition-F1C5BW0()J

    move-result-wide p4

    const/16 p0, 0x20

    shr-long/2addr p4, p0

    long-to-int p0, p4

    .line 348
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    .line 145
    invoke-virtual {p1}, Landroidx/compose/foundation/interaction/PressInteraction$Press;->getPressPosition-F1C5BW0()J

    move-result-wide p1

    const-wide p4, 0xffffffffL

    and-long/2addr p1, p4

    long-to-int p1, p1

    .line 348
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    .line 145
    invoke-virtual {v0, p0, p1}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setHotspot(FF)V

    goto :goto_0

    .line 151
    :cond_2
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/UnprojectedRipple;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0}, Landroidx/compose/material3/ripple/UnprojectedRipple;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p0, p1}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setHotspot(FF)V

    :goto_0
    const/4 p0, 0x1

    .line 153
    invoke-direct {p3, p0}, Landroidx/compose/material3/ripple/RippleHostView;->setRippleState(Z)V

    return-void
.end method

.method public final disposeRipple()V
    .locals 2

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->onInvalidateRipple:Lkotlin/jvm/functions/Function0;

    .line 193
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->resetRippleRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 194
    invoke-virtual {p0, v0}, Landroidx/compose/material3/ripple/RippleHostView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 195
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->resetRippleRunnable:Ljava/lang/Runnable;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 197
    :cond_0
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;

    if-eqz v0, :cond_1

    sget-object v1, Landroidx/compose/material3/ripple/RippleHostView;->RestingState:[I

    invoke-virtual {v0, v1}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setState([I)Z

    .line 199
    :cond_1
    :goto_0
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;

    if-nez v0, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x0

    .line 200
    invoke-virtual {v0, v1, v1}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setVisible(ZZ)Z

    .line 201
    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Landroidx/compose/material3/ripple/RippleHostView;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 55
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleHostView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    .line 57
    invoke-virtual {p0}, Landroidx/compose/material3/ripple/RippleHostView;->disposeRipple()V

    return-void

    .line 60
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 116
    iget-object p0, p0, Landroidx/compose/material3/ripple/RippleHostView;->onInvalidateRipple:Lkotlin/jvm/functions/Function0;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    const/4 p1, 0x0

    .line 47
    invoke-virtual {p0, p1, p1}, Landroidx/compose/material3/ripple/RippleHostView;->setMeasuredDimension(II)V

    return-void
.end method

.method public refreshDrawableState()V
    .locals 0

    return-void
.end method

.method public final removeRipple()V
    .locals 1

    const/4 v0, 0x0

    .line 161
    invoke-direct {p0, v0}, Landroidx/compose/material3/ripple/RippleHostView;->setRippleState(Z)V

    return-void
.end method

.method public final setRippleProperties-biQXAtU(JIJF)V
    .locals 2

    .line 166
    iget-object v0, p0, Landroidx/compose/material3/ripple/RippleHostView;->ripple:Landroidx/compose/material3/ripple/UnprojectedRipple;

    if-nez v0, :cond_0

    return-void

    .line 174
    :cond_0
    invoke-virtual {v0}, Landroidx/compose/material3/ripple/UnprojectedRipple;->getRadius()I

    move-result v1

    if-eq v1, p3, :cond_1

    .line 175
    invoke-virtual {v0, p3}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setRadius(I)V

    .line 177
    :cond_1
    invoke-virtual {v0, p4, p5, p6}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setColor-DxMtmZc(JF)V

    .line 178
    new-instance p3, Landroid/graphics/Rect;

    const/16 p4, 0x20

    shr-long p4, p1, p4

    long-to-int p4, p4

    .line 353
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    .line 178
    invoke-static {p4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p4

    const-wide p5, 0xffffffffL

    and-long/2addr p1, p5

    long-to-int p1, p1

    .line 353
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    .line 178
    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p1

    const/4 p2, 0x0

    invoke-direct {p3, p2, p2, p4, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 183
    iget p1, p3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0, p1}, Landroidx/compose/material3/ripple/RippleHostView;->setLeft(I)V

    .line 184
    iget p1, p3, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0, p1}, Landroidx/compose/material3/ripple/RippleHostView;->setTop(I)V

    .line 185
    iget p1, p3, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0, p1}, Landroidx/compose/material3/ripple/RippleHostView;->setRight(I)V

    .line 186
    iget p1, p3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, p1}, Landroidx/compose/material3/ripple/RippleHostView;->setBottom(I)V

    .line 187
    invoke-virtual {v0, p3}, Landroidx/compose/material3/ripple/UnprojectedRipple;->setBounds(Landroid/graphics/Rect;)V

    return-void
.end method
