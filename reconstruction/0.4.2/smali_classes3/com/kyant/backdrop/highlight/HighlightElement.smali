.class public final Lcom/kyant/backdrop/highlight/HighlightElement;
.super Landroidx/compose/ui/node/ModifierNodeElement;
.source "HighlightModifier.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/compose/ui/node/ModifierNodeElement<",
        "Lcom/kyant/backdrop/highlight/HighlightNode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u001f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u000e\u0010\u0005\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00070\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0008\u0010\u000e\u001a\u00020\u0002H\u0016J\u0010\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0002H\u0016J\u000c\u0010\u0012\u001a\u00020\u0010*\u00020\u0013H\u0016J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0096\u0002J\u0008\u0010\u0018\u001a\u00020\u0019H\u0016R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0019\u0010\u0005\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00ca\u0001\u000c\u0008\u001b\u0012\u0008\u0008\u001c\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/kyant/backdrop/highlight/HighlightElement;",
        "Landroidx/compose/ui/node/ModifierNodeElement;",
        "Lcom/kyant/backdrop/highlight/HighlightNode;",
        "shapeProvider",
        "Lcom/kyant/backdrop/internal/ShapeProvider;",
        "highlight",
        "Lkotlin/Function0;",
        "Lcom/kyant/backdrop/highlight/Highlight;",
        "<init>",
        "(Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function0;)V",
        "getShapeProvider",
        "()Lcom/kyant/backdrop/internal/ShapeProvider;",
        "getHighlight",
        "()Lkotlin/jvm/functions/Function0;",
        "create",
        "update",
        "",
        "node",
        "inspectableProperties",
        "Landroidx/compose/ui/platform/InspectorInfo;",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "SleepyDYYT:backdrop",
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


# instance fields
.field private final highlight:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/kyant/backdrop/highlight/Highlight;",
            ">;"
        }
    .end annotation
.end field

.field private final shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kyant/backdrop/internal/ShapeProvider;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/kyant/backdrop/highlight/Highlight;",
            ">;)V"
        }
    .end annotation

    const-string v0, "shapeProvider"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "highlight"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-direct {p0}, Landroidx/compose/ui/node/ModifierNodeElement;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    .line 32
    iput-object p2, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->highlight:Lkotlin/jvm/functions/Function0;

    return-void
.end method


# virtual methods
.method public bridge synthetic create()Landroidx/compose/ui/Modifier$Node;
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/kyant/backdrop/highlight/HighlightElement;->create()Lcom/kyant/backdrop/highlight/HighlightNode;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/Modifier$Node;

    return-object p0
.end method

.method public create()Lcom/kyant/backdrop/highlight/HighlightNode;
    .locals 2

    .line 36
    new-instance v0, Lcom/kyant/backdrop/highlight/HighlightNode;

    iget-object v1, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    iget-object p0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->highlight:Lkotlin/jvm/functions/Function0;

    invoke-direct {v0, v1, p0}, Lcom/kyant/backdrop/highlight/HighlightNode;-><init>(Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function0;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 53
    :cond_0
    instance-of v1, p1, Lcom/kyant/backdrop/highlight/HighlightElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 55
    :cond_1
    iget-object v1, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    check-cast p1, Lcom/kyant/backdrop/highlight/HighlightElement;

    iget-object v3, p1, Lcom/kyant/backdrop/highlight/HighlightElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 56
    :cond_2
    iget-object p0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->highlight:Lkotlin/jvm/functions/Function0;

    iget-object p1, p1, Lcom/kyant/backdrop/highlight/HighlightElement;->highlight:Lkotlin/jvm/functions/Function0;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getHighlight()Lkotlin/jvm/functions/Function0;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/kyant/backdrop/highlight/Highlight;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object p0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->highlight:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public final getShapeProvider()Lcom/kyant/backdrop/internal/ShapeProvider;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-virtual {v0}, Lcom/kyant/backdrop/internal/ShapeProvider;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 63
    iget-object p0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->highlight:Lkotlin/jvm/functions/Function0;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public inspectableProperties(Landroidx/compose/ui/platform/InspectorInfo;)V
    .locals 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    const-string v0, "highlight"

    invoke-virtual {p1, v0}, Landroidx/compose/ui/platform/InspectorInfo;->setName(Ljava/lang/String;)V

    .line 47
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v1

    const-string v2, "shapeProvider"

    iget-object v3, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-virtual {v1, v2, v3}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 48
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object p1

    iget-object p0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->highlight:Lkotlin/jvm/functions/Function0;

    invoke-virtual {p1, v0, p0}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic update(Landroidx/compose/ui/Modifier$Node;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/kyant/backdrop/highlight/HighlightNode;

    invoke-virtual {p0, p1}, Lcom/kyant/backdrop/highlight/HighlightElement;->update(Lcom/kyant/backdrop/highlight/HighlightNode;)V

    return-void
.end method

.method public update(Lcom/kyant/backdrop/highlight/HighlightNode;)V
    .locals 1

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget-object v0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->shapeProvider:Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-virtual {p1, v0}, Lcom/kyant/backdrop/highlight/HighlightNode;->setShapeProvider(Lcom/kyant/backdrop/internal/ShapeProvider;)V

    .line 41
    iget-object p0, p0, Lcom/kyant/backdrop/highlight/HighlightElement;->highlight:Lkotlin/jvm/functions/Function0;

    invoke-virtual {p1, p0}, Lcom/kyant/backdrop/highlight/HighlightNode;->setHighlight(Lkotlin/jvm/functions/Function0;)V

    .line 42
    check-cast p1, Landroidx/compose/ui/node/DrawModifierNode;

    invoke-static {p1}, Landroidx/compose/ui/node/DrawModifierNodeKt;->invalidateDraw(Landroidx/compose/ui/node/DrawModifierNode;)V

    return-void
.end method
