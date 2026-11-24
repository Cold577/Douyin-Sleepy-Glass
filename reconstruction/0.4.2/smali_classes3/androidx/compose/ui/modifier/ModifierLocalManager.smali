.class public final Landroidx/compose/ui/modifier/ModifierLocalManager;
.super Ljava/lang/Object;
.source "ModifierLocalManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModifierLocalManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModifierLocalManager.kt\nandroidx/compose/ui/modifier/ModifierLocalManager\n+ 2 ObjectList.kt\nandroidx/collection/ObjectListKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 ObjectList.kt\nandroidx/collection/ObjectList\n+ 5 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 6 NodeKind.kt\nandroidx/compose/ui/node/Nodes\n+ 7 DelegatableNode.kt\nandroidx/compose/ui/node/DelegatableNodeKt\n+ 8 InlineClassHelper.kt\nandroidx/compose/ui/internal/InlineClassHelperKt\n+ 9 MutableVector.kt\nandroidx/compose/runtime/collection/MutableVectorKt\n+ 10 MutableVector.kt\nandroidx/compose/runtime/collection/MutableVector\n+ 11 Modifier.kt\nandroidx/compose/ui/Modifier$Node\n+ 12 DelegatingNode.kt\nandroidx/compose/ui/node/DelegatingNode\n+ 13 ObjectList.kt\nandroidx/collection/MutableObjectList\n*L\n1#1,138:1\n1516#2:139\n1516#2:141\n1516#2:142\n1516#2:143\n1#3:140\n301#4,6:144\n301#4,6:150\n1869#5,2:156\n99#6:158\n336#7,6:159\n190#7:165\n191#7:170\n192#7,3:174\n195#7,6:178\n342#7:184\n573#7:185\n586#7,12:186\n602#7,2:199\n604#7,17:204\n621#7,8:224\n343#7:232\n201#7,8:233\n344#7:241\n57#8,4:166\n1107#9:171\n1085#9,2:172\n519#10:177\n247#11:198\n240#12,3:201\n243#12,3:221\n919#13,2:242\n919#13,2:244\n919#13,2:246\n919#13,2:248\n919#13,2:250\n919#13,2:252\n*S KotlinDebug\n*F\n+ 1 ModifierLocalManager.kt\nandroidx/compose/ui/modifier/ModifierLocalManager\n*L\n44#1:139\n49#1:141\n53#1:142\n57#1:143\n76#1:144,6\n92#1:150,6\n101#1:156,2\n109#1:158\n109#1:159,6\n109#1:165\n109#1:170\n109#1:174,3\n109#1:178,6\n109#1:184\n109#1:185\n109#1:186,12\n109#1:199,2\n109#1:204,17\n109#1:224,8\n109#1:232\n109#1:233,8\n109#1:241\n109#1:166,4\n109#1:171\n109#1:172,2\n109#1:177\n109#1:198\n109#1:201,3\n109#1:221,3\n121#1:242,2\n122#1:244,2\n127#1:246,2\n128#1:248,2\n133#1:250,2\n134#1:252,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010#\n\u0002\u0008\u0004\u0008\u0001\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u001b\u001a\u00020\u001cJ\u0006\u0010\u001d\u001a\u00020\u001cJ*\u0010\u001e\u001a\u00020\u001c2\u0006\u0010\u001f\u001a\u00020 2\n\u0010!\u001a\u0006\u0012\u0002\u0008\u00030\u000f2\u000c\u0010\"\u001a\u0008\u0012\u0004\u0012\u00020\n0#H\u0002J\u001a\u0010$\u001a\u00020\u001c2\u0006\u0010\u001f\u001a\u00020\n2\n\u0010!\u001a\u0006\u0012\u0002\u0008\u00030\u000fJ\u001a\u0010%\u001a\u00020\u001c2\u0006\u0010\u001f\u001a\u00020\n2\n\u0010!\u001a\u0006\u0012\u0002\u0008\u00030\u000fJ\u001a\u0010&\u001a\u00020\u001c2\u0006\u0010\u001f\u001a\u00020\n2\n\u0010!\u001a\u0006\u0012\u0002\u0008\u00030\u000fR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0016\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\n\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\rR\u001a\u0010\u000e\u001a\u000e\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\u000f\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0010\u001a\u000c\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\u000f0\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0011\u0010\rR\u0016\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00130\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\rR\u001a\u0010\u0016\u001a\u000e\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\u000f\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0017\u001a\u000c\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\u000f0\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0018\u0010\rR\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\'"
    }
    d2 = {
        "Landroidx/compose/ui/modifier/ModifierLocalManager;",
        "",
        "owner",
        "Landroidx/compose/ui/node/Owner;",
        "<init>",
        "(Landroidx/compose/ui/node/Owner;)V",
        "getOwner",
        "()Landroidx/compose/ui/node/Owner;",
        "_inserted",
        "Landroidx/collection/MutableObjectList;",
        "Landroidx/compose/ui/node/BackwardsCompatNode;",
        "inserted",
        "getInserted",
        "()Landroidx/collection/MutableObjectList;",
        "_insertedLocal",
        "Landroidx/compose/ui/modifier/ModifierLocal;",
        "insertedLocal",
        "getInsertedLocal",
        "_removed",
        "Landroidx/compose/ui/node/LayoutNode;",
        "removed",
        "getRemoved",
        "_removedLocal",
        "removedLocal",
        "getRemovedLocal",
        "invalidated",
        "",
        "invalidate",
        "",
        "triggerUpdates",
        "invalidateConsumersOfNodeForKey",
        "node",
        "Landroidx/compose/ui/Modifier$Node;",
        "key",
        "set",
        "",
        "updatedProvider",
        "insertedProvider",
        "removedProvider",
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
.field private _inserted:Landroidx/collection/MutableObjectList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/ui/node/BackwardsCompatNode;",
            ">;"
        }
    .end annotation
.end field

.field private _insertedLocal:Landroidx/collection/MutableObjectList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/ui/modifier/ModifierLocal<",
            "*>;>;"
        }
    .end annotation
.end field

.field private _removed:Landroidx/collection/MutableObjectList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/ui/node/LayoutNode;",
            ">;"
        }
    .end annotation
.end field

.field private _removedLocal:Landroidx/collection/MutableObjectList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/ui/modifier/ModifierLocal<",
            "*>;>;"
        }
    .end annotation
.end field

.field private invalidated:Z

.field private final owner:Landroidx/compose/ui/node/Owner;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/ui/node/Owner;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->owner:Landroidx/compose/ui/node/Owner;

    return-void
.end method

.method private final getInserted()Landroidx/collection/MutableObjectList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/ui/node/BackwardsCompatNode;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_inserted:Landroidx/collection/MutableObjectList;

    if-nez v0, :cond_0

    .line 139
    new-instance v0, Landroidx/collection/MutableObjectList;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 44
    iput-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_inserted:Landroidx/collection/MutableObjectList;

    :cond_0
    return-object v0
.end method

.method private final getInsertedLocal()Landroidx/collection/MutableObjectList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/ui/modifier/ModifierLocal<",
            "*>;>;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_insertedLocal:Landroidx/collection/MutableObjectList;

    if-nez v0, :cond_0

    .line 141
    new-instance v0, Landroidx/collection/MutableObjectList;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 49
    iput-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_insertedLocal:Landroidx/collection/MutableObjectList;

    :cond_0
    return-object v0
.end method

.method private final getRemoved()Landroidx/collection/MutableObjectList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/ui/node/LayoutNode;",
            ">;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_removed:Landroidx/collection/MutableObjectList;

    if-nez v0, :cond_0

    .line 142
    new-instance v0, Landroidx/collection/MutableObjectList;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 53
    iput-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_removed:Landroidx/collection/MutableObjectList;

    :cond_0
    return-object v0
.end method

.method private final getRemovedLocal()Landroidx/collection/MutableObjectList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/ui/modifier/ModifierLocal<",
            "*>;>;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_removedLocal:Landroidx/collection/MutableObjectList;

    if-nez v0, :cond_0

    .line 143
    new-instance v0, Landroidx/collection/MutableObjectList;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 57
    iput-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_removedLocal:Landroidx/collection/MutableObjectList;

    :cond_0
    return-object v0
.end method

.method static final invalidate$lambda$0(Landroidx/compose/ui/modifier/ModifierLocalManager;)Lkotlin/Unit;
    .locals 0

    .line 64
    invoke-virtual {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->triggerUpdates()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final invalidateConsumersOfNodeForKey(Landroidx/compose/ui/Modifier$Node;Landroidx/compose/ui/modifier/ModifierLocal;Ljava/util/Set;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier$Node;",
            "Landroidx/compose/ui/modifier/ModifierLocal<",
            "*>;",
            "Ljava/util/Set<",
            "Landroidx/compose/ui/node/BackwardsCompatNode;",
            ">;)V"
        }
    .end annotation

    .line 109
    check-cast p1, Landroidx/compose/ui/node/DelegatableNode;

    const/16 p0, 0x20

    .line 158
    invoke-static {p0}, Landroidx/compose/ui/node/NodeKind;->constructor-impl(I)I

    move-result p0

    .line 165
    invoke-interface {p1}, Landroidx/compose/ui/node/DelegatableNode;->getNode()Landroidx/compose/ui/Modifier$Node;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/ui/Modifier$Node;->isAttached()Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "visitSubtreeIf called on an unattached node"

    .line 167
    invoke-static {v0}, Landroidx/compose/ui/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 173
    :cond_0
    new-instance v0, Landroidx/compose/runtime/collection/MutableVector;

    const/16 v1, 0x10

    new-array v2, v1, [Landroidx/compose/ui/Modifier$Node;

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3}, Landroidx/compose/runtime/collection/MutableVector;-><init>([Ljava/lang/Object;I)V

    .line 174
    invoke-interface {p1}, Landroidx/compose/ui/node/DelegatableNode;->getNode()Landroidx/compose/ui/Modifier$Node;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/ui/Modifier$Node;->getChild$ui()Landroidx/compose/ui/Modifier$Node;

    move-result-object v2

    if-nez v2, :cond_1

    .line 175
    invoke-interface {p1}, Landroidx/compose/ui/node/DelegatableNode;->getNode()Landroidx/compose/ui/Modifier$Node;

    move-result-object p1

    invoke-static {v0, p1, v3}, Landroidx/compose/ui/node/DelegatableNodeKt;->access$addLayoutNodeChildren(Landroidx/compose/runtime/collection/MutableVector;Landroidx/compose/ui/Modifier$Node;Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Landroidx/compose/runtime/collection/MutableVector;->add(Ljava/lang/Object;)Z

    .line 177
    :goto_0
    invoke-virtual {v0}, Landroidx/compose/runtime/collection/MutableVector;->getSize()I

    move-result p1

    if-eqz p1, :cond_e

    .line 178
    invoke-virtual {v0}, Landroidx/compose/runtime/collection/MutableVector;->getSize()I

    move-result p1

    const/4 v2, 0x1

    sub-int/2addr p1, v2

    invoke-virtual {v0, p1}, Landroidx/compose/runtime/collection/MutableVector;->removeAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/compose/ui/Modifier$Node;

    .line 179
    invoke-virtual {p1}, Landroidx/compose/ui/Modifier$Node;->getAggregateChildKindSet$ui()I

    move-result v4

    and-int/2addr v4, p0

    if-eqz v4, :cond_d

    move-object v4, p1

    :goto_1
    if-eqz v4, :cond_d

    .line 181
    invoke-virtual {v4}, Landroidx/compose/ui/Modifier$Node;->isAttached()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 182
    invoke-virtual {v4}, Landroidx/compose/ui/Modifier$Node;->getKindSet$ui()I

    move-result v5

    and-int/2addr v5, p0

    if-eqz v5, :cond_c

    const/4 v5, 0x0

    move-object v6, v4

    move-object v7, v5

    :cond_2
    :goto_2
    if-eqz v6, :cond_c

    .line 190
    instance-of v8, v6, Landroidx/compose/ui/modifier/ModifierLocalModifierNode;

    if-eqz v8, :cond_4

    .line 184
    check-cast v6, Landroidx/compose/ui/modifier/ModifierLocalModifierNode;

    .line 110
    instance-of v8, v6, Landroidx/compose/ui/node/BackwardsCompatNode;

    if-eqz v8, :cond_3

    move-object v8, v6

    check-cast v8, Landroidx/compose/ui/node/BackwardsCompatNode;

    invoke-virtual {v8}, Landroidx/compose/ui/node/BackwardsCompatNode;->getElement()Landroidx/compose/ui/Modifier$Element;

    move-result-object v9

    instance-of v9, v9, Landroidx/compose/ui/modifier/ModifierLocalConsumer;

    if-eqz v9, :cond_3

    .line 111
    invoke-virtual {v8}, Landroidx/compose/ui/node/BackwardsCompatNode;->getReadValues()Ljava/util/HashSet;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 112
    invoke-interface {p3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 116
    :cond_3
    invoke-interface {v6}, Landroidx/compose/ui/modifier/ModifierLocalModifierNode;->getProvidedValues()Landroidx/compose/ui/modifier/ModifierLocalMap;

    move-result-object v6

    invoke-virtual {v6, p2}, Landroidx/compose/ui/modifier/ModifierLocalMap;->contains$ui(Landroidx/compose/ui/modifier/ModifierLocal;)Z

    move-result v6

    if-eqz v6, :cond_b

    goto :goto_0

    .line 198
    :cond_4
    invoke-virtual {v6}, Landroidx/compose/ui/Modifier$Node;->getKindSet$ui()I

    move-result v8

    and-int/2addr v8, p0

    if-eqz v8, :cond_b

    .line 197
    instance-of v8, v6, Landroidx/compose/ui/node/DelegatingNode;

    if-eqz v8, :cond_b

    .line 200
    move-object v8, v6

    check-cast v8, Landroidx/compose/ui/node/DelegatingNode;

    .line 201
    invoke-virtual {v8}, Landroidx/compose/ui/node/DelegatingNode;->getDelegate$ui()Landroidx/compose/ui/Modifier$Node;

    move-result-object v8

    move v9, v3

    :goto_3
    if-eqz v8, :cond_a

    .line 198
    invoke-virtual {v8}, Landroidx/compose/ui/Modifier$Node;->getKindSet$ui()I

    move-result v10

    and-int/2addr v10, p0

    if-eqz v10, :cond_9

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v2, :cond_5

    move-object v6, v8

    goto :goto_4

    :cond_5
    if-nez v7, :cond_6

    .line 173
    new-instance v7, Landroidx/compose/runtime/collection/MutableVector;

    new-array v10, v1, [Landroidx/compose/ui/Modifier$Node;

    invoke-direct {v7, v10, v3}, Landroidx/compose/runtime/collection/MutableVector;-><init>([Ljava/lang/Object;I)V

    :cond_6
    if-eqz v6, :cond_8

    if-eqz v7, :cond_7

    .line 214
    invoke-virtual {v7, v6}, Landroidx/compose/runtime/collection/MutableVector;->add(Ljava/lang/Object;)Z

    :cond_7
    move-object v6, v5

    :cond_8
    if-eqz v7, :cond_9

    .line 217
    invoke-virtual {v7, v8}, Landroidx/compose/runtime/collection/MutableVector;->add(Ljava/lang/Object;)Z

    .line 221
    :cond_9
    :goto_4
    invoke-virtual {v8}, Landroidx/compose/ui/Modifier$Node;->getChild$ui()Landroidx/compose/ui/Modifier$Node;

    move-result-object v8

    goto :goto_3

    :cond_a
    if-eq v9, v2, :cond_2

    .line 229
    :cond_b
    invoke-static {v7}, Landroidx/compose/ui/node/DelegatableNodeKt;->access$pop(Landroidx/compose/runtime/collection/MutableVector;)Landroidx/compose/ui/Modifier$Node;

    move-result-object v6

    goto :goto_2

    .line 235
    :cond_c
    invoke-virtual {v4}, Landroidx/compose/ui/Modifier$Node;->getChild$ui()Landroidx/compose/ui/Modifier$Node;

    move-result-object v4

    goto/16 :goto_1

    .line 238
    :cond_d
    invoke-static {v0, p1, v3}, Landroidx/compose/ui/node/DelegatableNodeKt;->access$addLayoutNodeChildren(Landroidx/compose/runtime/collection/MutableVector;Landroidx/compose/ui/Modifier$Node;Z)V

    goto/16 :goto_0

    :cond_e
    return-void
.end method


# virtual methods
.method public final getOwner()Landroidx/compose/ui/node/Owner;
    .locals 0

    .line 41
    iget-object p0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->owner:Landroidx/compose/ui/node/Owner;

    return-object p0
.end method

.method public final insertedProvider(Landroidx/compose/ui/node/BackwardsCompatNode;Landroidx/compose/ui/modifier/ModifierLocal;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/node/BackwardsCompatNode;",
            "Landroidx/compose/ui/modifier/ModifierLocal<",
            "*>;)V"
        }
    .end annotation

    .line 127
    invoke-direct {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->getInserted()Landroidx/collection/MutableObjectList;

    move-result-object v0

    .line 246
    invoke-virtual {v0, p1}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 128
    invoke-direct {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->getInsertedLocal()Landroidx/collection/MutableObjectList;

    move-result-object p1

    .line 248
    invoke-virtual {p1, p2}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 129
    invoke-virtual {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->invalidate()V

    return-void
.end method

.method public final invalidate()V
    .locals 2

    .line 62
    iget-boolean v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->invalidated:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->invalidated:Z

    .line 64
    iget-object v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->owner:Landroidx/compose/ui/node/Owner;

    new-instance v1, Landroidx/compose/ui/modifier/ModifierLocalManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroidx/compose/ui/modifier/ModifierLocalManager$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/ui/modifier/ModifierLocalManager;)V

    invoke-interface {v0, v1}, Landroidx/compose/ui/node/Owner;->registerOnEndApplyChangesListener(Lkotlin/jvm/functions/Function0;)V

    :cond_0
    return-void
.end method

.method public final removedProvider(Landroidx/compose/ui/node/BackwardsCompatNode;Landroidx/compose/ui/modifier/ModifierLocal;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/node/BackwardsCompatNode;",
            "Landroidx/compose/ui/modifier/ModifierLocal<",
            "*>;)V"
        }
    .end annotation

    .line 133
    invoke-direct {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->getRemoved()Landroidx/collection/MutableObjectList;

    move-result-object v0

    check-cast p1, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {p1}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireLayoutNode(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/node/LayoutNode;

    move-result-object p1

    .line 250
    invoke-virtual {v0, p1}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 134
    invoke-direct {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->getRemovedLocal()Landroidx/collection/MutableObjectList;

    move-result-object p1

    .line 252
    invoke-virtual {p1, p2}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 135
    invoke-virtual {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->invalidate()V

    return-void
.end method

.method public final triggerUpdates()V
    .locals 9

    const/4 v0, 0x0

    .line 69
    iput-boolean v0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->invalidated:Z

    .line 74
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 75
    iget-object v2, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_removed:Landroidx/collection/MutableObjectList;

    if-eqz v2, :cond_2

    .line 76
    move-object v3, v2

    check-cast v3, Landroidx/collection/ObjectList;

    .line 145
    iget-object v4, v3, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 146
    iget v3, v3, Landroidx/collection/ObjectList;->_size:I

    move v5, v0

    :goto_0
    if-ge v5, v3, :cond_1

    .line 147
    aget-object v6, v4, v5

    check-cast v6, Landroidx/compose/ui/node/LayoutNode;

    .line 77
    invoke-direct {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->getRemovedLocal()Landroidx/collection/MutableObjectList;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroidx/collection/MutableObjectList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/compose/ui/modifier/ModifierLocal;

    .line 78
    invoke-virtual {v6}, Landroidx/compose/ui/node/LayoutNode;->getNodes$ui()Landroidx/compose/ui/node/NodeChain;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/compose/ui/node/NodeChain;->getHead$ui()Landroidx/compose/ui/Modifier$Node;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/compose/ui/Modifier$Node;->isAttached()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 82
    invoke-virtual {v6}, Landroidx/compose/ui/node/LayoutNode;->getNodes$ui()Landroidx/compose/ui/node/NodeChain;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/compose/ui/node/NodeChain;->getHead$ui()Landroidx/compose/ui/Modifier$Node;

    move-result-object v6

    move-object v8, v1

    check-cast v8, Ljava/util/Set;

    invoke-direct {p0, v6, v7, v8}, Landroidx/compose/ui/modifier/ModifierLocalManager;->invalidateConsumersOfNodeForKey(Landroidx/compose/ui/Modifier$Node;Landroidx/compose/ui/modifier/ModifierLocal;Ljava/util/Set;)V

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 85
    :cond_1
    invoke-virtual {v2}, Landroidx/collection/MutableObjectList;->clear()V

    .line 86
    iget-object v2, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_removedLocal:Landroidx/collection/MutableObjectList;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroidx/collection/MutableObjectList;->clear()V

    .line 91
    :cond_2
    iget-object v2, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_inserted:Landroidx/collection/MutableObjectList;

    if-eqz v2, :cond_5

    .line 92
    move-object v3, v2

    check-cast v3, Landroidx/collection/ObjectList;

    .line 151
    iget-object v4, v3, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 152
    iget v3, v3, Landroidx/collection/ObjectList;->_size:I

    :goto_1
    if-ge v0, v3, :cond_4

    .line 153
    aget-object v5, v4, v0

    check-cast v5, Landroidx/compose/ui/node/BackwardsCompatNode;

    .line 93
    invoke-direct {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->getInsertedLocal()Landroidx/collection/MutableObjectList;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroidx/collection/MutableObjectList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/compose/ui/modifier/ModifierLocal;

    .line 94
    invoke-virtual {v5}, Landroidx/compose/ui/node/BackwardsCompatNode;->isAttached()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 95
    check-cast v5, Landroidx/compose/ui/Modifier$Node;

    move-object v7, v1

    check-cast v7, Ljava/util/Set;

    invoke-direct {p0, v5, v6, v7}, Landroidx/compose/ui/modifier/ModifierLocalManager;->invalidateConsumersOfNodeForKey(Landroidx/compose/ui/Modifier$Node;Landroidx/compose/ui/modifier/ModifierLocal;Ljava/util/Set;)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 98
    :cond_4
    invoke-virtual {v2}, Landroidx/collection/MutableObjectList;->clear()V

    .line 99
    iget-object p0, p0, Landroidx/compose/ui/modifier/ModifierLocalManager;->_insertedLocal:Landroidx/collection/MutableObjectList;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroidx/collection/MutableObjectList;->clear()V

    .line 101
    :cond_5
    check-cast v1, Ljava/lang/Iterable;

    .line 156
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/node/BackwardsCompatNode;

    .line 101
    invoke-virtual {v0}, Landroidx/compose/ui/node/BackwardsCompatNode;->updateModifierLocalConsumer()V

    goto :goto_2

    :cond_6
    return-void
.end method

.method public final updatedProvider(Landroidx/compose/ui/node/BackwardsCompatNode;Landroidx/compose/ui/modifier/ModifierLocal;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/node/BackwardsCompatNode;",
            "Landroidx/compose/ui/modifier/ModifierLocal<",
            "*>;)V"
        }
    .end annotation

    .line 121
    invoke-direct {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->getInserted()Landroidx/collection/MutableObjectList;

    move-result-object v0

    .line 242
    invoke-virtual {v0, p1}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 122
    invoke-direct {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->getInsertedLocal()Landroidx/collection/MutableObjectList;

    move-result-object p1

    .line 244
    invoke-virtual {p1, p2}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 123
    invoke-virtual {p0}, Landroidx/compose/ui/modifier/ModifierLocalManager;->invalidate()V

    return-void
.end method
