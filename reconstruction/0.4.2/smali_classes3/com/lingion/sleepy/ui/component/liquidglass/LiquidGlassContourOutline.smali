.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;
.super Ljava/lang/Object;
.source "LiquidGlassExactContour.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassExactContour.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassExactContour.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,256:1\n1#2:257\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0015\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0012\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00ca\u0001\u000c\u0008\u0016\u0012\u0008\u0008\u0017\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;",
        "",
        "operations",
        "",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
        "<init>",
        "(Ljava/util/List;)V",
        "getOperations",
        "()Ljava/util/List;",
        "path",
        "Landroidx/compose/ui/graphics/Path;",
        "getPath",
        "()Landroidx/compose/ui/graphics/Path;",
        "outline",
        "Landroidx/compose/ui/graphics/Outline$Generic;",
        "getOutline",
        "()Landroidx/compose/ui/graphics/Outline$Generic;",
        "exact",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
        "getExact",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
        "SleepyDYYT:runtime",
        "Landroidx/compose/runtime/internal/StabilityInferred;",
        "parameters"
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
.field public static final $stable:I = 0x8


# instance fields
.field private final exact:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

.field private final operations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;"
        }
    .end annotation
.end field

.field private final outline:Landroidx/compose/ui/graphics/Outline$Generic;

.field private final path:Landroidx/compose/ui/graphics/Path;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;)V"
        }
    .end annotation

    const-string v0, "operations"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->operations:Ljava/util/List;

    .line 232
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    invoke-static {p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipseKt;->toAndroidPath(Ljava/util/List;Landroid/graphics/Path;)V

    invoke-static {v0}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->asComposePath(Landroid/graphics/Path;)Landroidx/compose/ui/graphics/Path;

    move-result-object v0

    iput-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->path:Landroidx/compose/ui/graphics/Path;

    .line 233
    new-instance v1, Landroidx/compose/ui/graphics/Outline$Generic;

    invoke-direct {v1, v0}, Landroidx/compose/ui/graphics/Outline$Generic;-><init>(Landroidx/compose/ui/graphics/Path;)V

    iput-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->outline:Landroidx/compose/ui/graphics/Outline$Generic;

    .line 234
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;

    invoke-interface {v0}, Landroidx/compose/ui/graphics/Path;->getBounds()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;->from-Uv8p0NA(Ljava/util/List;J)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    move-result-object p1

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->exact:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    return-void
.end method


# virtual methods
.method public final getExact()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->exact:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    return-object p0
.end method

.method public final getOperations()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;"
        }
    .end annotation

    .line 231
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->operations:Ljava/util/List;

    return-object p0
.end method

.method public final getOutline()Landroidx/compose/ui/graphics/Outline$Generic;
    .locals 0

    .line 233
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->outline:Landroidx/compose/ui/graphics/Outline$Generic;

    return-object p0
.end method

.method public final getPath()Landroidx/compose/ui/graphics/Path;
    .locals 0

    .line 232
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourOutline;->path:Landroidx/compose/ui/graphics/Path;

    return-object p0
.end method
