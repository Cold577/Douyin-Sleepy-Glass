.class final Lcom/kyant/backdrop/DrawBackdropElement;
.super Landroidx/compose/ui/node/ModifierNodeElement;
.source "DrawBackdropModifier.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/compose/ui/node/ModifierNodeElement<",
        "Lcom/kyant/backdrop/DrawBackdropNode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0018\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u00e5\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0017\u0010\u0007\u001a\u0013\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\u0008\u00a2\u0006\u0002\u0008\u000b\u0012\u0019\u0010\u000c\u001a\u0015\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\n\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\u000b\u0012\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u0012\u0019\u0010\u0010\u001a\u0015\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\n\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\u000b\u0012=\u0010\u0012\u001a9\u0012\u0004\u0012\u00020\u0011\u0012$\u0012\"\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\n0\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u000c\u0008\u0014\u0012\u0008\u0008\u0015\u0012\u0004\u0008\u0008(\u0016\u0012\u0004\u0012\u00020\n0\u0013\u00a2\u0006\u0002\u0008\u000b\u0012\u0019\u0010\u0017\u001a\u0015\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\n\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\u000b\u0012\u0019\u0010\u0018\u001a\u0015\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\n\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u0004\u0008\u0019\u0010\u001aJ\u0008\u0010)\u001a\u00020\u0002H\u0016J\u0010\u0010*\u001a\u00020\n2\u0006\u0010+\u001a\u00020\u0002H\u0016J\u000c\u0010,\u001a\u00020\n*\u00020-H\u0016J\u0013\u0010.\u001a\u00020/2\u0008\u00100\u001a\u0004\u0018\u000101H\u0096\u0002J\u0008\u00102\u001a\u000203H\u0016R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\"\u0010\u0007\u001a\u0013\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 R$\u0010\u000c\u001a\u0015\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\n\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010 R\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010#R$\u0010\u0010\u001a\u0015\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\n\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010 RH\u0010\u0012\u001a9\u0012\u0004\u0012\u00020\u0011\u0012$\u0012\"\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\n0\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u000c\u0008\u0014\u0012\u0008\u0008\u0015\u0012\u0004\u0008\u0008(\u0016\u0012\u0004\u0012\u00020\n0\u0013\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&R$\u0010\u0017\u001a\u0015\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\n\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010 R$\u0010\u0018\u001a\u0015\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\n\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010 \u00a8\u00064"
    }
    d2 = {
        "Lcom/kyant/backdrop/DrawBackdropElement;",
        "Landroidx/compose/ui/node/ModifierNodeElement;",
        "Lcom/kyant/backdrop/DrawBackdropNode;",
        "backdrop",
        "Lcom/kyant/backdrop/Backdrop;",
        "shapeProvider",
        "Lcom/kyant/backdrop/internal/ShapeProvider;",
        "effects",
        "Lkotlin/Function1;",
        "Lcom/kyant/backdrop/BackdropEffectScope;",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "layerBlock",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "exportedBackdrop",
        "Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
        "onDrawBehind",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "onDrawBackdrop",
        "Lkotlin/Function2;",
        "Lkotlin/ParameterName;",
        "name",
        "drawBackdrop",
        "onDrawSurface",
        "onDrawFront",
        "<init>",
        "(Lcom/kyant/backdrop/Backdrop;Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "getBackdrop",
        "()Lcom/kyant/backdrop/Backdrop;",
        "getShapeProvider",
        "()Lcom/kyant/backdrop/internal/ShapeProvider;",
        "getEffects",
        "()Lkotlin/jvm/functions/Function1;",
        "getLayerBlock",
        "getExportedBackdrop",
        "()Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
        "getOnDrawBehind",
        "getOnDrawBackdrop",
        "()Lkotlin/jvm/functions/Function2;",
        "getOnDrawSurface",
        "getOnDrawFront",
        "create",
        "update",
        "node",
        "inspectableProperties",
        "Landroidx/compose/ui/platform/InspectorInfo;",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "SleepyDYYT:backdrop"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final backdrop:Lcom/kyant/backdrop/Backdrop;

.field private final effects:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/kyant/backdrop/BackdropEffectScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

.field private final layerBlock:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onDrawBackdrop:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onDrawBehind:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onDrawFront:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onDrawSurface:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;


# direct methods
.method public constructor <init>(Lcom/kyant/backdrop/Backdrop;Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/Backdrop;",
            "Lcom/kyant/backdrop/internal/ShapeProvider;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/kyant/backdrop/BackdropEffectScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "-",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shapeProvider"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "effects"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDrawBackdrop"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    invoke-direct {p0}, Landroidx/compose/ui/node/ModifierNodeElement;-><init>()V

    .line 154
    iput-object p1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    .line 155
    iput-object p2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    .line 156
    iput-object p3, p0, Lcom/kyant/backdrop/DrawBackdropElement;->effects:Lkotlin/jvm/functions/Function1;

    .line 157
    iput-object p4, p0, Lcom/kyant/backdrop/DrawBackdropElement;->layerBlock:Lkotlin/jvm/functions/Function1;

    .line 158
    iput-object p5, p0, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    .line 159
    iput-object p6, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBehind:Lkotlin/jvm/functions/Function1;

    .line 160
    iput-object p7, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBackdrop:Lkotlin/jvm/functions/Function2;

    .line 161
    iput-object p8, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawSurface:Lkotlin/jvm/functions/Function1;

    .line 162
    iput-object p9, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawFront:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public bridge synthetic create()Landroidx/compose/ui/Modifier$Node;
    .locals 0

    .line 153
    invoke-virtual {p0}, Lcom/kyant/backdrop/DrawBackdropElement;->create()Lcom/kyant/backdrop/DrawBackdropNode;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/Modifier$Node;

    return-object p0
.end method

.method public create()Lcom/kyant/backdrop/DrawBackdropNode;
    .locals 10

    .line 166
    new-instance v0, Lcom/kyant/backdrop/DrawBackdropNode;

    .line 167
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    .line 168
    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    .line 169
    iget-object v3, p0, Lcom/kyant/backdrop/DrawBackdropElement;->effects:Lkotlin/jvm/functions/Function1;

    .line 170
    iget-object v4, p0, Lcom/kyant/backdrop/DrawBackdropElement;->layerBlock:Lkotlin/jvm/functions/Function1;

    .line 171
    iget-object v5, p0, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    .line 172
    iget-object v6, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBehind:Lkotlin/jvm/functions/Function1;

    .line 173
    iget-object v7, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBackdrop:Lkotlin/jvm/functions/Function2;

    .line 174
    iget-object v8, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawSurface:Lkotlin/jvm/functions/Function1;

    .line 175
    iget-object v9, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawFront:Lkotlin/jvm/functions/Function1;

    .line 166
    invoke-direct/range {v0 .. v9}, Lcom/kyant/backdrop/DrawBackdropNode;-><init>(Lcom/kyant/backdrop/Backdrop;Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 210
    :cond_0
    instance-of v1, p1, Lcom/kyant/backdrop/DrawBackdropElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 212
    :cond_1
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    check-cast p1, Lcom/kyant/backdrop/DrawBackdropElement;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 213
    :cond_2
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    .line 214
    :cond_3
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->effects:Lkotlin/jvm/functions/Function1;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->effects:Lkotlin/jvm/functions/Function1;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    .line 215
    :cond_4
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->layerBlock:Lkotlin/jvm/functions/Function1;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->layerBlock:Lkotlin/jvm/functions/Function1;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    .line 216
    :cond_5
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    .line 217
    :cond_6
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBehind:Lkotlin/jvm/functions/Function1;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBehind:Lkotlin/jvm/functions/Function1;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    .line 218
    :cond_7
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBackdrop:Lkotlin/jvm/functions/Function2;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBackdrop:Lkotlin/jvm/functions/Function2;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    .line 219
    :cond_8
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawSurface:Lkotlin/jvm/functions/Function1;

    iget-object v3, p1, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawSurface:Lkotlin/jvm/functions/Function1;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    .line 220
    :cond_9
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawFront:Lkotlin/jvm/functions/Function1;

    iget-object p1, p1, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawFront:Lkotlin/jvm/functions/Function1;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    return v2

    :cond_a
    return v0
.end method

.method public final getBackdrop()Lcom/kyant/backdrop/Backdrop;
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    return-object p0
.end method

.method public final getEffects()Lkotlin/jvm/functions/Function1;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/kyant/backdrop/BackdropEffectScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 156
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->effects:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public final getExportedBackdrop()Lcom/kyant/backdrop/backdrops/LayerBackdrop;
    .locals 0

    .line 158
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    return-object p0
.end method

.method public final getLayerBlock()Lkotlin/jvm/functions/Function1;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 157
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->layerBlock:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public final getOnDrawBackdrop()Lkotlin/jvm/functions/Function2;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 160
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBackdrop:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public final getOnDrawBehind()Lkotlin/jvm/functions/Function1;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 159
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBehind:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public final getOnDrawFront()Lkotlin/jvm/functions/Function1;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 162
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawFront:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public final getOnDrawSurface()Lkotlin/jvm/functions/Function1;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 161
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawSurface:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public final getShapeProvider()Lcom/kyant/backdrop/internal/ShapeProvider;
    .locals 0

    .line 155
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    .line 226
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 227
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-virtual {v1}, Lcom/kyant/backdrop/internal/ShapeProvider;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 228
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->effects:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 229
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->layerBlock:Lkotlin/jvm/functions/Function1;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 230
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->hashCode()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 231
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBehind:Lkotlin/jvm/functions/Function1;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 232
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBackdrop:Lkotlin/jvm/functions/Function2;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 233
    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawSurface:Lkotlin/jvm/functions/Function1;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 234
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawFront:Lkotlin/jvm/functions/Function1;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :cond_4
    add-int/2addr v0, v2

    return v0
.end method

.method public inspectableProperties(Landroidx/compose/ui/platform/InspectorInfo;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    const-string v0, "drawBackdrop"

    invoke-virtual {p1, v0}, Landroidx/compose/ui/platform/InspectorInfo;->setName(Ljava/lang/String;)V

    .line 197
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "backdrop"

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 198
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "shapeProvider"

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 199
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "effects"

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->effects:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 200
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "layerBlock"

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->layerBlock:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 201
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "exportedBackdrop"

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 202
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "onDrawBehind"

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBehind:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 203
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "onDrawBackdrop"

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBackdrop:Lkotlin/jvm/functions/Function2;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 204
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "onDrawSurface"

    iget-object v2, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawSurface:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 205
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object p1

    const-string v0, "onDrawFront"

    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawFront:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1, v0, p0}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic update(Landroidx/compose/ui/Modifier$Node;)V
    .locals 0

    .line 153
    check-cast p1, Lcom/kyant/backdrop/DrawBackdropNode;

    invoke-virtual {p0, p1}, Lcom/kyant/backdrop/DrawBackdropElement;->update(Lcom/kyant/backdrop/DrawBackdropNode;)V

    return-void
.end method

.method public update(Lcom/kyant/backdrop/DrawBackdropNode;)V
    .locals 2

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 180
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/DrawBackdropNode;->setBackdrop(Lcom/kyant/backdrop/Backdrop;)V

    .line 181
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/DrawBackdropNode;->setShapeProvider(Lcom/kyant/backdrop/internal/ShapeProvider;)V

    .line 182
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->effects:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/DrawBackdropNode;->setEffects(Lkotlin/jvm/functions/Function1;)V

    .line 183
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->layerBlock:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/DrawBackdropNode;->setLayerBlock(Lkotlin/jvm/functions/Function1;)V

    .line 184
    invoke-virtual {p1}, Lcom/kyant/backdrop/DrawBackdropNode;->getExportedBackdrop()Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    move-result-object v0

    iget-object v1, p0, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 185
    invoke-virtual {p1}, Lcom/kyant/backdrop/DrawBackdropNode;->getExportedBackdrop()Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->setLayerCoordinates$SleepyDYYT_backdrop(Landroidx/compose/ui/layout/LayoutCoordinates;)V

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->exportedBackdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/DrawBackdropNode;->setExportedBackdrop(Lcom/kyant/backdrop/backdrops/LayerBackdrop;)V

    .line 188
    :cond_1
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBehind:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/DrawBackdropNode;->setOnDrawBehind(Lkotlin/jvm/functions/Function1;)V

    .line 189
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawBackdrop:Lkotlin/jvm/functions/Function2;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/DrawBackdropNode;->setOnDrawBackdrop(Lkotlin/jvm/functions/Function2;)V

    .line 190
    iget-object v0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawSurface:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/DrawBackdropNode;->setOnDrawSurface(Lkotlin/jvm/functions/Function1;)V

    .line 191
    iget-object p0, p0, Lcom/kyant/backdrop/DrawBackdropElement;->onDrawFront:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1, p0}, Lcom/kyant/backdrop/DrawBackdropNode;->setOnDrawFront(Lkotlin/jvm/functions/Function1;)V

    .line 192
    invoke-virtual {p1}, Lcom/kyant/backdrop/DrawBackdropNode;->invalidateDrawCache()V

    return-void
.end method
