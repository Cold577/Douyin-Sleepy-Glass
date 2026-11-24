.class public final Lcom/kyant/shapes/Rectangle;
.super Ljava/lang/Object;
.source "Rectangle.kt"

# interfaces
.implements Lcom/kyant/shapes/RoundedRectangularShape;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRectangle.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Rectangle.kt\ncom/kyant/shapes/Rectangle\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,32:1\n57#2:33\n61#2:36\n60#3:34\n70#3:37\n23#4:35\n*S KotlinDebug\n*F\n+ 1 Rectangle.kt\ncom/kyant/shapes/Rectangle\n*L\n27#1:33\n27#1:36\n27#1:34\n27#1:37\n27#1:35\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0008\u00c7\n\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\'\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\'\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\u0010\u0010\u0012\u001a\u00020\u00002\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0014\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u00d6\u0083\u0004J\n\u0010\u0019\u001a\u00020\u001aH\u00d6\u0081\u0004J\n\u0010\u001b\u001a\u00020\u001cH\u00d6\u0081\u0004\u00ca\u0001\u0002\u0008\u001e\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/kyant/shapes/Rectangle;",
        "Lcom/kyant/shapes/RoundedRectangularShape;",
        "<init>",
        "()V",
        "corners",
        "Lcom/kyant/shapes/RoundedRectangularShape$Corners;",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "corners-Pq9zytI",
        "(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;",
        "createOutline",
        "Landroidx/compose/ui/graphics/Outline;",
        "createOutline-Pq9zytI",
        "(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;",
        "copy",
        "style",
        "Lcom/kyant/shapes/RoundedCornerStyle;",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "toString",
        "",
        "Shapes:shapes",
        "Landroidx/compose/runtime/Immutable;"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Lcom/kyant/shapes/Rectangle;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/kyant/shapes/Rectangle;

    invoke-direct {v0}, Lcom/kyant/shapes/Rectangle;-><init>()V

    sput-object v0, Lcom/kyant/shapes/Rectangle;->INSTANCE:Lcom/kyant/shapes/Rectangle;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/Rectangle;
    .locals 1

    const-string/jumbo v0, "style"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/RoundedRectangularShape;
    .locals 0

    .line 10
    invoke-virtual {p0, p1}, Lcom/kyant/shapes/Rectangle;->copy(Lcom/kyant/shapes/RoundedCornerStyle;)Lcom/kyant/shapes/Rectangle;

    move-result-object p0

    check-cast p0, Lcom/kyant/shapes/RoundedRectangularShape;

    return-object p0
.end method

.method public corners-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Lcom/kyant/shapes/RoundedRectangularShape$Corners;
    .locals 0

    const-string p0, "layoutDirection"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "density"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    new-instance p0, Lcom/kyant/shapes/RoundedRectangularShape$Corners;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1, p1, p1}, Lcom/kyant/shapes/RoundedRectangularShape$Corners;-><init>(FFFF)V

    return-object p0
.end method

.method public createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;
    .locals 2

    const-string p0, "layoutDirection"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "density"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    new-instance p0, Landroidx/compose/ui/graphics/Outline$Rectangle;

    new-instance p3, Landroidx/compose/ui/geometry/Rect;

    const/16 p4, 0x20

    shr-long v0, p1, p4

    long-to-int p4, v0

    .line 35
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    const/4 p2, 0x0

    .line 27
    invoke-direct {p3, p2, p2, p4, p1}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    invoke-direct {p0, p3}, Landroidx/compose/ui/graphics/Outline$Rectangle;-><init>(Landroidx/compose/ui/geometry/Rect;)V

    check-cast p0, Landroidx/compose/ui/graphics/Outline;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of p0, p1, Lcom/kyant/shapes/Rectangle;

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    check-cast p1, Lcom/kyant/shapes/Rectangle;

    return v0
.end method

.method public bridge getStyle()Lcom/kyant/shapes/RoundedCornerStyle;
    .locals 0

    .line 10
    invoke-super {p0}, Lcom/kyant/shapes/RoundedRectangularShape;->getStyle()Lcom/kyant/shapes/RoundedCornerStyle;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    const p0, -0x24c3ba0b

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    const-string p0, "Rectangle"

    return-object p0
.end method
