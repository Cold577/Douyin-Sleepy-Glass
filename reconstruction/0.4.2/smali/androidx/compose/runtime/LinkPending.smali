.class final Landroidx/compose/runtime/LinkPending;
.super Ljava/lang/Object;
.source "LinkComposer.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLinkComposer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LinkComposer.kt\nandroidx/compose/runtime/LinkPending\n+ 2 Preconditions.kt\nandroidx/compose/runtime/PreconditionsKt\n+ 3 KeyInfo.kt\nandroidx/compose/runtime/composer/linkbuffer/KeyInfo\n+ 4 IntObjectMap.kt\nandroidx/collection/IntObjectMap\n+ 5 ScatterMap.kt\nandroidx/collection/ScatterMapKt\n*L\n1#1,3248:1\n34#2,4:3249\n40#3:3253\n40#3:3350\n40#3:3375\n40#3:3376\n40#3:3377\n397#4,3:3254\n354#4,6:3257\n364#4,3:3264\n367#4,9:3268\n400#4:3277\n397#4,3:3278\n354#4,6:3281\n364#4,3:3288\n367#4,9:3292\n400#4:3301\n397#4,3:3302\n354#4,6:3305\n364#4,3:3312\n367#4,9:3316\n400#4:3325\n397#4,3:3326\n354#4,6:3329\n364#4,3:3336\n367#4,9:3340\n400#4:3349\n397#4,3:3351\n354#4,6:3354\n364#4,3:3361\n367#4,9:3365\n400#4:3374\n1399#5:3263\n1270#5:3267\n1399#5:3287\n1270#5:3291\n1399#5:3311\n1270#5:3315\n1399#5:3335\n1270#5:3339\n1399#5:3360\n1270#5:3364\n*S KotlinDebug\n*F\n+ 1 LinkComposer.kt\nandroidx/compose/runtime/LinkPending\n*L\n151#1:3249,4\n160#1:3253\n244#1:3350\n267#1:3375\n270#1:3376\n274#1:3377\n212#1:3254,3\n212#1:3257,6\n212#1:3264,3\n212#1:3268,9\n212#1:3277\n218#1:3278,3\n218#1:3281,6\n218#1:3288,3\n218#1:3292,9\n218#1:3301\n228#1:3302,3\n228#1:3305,6\n228#1:3312,3\n228#1:3316,9\n228#1:3325\n234#1:3326,3\n234#1:3329,6\n234#1:3336,3\n234#1:3340,9\n234#1:3349\n254#1:3351,3\n254#1:3354,6\n254#1:3361,3\n254#1:3365,9\n254#1:3374\n212#1:3263\n212#1:3267\n218#1:3287\n218#1:3291\n228#1:3311\n228#1:3315\n234#1:3335\n234#1:3339\n254#1:3360\n254#1:3364\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0002\u0018\u00002\u00020\u0001B\u001d\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u001a\u0010\u001d\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u001e\u001a\u00020\u00062\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u0001J\u000e\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020\u0004J\n\u0010&\u001a\u00060\'j\u0002`(J\u000e\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0006J\u0016\u0010,\u001a\u00020*2\u0006\u0010-\u001a\u00020\u00062\u0006\u0010.\u001a\u00020\u0006J\u001e\u0010/\u001a\u00020*2\u0006\u0010-\u001a\u00020\u00062\u0006\u0010.\u001a\u00020\u00062\u0006\u00100\u001a\u00020\u0006J\u0016\u00101\u001a\u00020*2\u0006\u0010\"\u001a\u00020\u00042\u0006\u00102\u001a\u00020\u0006J\u001a\u00103\u001a\u00020!2\n\u00104\u001a\u00060\u0006j\u0002`52\u0006\u00106\u001a\u00020\u0006J\u000e\u00107\u001a\u00020\u00062\u0006\u0010\"\u001a\u00020\u0004J\u000e\u00108\u001a\u00020\u00062\u0006\u0010\"\u001a\u00020\u0004J\u000e\u00109\u001a\u00020\u00062\u0006\u0010\"\u001a\u00020\u0004R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000c\"\u0004\u0008\u000f\u0010\u0010R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\'\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00040\u00188FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001b\u0010\u001c\u001a\u0004\u0008\u0019\u0010\u001aR\u0017\u0010#\u001a\u0008\u0012\u0004\u0012\u00020\u00040$8F\u00a2\u0006\u0006\u001a\u0004\u0008%\u0010\n\u00a8\u0006:"
    }
    d2 = {
        "Landroidx/compose/runtime/LinkPending;",
        "",
        "keyInfos",
        "",
        "Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;",
        "startIndex",
        "",
        "<init>",
        "(Ljava/util/List;I)V",
        "getKeyInfos",
        "()Ljava/util/List;",
        "getStartIndex",
        "()I",
        "groupIndex",
        "getGroupIndex",
        "setGroupIndex",
        "(I)V",
        "placedGroups",
        "Landroidx/compose/runtime/composer/gapbuffer/BitVector;",
        "usedKeys",
        "groupInfos",
        "Landroidx/collection/MutableIntObjectMap;",
        "Landroidx/compose/runtime/composer/GroupInfo;",
        "keyMap",
        "Landroidx/compose/runtime/collection/MultiValueMap;",
        "getKeyMap-fVlnmYg",
        "()Landroidx/collection/MutableScatterMap;",
        "keyMap$delegate",
        "Lkotlin/Lazy;",
        "getNext",
        "key",
        "dataKey",
        "recordUsed",
        "",
        "keyInfo",
        "used",
        "",
        "getUsed",
        "groupHandleOfNextUnmovedGroup",
        "",
        "Landroidx/compose/runtime/composer/linkbuffer/GroupHandle;",
        "markGroupLocationReconciled",
        "",
        "index",
        "registerMoveSlot",
        "from",
        "to",
        "registerMoveNode",
        "count",
        "registerInsert",
        "insertIndex",
        "updateNodeCount",
        "group",
        "Landroidx/compose/runtime/composer/linkbuffer/GroupAddress;",
        "newCount",
        "slotPositionOf",
        "nodePositionOf",
        "updatedNodeCountOf",
        "runtime"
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
.field private groupIndex:I

.field private final groupInfos:Landroidx/collection/MutableIntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableIntObjectMap<",
            "Landroidx/compose/runtime/composer/GroupInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final keyInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final keyMap$delegate:Lkotlin/Lazy;

.field private final placedGroups:Landroidx/compose/runtime/composer/gapbuffer/BitVector;

.field private final startIndex:I

.field private final usedKeys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;",
            ">;I)V"
        }
    .end annotation

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/runtime/LinkPending;->keyInfos:Ljava/util/List;

    iput p2, p0, Landroidx/compose/runtime/LinkPending;->startIndex:I

    .line 148
    new-instance p1, Landroidx/compose/runtime/composer/gapbuffer/BitVector;

    invoke-direct {p1}, Landroidx/compose/runtime/composer/gapbuffer/BitVector;-><init>()V

    iput-object p1, p0, Landroidx/compose/runtime/LinkPending;->placedGroups:Landroidx/compose/runtime/composer/gapbuffer/BitVector;

    const/4 p1, 0x1

    const/4 v0, 0x0

    if-ltz p2, :cond_0

    move p2, p1

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    if-nez p2, :cond_1

    .line 151
    const-string p2, "Invalid start index"

    .line 3250
    invoke-static {p2}, Landroidx/compose/runtime/PreconditionsKt;->throwIllegalArgumentException(Ljava/lang/String;)V

    .line 154
    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/List;

    iput-object p2, p0, Landroidx/compose/runtime/LinkPending;->usedKeys:Ljava/util/List;

    .line 155
    move-object p2, p0

    check-cast p2, Landroidx/compose/runtime/LinkPending;

    .line 157
    new-instance p2, Landroidx/collection/MutableIntObjectMap;

    const/4 v1, 0x0

    invoke-direct {p2, v0, p1, v1}, Landroidx/collection/MutableIntObjectMap;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 158
    iget-object p1, p0, Landroidx/compose/runtime/LinkPending;->keyInfos:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    move v1, v0

    :goto_1
    if-ge v0, p1, :cond_2

    .line 159
    iget-object v2, p0, Landroidx/compose/runtime/LinkPending;->keyInfos:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;

    .line 3253
    invoke-virtual {v2}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getHandle()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroidx/compose/runtime/composer/linkbuffer/GroupHandleKt;->getGroup(J)I

    move-result v3

    .line 160
    new-instance v4, Landroidx/compose/runtime/composer/GroupInfo;

    invoke-virtual {v2}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getNodes()I

    move-result v5

    invoke-direct {v4, v0, v1, v5}, Landroidx/compose/runtime/composer/GroupInfo;-><init>(III)V

    invoke-virtual {p2, v3, v4}, Landroidx/collection/MutableIntObjectMap;->set(ILjava/lang/Object;)V

    .line 161
    invoke-virtual {v2}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getNodes()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 155
    :cond_2
    iput-object p2, p0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    .line 170
    new-instance p1, Landroidx/compose/runtime/LinkPending$keyMap$2;

    invoke-direct {p1, p0}, Landroidx/compose/runtime/LinkPending$keyMap$2;-><init>(Landroidx/compose/runtime/LinkPending;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Landroidx/compose/runtime/LinkPending;->keyMap$delegate:Lkotlin/Lazy;

    return-void
.end method


# virtual methods
.method public final getGroupIndex()I
    .locals 0

    .line 139
    iget p0, p0, Landroidx/compose/runtime/LinkPending;->groupIndex:I

    return p0
.end method

.method public final getKeyInfos()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;",
            ">;"
        }
    .end annotation

    .line 138
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->keyInfos:Ljava/util/List;

    return-object p0
.end method

.method public final getKeyMap-fVlnmYg()Landroidx/collection/MutableScatterMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/MutableScatterMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 170
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->keyMap$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/collection/MultiValueMap;

    invoke-virtual {p0}, Landroidx/compose/runtime/collection/MultiValueMap;->unbox-impl()Landroidx/collection/MutableScatterMap;

    move-result-object p0

    return-object p0
.end method

.method public final getNext(ILjava/lang/Object;)Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;
    .locals 1

    if-eqz p2, :cond_0

    .line 181
    new-instance v0, Landroidx/compose/runtime/JoinedKey;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Landroidx/compose/runtime/JoinedKey;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 182
    :goto_0
    invoke-virtual {p0}, Landroidx/compose/runtime/LinkPending;->getKeyMap-fVlnmYg()Landroidx/collection/MutableScatterMap;

    move-result-object p0

    invoke-static {p0, v0}, Landroidx/compose/runtime/collection/MultiValueMap;->removeFirst-impl(Landroidx/collection/MutableScatterMap;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;

    return-object p0
.end method

.method public final getStartIndex()I
    .locals 0

    .line 138
    iget p0, p0, Landroidx/compose/runtime/LinkPending;->startIndex:I

    return p0
.end method

.method public final getUsed()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;",
            ">;"
        }
    .end annotation

    .line 189
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->usedKeys:Ljava/util/List;

    return-object p0
.end method

.method public final groupHandleOfNextUnmovedGroup()J
    .locals 2

    .line 197
    iget-object v0, p0, Landroidx/compose/runtime/LinkPending;->keyInfos:Ljava/util/List;

    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->placedGroups:Landroidx/compose/runtime/composer/gapbuffer/BitVector;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroidx/compose/runtime/composer/gapbuffer/BitVector;->nextClear(I)I

    move-result p0

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;

    invoke-virtual {p0}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getHandle()J

    move-result-wide v0

    return-wide v0
.end method

.method public final markGroupLocationReconciled(I)V
    .locals 1

    .line 205
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->placedGroups:Landroidx/compose/runtime/composer/gapbuffer/BitVector;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroidx/compose/runtime/composer/gapbuffer/BitVector;->set(IZ)V

    return-void
.end method

.method public final nodePositionOf(Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;)I
    .locals 2

    .line 270
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    .line 3376
    invoke-virtual {p1}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getHandle()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/runtime/composer/linkbuffer/GroupHandleKt;->getGroup(J)I

    move-result p1

    .line 270
    invoke-virtual {p0, p1}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/composer/GroupInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/runtime/composer/GroupInfo;->getNodeIndex()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public final recordUsed(Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;)Z
    .locals 0

    .line 186
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->usedKeys:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final registerInsert(Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;I)V
    .locals 3

    .line 244
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    .line 3350
    invoke-virtual {p1}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getHandle()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/runtime/composer/linkbuffer/GroupHandleKt;->getGroup(J)I

    move-result p1

    .line 244
    new-instance v0, Landroidx/compose/runtime/composer/GroupInfo;

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, v2}, Landroidx/compose/runtime/composer/GroupInfo;-><init>(III)V

    invoke-virtual {p0, p1, v0}, Landroidx/collection/MutableIntObjectMap;->set(ILjava/lang/Object;)V

    return-void
.end method

.method public final registerMoveNode(III)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v7, 0x7

    const-wide v8, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/4 v10, 0x0

    const/16 v11, 0x8

    if-le v1, v2, :cond_5

    .line 228
    iget-object v0, v0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    check-cast v0, Landroidx/collection/IntObjectMap;

    .line 3302
    iget-object v12, v0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 3305
    iget-object v0, v0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 3306
    array-length v13, v0

    add-int/lit8 v13, v13, -0x2

    if-ltz v13, :cond_a

    move v14, v10

    const-wide/16 v15, 0x80

    .line 3309
    :goto_0
    aget-wide v3, v0, v14

    const-wide/16 v17, 0xff

    not-long v5, v3

    shl-long/2addr v5, v7

    and-long/2addr v5, v3

    and-long/2addr v5, v8

    cmp-long v5, v5, v8

    if-eqz v5, :cond_4

    sub-int v5, v14, v13

    not-int v5, v5

    ushr-int/lit8 v5, v5, 0x1f

    rsub-int/lit8 v5, v5, 0x8

    move v6, v10

    :goto_1
    if-ge v6, v5, :cond_3

    and-long v19, v3, v17

    cmp-long v19, v19, v15

    if-gez v19, :cond_1

    shl-int/lit8 v19, v14, 0x3

    add-int v19, v19, v6

    .line 3304
    aget-object v19, v12, v19

    move/from16 v20, v7

    move-object/from16 v7, v19

    check-cast v7, Landroidx/compose/runtime/composer/GroupInfo;

    move-wide/from16 v21, v8

    .line 229
    invoke-virtual {v7}, Landroidx/compose/runtime/composer/GroupInfo;->getNodeIndex()I

    move-result v8

    if-gt v1, v8, :cond_0

    add-int v9, v1, p3

    if-ge v8, v9, :cond_0

    sub-int/2addr v8, v1

    add-int/2addr v8, v2

    .line 230
    invoke-virtual {v7, v8}, Landroidx/compose/runtime/composer/GroupInfo;->setNodeIndex(I)V

    goto :goto_2

    :cond_0
    if-gt v2, v8, :cond_2

    if-ge v8, v1, :cond_2

    add-int v8, v8, p3

    .line 231
    invoke-virtual {v7, v8}, Landroidx/compose/runtime/composer/GroupInfo;->setNodeIndex(I)V

    goto :goto_2

    :cond_1
    move/from16 v20, v7

    move-wide/from16 v21, v8

    :cond_2
    :goto_2
    shr-long/2addr v3, v11

    add-int/lit8 v6, v6, 0x1

    move/from16 v7, v20

    move-wide/from16 v8, v21

    goto :goto_1

    :cond_3
    move/from16 v20, v7

    move-wide/from16 v21, v8

    if-ne v5, v11, :cond_a

    goto :goto_3

    :cond_4
    move/from16 v20, v7

    move-wide/from16 v21, v8

    :goto_3
    if-eq v14, v13, :cond_a

    add-int/lit8 v14, v14, 0x1

    move/from16 v7, v20

    move-wide/from16 v8, v21

    goto :goto_0

    :cond_5
    move/from16 v20, v7

    move-wide/from16 v21, v8

    const-wide/16 v15, 0x80

    const-wide/16 v17, 0xff

    if-le v2, v1, :cond_a

    .line 234
    iget-object v0, v0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    check-cast v0, Landroidx/collection/IntObjectMap;

    .line 3326
    iget-object v3, v0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 3329
    iget-object v0, v0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 3330
    array-length v4, v0

    add-int/lit8 v4, v4, -0x2

    if-ltz v4, :cond_a

    move v5, v10

    .line 3333
    :goto_4
    aget-wide v6, v0, v5

    not-long v8, v6

    shl-long v8, v8, v20

    and-long/2addr v8, v6

    and-long v8, v8, v21

    cmp-long v8, v8, v21

    if-eqz v8, :cond_9

    sub-int v8, v5, v4

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    rsub-int/lit8 v8, v8, 0x8

    move v9, v10

    :goto_5
    if-ge v9, v8, :cond_8

    and-long v12, v6, v17

    cmp-long v12, v12, v15

    if-gez v12, :cond_7

    shl-int/lit8 v12, v5, 0x3

    add-int/2addr v12, v9

    .line 3328
    aget-object v12, v3, v12

    check-cast v12, Landroidx/compose/runtime/composer/GroupInfo;

    .line 235
    invoke-virtual {v12}, Landroidx/compose/runtime/composer/GroupInfo;->getNodeIndex()I

    move-result v13

    if-gt v1, v13, :cond_6

    add-int v14, v1, p3

    if-ge v13, v14, :cond_6

    sub-int/2addr v13, v1

    add-int/2addr v13, v2

    .line 236
    invoke-virtual {v12, v13}, Landroidx/compose/runtime/composer/GroupInfo;->setNodeIndex(I)V

    goto :goto_6

    :cond_6
    add-int/lit8 v14, v1, 0x1

    if-gt v14, v13, :cond_7

    if-ge v13, v2, :cond_7

    sub-int v13, v13, p3

    .line 237
    invoke-virtual {v12, v13}, Landroidx/compose/runtime/composer/GroupInfo;->setNodeIndex(I)V

    :cond_7
    :goto_6
    shr-long/2addr v6, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_8
    if-ne v8, v11, :cond_a

    :cond_9
    if-eq v5, v4, :cond_a

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_a
    return-void
.end method

.method public final registerMoveSlot(II)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v7, 0x7

    const-wide v8, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/4 v10, 0x0

    const/16 v11, 0x8

    if-le v1, v2, :cond_5

    .line 212
    iget-object v0, v0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    check-cast v0, Landroidx/collection/IntObjectMap;

    .line 3254
    iget-object v12, v0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 3257
    iget-object v0, v0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 3258
    array-length v13, v0

    add-int/lit8 v13, v13, -0x2

    if-ltz v13, :cond_a

    move v14, v10

    const-wide/16 v15, 0x80

    .line 3261
    :goto_0
    aget-wide v3, v0, v14

    const-wide/16 v17, 0xff

    not-long v5, v3

    shl-long/2addr v5, v7

    and-long/2addr v5, v3

    and-long/2addr v5, v8

    cmp-long v5, v5, v8

    if-eqz v5, :cond_4

    sub-int v5, v14, v13

    not-int v5, v5

    ushr-int/lit8 v5, v5, 0x1f

    rsub-int/lit8 v5, v5, 0x8

    move v6, v10

    :goto_1
    if-ge v6, v5, :cond_3

    and-long v19, v3, v17

    cmp-long v19, v19, v15

    if-gez v19, :cond_1

    shl-int/lit8 v19, v14, 0x3

    add-int v19, v19, v6

    .line 3256
    aget-object v19, v12, v19

    move/from16 v20, v7

    move-object/from16 v7, v19

    check-cast v7, Landroidx/compose/runtime/composer/GroupInfo;

    move-wide/from16 v21, v8

    .line 213
    invoke-virtual {v7}, Landroidx/compose/runtime/composer/GroupInfo;->getSlotIndex()I

    move-result v8

    if-ne v8, v1, :cond_0

    .line 214
    invoke-virtual {v7, v2}, Landroidx/compose/runtime/composer/GroupInfo;->setSlotIndex(I)V

    goto :goto_2

    :cond_0
    if-gt v2, v8, :cond_2

    if-ge v8, v1, :cond_2

    add-int/lit8 v8, v8, 0x1

    .line 215
    invoke-virtual {v7, v8}, Landroidx/compose/runtime/composer/GroupInfo;->setSlotIndex(I)V

    goto :goto_2

    :cond_1
    move/from16 v20, v7

    move-wide/from16 v21, v8

    :cond_2
    :goto_2
    shr-long/2addr v3, v11

    add-int/lit8 v6, v6, 0x1

    move/from16 v7, v20

    move-wide/from16 v8, v21

    goto :goto_1

    :cond_3
    move/from16 v20, v7

    move-wide/from16 v21, v8

    if-ne v5, v11, :cond_a

    goto :goto_3

    :cond_4
    move/from16 v20, v7

    move-wide/from16 v21, v8

    :goto_3
    if-eq v14, v13, :cond_a

    add-int/lit8 v14, v14, 0x1

    move/from16 v7, v20

    move-wide/from16 v8, v21

    goto :goto_0

    :cond_5
    move/from16 v20, v7

    move-wide/from16 v21, v8

    const-wide/16 v15, 0x80

    const-wide/16 v17, 0xff

    if-le v2, v1, :cond_a

    .line 218
    iget-object v0, v0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    check-cast v0, Landroidx/collection/IntObjectMap;

    .line 3278
    iget-object v3, v0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 3281
    iget-object v0, v0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 3282
    array-length v4, v0

    add-int/lit8 v4, v4, -0x2

    if-ltz v4, :cond_a

    move v5, v10

    .line 3285
    :goto_4
    aget-wide v6, v0, v5

    not-long v8, v6

    shl-long v8, v8, v20

    and-long/2addr v8, v6

    and-long v8, v8, v21

    cmp-long v8, v8, v21

    if-eqz v8, :cond_9

    sub-int v8, v5, v4

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    rsub-int/lit8 v8, v8, 0x8

    move v9, v10

    :goto_5
    if-ge v9, v8, :cond_8

    and-long v12, v6, v17

    cmp-long v12, v12, v15

    if-gez v12, :cond_7

    shl-int/lit8 v12, v5, 0x3

    add-int/2addr v12, v9

    .line 3280
    aget-object v12, v3, v12

    check-cast v12, Landroidx/compose/runtime/composer/GroupInfo;

    .line 219
    invoke-virtual {v12}, Landroidx/compose/runtime/composer/GroupInfo;->getSlotIndex()I

    move-result v13

    if-ne v13, v1, :cond_6

    .line 220
    invoke-virtual {v12, v2}, Landroidx/compose/runtime/composer/GroupInfo;->setSlotIndex(I)V

    goto :goto_6

    :cond_6
    add-int/lit8 v14, v1, 0x1

    if-gt v14, v13, :cond_7

    if-ge v13, v2, :cond_7

    add-int/lit8 v13, v13, -0x1

    .line 221
    invoke-virtual {v12, v13}, Landroidx/compose/runtime/composer/GroupInfo;->setSlotIndex(I)V

    :cond_7
    :goto_6
    shr-long/2addr v6, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_8
    if-ne v8, v11, :cond_a

    :cond_9
    if-eq v5, v4, :cond_a

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_a
    return-void
.end method

.method public final setGroupIndex(I)V
    .locals 0

    .line 139
    iput p1, p0, Landroidx/compose/runtime/LinkPending;->groupIndex:I

    return-void
.end method

.method public final slotPositionOf(Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;)I
    .locals 2

    .line 267
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    .line 3375
    invoke-virtual {p1}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getHandle()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/runtime/composer/linkbuffer/GroupHandleKt;->getGroup(J)I

    move-result p1

    .line 267
    invoke-virtual {p0, p1}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/composer/GroupInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/runtime/composer/GroupInfo;->getSlotIndex()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public final updateNodeCount(II)Z
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 248
    iget-object v2, v0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    move/from16 v3, p1

    invoke-virtual {v2, v3}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/runtime/composer/GroupInfo;

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    .line 250
    invoke-virtual {v2}, Landroidx/compose/runtime/composer/GroupInfo;->getNodeIndex()I

    move-result v4

    .line 251
    invoke-virtual {v2}, Landroidx/compose/runtime/composer/GroupInfo;->getNodeCount()I

    move-result v5

    sub-int v5, v1, v5

    .line 252
    invoke-virtual {v2, v1}, Landroidx/compose/runtime/composer/GroupInfo;->setNodeCount(I)V

    if-eqz v5, :cond_3

    .line 254
    iget-object v0, v0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    check-cast v0, Landroidx/collection/IntObjectMap;

    .line 3351
    iget-object v1, v0, Landroidx/collection/IntObjectMap;->values:[Ljava/lang/Object;

    .line 3354
    iget-object v0, v0, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 3355
    array-length v6, v0

    add-int/lit8 v6, v6, -0x2

    if-ltz v6, :cond_3

    move v7, v3

    .line 3358
    :goto_0
    aget-wide v8, v0, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_2

    sub-int v10, v7, v6

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v3

    :goto_1
    if-ge v12, v10, :cond_1

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_0

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    .line 3353
    aget-object v13, v1, v13

    check-cast v13, Landroidx/compose/runtime/composer/GroupInfo;

    .line 255
    invoke-virtual {v13}, Landroidx/compose/runtime/composer/GroupInfo;->getNodeIndex()I

    move-result v14

    if-lt v14, v4, :cond_0

    invoke-static {v13, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_0

    .line 256
    invoke-virtual {v13}, Landroidx/compose/runtime/composer/GroupInfo;->getNodeIndex()I

    move-result v14

    add-int/2addr v14, v5

    if-ltz v14, :cond_0

    .line 257
    invoke-virtual {v13, v14}, Landroidx/compose/runtime/composer/GroupInfo;->setNodeIndex(I)V

    :cond_0
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    if-ne v10, v11, :cond_3

    :cond_2
    if-eq v7, v6, :cond_3

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_4
    return v3
.end method

.method public final updatedNodeCountOf(Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;)I
    .locals 2

    .line 274
    iget-object p0, p0, Landroidx/compose/runtime/LinkPending;->groupInfos:Landroidx/collection/MutableIntObjectMap;

    .line 3377
    invoke-virtual {p1}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getHandle()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/runtime/composer/linkbuffer/GroupHandleKt;->getGroup(J)I

    move-result v0

    .line 274
    invoke-virtual {p0, v0}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/compose/runtime/composer/GroupInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/runtime/composer/GroupInfo;->getNodeCount()I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Landroidx/compose/runtime/composer/linkbuffer/KeyInfo;->getNodes()I

    move-result p0

    return p0
.end method
