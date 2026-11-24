.class public final Landroidx/compose/ui/graphics/MeshGradientPainter;
.super Landroidx/compose/ui/graphics/painter/Painter;
.source "MeshGradient.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMeshGradient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MeshGradient.kt\nandroidx/compose/ui/graphics/MeshGradientPainter\n+ 2 InlineClassHelper.kt\nandroidx/compose/ui/internal/InlineClassHelperKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,144:1\n103#2,4:145\n1#3:149\n*S KotlinDebug\n*F\n+ 1 MeshGradient.kt\nandroidx/compose/ui/graphics/MeshGradientPainter\n*L\n105#1:145,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B@\u0008\u0007\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u0012\u0017\u0010\u0007\u001a\u0013\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u000c\u0010\u0016\u001a\u00020\n*\u00020\u0017H\u0014J\u0013\u0010\u0018\u001a\u00020\u00062\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0096\u0002J\u0008\u0010\u001b\u001a\u00020\u0003H\u0016J\u0008\u0010\u001c\u001a\u00020\u001dH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001f\u0010\u0007\u001a\u0013\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\u0008\u00a2\u0006\u0002\u0008\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u00020\u00138VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\u001e"
    }
    d2 = {
        "Landroidx/compose/ui/graphics/MeshGradientPainter;",
        "Landroidx/compose/ui/graphics/painter/Painter;",
        "rows",
        "",
        "columns",
        "hasBicubicColor",
        "",
        "block",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/graphics/MeshGradientScope;",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "<init>",
        "(IIZLkotlin/jvm/functions/Function1;)V",
        "gradientConfig",
        "Landroidx/compose/ui/graphics/MeshGradientConfig;",
        "gradientRenderer",
        "Landroidx/compose/ui/graphics/MeshGradientRenderer;",
        "intrinsicSize",
        "Landroidx/compose/ui/geometry/Size;",
        "getIntrinsicSize-NH-jbRc",
        "()J",
        "onDraw",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "equals",
        "other",
        "",
        "hashCode",
        "toString",
        "",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final block:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/MeshGradientScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final columns:I

.field private final gradientConfig:Landroidx/compose/ui/graphics/MeshGradientConfig;

.field private final gradientRenderer:Landroidx/compose/ui/graphics/MeshGradientRenderer;

.field private final hasBicubicColor:Z

.field private final rows:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IIZLkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/MeshGradientScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Landroidx/compose/ui/graphics/painter/Painter;-><init>()V

    .line 99
    iput p1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->rows:I

    .line 100
    iput p2, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->columns:I

    .line 101
    iput-boolean p3, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->hasBicubicColor:Z

    .line 102
    iput-object p4, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->block:Lkotlin/jvm/functions/Function1;

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    if-nez p4, :cond_1

    .line 106
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Rows and Columns must be greater than 0. rows: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, ", columns: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 146
    invoke-static {p4}, Landroidx/compose/ui/internal/InlineClassHelperKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 110
    :cond_1
    new-instance p4, Landroidx/compose/ui/graphics/MeshGradientConfig;

    invoke-direct {p4, p1, p2, p3}, Landroidx/compose/ui/graphics/MeshGradientConfig;-><init>(IIZ)V

    iput-object p4, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->gradientConfig:Landroidx/compose/ui/graphics/MeshGradientConfig;

    .line 111
    invoke-static {}, Landroidx/compose/ui/graphics/MeshGradientRenderer_androidKt;->MeshGradientRenderer()Landroidx/compose/ui/graphics/MeshGradientRenderer;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->gradientRenderer:Landroidx/compose/ui/graphics/MeshGradientRenderer;

    return-void
.end method

.method public synthetic constructor <init>(IIZLkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p3, 0x0

    .line 98
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/compose/ui/graphics/MeshGradientPainter;-><init>(IIZLkotlin/jvm/functions/Function1;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 123
    :cond_0
    instance-of v1, p1, Landroidx/compose/ui/graphics/MeshGradientPainter;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 125
    :cond_1
    iget v1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->rows:I

    check-cast p1, Landroidx/compose/ui/graphics/MeshGradientPainter;

    iget v3, p1, Landroidx/compose/ui/graphics/MeshGradientPainter;->rows:I

    if-eq v1, v3, :cond_2

    return v2

    .line 126
    :cond_2
    iget v1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->columns:I

    iget v3, p1, Landroidx/compose/ui/graphics/MeshGradientPainter;->columns:I

    if-eq v1, v3, :cond_3

    return v2

    .line 127
    :cond_3
    iget-boolean v1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->hasBicubicColor:Z

    iget-boolean v3, p1, Landroidx/compose/ui/graphics/MeshGradientPainter;->hasBicubicColor:Z

    if-eq v1, v3, :cond_4

    return v2

    .line 128
    :cond_4
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->block:Lkotlin/jvm/functions/Function1;

    iget-object p1, p1, Landroidx/compose/ui/graphics/MeshGradientPainter;->block:Lkotlin/jvm/functions/Function1;

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public getIntrinsicSize-NH-jbRc()J
    .locals 2

    .line 114
    sget-object p0, Landroidx/compose/ui/geometry/Size;->Companion:Landroidx/compose/ui/geometry/Size$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Size$Companion;->getUnspecified-NH-jbRc()J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 134
    iget v0, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->rows:I

    mul-int/lit8 v0, v0, 0x1f

    .line 135
    iget v1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->columns:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 136
    iget-boolean v1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->hasBicubicColor:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 137
    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->block:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method protected onDraw(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 2

    .line 117
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->gradientConfig:Landroidx/compose/ui/graphics/MeshGradientConfig;

    iget-object v1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->block:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v1}, Landroidx/compose/ui/graphics/MeshGradientConfig;->configure(Lkotlin/jvm/functions/Function1;)V

    .line 118
    iget-object v0, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->gradientRenderer:Landroidx/compose/ui/graphics/MeshGradientRenderer;

    iget-object p0, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->gradientConfig:Landroidx/compose/ui/graphics/MeshGradientConfig;

    invoke-interface {v0, p1, p0}, Landroidx/compose/ui/graphics/MeshGradientRenderer;->draw(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/MeshGradientConfig;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 142
    iget v0, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->rows:I

    iget v1, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->columns:I

    iget-boolean p0, p0, Landroidx/compose/ui/graphics/MeshGradientPainter;->hasBicubicColor:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MeshGradientPainter(rows: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", columns: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasBicubicColor: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
