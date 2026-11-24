.class public final Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;
.super Ljava/lang/Object;
.source "TextStyleBuffer.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTextStyleBuffer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TextStyleBuffer.kt\nandroidx/compose/foundation/text/input/internal/TextStyleBuffer\n+ 2 IntIntervalTree.kt\nandroidx/compose/foundation/text/input/internal/IntIntervalTree\n+ 3 IntList.kt\nandroidx/collection/IntList\n+ 4 LongList.kt\nandroidx/collection/LongList\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,855:1\n425#2,2:856\n650#2:858\n671#2,20:859\n651#2,3:879\n427#2,4:882\n655#2:886\n694#2,21:887\n656#2:908\n431#2,4:909\n435#2,7:914\n433#2,12:921\n425#2,2:933\n650#2:935\n671#2,20:936\n651#2,3:956\n427#2,4:959\n655#2:963\n694#2,21:964\n656#2:985\n431#2,4:986\n435#2,4:991\n966#2,3:995\n440#2,2:998\n433#2,12:1000\n454#2,6:1012\n460#2,10:1019\n966#2,3:1030\n743#2,4:1033\n671#2,20:1037\n747#2,5:1057\n694#2,21:1062\n777#2,3:1083\n780#2,19:1087\n813#2,20:1106\n743#2,4:1126\n671#2,20:1130\n747#2,5:1150\n694#2,21:1155\n777#2,3:1176\n780#2,19:1180\n813#2,20:1199\n743#2,4:1219\n671#2,20:1223\n747#2,5:1243\n694#2,21:1248\n777#2,3:1269\n780#2,19:1273\n813#2,20:1292\n743#2,4:1312\n671#2,20:1316\n747#2,5:1336\n694#2,21:1341\n777#2,3:1362\n780#2,19:1366\n813#2,20:1385\n743#2,4:1405\n671#2,20:1409\n747#2,5:1429\n694#2,21:1434\n777#2,3:1455\n780#2,19:1459\n813#2,20:1478\n65#3:913\n65#3:990\n65#3:1086\n65#3:1179\n65#3:1272\n65#3:1365\n65#3:1458\n65#4:1018\n1#5:1029\n*S KotlinDebug\n*F\n+ 1 TextStyleBuffer.kt\nandroidx/compose/foundation/text/input/internal/TextStyleBuffer\n*L\n144#1:856,2\n144#1:858\n144#1:859,20\n144#1:879,3\n144#1:882,4\n144#1:886\n144#1:887,21\n144#1:908\n144#1:909,4\n144#1:914,7\n144#1:921,12\n166#1:933,2\n166#1:935\n166#1:936,20\n166#1:956,3\n166#1:959,4\n166#1:963\n166#1:964,21\n166#1:985\n166#1:986,4\n166#1:991,4\n172#1:995,3\n166#1:998,2\n166#1:1000,12\n196#1:1012,6\n196#1:1019,10\n268#1:1030,3\n551#1:1033,4\n551#1:1037,20\n551#1:1057,5\n551#1:1062,21\n551#1:1083,3\n551#1:1087,19\n551#1:1106,20\n614#1:1126,4\n614#1:1130,20\n614#1:1150,5\n614#1:1155,21\n614#1:1176,3\n614#1:1180,19\n614#1:1199,20\n678#1:1219,4\n678#1:1223,20\n678#1:1243,5\n678#1:1248,21\n678#1:1269,3\n678#1:1273,19\n678#1:1292,20\n759#1:1312,4\n759#1:1316,20\n759#1:1336,5\n759#1:1341,21\n759#1:1362,3\n759#1:1366,19\n759#1:1385,20\n808#1:1405,4\n808#1:1409,20\n808#1:1429,5\n808#1:1434,21\n808#1:1455,3\n808#1:1459,19\n808#1:1478,20\n144#1:913\n166#1:990\n551#1:1086\n614#1:1179\n678#1:1272\n759#1:1365\n808#1:1458\n196#1:1018\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u001a\u0008\u0001\u0018\u0000*\u0004\u0008\u0000\u0010\u00012\u00020\u0002B#\u0012\u0010\u0008\u0002\u0010\u0003\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\u0000\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000c\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0000J\u0014\u0010\u001b\u001a\u00020\u001c2\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0000J2\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u0002H 0\u001f\"\n\u0008\u0001\u0010 \u0018\u0001*\u00028\u00002\u0006\u0010!\u001a\u0002H 2\u0006\u0010\"\u001a\u00020#H\u0086\u0008\u00a2\u0006\u0004\u0008$\u0010%J\u0012\u0010&\u001a\u00020\u00052\n\u0010\'\u001a\u0006\u0012\u0002\u0008\u00030\u001fJ1\u0010(\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H 0\u001f0)\"\n\u0008\u0001\u0010 \u0018\u0001*\u00028\u00002\u0006\u0010*\u001a\u00020\u00102\u0006\u0010+\u001a\u00020\u0010H\u0086\u0008J1\u0010,\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H 0-0)\"\n\u0008\u0001\u0010 \u0018\u0001*\u00028\u00002\u0006\u0010*\u001a\u00020\u00102\u0006\u0010+\u001a\u00020\u0010H\u0086\u0008J\u0012\u0010.\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00028\u00000-0)J\u0019\u0010/\u001a\u00020\u00052\n\u0010\'\u001a\u0006\u0012\u0002\u0008\u00030\u001fH\u0000\u00a2\u0006\u0002\u00080J#\u00101\u001a\u00020\u001c2\n\u0010\'\u001a\u0006\u0012\u0002\u0008\u00030\u001f2\u0006\u00102\u001a\u000203H\u0000\u00a2\u0006\u0004\u00084\u00105J\u001b\u00106\u001a\u0002032\n\u0010\'\u001a\u0006\u0012\u0002\u0008\u00030\u001fH\u0000\u00a2\u0006\u0004\u00087\u00108J\u001b\u00109\u001a\u00020:2\n\u0010\'\u001a\u0006\u0012\u0002\u0008\u00030\u001fH\u0000\u00a2\u0006\u0004\u0008;\u0010<J#\u0010=\u001a\u00020\u001c2\n\u0010\'\u001a\u0006\u0012\u0002\u0008\u00030\u001f2\u0006\u0010>\u001a\u00020:H\u0000\u00a2\u0006\u0004\u0008?\u0010@J*\u0010A\u001a\u0004\u0018\u0001H \"\n\u0008\u0001\u0010 \u0018\u0001*\u00028\u00002\n\u0010\'\u001a\u0006\u0012\u0002\u0008\u00030\u001fH\u0080\u0008\u00a2\u0006\u0004\u0008B\u0010CJ/\u0010D\u001a\u00020\u001c\"\u0008\u0008\u0001\u0010 *\u00028\u00002\u000c\u0010\'\u001a\u0008\u0012\u0004\u0012\u0002H 0\u001f2\u0006\u0010E\u001a\u0002H H\u0000\u00a2\u0006\u0004\u0008F\u0010GJ\u001e\u0010K\u001a\u00020\u00052\u0006\u0010*\u001a\u00020\u00102\u0006\u0010+\u001a\u00020\u00102\u0006\u0010L\u001a\u00020\u0010J\u0016\u0010M\u001a\u00020\u00102\u0006\u0010*\u001a\u00020\u00102\u0006\u0010N\u001a\u00020\u0010J\u0016\u0010O\u001a\u00020\u00102\u0006\u0010*\u001a\u00020\u00102\u0006\u0010N\u001a\u00020\u0010J \u0010P\u001a\u00020\u00102\u0006\u0010Q\u001a\u00020\u00102\u0006\u0010R\u001a\u00020\u00052\u0006\u0010S\u001a\u00020\u0005H\u0002J\u0010\u0010T\u001a\u00020\u00102\u0006\u0010Q\u001a\u00020\u0010H\u0002J\u001f\u0010U\u001a\u0002032\u0006\u0010*\u001a\u00020\u00102\u0006\u0010+\u001a\u00020\u0010H\u0002\u00a2\u0006\u0004\u0008V\u0010WJ\u0018\u0010X\u001a\u00020\u001c2\u0006\u0010*\u001a\u00020\u00102\u0006\u0010+\u001a\u00020\u0010H\u0002J\u0010\u0010Y\u001a\u00020\u001c2\u0006\u0010Z\u001a\u00020\u0010H\u0002J\u0010\u0010[\u001a\u00020\u001c2\u0006\u0010Z\u001a\u00020\u0010H\u0002J\u0010\u0010\\\u001a\u00020\u001c2\u0006\u0010Z\u001a\u00020\u0010H\u0002J\u0010\u0010]\u001a\u00020\u001c2\u0006\u0010Z\u001a\u00020\u0010H\u0002J\u0010\u0010^\u001a\u00020\u001c2\u0006\u0010_\u001a\u00020\u0010H\u0002J\u0006\u0010`\u001a\u00020\u001cJ\u0013\u0010a\u001a\u00020\u00052\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0002H\u0096\u0002J\u0008\u0010b\u001a\u00020\u0010H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u00020\u0002X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\u0010X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R\u001a\u0010\u0015\u001a\u00020\u0010X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0012\"\u0004\u0008\u0017\u0010\u0014R\u0014\u0010\u0018\u001a\u00020\u00108BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\u0012R\u001c\u0010H\u001a\u00020I*\u0006\u0012\u0002\u0008\u00030\u001f8@X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008J\u00108\u00a8\u0006c"
    }
    d2 = {
        "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;",
        "T",
        "",
        "source",
        "mutable",
        "",
        "<init>",
        "(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;Z)V",
        "id",
        "getId$foundation",
        "()Ljava/lang/Object;",
        "intervalTree",
        "Landroidx/compose/foundation/text/input/internal/IntIntervalTree;",
        "getIntervalTree",
        "()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;",
        "gapStart",
        "",
        "getGapStart",
        "()I",
        "setGapStart",
        "(I)V",
        "gapEnd",
        "getGapEnd",
        "setGapEnd",
        "gapLength",
        "getGapLength",
        "toImmutable",
        "syncTo",
        "",
        "other",
        "addStyle",
        "Landroidx/compose/foundation/text/input/TrackedRange;",
        "R",
        "style",
        "interval",
        "Landroidx/compose/foundation/text/input/internal/Interval;",
        "addStyle-l7BaIrg",
        "(Ljava/lang/Object;J)Landroidx/compose/foundation/text/input/TrackedRange;",
        "removeStyle",
        "trackedRange",
        "getStyles",
        "",
        "start",
        "end",
        "getImmutableStyles",
        "Landroidx/compose/ui/text/AnnotatedString$Range;",
        "getAllStyles",
        "isValid",
        "isValid$foundation",
        "setRange",
        "range",
        "Landroidx/compose/ui/text/TextRange;",
        "setRange-FDrldGo$foundation",
        "(Landroidx/compose/foundation/text/input/TrackedRange;J)V",
        "getRange",
        "getRange--jx7JFs$foundation",
        "(Landroidx/compose/foundation/text/input/TrackedRange;)J",
        "getExpandPolicy",
        "Landroidx/compose/foundation/text/input/ExpandPolicy;",
        "getExpandPolicy-DIMv-cw$foundation",
        "(Landroidx/compose/foundation/text/input/TrackedRange;)I",
        "setExpandPolicy",
        "expandPolicy",
        "setExpandPolicy-JFYQ5Ro$foundation",
        "(Landroidx/compose/foundation/text/input/TrackedRange;I)V",
        "getItem",
        "getItem$foundation",
        "(Landroidx/compose/foundation/text/input/TrackedRange;)Ljava/lang/Object;",
        "setItem",
        "item",
        "setItem$foundation",
        "(Landroidx/compose/foundation/text/input/TrackedRange;Ljava/lang/Object;)V",
        "activeIntervalHandle",
        "Landroidx/compose/foundation/text/input/internal/IntervalHandle;",
        "getActiveIntervalHandle-tAAvWxc$foundation",
        "replaceText",
        "newLength",
        "nextTransition",
        "limit",
        "previousTransition",
        "originalIndexToGapBuffer",
        "index",
        "isStart",
        "expand",
        "gapBufferToOriginalIndex",
        "originalToGapBufferForGetStyle",
        "originalToGapBufferForGetStyle-fzxv0v0",
        "(II)J",
        "deleteText",
        "moveGapLeft",
        "count",
        "moveGapRight",
        "deleteBeforeGap",
        "deleteAfterGap",
        "enlargeGapIfNeeded",
        "requiredSize",
        "clear",
        "equals",
        "hashCode",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private gapEnd:I

.field private gapStart:I

.field private final id:Ljava/lang/Object;

.field private final intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/foundation/text/input/internal/IntIntervalTree<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final mutable:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;-><init>(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer<",
            "TT;>;Z)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-boolean p2, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->mutable:Z

    .line 37
    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->id:Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 38
    iget-object p2, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->copy()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object p2

    if-nez p2, :cond_1

    :cond_0
    new-instance p2, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p2, v1, v0, v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;-><init>(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :cond_1
    iput-object p2, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    if-eqz p1, :cond_2

    .line 53
    iget p2, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    iput p2, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    .line 54
    iget p1, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    iput p1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    return-void

    :cond_2
    const/4 p1, 0x0

    .line 56
    iput p1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    const/16 p1, 0x3e8

    .line 57
    iput p1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    const/4 p1, 0x0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 p2, 0x1

    .line 33
    :cond_1
    invoke-direct {p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;-><init>(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;Z)V

    return-void
.end method

.method public static final synthetic access$gapBufferToOriginalIndex(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;I)I
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getMutable$p(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->mutable:Z

    return p0
.end method

.method public static final synthetic access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->originalIndexToGapBuffer(IZZ)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$originalToGapBufferForGetStyle-fzxv0v0(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;II)J
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->originalToGapBufferForGetStyle-fzxv0v0(II)J

    move-result-wide p0

    return-wide p0
.end method

.method private final deleteAfterGap(I)V
    .locals 20

    move-object/from16 v0, p0

    if-nez p1, :cond_0

    return-void

    .line 758
    :cond_0
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    add-int v2, v1, p1

    .line 759
    iget-object v3, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    .line 1312
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object v4

    .line 1316
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v6

    invoke-static {v5, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_9

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v5

    if-lt v5, v1, :cond_9

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v5

    if-gt v5, v2, :cond_9

    .line 1318
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    :goto_0
    move v7, v6

    .line 1319
    :cond_1
    :goto_1
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v5, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v8

    if-nez v8, :cond_9

    const/4 v8, 0x1

    if-eqz v7, :cond_7

    const/4 v9, 0x2

    if-eq v7, v8, :cond_4

    if-ne v7, v9, :cond_1

    .line 1349
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v10

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v11

    invoke-static {v10, v11}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v10

    if-nez v10, :cond_3

    .line 1351
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-static {v5, v7}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v8

    goto :goto_2

    :cond_2
    move v7, v9

    .line 1358
    :cond_3
    :goto_2
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v5

    goto :goto_1

    .line 1336
    :cond_4
    invoke-static {v5}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v7

    .line 1337
    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v8

    if-gt v8, v2, :cond_5

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getEnd-330cO7A(I)I

    move-result v7

    if-lt v7, v1, :cond_5

    .line 1338
    invoke-virtual {v4, v5}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1341
    :cond_5
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v7

    if-lt v7, v1, :cond_6

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v7

    if-gt v7, v2, :cond_6

    .line 1342
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v5

    goto :goto_0

    :cond_6
    move v7, v9

    goto :goto_1

    .line 1324
    :cond_7
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v9

    invoke-static {v7, v9}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v7

    if-lt v7, v1, :cond_8

    .line 1326
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v5

    goto/16 :goto_0

    :cond_8
    move v7, v8

    goto/16 :goto_1

    .line 1364
    :cond_9
    move-object v5, v4

    check-cast v5, Landroidx/collection/IntList;

    .line 1365
    iget v5, v5, Landroidx/collection/IntList;->_size:I

    move v9, v1

    move v7, v6

    move v8, v7

    :goto_3
    if-ge v7, v5, :cond_14

    .line 1366
    invoke-virtual {v4, v7}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v10

    invoke-static {v10}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v10

    .line 1367
    invoke-virtual {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v11

    .line 760
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v11

    .line 762
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    iget v14, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    if-eq v13, v14, :cond_a

    .line 764
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    if-gt v14, v13, :cond_b

    if-gt v13, v2, :cond_b

    .line 765
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v13

    if-eqz v13, :cond_a

    .line 766
    iget v13, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    goto :goto_4

    :cond_a
    move v14, v2

    goto :goto_5

    .line 771
    :cond_b
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    :goto_4
    move v14, v13

    .line 775
    :goto_5
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v13

    iget v15, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    if-eq v13, v15, :cond_c

    .line 777
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v13

    if-gt v15, v13, :cond_e

    if-gt v13, v2, :cond_e

    .line 778
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v13

    if-eqz v13, :cond_d

    :cond_c
    move v13, v2

    goto :goto_6

    .line 781
    :cond_d
    iget v13, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    goto :goto_6

    .line 784
    :cond_e
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v13

    :goto_6
    if-ge v14, v13, :cond_10

    .line 790
    iget v15, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-ne v14, v15, :cond_f

    if-eq v13, v2, :cond_10

    .line 793
    :cond_f
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v15

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v11

    invoke-static {v14, v13, v15, v11}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide v11

    goto :goto_7

    :cond_10
    const/16 v18, 0xc

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move v15, v14

    .line 791
    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl$default(IIZZILkotlin/jvm/internal/DefaultConstructorMarker;)J

    move-result-wide v11

    .line 1367
    :goto_7
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v11

    .line 1368
    invoke-virtual {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v13

    .line 1369
    invoke-virtual {v3, v10, v11, v12}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setStartEnd-lzRq0xI(IJ)V

    .line 1372
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$updateNodeMinMax-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1374
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    .line 1375
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v11

    if-lt v14, v11, :cond_11

    .line 1378
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1382
    invoke-static {v3, v10, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$disposeNode-9hnwElY(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;IZ)V

    goto :goto_8

    :cond_11
    if-lt v14, v9, :cond_13

    if-gt v14, v2, :cond_13

    if-eq v14, v13, :cond_12

    if-lt v13, v1, :cond_13

    :cond_12
    move v9, v14

    goto :goto_8

    .line 1385
    :cond_13
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    add-int/lit8 v10, v8, 0x1

    .line 1386
    invoke-virtual {v4, v7}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v11

    invoke-virtual {v4, v8, v11}, Landroidx/collection/MutableIntList;->set(II)I

    move v8, v10

    :goto_8
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_3

    :cond_14
    move v1, v6

    :goto_9
    if-ge v1, v8, :cond_15

    .line 1395
    invoke-virtual {v4, v1}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v2

    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v2

    .line 1396
    invoke-virtual {v3, v2, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setColor-9hnwElY(II)V

    .line 1397
    invoke-virtual {v3, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v9

    invoke-virtual {v3, v2, v9, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setMinMax-lzRq0xI(IJ)V

    .line 1398
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setLeft-cfX_BQo(II)V

    .line 1399
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setRight-cfX_BQo(II)V

    .line 1400
    invoke-virtual {v3, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->attachNode-330cO7A(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1402
    :cond_15
    invoke-virtual {v4}, Landroidx/collection/MutableIntList;->clear()V

    .line 1403
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$cleanDeletedNodesIfNeeded(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)V

    .line 800
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    add-int v1, v1, p1

    iput v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    return-void
.end method

.method private final deleteBeforeGap(I)V
    .locals 20

    move-object/from16 v0, p0

    if-nez p1, :cond_0

    return-void

    .line 677
    :cond_0
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    sub-int v2, v1, p1

    .line 678
    iget-object v3, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    .line 1219
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object v4

    .line 1223
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v6

    invoke-static {v5, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_9

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v5

    if-lt v5, v2, :cond_9

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v5

    if-gt v5, v1, :cond_9

    .line 1225
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    :goto_0
    move v7, v6

    .line 1226
    :cond_1
    :goto_1
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v5, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v8

    if-nez v8, :cond_9

    const/4 v8, 0x1

    if-eqz v7, :cond_7

    const/4 v9, 0x2

    if-eq v7, v8, :cond_4

    if-ne v7, v9, :cond_1

    .line 1256
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v10

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v11

    invoke-static {v10, v11}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v10

    if-nez v10, :cond_3

    .line 1258
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-static {v5, v7}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v8

    goto :goto_2

    :cond_2
    move v7, v9

    .line 1265
    :cond_3
    :goto_2
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v5

    goto :goto_1

    .line 1243
    :cond_4
    invoke-static {v5}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v7

    .line 1244
    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v8

    if-gt v8, v1, :cond_5

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getEnd-330cO7A(I)I

    move-result v7

    if-lt v7, v2, :cond_5

    .line 1245
    invoke-virtual {v4, v5}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1248
    :cond_5
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v7

    if-lt v7, v2, :cond_6

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v7

    if-gt v7, v1, :cond_6

    .line 1249
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v5

    goto :goto_0

    :cond_6
    move v7, v9

    goto :goto_1

    .line 1231
    :cond_7
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v9

    invoke-static {v7, v9}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v7

    if-lt v7, v2, :cond_8

    .line 1233
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v5

    goto/16 :goto_0

    :cond_8
    move v7, v8

    goto/16 :goto_1

    .line 1271
    :cond_9
    move-object v5, v4

    check-cast v5, Landroidx/collection/IntList;

    .line 1272
    iget v5, v5, Landroidx/collection/IntList;->_size:I

    move v9, v2

    move v7, v6

    move v8, v7

    :goto_3
    if-ge v7, v5, :cond_14

    .line 1273
    invoke-virtual {v4, v7}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v10

    invoke-static {v10}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v10

    .line 1274
    invoke-virtual {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v11

    .line 679
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v11

    .line 682
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    iget v14, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-eq v13, v14, :cond_a

    .line 684
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    if-gt v2, v13, :cond_c

    if-ge v13, v14, :cond_c

    .line 685
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v13

    if-eqz v13, :cond_b

    :cond_a
    move v14, v2

    goto :goto_5

    .line 688
    :cond_b
    iget v13, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    goto :goto_4

    .line 691
    :cond_c
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    :goto_4
    move v14, v13

    .line 695
    :goto_5
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v13

    iget v15, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-eq v13, v15, :cond_d

    .line 697
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v13

    if-gt v2, v13, :cond_e

    if-ge v13, v15, :cond_e

    .line 698
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v13

    if-eqz v13, :cond_d

    .line 699
    iget v13, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    goto :goto_6

    :cond_d
    move v13, v2

    goto :goto_6

    .line 704
    :cond_e
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v13

    :goto_6
    if-ge v14, v13, :cond_10

    if-ne v14, v2, :cond_f

    .line 709
    iget v15, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    if-eq v13, v15, :cond_10

    .line 712
    :cond_f
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v15

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v11

    invoke-static {v14, v13, v15, v11}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide v11

    goto :goto_7

    :cond_10
    const/16 v18, 0xc

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move v15, v14

    .line 710
    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl$default(IIZZILkotlin/jvm/internal/DefaultConstructorMarker;)J

    move-result-wide v11

    .line 1274
    :goto_7
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v11

    .line 1275
    invoke-virtual {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v13

    .line 1276
    invoke-virtual {v3, v10, v11, v12}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setStartEnd-lzRq0xI(IJ)V

    .line 1279
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$updateNodeMinMax-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1281
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    .line 1282
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v11

    if-lt v14, v11, :cond_11

    .line 1285
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1289
    invoke-static {v3, v10, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$disposeNode-9hnwElY(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;IZ)V

    goto :goto_8

    :cond_11
    if-lt v14, v9, :cond_13

    if-gt v14, v1, :cond_13

    if-eq v14, v13, :cond_12

    if-lt v13, v2, :cond_13

    :cond_12
    move v9, v14

    goto :goto_8

    .line 1292
    :cond_13
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    add-int/lit8 v10, v8, 0x1

    .line 1293
    invoke-virtual {v4, v7}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v11

    invoke-virtual {v4, v8, v11}, Landroidx/collection/MutableIntList;->set(II)I

    move v8, v10

    :goto_8
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_3

    :cond_14
    move v1, v6

    :goto_9
    if-ge v1, v8, :cond_15

    .line 1302
    invoke-virtual {v4, v1}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v2

    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v2

    .line 1303
    invoke-virtual {v3, v2, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setColor-9hnwElY(II)V

    .line 1304
    invoke-virtual {v3, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v9

    invoke-virtual {v3, v2, v9, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setMinMax-lzRq0xI(IJ)V

    .line 1305
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setLeft-cfX_BQo(II)V

    .line 1306
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setRight-cfX_BQo(II)V

    .line 1307
    invoke-virtual {v3, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->attachNode-330cO7A(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1309
    :cond_15
    invoke-virtual {v4}, Landroidx/collection/MutableIntList;->clear()V

    .line 1310
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$cleanDeletedNodesIfNeeded(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)V

    .line 719
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    sub-int v1, v1, p1

    iput v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    return-void
.end method

.method private final deleteText(II)V
    .locals 1

    .line 454
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-ge p1, v0, :cond_0

    if-gt p2, v0, :cond_0

    sub-int/2addr v0, p2

    .line 472
    invoke-direct {p0, v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->moveGapLeft(I)V

    sub-int/2addr p2, p1

    .line 473
    invoke-direct {p0, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->deleteBeforeGap(I)V

    return-void

    :cond_0
    if-ge p1, v0, :cond_1

    if-lt p2, v0, :cond_1

    sub-int p1, v0, p1

    sub-int/2addr p2, v0

    .line 486
    invoke-direct {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->deleteBeforeGap(I)V

    .line 487
    invoke-direct {p0, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->deleteAfterGap(I)V

    return-void

    :cond_1
    sub-int v0, p1, v0

    .line 509
    invoke-direct {p0, v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->moveGapRight(I)V

    sub-int/2addr p2, p1

    .line 510
    invoke-direct {p0, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->deleteAfterGap(I)V

    return-void
.end method

.method private final enlargeGapIfNeeded(I)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 804
    iget-object v2, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 805
    invoke-direct {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v2

    if-lt v2, v1, :cond_1

    :cond_0
    return-void

    .line 806
    :cond_1
    invoke-direct {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v2

    sub-int/2addr v2, v1

    add-int/lit16 v2, v2, 0x3e8

    .line 808
    iget-object v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    iget v3, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    .line 1405
    invoke-static {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object v4

    .line 1409
    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v6

    invoke-static {v5, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v5

    const/4 v6, 0x0

    const v7, 0x7fffffff

    if-nez v5, :cond_a

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v5

    if-lt v5, v3, :cond_a

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v5

    if-gt v5, v7, :cond_a

    .line 1411
    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    :goto_0
    move v8, v6

    .line 1412
    :cond_2
    :goto_1
    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v9

    invoke-static {v5, v9}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v9

    if-nez v9, :cond_a

    const/4 v9, 0x1

    if-eqz v8, :cond_8

    const/4 v10, 0x2

    if-eq v8, v9, :cond_5

    if-ne v8, v10, :cond_2

    .line 1442
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v11

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v12

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v11

    if-nez v11, :cond_4

    .line 1444
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v8

    invoke-virtual {v1, v8}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v8

    invoke-static {v5, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v8

    if-eqz v8, :cond_3

    move v8, v9

    goto :goto_2

    :cond_3
    move v8, v10

    .line 1451
    :cond_4
    :goto_2
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v5

    goto :goto_1

    .line 1429
    :cond_5
    invoke-static {v5}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v8

    .line 1430
    invoke-virtual {v1, v8}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v9

    if-gt v9, v7, :cond_6

    invoke-virtual {v1, v8}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getEnd-330cO7A(I)I

    move-result v8

    if-lt v8, v3, :cond_6

    .line 1431
    invoke-virtual {v4, v5}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1434
    :cond_6
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v8

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v9

    invoke-static {v8, v9}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v8

    if-nez v8, :cond_7

    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v8

    invoke-virtual {v1, v8}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v8

    if-lt v8, v3, :cond_7

    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v8

    invoke-virtual {v1, v8}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v8

    if-gt v8, v7, :cond_7

    .line 1435
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v5

    goto :goto_0

    :cond_7
    move v8, v10

    goto :goto_1

    .line 1417
    :cond_8
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v8

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v10

    invoke-static {v8, v10}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v8

    if-nez v8, :cond_9

    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v8

    invoke-virtual {v1, v8}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v8

    if-lt v8, v3, :cond_9

    .line 1419
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v5

    goto/16 :goto_0

    :cond_9
    move v8, v9

    goto/16 :goto_1

    .line 1457
    :cond_a
    move-object v5, v4

    check-cast v5, Landroidx/collection/IntList;

    .line 1458
    iget v5, v5, Landroidx/collection/IntList;->_size:I

    move v10, v3

    move v8, v6

    move v9, v8

    :goto_3
    if-ge v8, v5, :cond_10

    .line 1459
    invoke-virtual {v4, v8}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v11

    invoke-static {v11}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v11

    .line 1460
    invoke-virtual {v1, v11}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v12

    .line 809
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v12

    .line 811
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    iget v15, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-le v14, v15, :cond_b

    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    add-int/2addr v14, v2

    goto :goto_4

    :cond_b
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    .line 812
    :goto_4
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v15

    iget v7, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-le v15, v7, :cond_c

    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v7

    add-int/2addr v7, v2

    goto :goto_5

    :cond_c
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v7

    .line 813
    :goto_5
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v15

    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v12

    invoke-static {v14, v7, v15, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide v12

    .line 1460
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v12

    .line 1461
    invoke-virtual {v1, v11}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v7

    .line 1462
    invoke-virtual {v1, v11, v12, v13}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setStartEnd-lzRq0xI(IJ)V

    .line 1465
    invoke-static {v1, v11}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$updateNodeMinMax-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1467
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    .line 1468
    invoke-static {v12, v13}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v12

    if-lt v14, v12, :cond_d

    .line 1471
    invoke-static {v1, v11}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1475
    invoke-static {v1, v11, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$disposeNode-9hnwElY(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;IZ)V

    goto :goto_6

    :cond_d
    if-lt v14, v10, :cond_f

    const v12, 0x7fffffff

    if-gt v14, v12, :cond_f

    if-eq v14, v7, :cond_e

    if-lt v7, v3, :cond_f

    :cond_e
    move v10, v14

    goto :goto_6

    .line 1478
    :cond_f
    invoke-static {v1, v11}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    add-int/lit8 v7, v9, 0x1

    .line 1479
    invoke-virtual {v4, v8}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v11

    invoke-virtual {v4, v9, v11}, Landroidx/collection/MutableIntList;->set(II)I

    move v9, v7

    :goto_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_10
    move v3, v6

    :goto_7
    if-ge v3, v9, :cond_11

    .line 1488
    invoke-virtual {v4, v3}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v5

    invoke-static {v5}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v5

    .line 1489
    invoke-virtual {v1, v5, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setColor-9hnwElY(II)V

    .line 1490
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v7

    invoke-virtual {v1, v5, v7, v8}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setMinMax-lzRq0xI(IJ)V

    .line 1491
    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v7

    invoke-virtual {v1, v5, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setLeft-cfX_BQo(II)V

    .line 1492
    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v7

    invoke-virtual {v1, v5, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setRight-cfX_BQo(II)V

    .line 1493
    invoke-virtual {v1, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->attachNode-330cO7A(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 1495
    :cond_11
    invoke-virtual {v4}, Landroidx/collection/MutableIntList;->clear()V

    .line 1496
    invoke-static {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$cleanDeletedNodesIfNeeded(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)V

    .line 815
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    add-int/2addr v1, v2

    iput v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    return-void
.end method

.method private final gapBufferToOriginalIndex(I)I
    .locals 1

    .line 405
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-gt p1, v0, :cond_0

    return p1

    .line 408
    :cond_0
    invoke-direct {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method private final getGapLength()I
    .locals 1

    .line 49
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    iget p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    sub-int/2addr v0, p0

    return v0
.end method

.method private final moveGapLeft(I)V
    .locals 16

    move-object/from16 v0, p0

    if-nez p1, :cond_0

    return-void

    .line 550
    :cond_0
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    sub-int v2, v1, p1

    .line 551
    iget-object v3, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    .line 1033
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object v4

    .line 1037
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v6

    invoke-static {v5, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_9

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v5

    if-lt v5, v2, :cond_9

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v5

    if-gt v5, v1, :cond_9

    .line 1039
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    :goto_0
    move v7, v6

    .line 1040
    :cond_1
    :goto_1
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v5, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v8

    if-nez v8, :cond_9

    const/4 v8, 0x1

    if-eqz v7, :cond_7

    const/4 v9, 0x2

    if-eq v7, v8, :cond_4

    if-ne v7, v9, :cond_1

    .line 1070
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v10

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v11

    invoke-static {v10, v11}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v10

    if-nez v10, :cond_3

    .line 1072
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-static {v5, v7}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v8

    goto :goto_2

    :cond_2
    move v7, v9

    .line 1079
    :cond_3
    :goto_2
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v5

    goto :goto_1

    .line 1057
    :cond_4
    invoke-static {v5}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v7

    .line 1058
    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v8

    if-gt v8, v1, :cond_5

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getEnd-330cO7A(I)I

    move-result v7

    if-lt v7, v2, :cond_5

    .line 1059
    invoke-virtual {v4, v5}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1062
    :cond_5
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v7

    if-lt v7, v2, :cond_6

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v7

    if-gt v7, v1, :cond_6

    .line 1063
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v5

    goto :goto_0

    :cond_6
    move v7, v9

    goto :goto_1

    .line 1045
    :cond_7
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v9

    invoke-static {v7, v9}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v7

    if-lt v7, v2, :cond_8

    .line 1047
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v5

    goto/16 :goto_0

    :cond_8
    move v7, v8

    goto/16 :goto_1

    .line 1085
    :cond_9
    move-object v5, v4

    check-cast v5, Landroidx/collection/IntList;

    .line 1086
    iget v5, v5, Landroidx/collection/IntList;->_size:I

    move v9, v2

    move v7, v6

    move v8, v7

    :goto_3
    if-ge v7, v5, :cond_11

    .line 1087
    invoke-virtual {v4, v7}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v10

    invoke-static {v10}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v10

    .line 1088
    invoke-virtual {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v11

    .line 552
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v11

    .line 554
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    if-ne v13, v2, :cond_a

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v13

    if-eqz v13, :cond_a

    .line 555
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    goto :goto_4

    .line 556
    :cond_a
    iget v13, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    if-gt v2, v14, :cond_b

    if-gt v14, v13, :cond_b

    .line 557
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    invoke-direct {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v14

    add-int/2addr v13, v14

    goto :goto_4

    .line 559
    :cond_b
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    .line 563
    :goto_4
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v14

    if-ne v14, v2, :cond_c

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v14

    if-nez v14, :cond_c

    .line 564
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v14

    goto :goto_5

    .line 565
    :cond_c
    iget v14, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v15

    if-gt v2, v15, :cond_d

    if-gt v15, v14, :cond_d

    .line 566
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v14

    invoke-direct {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v15

    add-int/2addr v14, v15

    goto :goto_5

    .line 568
    :cond_d
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v14

    .line 570
    :goto_5
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v15

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v11

    invoke-static {v13, v14, v15, v11}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide v11

    .line 1088
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v11

    .line 1089
    invoke-virtual {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v13

    .line 1090
    invoke-virtual {v3, v10, v11, v12}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setStartEnd-lzRq0xI(IJ)V

    .line 1093
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$updateNodeMinMax-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1095
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    .line 1096
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v11

    if-lt v14, v11, :cond_e

    .line 1099
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1103
    invoke-static {v3, v10, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$disposeNode-9hnwElY(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;IZ)V

    goto :goto_6

    :cond_e
    if-lt v14, v9, :cond_10

    if-gt v14, v1, :cond_10

    if-eq v14, v13, :cond_f

    if-lt v13, v2, :cond_10

    :cond_f
    move v9, v14

    goto :goto_6

    .line 1106
    :cond_10
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    add-int/lit8 v10, v8, 0x1

    .line 1107
    invoke-virtual {v4, v7}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v11

    invoke-virtual {v4, v8, v11}, Landroidx/collection/MutableIntList;->set(II)I

    move v8, v10

    :goto_6
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_3

    :cond_11
    move v1, v6

    :goto_7
    if-ge v1, v8, :cond_12

    .line 1116
    invoke-virtual {v4, v1}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v2

    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v2

    .line 1117
    invoke-virtual {v3, v2, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setColor-9hnwElY(II)V

    .line 1118
    invoke-virtual {v3, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v9

    invoke-virtual {v3, v2, v9, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setMinMax-lzRq0xI(IJ)V

    .line 1119
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setLeft-cfX_BQo(II)V

    .line 1120
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setRight-cfX_BQo(II)V

    .line 1121
    invoke-virtual {v3, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->attachNode-330cO7A(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1123
    :cond_12
    invoke-virtual {v4}, Landroidx/collection/MutableIntList;->clear()V

    .line 1124
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$cleanDeletedNodesIfNeeded(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)V

    .line 573
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    sub-int v1, v1, p1

    iput v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    .line 574
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    sub-int v1, v1, p1

    iput v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    return-void
.end method

.method private final moveGapRight(I)V
    .locals 16

    move-object/from16 v0, p0

    if-nez p1, :cond_0

    return-void

    .line 613
    :cond_0
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    add-int v2, v1, p1

    .line 614
    iget-object v3, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    .line 1126
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object v4

    .line 1130
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v6

    invoke-static {v5, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_9

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v5

    if-lt v5, v1, :cond_9

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v5

    if-gt v5, v2, :cond_9

    .line 1132
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v5

    :goto_0
    move v7, v6

    .line 1133
    :cond_1
    :goto_1
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v5, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v8

    if-nez v8, :cond_9

    const/4 v8, 0x1

    if-eqz v7, :cond_7

    const/4 v9, 0x2

    if-eq v7, v8, :cond_4

    if-ne v7, v9, :cond_1

    .line 1163
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v10

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v11

    invoke-static {v10, v11}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v10

    if-nez v10, :cond_3

    .line 1165
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-static {v5, v7}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v8

    goto :goto_2

    :cond_2
    move v7, v9

    .line 1172
    :cond_3
    :goto_2
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v5

    goto :goto_1

    .line 1150
    :cond_4
    invoke-static {v5}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v7

    .line 1151
    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v8

    if-gt v8, v2, :cond_5

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getEnd-330cO7A(I)I

    move-result v7

    if-lt v7, v1, :cond_5

    .line 1152
    invoke-virtual {v4, v5}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1155
    :cond_5
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v7

    if-lt v7, v1, :cond_6

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v7

    if-gt v7, v2, :cond_6

    .line 1156
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v5

    goto :goto_0

    :cond_6
    move v7, v9

    goto :goto_1

    .line 1138
    :cond_7
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v9

    invoke-static {v7, v9}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v7

    if-lt v7, v1, :cond_8

    .line 1140
    invoke-virtual {v3, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v5

    goto/16 :goto_0

    :cond_8
    move v7, v8

    goto/16 :goto_1

    .line 1178
    :cond_9
    move-object v5, v4

    check-cast v5, Landroidx/collection/IntList;

    .line 1179
    iget v5, v5, Landroidx/collection/IntList;->_size:I

    move v9, v1

    move v7, v6

    move v8, v7

    :goto_3
    if-ge v7, v5, :cond_11

    .line 1180
    invoke-virtual {v4, v7}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v10

    invoke-static {v10}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v10

    .line 1181
    invoke-virtual {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v11

    .line 615
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v11

    .line 618
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    if-ne v13, v2, :cond_a

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v13

    if-eqz v13, :cond_a

    .line 619
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    invoke-direct {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v14

    :goto_4
    sub-int/2addr v13, v14

    goto :goto_5

    .line 620
    :cond_a
    iget v13, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    if-gt v13, v14, :cond_b

    if-ge v14, v2, :cond_b

    .line 621
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    invoke-direct {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v14

    goto :goto_4

    .line 623
    :cond_b
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v13

    .line 627
    :goto_5
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v14

    if-ne v14, v2, :cond_c

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v14

    if-nez v14, :cond_c

    .line 628
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v14

    invoke-direct {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v15

    :goto_6
    sub-int/2addr v14, v15

    goto :goto_7

    .line 629
    :cond_c
    iget v14, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v15

    if-gt v14, v15, :cond_d

    if-ge v15, v2, :cond_d

    .line 630
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v14

    invoke-direct {v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v15

    goto :goto_6

    .line 632
    :cond_d
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v14

    .line 635
    :goto_7
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v15

    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v11

    invoke-static {v13, v14, v15, v11}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide v11

    .line 1181
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v11

    .line 1182
    invoke-virtual {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStart-330cO7A(I)I

    move-result v13

    .line 1183
    invoke-virtual {v3, v10, v11, v12}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setStartEnd-lzRq0xI(IJ)V

    .line 1186
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$updateNodeMinMax-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1188
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v14

    .line 1189
    invoke-static {v11, v12}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v11

    if-lt v14, v11, :cond_e

    .line 1192
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    .line 1196
    invoke-static {v3, v10, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$disposeNode-9hnwElY(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;IZ)V

    goto :goto_8

    :cond_e
    if-lt v14, v9, :cond_10

    if-gt v14, v2, :cond_10

    if-eq v14, v13, :cond_f

    if-lt v13, v1, :cond_10

    :cond_f
    move v9, v14

    goto :goto_8

    .line 1199
    :cond_10
    invoke-static {v3, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$detachNode-330cO7A(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;I)V

    add-int/lit8 v10, v8, 0x1

    .line 1200
    invoke-virtual {v4, v7}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v11

    invoke-virtual {v4, v8, v11}, Landroidx/collection/MutableIntList;->set(II)I

    move v8, v10

    :goto_8
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_3

    :cond_11
    move v1, v6

    :goto_9
    if-ge v1, v8, :cond_12

    .line 1209
    invoke-virtual {v4, v1}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v2

    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v2

    .line 1210
    invoke-virtual {v3, v2, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setColor-9hnwElY(II)V

    .line 1211
    invoke-virtual {v3, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v9

    invoke-virtual {v3, v2, v9, v10}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setMinMax-lzRq0xI(IJ)V

    .line 1212
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setLeft-cfX_BQo(II)V

    .line 1213
    invoke-virtual {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-virtual {v3, v2, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->setRight-cfX_BQo(II)V

    .line 1214
    invoke-virtual {v3, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->attachNode-330cO7A(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1216
    :cond_12
    invoke-virtual {v4}, Landroidx/collection/MutableIntList;->clear()V

    .line 1217
    invoke-static {v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$cleanDeletedNodesIfNeeded(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)V

    .line 637
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    add-int v1, v1, p1

    iput v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    .line 638
    iget v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    add-int v1, v1, p1

    iput v1, v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    return-void
.end method

.method private final originalIndexToGapBuffer(IZZ)I
    .locals 1

    .line 389
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-lt p1, v0, :cond_0

    if-ne p1, v0, :cond_1

    xor-int/2addr p2, p3

    if-eqz p2, :cond_0

    .line 395
    invoke-direct {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result p0

    :goto_0
    add-int/2addr p1, p0

    :cond_0
    return p1

    .line 400
    :cond_1
    invoke-direct {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result p0

    goto :goto_0
.end method

.method private final originalToGapBufferForGetStyle-fzxv0v0(II)J
    .locals 3

    if-ne p1, p2, :cond_0

    .line 419
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-ne p1, v0, :cond_0

    .line 437
    iget p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    move p1, p0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 442
    invoke-direct {p0, p1, v0, v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->originalIndexToGapBuffer(IZZ)I

    move-result p1

    const/4 v1, 0x0

    .line 443
    invoke-direct {p0, p2, v1, v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->originalIndexToGapBuffer(IZZ)I

    move-result p0

    move v2, p1

    move p1, p0

    move p0, v2

    .line 445
    :goto_0
    invoke-static {p0, p1}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(II)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public final synthetic addStyle-l7BaIrg(Ljava/lang/Object;J)Landroidx/compose/foundation/text/input/TrackedRange;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R::TT;>(TR;J)",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "TR;>;"
        }
    .end annotation

    .line 97
    invoke-static {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$getMutable$p(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 98
    const-string v0, "This TextStyleBuffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 103
    :cond_0
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v0

    const/4 v1, 0x1

    .line 105
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v2

    .line 102
    invoke-static {p0, v0, v1, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v0

    .line 109
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v1

    const/4 v2, 0x0

    .line 111
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v3

    .line 108
    invoke-static {p0, v1, v2, v3}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalIndexToGapBuffer(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;IZZ)I

    move-result v1

    .line 115
    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v2

    invoke-static {p2, p3}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result p2

    invoke-static {v0, v1, v2, p2}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 116
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->addInterval-ZYjWoSQ(Ljava/lang/Object;J)J

    move-result-wide p1

    .line 117
    new-instance p3, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    invoke-direct {p3, p0, p1, p2, v0}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p3
.end method

.method public final clear()V
    .locals 0

    .line 820
    iget-object p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->clear()V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 825
    :cond_0
    instance-of v0, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 826
    :cond_1
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    check-cast p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    iget v2, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-eq v0, v2, :cond_2

    return v1

    .line 827
    :cond_2
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    iget v2, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    if-eq v0, v2, :cond_3

    return v1

    .line 829
    :cond_3
    iget-object p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    iget-object p1, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)J"
        }
    .end annotation

    .line 280
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getCreatorId$foundation()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->id:Ljava/lang/Object;

    if-ne v0, v1, :cond_1

    .line 281
    iget-object p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getIntervalHandle-mo69AQQ$foundation()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->refreshIntervalHandle-M8hg4EM(J)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroidx/compose/foundation/text/input/TrackedRange;->setIntervalHandle-NDTVn_k$foundation(J)V

    .line 282
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getIntervalHandle-mo69AQQ$foundation()J

    move-result-wide v0

    sget-object p0, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->Companion:Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;->getInvalid-mo69AQQ()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->equals-impl0(JJ)Z

    move-result p0

    if-nez p0, :cond_0

    .line 285
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getIntervalHandle-mo69AQQ$foundation()J

    move-result-wide p0

    return-wide p0

    .line 283
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "TrackedRange is not found."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 280
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "TrackedRange belongs to a different TextFieldBuffer."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final getAllStyles()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "TT;>;>;"
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 196
    iget-object v1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    .line 1012
    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x4

    .line 1017
    :goto_0
    invoke-static {v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getNodeInfo$p(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableLongList;

    move-result-object v3

    check-cast v3, Landroidx/collection/LongList;

    .line 1018
    iget v3, v3, Landroidx/collection/LongList;->_size:I

    if-ge v2, v3, :cond_1

    .line 1019
    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v3

    .line 1020
    invoke-virtual {v1, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->isDeleted-330cO7A(I)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1021
    invoke-virtual {v1, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 1023
    invoke-virtual {v1, v3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getStartEnd-6gIMNq8(I)J

    move-result-wide v5

    .line 197
    invoke-static {v5, v6}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(J)J

    move-result-wide v5

    .line 199
    new-instance v3, Landroidx/compose/ui/text/AnnotatedString$Range;

    .line 201
    invoke-static {v5, v6}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v7

    invoke-direct {p0, v7}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result v7

    .line 202
    invoke-static {v5, v6}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v5

    invoke-direct {p0, v5}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result v5

    .line 199
    invoke-direct {v3, v4, v7, v5}, Landroidx/compose/ui/text/AnnotatedString$Range;-><init>(Ljava/lang/Object;II)V

    .line 198
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x4

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final getExpandPolicy-DIMv-cw$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)I"
        }
    .end annotation

    .line 238
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getInterval-veTUMZY(J)J

    move-result-wide p0

    .line 239
    invoke-static {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v0

    invoke-static {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result p0

    invoke-static {v0, p0}, Landroidx/compose/foundation/text/input/ExpandPolicy;->constructor-impl(ZZ)I

    move-result p0

    return p0
.end method

.method public final getGapEnd()I
    .locals 0

    .line 47
    iget p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    return p0
.end method

.method public final getGapStart()I
    .locals 0

    .line 46
    iget p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    return p0
.end method

.method public final getId$foundation()Ljava/lang/Object;
    .locals 0

    .line 37
    iget-object p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->id:Ljava/lang/Object;

    return-object p0
.end method

.method public final synthetic getImmutableStyles(II)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R::TT;>(II)",
            "Ljava/util/List<",
            "Landroidx/compose/ui/text/AnnotatedString$Range<",
            "TR;>;>;"
        }
    .end annotation

    if-le p1, p2, :cond_0

    .line 164
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 165
    :cond_0
    invoke-static {p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalToGapBufferForGetStyle-fzxv0v0(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;II)J

    move-result-wide p1

    .line 166
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v0

    .line 167
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v1

    .line 168
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p1

    .line 933
    invoke-static {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object p2

    .line 936
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v2

    const-string v3, "R"

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-nez v2, :cond_9

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v2

    if-lt v2, v1, :cond_9

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v2

    if-gt v2, p1, :cond_9

    .line 938
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    :goto_0
    move v6, v5

    .line 939
    :cond_1
    :goto_1
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v7

    invoke-static {v2, v7}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_9

    const/4 v7, 0x1

    if-eqz v6, :cond_7

    if-eq v6, v7, :cond_4

    if-ne v6, v4, :cond_1

    .line 972
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v8

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v9

    invoke-static {v8, v9}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v8

    if-nez v8, :cond_3

    .line 974
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v6

    invoke-virtual {v0, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v6

    invoke-static {v2, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v6

    if-eqz v6, :cond_2

    move v6, v7

    goto :goto_2

    :cond_2
    move v6, v4

    .line 981
    :cond_3
    :goto_2
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v2

    goto :goto_1

    .line 956
    :cond_4
    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v6

    .line 957
    invoke-virtual {v0, v6, v1, p1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->overlaps-XzpGiIY(III)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 959
    invoke-static {v6}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v7

    invoke-virtual {v0, v7}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x3

    invoke-static {v8, v3}, Lkotlin/jvm/internal/Intrinsics;->reifiedOperationMarker(ILjava/lang/String;)V

    instance-of v7, v7, Ljava/lang/Object;

    if-eqz v7, :cond_5

    .line 960
    invoke-virtual {p2, v6}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 964
    :cond_5
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v6

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v7

    invoke-static {v6, v7}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v6

    invoke-virtual {v0, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v6

    if-lt v6, v1, :cond_6

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v6

    invoke-virtual {v0, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v6

    if-gt v6, p1, :cond_6

    .line 965
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v2

    goto :goto_0

    :cond_6
    move v6, v4

    goto :goto_1

    .line 944
    :cond_7
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v6

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v6, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v6

    if-nez v6, :cond_8

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v6

    invoke-virtual {v0, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v6

    if-lt v6, v1, :cond_8

    .line 946
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v2

    goto/16 :goto_0

    :cond_8
    move v6, v7

    goto/16 :goto_1

    .line 986
    :cond_9
    invoke-virtual {p2}, Landroidx/collection/MutableIntList;->sort()V

    .line 989
    move-object p1, p2

    check-cast p1, Landroidx/collection/IntList;

    .line 990
    iget p1, p1, Landroidx/collection/IntList;->_size:I

    .line 989
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_3
    if-ge v5, p1, :cond_d

    .line 991
    invoke-virtual {p2, v5}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v2

    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v2

    .line 992
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v6

    .line 993
    const-string v7, "IntIntervalTree\'s item should not be null"

    if-eqz v6, :cond_c

    .line 994
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getId-330cO7A(I)I

    move-result v6

    invoke-static {v6, v2}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->constructor-impl(II)J

    move-result-wide v8

    .line 170
    invoke-static {v8, v9}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->constructor-impl(J)J

    move-result-wide v8

    .line 172
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v2

    .line 995
    sget-object v6, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->Companion:Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;

    invoke-virtual {v6}, Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;->getInvalid-mo69AQQ()J

    move-result-wide v10

    invoke-static {v8, v9, v10, v11}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->equals-impl0(JJ)Z

    move-result v6

    if-eqz v6, :cond_a

    const/4 v2, 0x0

    goto :goto_4

    .line 996
    :cond_a
    invoke-static {v2, v8, v9}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$findNode-vbMxnkM(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;J)I

    move-result v6

    .line 997
    invoke-virtual {v2, v6}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->reifiedOperationMarker(ILjava/lang/String;)V

    move-object v6, v2

    check-cast v6, Ljava/lang/Object;

    :goto_4
    if-eqz v2, :cond_b

    .line 176
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v6

    invoke-virtual {v6, v8, v9}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getInterval-veTUMZY(J)J

    move-result-wide v6

    .line 177
    new-instance v8, Landroidx/compose/ui/text/AnnotatedString$Range;

    .line 179
    invoke-static {v6, v7}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v9

    invoke-static {p0, v9}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$gapBufferToOriginalIndex(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;I)I

    move-result v9

    .line 180
    invoke-static {v6, v7}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v6

    invoke-static {p0, v6}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$gapBufferToOriginalIndex(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;I)I

    move-result v6

    .line 177
    invoke-direct {v8, v2, v9, v6}, Landroidx/compose/ui/text/AnnotatedString$Range;-><init>(Ljava/lang/Object;II)V

    .line 989
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 173
    :cond_b
    invoke-static {v7}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateExceptionForNullCheck(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p0, Lkotlin/KotlinNothingValueException;

    invoke-direct {p0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p0

    .line 998
    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 989
    :cond_d
    check-cast v1, Ljava/util/List;

    .line 1010
    invoke-virtual {p2}, Landroidx/collection/MutableIntList;->clear()V

    return-object v1
.end method

.method public final getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/foundation/text/input/internal/IntIntervalTree<",
            "TT;>;"
        }
    .end annotation

    .line 38
    iget-object p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    return-object p0
.end method

.method public final synthetic getItem$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R::TT;>(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)TR;"
        }
    .end annotation

    .line 268
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v0

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide p0

    .line 1030
    sget-object v1, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->Companion:Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;

    invoke-virtual {v1}, Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;->getInvalid-mo69AQQ()J

    move-result-wide v1

    invoke-static {p0, p1, v1, v2}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->equals-impl0(JJ)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1031
    :cond_0
    invoke-static {v0, p0, p1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$findNode-vbMxnkM(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;J)I

    move-result p0

    .line 1032
    invoke-virtual {v0, p0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x2

    const-string v0, "R"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->reifiedOperationMarker(ILjava/lang/String;)V

    move-object p1, p0

    check-cast p1, Ljava/lang/Object;

    return-object p0
.end method

.method public final getRange--jx7JFs$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)J"
        }
    .end annotation

    .line 231
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getInterval-veTUMZY(J)J

    move-result-wide v0

    .line 232
    invoke-static {v0, v1}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result p1

    invoke-direct {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result p1

    .line 233
    invoke-static {v0, v1}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v0

    invoke-direct {p0, v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result p0

    .line 234
    invoke-static {p1, p0}, Landroidx/compose/ui/text/TextRangeKt;->TextRange(II)J

    move-result-wide p0

    return-wide p0
.end method

.method public final synthetic getStyles(II)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R::TT;>(II)",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "TR;>;>;"
        }
    .end annotation

    if-le p1, p2, :cond_0

    .line 142
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 143
    :cond_0
    invoke-static {p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->access$originalToGapBufferForGetStyle-fzxv0v0(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;II)J

    move-result-wide p1

    .line 144
    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getIntervalTree()Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    move-result-object v0

    .line 145
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v1

    .line 146
    invoke-static {p1, p2}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p1

    .line 856
    invoke-static {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->access$getTempArray(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)Landroidx/collection/MutableIntList;

    move-result-object p2

    .line 859
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_9

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v2

    if-lt v2, v1, :cond_9

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v2

    if-gt v2, p1, :cond_9

    .line 861
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRoot-27flxzM()I

    move-result v2

    :goto_0
    move v4, v3

    .line 862
    :cond_1
    :goto_1
    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-static {v2, v5}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v5

    if-nez v5, :cond_9

    const/4 v5, 0x1

    if-eqz v4, :cond_7

    const/4 v6, 0x2

    if-eq v4, v5, :cond_4

    if-ne v4, v6, :cond_1

    .line 895
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v7

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v7

    if-nez v7, :cond_3

    .line 897
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-static {v2, v4}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    move v4, v6

    .line 904
    :cond_3
    :goto_2
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getParent-bLpG9ms(I)I

    move-result v2

    goto :goto_1

    .line 879
    :cond_4
    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v4

    .line 880
    invoke-virtual {v0, v4, v1, p1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->overlaps-XzpGiIY(III)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 882
    invoke-static {v4}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v5

    invoke-virtual {v0, v5}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x3

    const-string v8, "R"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->reifiedOperationMarker(ILjava/lang/String;)V

    instance-of v5, v5, Ljava/lang/Object;

    if-eqz v5, :cond_5

    .line 883
    invoke-virtual {p2, v4}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 887
    :cond_5
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v5

    invoke-static {v4, v5}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v4

    if-lt v4, v1, :cond_6

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMin-330cO7A(I)I

    move-result v4

    if-gt v4, p1, :cond_6

    .line 888
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getRight-bLpG9ms(I)I

    move-result v2

    goto :goto_0

    :cond_6
    move v4, v6

    goto :goto_1

    .line 867
    :cond_7
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getTerminator-27flxzM()I

    move-result v6

    invoke-static {v4, v6}, Landroidx/compose/foundation/text/input/internal/Node;->equals-impl0(II)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getMax-330cO7A(I)I

    move-result v4

    if-lt v4, v1, :cond_8

    .line 869
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getLeft-bLpG9ms(I)I

    move-result v2

    goto/16 :goto_0

    :cond_8
    move v4, v5

    goto/16 :goto_1

    .line 909
    :cond_9
    invoke-virtual {p2}, Landroidx/collection/MutableIntList;->sort()V

    .line 912
    move-object p1, p2

    check-cast p1, Landroidx/collection/IntList;

    .line 913
    iget p1, p1, Landroidx/collection/IntList;->_size:I

    .line 912
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_3
    if-ge v3, p1, :cond_b

    .line 914
    invoke-virtual {p2, v3}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v2

    invoke-static {v2}, Landroidx/compose/foundation/text/input/internal/Node;->constructor-impl(I)I

    move-result v2

    .line 915
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getItem-330cO7A(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 917
    invoke-virtual {v0, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getId-330cO7A(I)I

    move-result v4

    invoke-static {v4, v2}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->constructor-impl(II)J

    move-result-wide v4

    .line 148
    new-instance v2, Landroidx/compose/foundation/text/input/TrackedRange;

    invoke-virtual {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getId$foundation()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v5}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->constructor-impl(J)J

    move-result-wide v4

    const/4 v7, 0x0

    invoke-direct {v2, v6, v4, v5, v7}, Landroidx/compose/foundation/text/input/TrackedRange;-><init>(Ljava/lang/Object;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 912
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 919
    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "IntIntervalTree\'s item should not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 912
    :cond_b
    check-cast v1, Ljava/util/List;

    .line 931
    invoke-virtual {p2}, Landroidx/collection/MutableIntList;->clear()V

    return-object v1
.end method

.method public hashCode()I
    .locals 2

    .line 833
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 834
    iget v1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 835
    iget p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    add-int/2addr v0, p0

    return v0
.end method

.method public final isValid$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)Z"
        }
    .end annotation

    .line 210
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getCreatorId$foundation()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->id:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 212
    :cond_0
    iget-object p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getIntervalHandle-mo69AQQ$foundation()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->refreshIntervalHandle-M8hg4EM(J)J

    move-result-wide v0

    .line 211
    invoke-virtual {p1, v0, v1}, Landroidx/compose/foundation/text/input/TrackedRange;->setIntervalHandle-NDTVn_k$foundation(J)V

    .line 213
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getIntervalHandle-mo69AQQ$foundation()J

    move-result-wide p0

    sget-object v0, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->Companion:Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntervalHandle$Companion;->getInvalid-mo69AQQ()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Landroidx/compose/foundation/text/input/internal/IntervalHandle;->equals-impl0(JJ)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final nextTransition(II)I
    .locals 1

    if-lt p2, p1, :cond_3

    if-ne p1, p2, :cond_0

    return p2

    .line 340
    :cond_0
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-lt p1, v0, :cond_1

    invoke-direct {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v0

    add-int/2addr p1, v0

    .line 341
    :cond_1
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-lt p2, v0, :cond_2

    invoke-direct {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v0

    add-int/2addr p2, v0

    .line 343
    :cond_2
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {v0, p1, p2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->nextTransition(II)I

    move-result p1

    .line 344
    invoke-direct {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result p0

    return p0

    .line 337
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "limit ("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ") cannot be less than start ("

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final previousTransition(II)I
    .locals 1

    if-gt p2, p1, :cond_3

    if-ne p1, p2, :cond_0

    return p2

    .line 363
    :cond_0
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-le p1, v0, :cond_1

    invoke-direct {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v0

    add-int/2addr p1, v0

    .line 364
    :cond_1
    iget v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    if-le p2, v0, :cond_2

    invoke-direct {p0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getGapLength()I

    move-result v0

    add-int/2addr p2, v0

    .line 366
    :cond_2
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {v0, p1, p2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->previousTransition(II)I

    move-result p1

    .line 367
    invoke-direct {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result p0

    return p0

    .line 360
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "limit ("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ") cannot be greater than start ("

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final removeStyle(Landroidx/compose/foundation/text/input/TrackedRange;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;)Z"
        }
    .end annotation

    .line 126
    iget-boolean v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->mutable:Z

    if-nez v0, :cond_0

    .line 127
    const-string v0, "This buffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 129
    :cond_0
    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getCreatorId$foundation()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->id:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 131
    :cond_1
    iget-object p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p1}, Landroidx/compose/foundation/text/input/TrackedRange;->getIntervalHandle-mo69AQQ$foundation()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->removeInterval-NDTVn_k(J)Z

    move-result p0

    return p0
.end method

.method public final replaceText(III)Z
    .locals 1

    .line 312
    iget-boolean v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->mutable:Z

    if-nez v0, :cond_0

    .line 313
    const-string v0, "This buffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 315
    :cond_0
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {v0}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    sub-int v0, p2, p1

    sub-int v0, p3, v0

    .line 316
    invoke-direct {p0, v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->enlargeGapIfNeeded(I)V

    .line 318
    invoke-direct {p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->deleteText(II)V

    .line 320
    iget p1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    add-int/2addr p1, p3

    iput p1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    const/4 p0, 0x1

    return p0
.end method

.method public final setExpandPolicy-JFYQ5Ro$foundation(Landroidx/compose/foundation/text/input/TrackedRange;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;I)V"
        }
    .end annotation

    .line 243
    iget-boolean v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->mutable:Z

    if-nez v0, :cond_0

    .line 244
    const-string v0, "This TextStyleBuffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 246
    :cond_0
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getInterval-veTUMZY(J)J

    move-result-wide v0

    .line 247
    invoke-static {v0, v1}, Landroidx/compose/foundation/text/input/internal/Interval;->getStart-impl(J)I

    move-result v2

    invoke-direct {p0, v2}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result v2

    .line 248
    invoke-static {v0, v1}, Landroidx/compose/foundation/text/input/internal/Interval;->getEnd-impl(J)I

    move-result v0

    invoke-direct {p0, v0}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapBufferToOriginalIndex(I)I

    move-result v0

    const/4 v1, 0x1

    .line 257
    invoke-static {p2}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getStartExpands-impl$foundation(I)Z

    move-result v3

    .line 254
    invoke-direct {p0, v2, v1, v3}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->originalIndexToGapBuffer(IZZ)I

    move-result v1

    const/4 v2, 0x0

    .line 260
    invoke-static {p2}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getEndExpands-impl$foundation(I)Z

    move-result v3

    invoke-direct {p0, v0, v2, v3}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->originalIndexToGapBuffer(IZZ)I

    move-result v0

    .line 263
    invoke-static {p2}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getStartExpands-impl$foundation(I)Z

    move-result v2

    invoke-static {p2}, Landroidx/compose/foundation/text/input/ExpandPolicy;->getEndExpands-impl$foundation(I)Z

    move-result p2

    invoke-static {v1, v0, v2, p2}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide v0

    .line 264
    iget-object p2, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide p0

    invoke-virtual {p2, p0, p1, v0, v1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->updateInterval-dxd_mtc(JJ)Z

    return-void
.end method

.method public final setGapEnd(I)V
    .locals 0

    .line 47
    iput p1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    return-void
.end method

.method public final setGapStart(I)V
    .locals 0

    .line 46
    iput p1, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    return-void
.end method

.method public final setItem$foundation(Landroidx/compose/foundation/text/input/TrackedRange;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R::TT;>(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "TR;>;TR;)V"
        }
    .end annotation

    .line 272
    iget-boolean v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->mutable:Z

    if-nez v0, :cond_0

    .line 273
    const-string v0, "This TextStyleBuffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 275
    :cond_0
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1, p2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->updateItem-Xc3goxU(JLjava/lang/Object;)Z

    return-void
.end method

.method public final setRange-FDrldGo$foundation(Landroidx/compose/foundation/text/input/TrackedRange;J)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/TrackedRange<",
            "*>;J)V"
        }
    .end annotation

    .line 217
    iget-boolean v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->mutable:Z

    if-nez v0, :cond_0

    .line 218
    const-string v0, "This TextStyleBuffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 220
    :cond_0
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v0

    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 221
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->getInterval-veTUMZY(J)J

    move-result-wide v0

    .line 223
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getStart-impl(J)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v0, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result v4

    invoke-direct {p0, v2, v3, v4}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->originalIndexToGapBuffer(IZZ)I

    move-result v2

    .line 224
    invoke-static {p2, p3}, Landroidx/compose/ui/text/TextRange;->getEnd-impl(J)I

    move-result p2

    const/4 p3, 0x0

    invoke-static {v0, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v3

    invoke-direct {p0, p2, p3, v3}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->originalIndexToGapBuffer(IZZ)I

    move-result p2

    .line 226
    invoke-static {v0, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getStartExpands-w2M8Wck(J)Z

    move-result p3

    invoke-static {v0, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBufferKt;->access$getEndExpands-w2M8Wck(J)Z

    move-result v0

    invoke-static {v2, p2, p3, v0}, Landroidx/compose/foundation/text/input/internal/Interval;->constructor-impl(IIZZ)J

    move-result-wide p2

    .line 227
    iget-object v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->getActiveIntervalHandle-tAAvWxc$foundation(Landroidx/compose/foundation/text/input/TrackedRange;)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1, p2, p3}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->updateInterval-dxd_mtc(JJ)Z

    return-void

    .line 220
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Reversed or collapsed range is not accepted."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final syncTo(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer<",
            "TT;>;)V"
        }
    .end annotation

    .line 74
    iget-boolean v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->mutable:Z

    if-nez v0, :cond_0

    .line 75
    const-string v0, "This buffer is immutable"

    invoke-static {v0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalStateException(Ljava/lang/String;)V

    .line 77
    :cond_0
    iget v0, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    iput v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapStart:I

    .line 78
    iget v0, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    iput v0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->gapEnd:I

    .line 79
    iget-object p0, p0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    iget-object p1, p1, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;->intervalTree:Landroidx/compose/foundation/text/input/internal/IntIntervalTree;

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/input/internal/IntIntervalTree;->syncTo(Landroidx/compose/foundation/text/input/internal/IntIntervalTree;)V

    return-void
.end method

.method public final toImmutable()Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/foundation/text/input/internal/TextStyleBuffer<",
            "TT;>;"
        }
    .end annotation

    .line 66
    new-instance v0, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;-><init>(Landroidx/compose/foundation/text/input/internal/TextStyleBuffer;Z)V

    return-object v0
.end method
