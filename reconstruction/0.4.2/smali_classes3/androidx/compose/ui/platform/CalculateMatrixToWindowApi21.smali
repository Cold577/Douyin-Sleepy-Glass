.class final Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;
.super Ljava/lang/Object;
.source "AndroidComposeView.android.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c2\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J-\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0004\u0008\r\u0010\u000eJ/\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002\u00a2\u0006\u0004\u0008\u0011\u0010\u000eJ#\u0010\u0012\u001a\u00020\u0005*\u00020\t2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\n\u001a\u00020\tH\u0002\u00a2\u0006\u0004\u0008\u0015\u0010\u0016\u00a8\u0006\u0017"
    }
    d2 = {
        "Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;",
        "",
        "<init>",
        "()V",
        "calculateMatrixToWindow",
        "",
        "view",
        "Landroid/view/View;",
        "matrix",
        "Landroidx/compose/ui/graphics/Matrix;",
        "tmpMatrix",
        "tmpPosition",
        "",
        "calculateMatrixToWindow-qGEkDyk",
        "(Landroid/view/View;[F[F[I)V",
        "transformMatrixToWindow",
        "tmpLocation",
        "transformMatrixToWindow-qGEkDyk",
        "preConcat",
        "other",
        "Landroid/graphics/Matrix;",
        "preConcat-SB1oJJI",
        "([FLandroid/graphics/Matrix;[F)V",
        "ui"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;

    invoke-direct {v0}, Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;-><init>()V

    sput-object v0, Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;->INSTANCE:Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3939
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final preConcat-SB1oJJI([FLandroid/graphics/Matrix;[F)V
    .locals 0

    .line 3979
    invoke-static {p3, p2}, Landroidx/compose/ui/graphics/AndroidMatrixConversions_androidKt;->setFrom-tU-YjHk([FLandroid/graphics/Matrix;)V

    .line 3980
    invoke-static {p1, p3}, Landroidx/compose/ui/platform/AndroidComposeView_androidKt;->access$preTransform-JiSxe2E([F[F)V

    return-void
.end method

.method private final transformMatrixToWindow-qGEkDyk(Landroid/view/View;[F[F[I)V
    .locals 2

    .line 3956
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 3957
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 3958
    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0, p2, p3, p4}, Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;->transformMatrixToWindow-qGEkDyk(Landroid/view/View;[F[F[I)V

    .line 3959
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result p4

    int-to-float p4, p4

    neg-float p4, p4

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v0

    int-to-float v0, v0

    neg-float v0, v0

    invoke-static {p2, p4, v0, p3}, Landroidx/compose/ui/platform/AndroidComposeView_androidKt;->access$preTranslate-cG2Xzmc([FFF[F)V

    .line 3960
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v0

    int-to-float v0, v0

    invoke-static {p2, p4, v0, p3}, Landroidx/compose/ui/platform/AndroidComposeView_androidKt;->access$preTranslate-cG2Xzmc([FFF[F)V

    goto :goto_0

    .line 3963
    :cond_0
    invoke-virtual {p1, p4}, Landroid/view/View;->getLocationInWindow([I)V

    .line 3964
    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    neg-float v0, v0

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v1

    int-to-float v1, v1

    neg-float v1, v1

    invoke-static {p2, v0, v1, p3}, Landroidx/compose/ui/platform/AndroidComposeView_androidKt;->access$preTranslate-cG2Xzmc([FFF[F)V

    const/4 v0, 0x0

    .line 3965
    aget v0, p4, v0

    int-to-float v0, v0

    const/4 v1, 0x1

    aget p4, p4, v1

    int-to-float p4, p4

    invoke-static {p2, v0, p4, p3}, Landroidx/compose/ui/platform/AndroidComposeView_androidKt;->access$preTranslate-cG2Xzmc([FFF[F)V

    .line 3968
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    .line 3969
    invoke-virtual {p1}, Landroid/graphics/Matrix;->isIdentity()Z

    move-result p4

    if-nez p4, :cond_1

    .line 3970
    invoke-direct {p0, p2, p1, p3}, Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;->preConcat-SB1oJJI([FLandroid/graphics/Matrix;[F)V

    :cond_1
    return-void
.end method


# virtual methods
.method public final calculateMatrixToWindow-qGEkDyk(Landroid/view/View;[F[F[I)V
    .locals 0

    .line 3946
    invoke-static {p2}, Landroidx/compose/ui/graphics/Matrix;->reset-impl([F)V

    .line 3947
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/ui/platform/CalculateMatrixToWindowApi21;->transformMatrixToWindow-qGEkDyk(Landroid/view/View;[F[F[I)V

    return-void
.end method
