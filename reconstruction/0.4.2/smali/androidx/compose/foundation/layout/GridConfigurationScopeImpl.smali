.class final Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;
.super Ljava/lang/Object;
.source "Grid.kt"

# interfaces
.implements Landroidx/compose/foundation/layout/GridConfigurationScope;
.implements Landroidx/compose/ui/unit/Density;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGrid.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Grid.kt\nandroidx/compose/foundation/layout/GridConfigurationScopeImpl\n+ 2 LongList.kt\nandroidx/collection/LongListKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 Grid.kt\nandroidx/compose/foundation/layout/GridFlow$Companion\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2455:1\n908#2:2456\n908#2:2457\n118#3:2458\n118#3:2459\n544#4:2460\n1#5:2461\n*S KotlinDebug\n*F\n+ 1 Grid.kt\nandroidx/compose/foundation/layout/GridConfigurationScopeImpl\n*L\n931#1:2456\n932#1:2457\n938#1:2458\n939#1:2459\n941#1:2460\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0086\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u0002\u0018\u00002\u00020\u00012\u00020\u0002B\u0017\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0017\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0019H\u0016\u00a2\u0006\u0004\u0008,\u0010\u001dJ\u0017\u0010)\u001a\u00020*2\u0006\u0010-\u001a\u00020.H\u0016\u00a2\u0006\u0004\u0008/\u0010\u001dJ\u0010\u0010)\u001a\u00020*2\u0006\u00100\u001a\u000201H\u0016J\u0017\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u000202H\u0016\u00a2\u0006\u0004\u00083\u00104J\u0017\u00105\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0019H\u0016\u00a2\u0006\u0004\u00086\u0010\u001dJ\u0017\u00105\u001a\u00020*2\u0006\u0010-\u001a\u00020.H\u0016\u00a2\u0006\u0004\u00087\u0010\u001dJ\u0010\u00105\u001a\u00020*2\u0006\u00100\u001a\u000201H\u0016J\u0017\u00105\u001a\u00020*2\u0006\u0010+\u001a\u000202H\u0016\u00a2\u0006\u0004\u00088\u00104J0\u00109\u001a\u00020*2\u0006\u0010:\u001a\u00020\u00132\u0006\u00105\u001a\u00020;2\u0006\u0010)\u001a\u00020;2\u0006\u0010<\u001a\u00020;2\u0006\u0010=\u001a\u00020;H\u0016J\u0017\u0010>\u001a\u00020*2\u0006\u0010?\u001a\u00020\u0019H\u0016\u00a2\u0006\u0004\u0008@\u0010\u001dJ\u001f\u0010>\u001a\u00020*2\u0006\u00105\u001a\u00020\u00192\u0006\u0010)\u001a\u00020\u0019H\u0016\u00a2\u0006\u0004\u0008A\u0010BJ\u0017\u0010\u0018\u001a\u00020*2\u0006\u0010>\u001a\u00020\u0019H\u0016\u00a2\u0006\u0004\u0008C\u0010\u001dJ\u0017\u0010\u001f\u001a\u00020*2\u0006\u0010>\u001a\u00020\u0019H\u0016\u00a2\u0006\u0004\u0008D\u0010\u001dJ\u0014\u0010E\u001a\u00020;*\u00020\u0019H\u0097\u0001\u00a2\u0006\u0004\u0008F\u0010GJ\u0014\u0010E\u001a\u00020;*\u00020HH\u0097\u0001\u00a2\u0006\u0004\u0008I\u0010JJ\u0014\u0010K\u001a\u00020\u0019*\u00020;H\u0097\u0001\u00a2\u0006\u0004\u0008L\u0010MJ\u0014\u0010K\u001a\u00020\u0019*\u000201H\u0097\u0001\u00a2\u0006\u0004\u0008L\u0010NJ\u0014\u0010K\u001a\u00020\u0019*\u00020HH\u0097\u0001\u00a2\u0006\u0004\u0008O\u0010PJ\u0014\u0010Q\u001a\u00020R*\u00020SH\u0097\u0001\u00a2\u0006\u0004\u0008T\u0010UJ\u0014\u0010V\u001a\u000201*\u00020\u0019H\u0097\u0001\u00a2\u0006\u0004\u0008W\u0010NJ\u0014\u0010V\u001a\u000201*\u00020HH\u0097\u0001\u00a2\u0006\u0004\u0008X\u0010PJ\r\u0010Y\u001a\u00020Z*\u00020[H\u0097\u0001J\u0014\u0010\\\u001a\u00020S*\u00020RH\u0097\u0001\u00a2\u0006\u0004\u0008]\u0010UJ\u0014\u0010^\u001a\u00020H*\u00020;H\u0097\u0001\u00a2\u0006\u0004\u0008_\u0010`J\u0014\u0010^\u001a\u00020H*\u000201H\u0097\u0001\u00a2\u0006\u0004\u0008_\u0010aJ\u0014\u0010^\u001a\u00020H*\u00020\u0019H\u0097\u0001\u00a2\u0006\u0004\u0008b\u0010aR\u0016\u0010\u0004\u001a\u00020\u0005X\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\n\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u000f\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0016\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0019\u0010\u0014\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0017R\u001c\u0010\u0018\u001a\u00020\u0019X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\u001e\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001dR\u001c\u0010\u001f\u001a\u00020\u0019X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\u001e\u001a\u0004\u0008 \u0010\u001b\"\u0004\u0008!\u0010\u001dR\u001c\u0010\"\u001a\u00020#X\u0096\u000e\u00a2\u0006\u0010\n\u0002\u0010(\u001a\u0004\u0008$\u0010%\"\u0004\u0008&\u0010\'R\u0014\u0010\u0003\u001a\u0002018\u0016X\u0097\u0005\u00a2\u0006\u0006\u001a\u0004\u0008c\u0010\u001bR\u0014\u0010d\u001a\u0002018\u0016X\u0097\u0005\u00a2\u0006\u0006\u001a\u0004\u0008e\u0010\u001b\u00a8\u0006f"
    }
    d2 = {
        "Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;",
        "Landroidx/compose/foundation/layout/GridConfigurationScope;",
        "Landroidx/compose/ui/unit/Density;",
        "density",
        "constraints",
        "Landroidx/compose/ui/unit/Constraints;",
        "<init>",
        "(Landroidx/compose/ui/unit/Density;JLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getConstraints-msEJaDk",
        "()J",
        "J",
        "columnSpecs",
        "Landroidx/collection/MutableLongList;",
        "getColumnSpecs",
        "()Landroidx/collection/MutableLongList;",
        "rowSpecs",
        "getRowSpecs",
        "_namedAreas",
        "Landroidx/collection/MutableObjectLongMap;",
        "",
        "namedAreas",
        "Landroidx/collection/ObjectLongMap;",
        "getNamedAreas",
        "()Landroidx/collection/ObjectLongMap;",
        "columnGap",
        "Landroidx/compose/ui/unit/Dp;",
        "getColumnGap-D9Ej5fM",
        "()F",
        "setColumnGap-0680j_4",
        "(F)V",
        "F",
        "rowGap",
        "getRowGap-D9Ej5fM",
        "setRowGap-0680j_4",
        "flow",
        "Landroidx/compose/foundation/layout/GridFlow;",
        "getFlow-ITJdzs4",
        "()I",
        "setFlow-4t4_IgM",
        "(I)V",
        "I",
        "column",
        "",
        "size",
        "column-0680j_4",
        "weight",
        "Landroidx/compose/foundation/layout/Fr;",
        "column-XZblgos",
        "percentage",
        "",
        "Landroidx/compose/foundation/layout/GridTrackSize;",
        "column-118E5d0",
        "(J)V",
        "row",
        "row-0680j_4",
        "row-XZblgos",
        "row-118E5d0",
        "area",
        "areaId",
        "",
        "rowSpan",
        "columnSpan",
        "gap",
        "all",
        "gap-0680j_4",
        "gap-YgX7TsA",
        "(FF)V",
        "columnGap-0680j_4",
        "rowGap-0680j_4",
        "roundToPx",
        "roundToPx-0680j_4",
        "(F)I",
        "Landroidx/compose/ui/unit/TextUnit;",
        "roundToPx--R2X_6o",
        "(J)I",
        "toDp",
        "toDp-u2uoSUM",
        "(I)F",
        "(F)F",
        "toDp-GaN1DYA",
        "(J)F",
        "toDpSize",
        "Landroidx/compose/ui/unit/DpSize;",
        "Landroidx/compose/ui/geometry/Size;",
        "toDpSize-k-rfVVM",
        "(J)J",
        "toPx",
        "toPx-0680j_4",
        "toPx--R2X_6o",
        "toRect",
        "Landroidx/compose/ui/geometry/Rect;",
        "Landroidx/compose/ui/unit/DpRect;",
        "toSize",
        "toSize-XkaWNTQ",
        "toSp",
        "toSp-kPz2Gy4",
        "(I)J",
        "(F)J",
        "toSp-0xMU5do",
        "getDensity",
        "fontScale",
        "getFontScale",
        "foundation-layout"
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
.field private final synthetic $$delegate_0:Landroidx/compose/ui/unit/Density;

.field private _namedAreas:Landroidx/collection/MutableObjectLongMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableObjectLongMap<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private columnGap:F

.field private final columnSpecs:Landroidx/collection/MutableLongList;

.field private final constraints:J

.field private flow:I

.field private rowGap:F

.field private final rowSpecs:Landroidx/collection/MutableLongList;


# direct methods
.method private constructor <init>(Landroidx/compose/ui/unit/Density;J)V
    .locals 1

    .line 929
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 930
    iput-object p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    .line 929
    iput-wide p2, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->constraints:J

    .line 2456
    new-instance p1, Landroidx/collection/MutableLongList;

    const/4 p2, 0x0

    const/4 p3, 0x1

    const/4 v0, 0x0

    invoke-direct {p1, p2, p3, v0}, Landroidx/collection/MutableLongList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 931
    iput-object p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnSpecs:Landroidx/collection/MutableLongList;

    .line 2457
    new-instance p1, Landroidx/collection/MutableLongList;

    invoke-direct {p1, p2, p3, v0}, Landroidx/collection/MutableLongList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 932
    iput-object p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowSpecs:Landroidx/collection/MutableLongList;

    const/4 p1, 0x0

    .line 2458
    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p3

    .line 938
    iput p3, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnGap:F

    .line 2459
    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p1

    .line 939
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowGap:F

    .line 941
    sget-object p1, Landroidx/compose/foundation/layout/GridFlow;->Companion:Landroidx/compose/foundation/layout/GridFlow$Companion;

    .line 2460
    invoke-static {p2}, Landroidx/compose/foundation/layout/GridFlow;->constructor-impl(I)I

    move-result p1

    .line 941
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->flow:I

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/compose/ui/unit/Density;JLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;-><init>(Landroidx/compose/ui/unit/Density;J)V

    return-void
.end method


# virtual methods
.method public area(Ljava/lang/Object;IIII)V
    .locals 6

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    .line 976
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "An area must specify at least a row or a column."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    const/16 v0, -0x3e8

    if-gt v0, p2, :cond_5

    const/16 v1, 0x3e9

    if-ge p2, v1, :cond_5

    if-gt v0, p3, :cond_4

    if-ge p3, v1, :cond_4

    const/4 v0, 0x1

    if-gt v0, p4, :cond_3

    if-ge p4, v1, :cond_3

    if-gt v0, p5, :cond_2

    if-ge p5, v1, :cond_2

    int-to-short p2, p2

    int-to-long v0, p2

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    const/16 p2, 0x30

    shl-long/2addr v0, p2

    int-to-short p2, p3

    int-to-long p2, p2

    and-long/2addr p2, v2

    const/16 v4, 0x20

    shl-long/2addr p2, v4

    int-to-short p4, p4

    int-to-long v4, p4

    and-long/2addr v4, v2

    const/16 p4, 0x10

    shl-long/2addr v4, p4

    int-to-short p4, p5

    int-to-long p4, p4

    and-long/2addr p4, v2

    or-long/2addr v0, p2

    or-long/2addr v0, v4

    or-long/2addr v0, p4

    .line 999
    iget-object p2, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->_namedAreas:Landroidx/collection/MutableObjectLongMap;

    if-nez p2, :cond_1

    invoke-static {}, Landroidx/collection/ObjectLongMapKt;->mutableObjectLongMapOf()Landroidx/collection/MutableObjectLongMap;

    move-result-object p2

    iput-object p2, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->_namedAreas:Landroidx/collection/MutableObjectLongMap;

    .line 1000
    :cond_1
    invoke-virtual {p2, p1, v0, v1}, Landroidx/collection/MutableObjectLongMap;->set(Ljava/lang/Object;J)V

    return-void

    .line 986
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "columnSpan must be between 1 and 1000"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 985
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "rowSpan must be between 1 and 1000"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 982
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "column must be between -1000 and 1000"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 979
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "row must be between -1000 and 1000"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public column(F)V
    .locals 2

    .line 952
    sget-object v0, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v0, p1}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->Percentage-9Tp3RV8(F)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->column-118E5d0(J)V

    return-void
.end method

.method public column-0680j_4(F)V
    .locals 2

    .line 944
    sget-object v0, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v0, p1}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->Fixed-psSkOvk(F)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->column-118E5d0(J)V

    return-void
.end method

.method public column-118E5d0(J)V
    .locals 0

    .line 956
    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnSpecs:Landroidx/collection/MutableLongList;

    invoke-virtual {p0, p1, p2}, Landroidx/collection/MutableLongList;->add(J)Z

    return-void
.end method

.method public column-XZblgos(F)V
    .locals 2

    .line 948
    sget-object v0, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v0, p1}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->Flex-KGB9zo8(F)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->column-118E5d0(J)V

    return-void
.end method

.method public columnGap-0680j_4(F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    .line 1018
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnGap:F

    return-void

    .line 1017
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Column gap must be non-negative"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public gap-0680j_4(F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    .line 1005
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnGap:F

    .line 1006
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowGap:F

    return-void

    .line 1004
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Gap must be non-negative"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public gap-YgX7TsA(FF)V
    .locals 2

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_1

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_0

    .line 1012
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowGap:F

    .line 1013
    iput p2, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnGap:F

    return-void

    .line 1011
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Column gap must be non-negative"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1010
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Row gap must be non-negative"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final getColumnGap-D9Ej5fM()F
    .locals 0

    .line 938
    iget p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnGap:F

    return p0
.end method

.method public final getColumnSpecs()Landroidx/collection/MutableLongList;
    .locals 0

    .line 931
    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnSpecs:Landroidx/collection/MutableLongList;

    return-object p0
.end method

.method public getConstraints-msEJaDk()J
    .locals 2

    .line 929
    iget-wide v0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->constraints:J

    return-wide v0
.end method

.method public getDensity()F
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0}, Landroidx/compose/ui/unit/Density;->getDensity()F

    move-result p0

    return p0
.end method

.method public getFlow-ITJdzs4()I
    .locals 0

    .line 941
    iget p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->flow:I

    return p0
.end method

.method public getFontScale()F
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0}, Landroidx/compose/ui/unit/Density;->getFontScale()F

    move-result p0

    return p0
.end method

.method public final getNamedAreas()Landroidx/collection/ObjectLongMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/collection/ObjectLongMap<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 936
    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->_namedAreas:Landroidx/collection/MutableObjectLongMap;

    check-cast p0, Landroidx/collection/ObjectLongMap;

    return-object p0
.end method

.method public final getRowGap-D9Ej5fM()F
    .locals 0

    .line 939
    iget p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowGap:F

    return p0
.end method

.method public final getRowSpecs()Landroidx/collection/MutableLongList;
    .locals 0

    .line 932
    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowSpecs:Landroidx/collection/MutableLongList;

    return-object p0
.end method

.method public roundToPx--R2X_6o(J)I
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1, p2}, Landroidx/compose/ui/unit/Density;->roundToPx--R2X_6o(J)I

    move-result p0

    return p0
.end method

.method public roundToPx-0680j_4(F)I
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result p0

    return p0
.end method

.method public row(F)V
    .locals 2

    .line 968
    sget-object v0, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v0, p1}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->Percentage-9Tp3RV8(F)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->row-118E5d0(J)V

    return-void
.end method

.method public row-0680j_4(F)V
    .locals 2

    .line 960
    sget-object v0, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v0, p1}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->Fixed-psSkOvk(F)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->row-118E5d0(J)V

    return-void
.end method

.method public row-118E5d0(J)V
    .locals 0

    .line 972
    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowSpecs:Landroidx/collection/MutableLongList;

    invoke-virtual {p0, p1, p2}, Landroidx/collection/MutableLongList;->add(J)Z

    return-void
.end method

.method public row-XZblgos(F)V
    .locals 2

    .line 964
    sget-object v0, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v0, p1}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->Flex-KGB9zo8(F)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->row-118E5d0(J)V

    return-void
.end method

.method public rowGap-0680j_4(F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    .line 1023
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowGap:F

    return-void

    .line 1022
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Row gap must be non-negative"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final setColumnGap-0680j_4(F)V
    .locals 0

    .line 938
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->columnGap:F

    return-void
.end method

.method public setFlow-4t4_IgM(I)V
    .locals 0

    .line 941
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->flow:I

    return-void
.end method

.method public final setRowGap-0680j_4(F)V
    .locals 0

    .line 939
    iput p1, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->rowGap:F

    return-void
.end method

.method public toDp-GaN1DYA(J)F
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1, p2}, Landroidx/compose/ui/unit/Density;->toDp-GaN1DYA(J)F

    move-result p0

    return p0
.end method

.method public toDp-u2uoSUM(F)F
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->toDp-u2uoSUM(F)F

    move-result p0

    return p0
.end method

.method public toDp-u2uoSUM(I)F
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->toDp-u2uoSUM(I)F

    move-result p0

    return p0
.end method

.method public toDpSize-k-rfVVM(J)J
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1, p2}, Landroidx/compose/ui/unit/Density;->toDpSize-k-rfVVM(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public toPx--R2X_6o(J)F
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1, p2}, Landroidx/compose/ui/unit/Density;->toPx--R2X_6o(J)F

    move-result p0

    return p0
.end method

.method public toPx-0680j_4(F)F
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->toPx-0680j_4(F)F

    move-result p0

    return p0
.end method

.method public toRect(Landroidx/compose/ui/unit/DpRect;)Landroidx/compose/ui/geometry/Rect;
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->toRect(Landroidx/compose/ui/unit/DpRect;)Landroidx/compose/ui/geometry/Rect;

    move-result-object p0

    return-object p0
.end method

.method public toSize-XkaWNTQ(J)J
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1, p2}, Landroidx/compose/ui/unit/Density;->toSize-XkaWNTQ(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public toSp-0xMU5do(F)J
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->toSp-0xMU5do(F)J

    move-result-wide p0

    return-wide p0
.end method

.method public toSp-kPz2Gy4(F)J
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->toSp-kPz2Gy4(F)J

    move-result-wide p0

    return-wide p0
.end method

.method public toSp-kPz2Gy4(I)J
    .locals 0

    iget-object p0, p0, Landroidx/compose/foundation/layout/GridConfigurationScopeImpl;->$$delegate_0:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->toSp-kPz2Gy4(I)J

    move-result-wide p0

    return-wide p0
.end method
