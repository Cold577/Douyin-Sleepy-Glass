.class final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;
.super Landroidx/compose/ui/node/ModifierNodeElement;
.source "BackdropContentSignal.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/compose/ui/node/ModifierNodeElement<",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010\t\u001a\u00020\u0002H\u0016J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u0002H\u0016J\u000c\u0010\r\u001a\u00020\u000b*\u00020\u000eH\u0016J\t\u0010\u000f\u001a\u00020\u0004H\u00c6\u0003J\u0013\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004H\u00c6\u0001J\u0014\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u00d6\u0083\u0004J\n\u0010\u0015\u001a\u00020\u0016H\u00d6\u0081\u0004J\n\u0010\u0017\u001a\u00020\u0018H\u00d6\u0081\u0004R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;",
        "Landroidx/compose/ui/node/ModifierNodeElement;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;",
        "signal",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;",
        "<init>",
        "(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V",
        "getSignal",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;",
        "create",
        "update",
        "",
        "node",
        "inspectableProperties",
        "Landroidx/compose/ui/platform/InspectorInfo;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "toString",
        "",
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
.field private final signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;


# direct methods
.method public constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V
    .locals 1

    const-string v0, "signal"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    invoke-direct {p0}, Landroidx/compose/ui/node/ModifierNodeElement;-><init>()V

    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;ILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->copy(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;
    .locals 0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    return-object p0
.end method

.method public final copy(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;
    .locals 0

    const-string p0, "signal"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;

    invoke-direct {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V

    return-object p0
.end method

.method public bridge synthetic create()Landroidx/compose/ui/Modifier$Node;
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->create()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/Modifier$Node;

    return-object p0
.end method

.method public create()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;
    .locals 1

    .line 69
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-direct {v0, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    iget-object p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getSignal()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;->hashCode()I

    move-result p0

    return p0
.end method

.method public inspectableProperties(Landroidx/compose/ui/platform/InspectorInfo;)V
    .locals 0

    const-string p0, "<this>"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    const-string p0, "notifyBackdropDraw"

    invoke-virtual {p1, p0}, Landroidx/compose/ui/platform/InspectorInfo;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BackdropDrawSignalElement(signal="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic update(Landroidx/compose/ui/Modifier$Node;)V
    .locals 0

    .line 68
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;

    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->update(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;)V

    return-void
.end method

.method public update(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;)V
    .locals 1

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;->signal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-virtual {p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalNode;->setSignal(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V

    return-void
.end method
