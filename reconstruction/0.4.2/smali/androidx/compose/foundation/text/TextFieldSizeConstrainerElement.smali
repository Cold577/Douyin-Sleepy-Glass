.class final Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;
.super Landroidx/compose/ui/node/ModifierNodeElement;
.source "TextFieldDefaultSizeModifier.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/compose/ui/node/ModifierNodeElement<",
        "Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B/\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u0008\u0010\u000e\u001a\u00020\u0002H\u0016J\u0010\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0002H\u0016J\u0008\u0010\u0012\u001a\u00020\u0006H\u0016J\u0013\u0010\u0013\u001a\u00020\t2\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0096\u0002J\u000c\u0010\u0016\u001a\u00020\u0010*\u00020\u0017H\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;",
        "Landroidx/compose/ui/node/ModifierNodeElement;",
        "Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;",
        "textStyle",
        "Landroidx/compose/ui/text/TextStyle;",
        "minLines",
        "",
        "maxLines",
        "singleLine",
        "",
        "singleLineHeightProvider",
        "Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;",
        "<init>",
        "(Landroidx/compose/ui/text/TextStyle;IIZLandroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;)V",
        "create",
        "update",
        "",
        "node",
        "hashCode",
        "equals",
        "other",
        "",
        "inspectableProperties",
        "Landroidx/compose/ui/platform/InspectorInfo;",
        "foundation"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final maxLines:I

.field private final minLines:I

.field private final singleLine:Z

.field private final singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

.field private final textStyle:Landroidx/compose/ui/text/TextStyle;


# direct methods
.method public constructor <init>(Landroidx/compose/ui/text/TextStyle;IIZLandroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Landroidx/compose/ui/node/ModifierNodeElement;-><init>()V

    .line 82
    iput-object p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->textStyle:Landroidx/compose/ui/text/TextStyle;

    .line 83
    iput p2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->minLines:I

    .line 84
    iput p3, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->maxLines:I

    .line 85
    iput-boolean p4, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLine:Z

    .line 86
    iput-object p5, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    return-void
.end method


# virtual methods
.method public create()Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;
    .locals 6

    .line 90
    new-instance v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;

    .line 91
    iget-object v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->textStyle:Landroidx/compose/ui/text/TextStyle;

    .line 92
    iget v2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->minLines:I

    .line 93
    iget v3, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->maxLines:I

    .line 94
    iget-boolean v4, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLine:Z

    .line 95
    iget-object v5, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    .line 90
    invoke-direct/range {v0 .. v5}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;-><init>(Landroidx/compose/ui/text/TextStyle;IIZLandroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;)V

    return-object v0
.end method

.method public bridge synthetic create()Landroidx/compose/ui/Modifier$Node;
    .locals 0

    .line 81
    invoke-virtual {p0}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->create()Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/Modifier$Node;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 113
    :cond_0
    instance-of v1, p1, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 114
    :cond_1
    iget-object v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->textStyle:Landroidx/compose/ui/text/TextStyle;

    check-cast p1, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;

    iget-object v3, p1, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->textStyle:Landroidx/compose/ui/text/TextStyle;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    .line 115
    :cond_2
    iget v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->minLines:I

    iget v3, p1, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->minLines:I

    if-eq v1, v3, :cond_3

    return v2

    .line 116
    :cond_3
    iget v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->maxLines:I

    iget v3, p1, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->maxLines:I

    if-eq v1, v3, :cond_4

    return v2

    .line 117
    :cond_4
    iget-boolean v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLine:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLine:Z

    if-eq v1, v3, :cond_5

    return v2

    .line 118
    :cond_5
    iget-object p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    iget-object p1, p1, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 103
    iget-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->textStyle:Landroidx/compose/ui/text/TextStyle;

    invoke-virtual {v0}, Landroidx/compose/ui/text/TextStyle;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 104
    iget v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->minLines:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 105
    iget v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->maxLines:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 106
    iget-boolean v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLine:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 107
    iget-object p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public inspectableProperties(Landroidx/compose/ui/platform/InspectorInfo;)V
    .locals 3

    .line 123
    const-string v0, "combinedTextFieldSize"

    invoke-virtual {p1, v0}, Landroidx/compose/ui/platform/InspectorInfo;->setName(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    iget v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->minLines:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "minLines"

    invoke-virtual {v0, v2, v1}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 125
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    iget v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->maxLines:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "maxLines"

    invoke-virtual {v0, v2, v1}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 126
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLine:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string/jumbo v2, "singleLine"

    invoke-virtual {v0, v2, v1}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 127
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object v0

    const-string/jumbo v1, "textStyle"

    iget-object v2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->textStyle:Landroidx/compose/ui/text/TextStyle;

    invoke-virtual {v0, v1, v2}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    .line 128
    invoke-virtual {p1}, Landroidx/compose/ui/platform/InspectorInfo;->getProperties()Landroidx/compose/ui/platform/ValueElementSequence;

    move-result-object p1

    const-string/jumbo v0, "textLayoutState"

    iget-object p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    invoke-virtual {p1, v0, p0}, Landroidx/compose/ui/platform/ValueElementSequence;->set(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public update(Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;)V
    .locals 6

    .line 99
    iget-object v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->textStyle:Landroidx/compose/ui/text/TextStyle;

    iget v2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->minLines:I

    iget v3, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->maxLines:I

    iget-boolean v4, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLine:Z

    iget-object v5, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->update(Landroidx/compose/ui/text/TextStyle;IIZLandroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;)V

    return-void
.end method

.method public bridge synthetic update(Landroidx/compose/ui/Modifier$Node;)V
    .locals 0

    .line 81
    check-cast p1, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerElement;->update(Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;)V

    return-void
.end method
