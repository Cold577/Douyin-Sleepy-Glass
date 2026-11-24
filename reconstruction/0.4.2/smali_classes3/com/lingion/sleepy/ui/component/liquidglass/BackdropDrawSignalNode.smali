.class final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;
.super Landroidx/compose/ui/Modifier$Node;
.source "BackdropContentSignal.kt"

# interfaces
.implements Landroidx/compose/ui/node/DrawModifierNode;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u00012\u00020\u0002B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u000c\u0010\n\u001a\u00020\u000b*\u00020\u000cH\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\u0006\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;",
        "Landroidx/compose/ui/Modifier$Node;",
        "Landroidx/compose/ui/node/DrawModifierNode;",
        "signal",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;",
        "<init>",
        "(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V",
        "getSignal",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;",
        "setSignal",
        "draw",
        "",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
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
.field private signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;


# direct methods
.method public constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V
    .locals 1

    const-string v0, "signal"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-direct {p0}, Landroidx/compose/ui/Modifier$Node;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    return-void
.end method


# virtual methods
.method public draw(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 77
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;->notifyContentChanged()V

    return-void
.end method

.method public final getSignal()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    return-object p0
.end method

.method public bridge onMeasureResultChanged()V
    .locals 0

    .line 74
    invoke-super {p0}, Landroidx/compose/ui/node/DrawModifierNode;->onMeasureResultChanged()V

    return-void
.end method

.method public final setSignal(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    return-void
.end method
