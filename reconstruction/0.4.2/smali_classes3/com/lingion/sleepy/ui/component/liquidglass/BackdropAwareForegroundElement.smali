.class final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;
.super Landroidx/compose/ui/node/ModifierNodeElement;
.source "BackdropAwareForeground.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/compose/ui/node/ModifierNodeElement<",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B%\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u0008\u0010\u0012\u001a\u00020\u0002H\u0016J\u0010\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0002H\u0016J\u000c\u0010\u0016\u001a\u00020\u0014*\u00020\u0017H\u0016J\t\u0010\u0018\u001a\u00020\u0004H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0006H\u00c6\u0003J\u000f\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u00c6\u0003J-\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u000e\u0008\u0002\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u00c6\u0001J\u0014\u0010\u001c\u001a\u00020\u001d2\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u001fH\u00d6\u0083\u0004J\n\u0010 \u001a\u00020!H\u00d6\u0081\u0004J\n\u0010\"\u001a\u00020#H\u00d6\u0081\u0004R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0017\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006$"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;",
        "Landroidx/compose/ui/node/ModifierNodeElement;",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;",
        "backdrop",
        "Lcom/kyant/backdrop/Backdrop;",
        "response",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
        "sampleBoundsPx",
        "Lkotlin/Function0;",
        "Landroidx/compose/ui/geometry/Rect;",
        "<init>",
        "(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)V",
        "getBackdrop",
        "()Lcom/kyant/backdrop/Backdrop;",
        "getResponse",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
        "getSampleBoundsPx",
        "()Lkotlin/jvm/functions/Function0;",
        "create",
        "update",
        "",
        "node",
        "inspectableProperties",
        "Landroidx/compose/ui/platform/InspectorInfo;",
        "component1",
        "component2",
        "component3",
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
.field private final backdrop:Lcom/kyant/backdrop/Backdrop;

.field private final response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

.field private final sampleBoundsPx:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/Backdrop;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)V"
        }
    .end annotation

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "response"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sampleBoundsPx"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 104
    invoke-direct {p0}, Landroidx/compose/ui/node/ModifierNodeElement;-><init>()V

    .line 105
    iput-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    .line 106
    iput-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    .line 107
    iput-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->copy(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/kyant/backdrop/Backdrop;
    .locals 0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    return-object p0
.end method

.method public final component2()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;
    .locals 0

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    return-object p0
.end method

.method public final component3()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public final copy(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/Backdrop;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)",
            "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;"
        }
    .end annotation

    const-string p0, "backdrop"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "response"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sampleBoundsPx"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;

    invoke-direct {p0, p1, p2, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;-><init>(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)V

    return-object p0
.end method

.method public bridge synthetic create()Landroidx/compose/ui/Modifier$Node;
    .locals 0

    .line 104
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->create()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/Modifier$Node;

    return-object p0
.end method

.method public create()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;
    .locals 3

    .line 109
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    invoke-direct {v0, v1, v2, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;-><init>(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;Lkotlin/jvm/functions/Function0;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    iget-object v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    iget-object v3, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    iget-object p1, p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getBackdrop()Lcom/kyant/backdrop/Backdrop;
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    return-object p0
.end method

.method public final getResponse()Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    return-object p0
.end method

.method public final getSampleBoundsPx()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation

    .line 107
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public inspectableProperties(Landroidx/compose/ui/platform/InspectorInfo;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    const-string v0, "backdropAwareForeground"

    invoke-virtual {p1, v0}, Landroidx/compose/ui/platform/InspectorInfo;->setName(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string v1, "backdrop"

    iget-object v2, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 121
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object p1

    const-string v0, "response"

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-virtual {p1, v0, p0}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    iget-object v1, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "BackdropAwareForegroundElement(backdrop="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", response="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sampleBoundsPx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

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

    .line 104
    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;

    invoke-virtual {p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->update(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;)V

    return-void
.end method

.method public update(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;)V
    .locals 1

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->backdrop:Lcom/kyant/backdrop/Backdrop;

    invoke-virtual {p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->setBackdrop(Lcom/kyant/backdrop/Backdrop;)V

    .line 113
    iget-object v0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->response:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;

    invoke-virtual {p1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->setResponse(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropForegroundResponse;)V

    .line 114
    iget-object p0, p0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundElement;->sampleBoundsPx:Lkotlin/jvm/functions/Function0;

    invoke-virtual {p1, p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropAwareForegroundNode;->setSampleBoundsPx(Lkotlin/jvm/functions/Function0;)V

    .line 115
    check-cast p1, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p1}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method
