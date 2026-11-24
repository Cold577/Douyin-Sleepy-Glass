.class final Lcom/kyant/backdrop/backdrops/LayerBackdropElement;
.super Landroidx/compose/ui/node/ModifierNodeElement;
.source "LayerBackdropModifier.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/compose/ui/node/ModifierNodeElement<",
        "Lcom/kyant/backdrop/backdrops/LayerBackdropNode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0017\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0008\u0010\r\u001a\u00020\u0002H\u0016J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0002H\u0016J\u000c\u0010\u0011\u001a\u00020\u000f*\u00020\u0012H\u0016J\u0013\u0010\u0013\u001a\u00020\u00062\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0096\u0002J\u0008\u0010\u0016\u001a\u00020\u0017H\u0016R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/kyant/backdrop/backdrops/LayerBackdropElement;",
        "Landroidx/compose/ui/node/ModifierNodeElement;",
        "Lcom/kyant/backdrop/backdrops/LayerBackdropNode;",
        "backdrop",
        "Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
        "drawRecordedContent",
        "",
        "<init>",
        "(Lcom/kyant/backdrop/backdrops/LayerBackdrop;Z)V",
        "getBackdrop",
        "()Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
        "getDrawRecordedContent",
        "()Z",
        "create",
        "update",
        "",
        "node",
        "inspectableProperties",
        "Landroidx/compose/ui/platform/InspectorInfo;",
        "equals",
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
.field private final backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

.field private final drawRecordedContent:Z


# direct methods
.method public constructor <init>(Lcom/kyant/backdrop/backdrops/LayerBackdrop;Z)V
    .locals 1

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0}, Landroidx/compose/ui/node/ModifierNodeElement;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    .line 24
    iput-boolean p2, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->drawRecordedContent:Z

    return-void
.end method


# virtual methods
.method public bridge synthetic create()Landroidx/compose/ui/Modifier$Node;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->create()Lcom/kyant/backdrop/backdrops/LayerBackdropNode;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/Modifier$Node;

    return-object p0
.end method

.method public create()Lcom/kyant/backdrop/backdrops/LayerBackdropNode;
    .locals 2

    .line 28
    new-instance v0, Lcom/kyant/backdrop/backdrops/LayerBackdropNode;

    iget-object v1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    iget-boolean p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->drawRecordedContent:Z

    invoke-direct {v0, v1, p0}, Lcom/kyant/backdrop/backdrops/LayerBackdropNode;-><init>(Lcom/kyant/backdrop/backdrops/LayerBackdrop;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 48
    :cond_0
    instance-of v1, p1, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 50
    :cond_1
    iget-object v1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    check-cast p1, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;

    iget-object v3, p1, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 51
    :cond_2
    iget-boolean p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->drawRecordedContent:Z

    iget-boolean p1, p1, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->drawRecordedContent:Z

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getBackdrop()Lcom/kyant/backdrop/backdrops/LayerBackdrop;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    return-object p0
.end method

.method public final getDrawRecordedContent()Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->drawRecordedContent:Z

    return p0
.end method

.method public hashCode()I
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-virtual {v0}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->drawRecordedContent:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public inspectableProperties(Landroidx/compose/ui/platform/InspectorInfo;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    const-string v0, "layerBackdrop"

    invoke-virtual {p1, v0}, Landroidx/compose/ui/platform/InspectorInfo;->setName(Ljava/lang/String;)V

    .line 42
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "backdrop"

    iget-object v2, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 43
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object p1

    iget-boolean p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->drawRecordedContent:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const-string v0, "drawRecordedContent"

    invoke-virtual {p1, v0, p0}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic update(Landroidx/compose/ui/Modifier$Node;)V
    .locals 0

    .line 22
    check-cast p1, Lcom/kyant/backdrop/backdrops/LayerBackdropNode;

    invoke-virtual {p0, p1}, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->update(Lcom/kyant/backdrop/backdrops/LayerBackdropNode;)V

    return-void
.end method

.method public update(Lcom/kyant/backdrop/backdrops/LayerBackdropNode;)V
    .locals 2

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-virtual {p1}, Lcom/kyant/backdrop/backdrops/LayerBackdropNode;->getBackdrop()Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    move-result-object v0

    iget-object v1, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 33
    invoke-virtual {p1}, Lcom/kyant/backdrop/backdrops/LayerBackdropNode;->getBackdrop()Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/kyant/backdrop/backdrops/LayerBackdrop;->setLayerCoordinates$SleepyDYYT_backdrop(Landroidx/compose/ui/layout/LayoutCoordinates;)V

    .line 34
    iget-object v0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->backdrop:Lcom/kyant/backdrop/backdrops/LayerBackdrop;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/backdrops/LayerBackdropNode;->setBackdrop(Lcom/kyant/backdrop/backdrops/LayerBackdrop;)V

    .line 36
    :cond_0
    iget-boolean p0, p0, Lcom/kyant/backdrop/backdrops/LayerBackdropElement;->drawRecordedContent:Z

    invoke-virtual {p1, p0}, Lcom/kyant/backdrop/backdrops/LayerBackdropNode;->setDrawRecordedContent(Z)V

    .line 37
    check-cast p1, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p1}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method
