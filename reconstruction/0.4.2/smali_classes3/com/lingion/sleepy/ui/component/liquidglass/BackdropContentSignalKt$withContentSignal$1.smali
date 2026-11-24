.class public final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1;
.super Ljava/lang/Object;
.source "BackdropContentSignal.kt"

# interfaces
.implements Lcom/kyant/backdrop/Backdrop;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt;->withContentSignal(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)Lcom/kyant/backdrop/Backdrop;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackdropContentSignal.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BackdropContentSignal.kt\ncom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,80:1\n1#2:81\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J9\u0010\u0005\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0019\u0010\u000c\u001a\u0015\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u0006\u0018\u00010\r\u00a2\u0006\u0002\u0008\u000fH\u0016R\u0014\u0010\u0002\u001a\u00020\u00038VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0002\u0010\u0004\u00a8\u0006\u0010"
    }
    d2 = {
        "com/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1",
        "Lcom/kyant/backdrop/Backdrop;",
        "isCoordinatesDependent",
        "",
        "()Z",
        "drawBackdrop",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "coordinates",
        "Landroidx/compose/ui/layout/LayoutCoordinates;",
        "layerBlock",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "Lkotlin/ExtensionFunctionType;",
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


# instance fields
.field final synthetic $signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

.field final synthetic $this_withContentSignal:Lcom/kyant/backdrop/Backdrop;


# direct methods
.method constructor <init>(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V
    .locals 0

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1;->$this_withContentSignal:Lcom/kyant/backdrop/Backdrop;

    iput-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1;->$signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public drawBackdrop(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/compose/ui/layout/LayoutCoordinates;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1;->$signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;->observeChanges$SleepyDYYT_runtime()V

    .line 54
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1;->$this_withContentSignal:Lcom/kyant/backdrop/Backdrop;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/kyant/backdrop/Backdrop;->drawBackdrop(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/layout/LayoutCoordinates;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public isCoordinatesDependent()Z
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1;->$this_withContentSignal:Lcom/kyant/backdrop/Backdrop;

    invoke-interface {p0}, Lcom/kyant/backdrop/Backdrop;->isCoordinatesDependent()Z

    move-result p0

    return p0
.end method
