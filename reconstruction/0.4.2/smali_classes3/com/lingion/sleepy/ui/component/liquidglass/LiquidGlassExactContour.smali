.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;
.super Ljava/lang/Object;
.source "LiquidGlassExactContour.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassExactContour.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassExactContour.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,256:1\n1#2:257\n14237#3,2:258\n*S KotlinDebug\n*F\n+ 1 LiquidGlassExactContour.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour\n*L\n44#1:258,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\t\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B\'\u0008\u0002\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u0011\u001a\u00020\u0012R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\r\u0010\u000eR\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008\u0015\u0012\u0008\u0008\u0016\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
        "",
        "operations",
        "",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
        "centerPx",
        "Landroidx/compose/ui/geometry/Offset;",
        "pixels",
        "",
        "<init>",
        "(Ljava/util/List;J[F)V",
        "getOperations",
        "()Ljava/util/List;",
        "getCenterPx-F1C5BW0",
        "()J",
        "J",
        "pack",
        "density",
        "",
        "Companion",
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
.field public static final $stable:I

.field public static final Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;


# instance fields
.field private final centerPx:J

.field private final operations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;"
        }
    .end annotation
.end field

.field private final pixels:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->$stable:I

    return-void
.end method

.method private constructor <init>(Ljava/util/List;J[F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$PathOp;",
            ">;J[F)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->operations:Ljava/util/List;

    .line 28
    iput-wide p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->centerPx:J

    .line 29
    iput-object p4, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->pixels:[F

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;J[FLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;-><init>(Ljava/util/List;J[F)V

    return-void
.end method


# virtual methods
.method public final getCenterPx-F1C5BW0()J
    .locals 2

    .line 28
    iget-wide v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->centerPx:J

    return-wide v0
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

    .line 27
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->operations:Ljava/util/List;

    return-object p0
.end method

.method public final pack(F)[F
    .locals 7

    .line 32
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v0, v1

    const/4 v2, 0x0

    if-gtz v0, :cond_5

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_5

    .line 33
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->pixels:[F

    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object p0

    const-string v0, "copyOf(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    move v3, v0

    :goto_0
    const/16 v4, 0x24

    if-ge v3, v4, :cond_2

    shl-int/lit8 v4, v3, 0x2

    const/4 v5, 0x1

    if-eq v3, v5, :cond_1

    .line 37
    aget v5, p0, v4

    div-float/2addr v5, p1

    aput v5, p0, v4

    add-int/lit8 v5, v4, 0x1

    .line 38
    aget v6, p0, v5

    div-float/2addr v6, p1

    aput v6, p0, v5

    if-eqz v3, :cond_0

    .line 39
    rem-int/lit8 v5, v3, 0x2

    if-nez v5, :cond_1

    :cond_0
    add-int/lit8 v5, v4, 0x2

    .line 40
    aget v6, p0, v5

    div-float/2addr v6, p1

    aput v6, p0, v5

    add-int/lit8 v4, v4, 0x3

    .line 41
    aget v5, p0, v4

    div-float/2addr v5, p1

    aput v5, p0, v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 258
    :cond_2
    array-length p1, p0

    :goto_1
    if-ge v0, p1, :cond_4

    aget v3, p0, v0

    .line 44
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v1

    if-gtz v3, :cond_3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return-object v2

    :cond_4
    return-object p0

    :cond_5
    return-object v2
.end method
