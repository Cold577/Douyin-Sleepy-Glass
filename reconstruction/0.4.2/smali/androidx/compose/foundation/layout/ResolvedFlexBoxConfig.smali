.class public final Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;
.super Ljava/lang/Object;
.source "FlexBox.kt"

# interfaces
.implements Landroidx/compose/foundation/layout/FlexBoxConfigScope;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFlexBox.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FlexBox.kt\nandroidx/compose/foundation/layout/ResolvedFlexBoxConfig\n+ 2 FlexBox.kt\nandroidx/compose/foundation/layout/FlexDirection$Companion\n+ 3 FlexBox.kt\nandroidx/compose/foundation/layout/FlexWrap$Companion\n+ 4 FlexBox.kt\nandroidx/compose/foundation/layout/FlexJustifyContent$Companion\n+ 5 FlexBox.kt\nandroidx/compose/foundation/layout/FlexAlignItems$Companion\n+ 6 FlexBox.kt\nandroidx/compose/foundation/layout/FlexAlignContent$Companion\n+ 7 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 8 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2719:1\n2076#1:2751\n2076#1:2754\n1311#2:2720\n1311#2:2730\n1311#2:2737\n1329#2:2738\n1311#2:2752\n1329#2:2753\n1311#2:2755\n1329#2:2756\n1366#3:2721\n1366#3:2731\n1374#3,10:2739\n1383#3:2749\n1586#4:2722\n1586#4:2732\n1411#5:2723\n1430#5:2728\n1430#5:2729\n1411#5:2733\n1430#5:2750\n1519#6:2724\n1519#6:2734\n118#7:2725\n118#7:2726\n118#7:2735\n118#7:2736\n1#8:2727\n*S KotlinDebug\n*F\n+ 1 FlexBox.kt\nandroidx/compose/foundation/layout/ResolvedFlexBoxConfig\n*L\n2088#1:2751\n2091#1:2754\n1972#1:2720\n2064#1:2730\n2076#1:2737\n2076#1:2738\n2088#1:2752\n2088#1:2753\n2091#1:2755\n2091#1:2756\n1974#1:2721\n2065#1:2731\n2079#1:2739,10\n2082#1:2749\n1976#1:2722\n2066#1:2732\n1978#1:2723\n2008#1:2728\n2014#1:2729\n2067#1:2733\n2085#1:2750\n1980#1:2724\n2068#1:2734\n1982#1:2725\n1984#1:2726\n2069#1:2735\n2070#1:2736\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0094\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0010\u000e\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0013\u0010\u0015\u001a\u00020\u0016*\u00020\u0017H\u0016\u00a2\u0006\u0004\u0008\u0018\u0010\u0019J\u0013\u0010\u001a\u001a\u00020\u0017*\u00020\u0016H\u0016\u00a2\u0006\u0004\u0008\u001b\u0010\u001cJ\u0017\u0010\"\u001a\u00020A2\u0006\u0010\u0006\u001a\u00020#H\u0016\u00a2\u0006\u0004\u0008B\u0010\'J\u0017\u0010)\u001a\u00020A2\u0006\u0010\u0006\u001a\u00020*H\u0016\u00a2\u0006\u0004\u0008C\u0010\'J\u0017\u0010-\u001a\u00020A2\u0006\u0010\u0006\u001a\u00020.H\u0016\u00a2\u0006\u0004\u0008D\u0010\'J\u0017\u00101\u001a\u00020A2\u0006\u0010\u0006\u001a\u000202H\u0016\u00a2\u0006\u0004\u0008E\u0010\'J\u0017\u0010F\u001a\u00020A2\u0006\u0010G\u001a\u00020\u0017H\u0016\u00a2\u0006\u0004\u0008H\u0010<J\u0010\u00101\u001a\u00020A2\u0006\u0010I\u001a\u00020\u0007H\u0016J\u001c\u00101\u001a\u00020A2\u0012\u0010J\u001a\u000e\u0012\u0004\u0012\u00020L\u0012\u0004\u0012\u00020M0KH\u0016J\u0017\u00105\u001a\u00020A2\u0006\u0010\u0006\u001a\u000206H\u0016\u00a2\u0006\u0004\u0008N\u0010\'J\u0017\u00109\u001a\u00020A2\u0006\u0010\u0006\u001a\u00020\u0017H\u0016\u00a2\u0006\u0004\u0008O\u0010<J\u0017\u0010>\u001a\u00020A2\u0006\u0010\u0006\u001a\u00020\u0017H\u0016\u00a2\u0006\u0004\u0008P\u0010<J\u001f\u0010F\u001a\u00020A2\u0006\u0010Q\u001a\u00020\u00172\u0006\u0010R\u001a\u00020\u0017H\u0016\u00a2\u0006\u0004\u0008S\u0010TJ\u0015\u0010U\u001a\u00020M2\u0006\u0010V\u001a\u00020WH\u0000\u00a2\u0006\u0002\u0008XJ\u001d\u0010Y\u001a\u00020A2\u0006\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u001d\u00a2\u0006\u0004\u0008Z\u0010[J\u0006\u0010c\u001a\u00020MJ\u0006\u0010d\u001a\u00020MJ\u0008\u0010e\u001a\u00020fH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u0008\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\"\u0010\u000c\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u000b@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u00108VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u00108VX\u0096\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0012R \u0010\u001e\u001a\u00020\u001d2\u0006\u0010\u0006\u001a\u00020\u001d@RX\u0096\u000e\u00a2\u0006\n\n\u0002\u0010!\u001a\u0004\u0008\u001f\u0010 R\u001c\u0010\"\u001a\u00020#X\u0080\u000e\u00a2\u0006\u0010\n\u0002\u0010(\u001a\u0004\u0008$\u0010%\"\u0004\u0008&\u0010\'R\u001c\u0010)\u001a\u00020*X\u0080\u000e\u00a2\u0006\u0010\n\u0002\u0010(\u001a\u0004\u0008+\u0010%\"\u0004\u0008,\u0010\'R\u001c\u0010-\u001a\u00020.X\u0080\u000e\u00a2\u0006\u0010\n\u0002\u0010(\u001a\u0004\u0008/\u0010%\"\u0004\u00080\u0010\'R\u001c\u00101\u001a\u000202X\u0080\u000e\u00a2\u0006\u0010\n\u0002\u0010(\u001a\u0004\u00083\u0010%\"\u0004\u00084\u0010\'R\u001c\u00105\u001a\u000206X\u0080\u000e\u00a2\u0006\u0010\n\u0002\u0010(\u001a\u0004\u00087\u0010%\"\u0004\u00088\u0010\'R\u001c\u00109\u001a\u00020\u0017X\u0080\u000e\u00a2\u0006\u0010\n\u0002\u0010=\u001a\u0004\u0008:\u0010\u0012\"\u0004\u0008;\u0010<R\u001c\u0010>\u001a\u00020\u0017X\u0080\u000e\u00a2\u0006\u0010\n\u0002\u0010=\u001a\u0004\u0008?\u0010\u0012\"\u0004\u0008@\u0010<R\u0012\u0010\\\u001a\u00020]8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008\\\u0010^R\u0012\u0010_\u001a\u00020]8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008_\u0010^R\u0012\u0010`\u001a\u00020]8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008`\u0010^R\u0012\u0010a\u001a\u00020]8\u00c6\u0002\u00a2\u0006\u0006\u001a\u0004\u0008b\u0010^\u00a8\u0006g"
    }
    d2 = {
        "Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;",
        "Landroidx/compose/foundation/layout/FlexBoxConfigScope;",
        "<init>",
        "()V",
        "_density",
        "Landroidx/compose/ui/unit/Density;",
        "value",
        "Landroidx/compose/ui/layout/AlignmentLine;",
        "baselineAlignmentLine",
        "getBaselineAlignmentLine",
        "()Landroidx/compose/ui/layout/AlignmentLine;",
        "Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;",
        "baselineAlignmentBlock",
        "getBaselineAlignmentBlock",
        "()Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;",
        "density",
        "",
        "getDensity",
        "()F",
        "fontScale",
        "getFontScale",
        "toSp",
        "Landroidx/compose/ui/unit/TextUnit;",
        "Landroidx/compose/ui/unit/Dp;",
        "toSp-0xMU5do",
        "(F)J",
        "toDp",
        "toDp-GaN1DYA",
        "(J)F",
        "Landroidx/compose/ui/unit/Constraints;",
        "constraints",
        "getConstraints-msEJaDk",
        "()J",
        "J",
        "direction",
        "Landroidx/compose/foundation/layout/FlexDirection;",
        "getDirection-T4wFHC8$foundation_layout",
        "()I",
        "setDirection-d5Yd7B0$foundation_layout",
        "(I)V",
        "I",
        "wrap",
        "Landroidx/compose/foundation/layout/FlexWrap;",
        "getWrap-7ziDAWk$foundation_layout",
        "setWrap-CLQ35Ag$foundation_layout",
        "justifyContent",
        "Landroidx/compose/foundation/layout/FlexJustifyContent;",
        "getJustifyContent-GomtQF4$foundation_layout",
        "setJustifyContent-q3qUS_E$foundation_layout",
        "alignItems",
        "Landroidx/compose/foundation/layout/FlexAlignItems;",
        "getAlignItems-20X20zU$foundation_layout",
        "setAlignItems-yvIbNKY$foundation_layout",
        "alignContent",
        "Landroidx/compose/foundation/layout/FlexAlignContent;",
        "getAlignContent-d9B3MrI$foundation_layout",
        "setAlignContent-RVFKNBI$foundation_layout",
        "rowGap",
        "getRowGap-D9Ej5fM$foundation_layout",
        "setRowGap-0680j_4$foundation_layout",
        "(F)V",
        "F",
        "columnGap",
        "getColumnGap-D9Ej5fM$foundation_layout",
        "setColumnGap-0680j_4$foundation_layout",
        "",
        "direction-d5Yd7B0",
        "wrap-CLQ35Ag",
        "justifyContent-q3qUS_E",
        "alignItems-yvIbNKY",
        "gap",
        "all",
        "gap-0680j_4",
        "alignmentLine",
        "alignmentLineBlock",
        "Lkotlin/Function1;",
        "Landroidx/compose/ui/layout/Measured;",
        "",
        "alignContent-RVFKNBI",
        "rowGap-0680j_4",
        "columnGap-0680j_4",
        "row",
        "column",
        "gap-YgX7TsA",
        "(FF)V",
        "getBaseline",
        "placeable",
        "Landroidx/compose/ui/layout/Placeable;",
        "getBaseline$foundation_layout",
        "prepare",
        "prepare-0kLqBqw",
        "(Landroidx/compose/ui/unit/Density;J)V",
        "isHorizontal",
        "",
        "()Z",
        "isWrapEnabled",
        "isCrossAxisReverse",
        "hasBaseline",
        "getHasBaseline",
        "mainAxisGap",
        "crossAxisGap",
        "toString",
        "",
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


# static fields
.field public static final $stable:I


# instance fields
.field private _density:Landroidx/compose/ui/unit/Density;

.field private alignContent:I

.field private alignItems:I

.field private baselineAlignmentBlock:Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;

.field private baselineAlignmentLine:Landroidx/compose/ui/layout/AlignmentLine;

.field private columnGap:F

.field private constraints:J

.field private direction:I

.field private justifyContent:I

.field private rowGap:F

.field private wrap:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    .line 1947
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1950
    invoke-static {}, Landroidx/compose/foundation/layout/FlexBoxKt;->getDefaultDensity()Landroidx/compose/ui/unit/Density;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->_density:Landroidx/compose/ui/unit/Density;

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1969
    invoke-static/range {v1 .. v6}, Landroidx/compose/ui/unit/ConstraintsKt;->Constraints$default(IIIIILjava/lang/Object;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->constraints:J

    .line 1972
    sget-object v0, Landroidx/compose/foundation/layout/FlexDirection;->Companion:Landroidx/compose/foundation/layout/FlexDirection$Companion;

    const/4 v0, 0x0

    .line 2720
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexDirection;->constructor-impl(I)I

    move-result v1

    .line 1972
    iput v1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->direction:I

    .line 1974
    sget-object v1, Landroidx/compose/foundation/layout/FlexWrap;->Companion:Landroidx/compose/foundation/layout/FlexWrap$Companion;

    .line 2721
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexWrap;->constructor-impl(I)I

    move-result v1

    .line 1974
    iput v1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->wrap:I

    .line 1976
    sget-object v1, Landroidx/compose/foundation/layout/FlexJustifyContent;->Companion:Landroidx/compose/foundation/layout/FlexJustifyContent$Companion;

    .line 2722
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexJustifyContent;->constructor-impl(I)I

    move-result v1

    .line 1976
    iput v1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->justifyContent:I

    .line 1978
    sget-object v1, Landroidx/compose/foundation/layout/FlexAlignItems;->Companion:Landroidx/compose/foundation/layout/FlexAlignItems$Companion;

    .line 2723
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexAlignItems;->constructor-impl(I)I

    move-result v1

    .line 1978
    iput v1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignItems:I

    .line 1980
    sget-object v1, Landroidx/compose/foundation/layout/FlexAlignContent;->Companion:Landroidx/compose/foundation/layout/FlexAlignContent$Companion;

    .line 2724
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexAlignContent;->constructor-impl(I)I

    move-result v0

    .line 1980
    iput v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignContent:I

    const/4 v0, 0x0

    .line 2725
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1982
    iput v1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    .line 2726
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 1984
    iput v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    return-void
.end method

.method static final alignItems$lambda$0(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/layout/Measured;)I
    .locals 0

    .line 2016
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method


# virtual methods
.method public alignContent-RVFKNBI(I)V
    .locals 0

    .line 2020
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignContent:I

    return-void
.end method

.method public alignItems(Landroidx/compose/ui/layout/AlignmentLine;)V
    .locals 1

    .line 2008
    sget-object v0, Landroidx/compose/foundation/layout/FlexAlignItems;->Companion:Landroidx/compose/foundation/layout/FlexAlignItems$Companion;

    const/4 v0, 0x4

    .line 2728
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexAlignItems;->constructor-impl(I)I

    move-result v0

    .line 2008
    iput v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignItems:I

    .line 2009
    iput-object p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentLine:Landroidx/compose/ui/layout/AlignmentLine;

    const/4 p1, 0x0

    .line 2010
    iput-object p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentBlock:Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;

    return-void
.end method

.method public alignItems(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/layout/Measured;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 2014
    sget-object v0, Landroidx/compose/foundation/layout/FlexAlignItems;->Companion:Landroidx/compose/foundation/layout/FlexAlignItems$Companion;

    const/4 v0, 0x4

    .line 2729
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexAlignItems;->constructor-impl(I)I

    move-result v0

    .line 2014
    iput v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignItems:I

    const/4 v0, 0x0

    .line 2015
    iput-object v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentLine:Landroidx/compose/ui/layout/AlignmentLine;

    .line 2016
    new-instance v0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;)V

    iput-object v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentBlock:Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;

    return-void
.end method

.method public alignItems-yvIbNKY(I)V
    .locals 0

    .line 1999
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignItems:I

    return-void
.end method

.method public columnGap-0680j_4(F)V
    .locals 0

    .line 2028
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    return-void
.end method

.method public final crossAxisGap()I
    .locals 2

    .line 2754
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getDirection-T4wFHC8$foundation_layout()I

    move-result v0

    sget-object v1, Landroidx/compose/foundation/layout/FlexDirection;->Companion:Landroidx/compose/foundation/layout/FlexDirection$Companion;

    const/4 v1, 0x0

    .line 2755
    invoke-static {v1}, Landroidx/compose/foundation/layout/FlexDirection;->constructor-impl(I)I

    move-result v1

    .line 2754
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/FlexDirection;->equals-impl0(II)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getDirection-T4wFHC8$foundation_layout()I

    move-result v0

    sget-object v1, Landroidx/compose/foundation/layout/FlexDirection;->Companion:Landroidx/compose/foundation/layout/FlexDirection$Companion;

    const/4 v1, 0x2

    .line 2756
    invoke-static {v1}, Landroidx/compose/foundation/layout/FlexDirection;->constructor-impl(I)I

    move-result v1

    .line 2754
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/FlexDirection;->equals-impl0(II)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2091
    iget v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    :goto_0
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->roundToPx-0680j_4(F)I

    move-result p0

    return p0

    :cond_0
    iget v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    goto :goto_0
.end method

.method public direction-d5Yd7B0(I)V
    .locals 0

    .line 1987
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->direction:I

    return-void
.end method

.method public gap-0680j_4(F)V
    .locals 0

    .line 2003
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    .line 2004
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    return-void
.end method

.method public gap-YgX7TsA(FF)V
    .locals 0

    .line 2032
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    .line 2033
    iput p2, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    return-void
.end method

.method public final getAlignContent-d9B3MrI$foundation_layout()I
    .locals 0

    .line 1980
    iget p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignContent:I

    return p0
.end method

.method public final getAlignItems-20X20zU$foundation_layout()I
    .locals 0

    .line 1978
    iget p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignItems:I

    return p0
.end method

.method public final getBaseline$foundation_layout(Landroidx/compose/ui/layout/Placeable;)I
    .locals 2

    .line 2038
    iget-object v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentBlock:Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;

    if-eqz v0, :cond_0

    .line 2039
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/compose/ui/layout/Measured;

    invoke-interface {v0, p1}, Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;->calculateAlignmentLinePosition(Landroidx/compose/ui/layout/Measured;)I

    move-result p0

    return p0

    .line 2040
    :cond_0
    iget-object v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentLine:Landroidx/compose/ui/layout/AlignmentLine;

    const/high16 v1, -0x80000000

    if-eqz v0, :cond_3

    .line 2041
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroidx/compose/ui/layout/Placeable;->get(Landroidx/compose/ui/layout/AlignmentLine;)I

    move-result v0

    if-eq v0, v1, :cond_1

    return v0

    .line 2046
    :cond_1
    iget-object p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentLine:Landroidx/compose/ui/layout/AlignmentLine;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    instance-of p0, p0, Landroidx/compose/ui/layout/VerticalAlignmentLine;

    if-eqz p0, :cond_2

    .line 2047
    invoke-virtual {p1}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result p0

    return p0

    .line 2049
    :cond_2
    invoke-virtual {p1}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result p0

    return p0

    .line 2054
    :cond_3
    invoke-static {}, Landroidx/compose/ui/layout/AlignmentLineKt;->getFirstBaseline()Landroidx/compose/ui/layout/HorizontalAlignmentLine;

    move-result-object p0

    check-cast p0, Landroidx/compose/ui/layout/AlignmentLine;

    invoke-virtual {p1, p0}, Landroidx/compose/ui/layout/Placeable;->get(Landroidx/compose/ui/layout/AlignmentLine;)I

    move-result p0

    if-eq p0, v1, :cond_4

    return p0

    .line 2055
    :cond_4
    invoke-virtual {p1}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result p0

    return p0
.end method

.method public final getBaselineAlignmentBlock()Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;
    .locals 0

    .line 1956
    iget-object p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentBlock:Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;

    return-object p0
.end method

.method public final getBaselineAlignmentLine()Landroidx/compose/ui/layout/AlignmentLine;
    .locals 0

    .line 1953
    iget-object p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentLine:Landroidx/compose/ui/layout/AlignmentLine;

    return-object p0
.end method

.method public final getColumnGap-D9Ej5fM$foundation_layout()F
    .locals 0

    .line 1984
    iget p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    return p0
.end method

.method public getConstraints-msEJaDk()J
    .locals 2

    .line 1969
    iget-wide v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->constraints:J

    return-wide v0
.end method

.method public getDensity()F
    .locals 0

    .line 1960
    iget-object p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->_density:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0}, Landroidx/compose/ui/unit/Density;->getDensity()F

    move-result p0

    return p0
.end method

.method public final getDirection-T4wFHC8$foundation_layout()I
    .locals 0

    .line 1972
    iget p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->direction:I

    return p0
.end method

.method public getFontScale()F
    .locals 0

    .line 1963
    iget-object p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->_density:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0}, Landroidx/compose/ui/unit/Density;->getFontScale()F

    move-result p0

    return p0
.end method

.method public final getHasBaseline()Z
    .locals 1

    .line 2085
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getAlignItems-20X20zU$foundation_layout()I

    move-result p0

    sget-object v0, Landroidx/compose/foundation/layout/FlexAlignItems;->Companion:Landroidx/compose/foundation/layout/FlexAlignItems$Companion;

    const/4 v0, 0x4

    .line 2750
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexAlignItems;->constructor-impl(I)I

    move-result v0

    .line 2085
    invoke-static {p0, v0}, Landroidx/compose/foundation/layout/FlexAlignItems;->equals-impl0(II)Z

    move-result p0

    return p0
.end method

.method public final getJustifyContent-GomtQF4$foundation_layout()I
    .locals 0

    .line 1976
    iget p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->justifyContent:I

    return p0
.end method

.method public final getRowGap-D9Ej5fM$foundation_layout()F
    .locals 0

    .line 1982
    iget p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    return p0
.end method

.method public final getWrap-7ziDAWk$foundation_layout()I
    .locals 0

    .line 1974
    iget p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->wrap:I

    return p0
.end method

.method public final isCrossAxisReverse()Z
    .locals 1

    .line 2082
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getWrap-7ziDAWk$foundation_layout()I

    move-result p0

    sget-object v0, Landroidx/compose/foundation/layout/FlexWrap;->Companion:Landroidx/compose/foundation/layout/FlexWrap$Companion;

    const/4 v0, 0x2

    .line 2749
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexWrap;->constructor-impl(I)I

    move-result v0

    .line 2082
    invoke-static {p0, v0}, Landroidx/compose/foundation/layout/FlexWrap;->equals-impl0(II)Z

    move-result p0

    return p0
.end method

.method public final isHorizontal()Z
    .locals 3

    .line 2076
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getDirection-T4wFHC8$foundation_layout()I

    move-result v0

    sget-object v1, Landroidx/compose/foundation/layout/FlexDirection;->Companion:Landroidx/compose/foundation/layout/FlexDirection$Companion;

    const/4 v1, 0x0

    .line 2737
    invoke-static {v1}, Landroidx/compose/foundation/layout/FlexDirection;->constructor-impl(I)I

    move-result v2

    .line 2076
    invoke-static {v0, v2}, Landroidx/compose/foundation/layout/FlexDirection;->equals-impl0(II)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getDirection-T4wFHC8$foundation_layout()I

    move-result p0

    sget-object v0, Landroidx/compose/foundation/layout/FlexDirection;->Companion:Landroidx/compose/foundation/layout/FlexDirection$Companion;

    const/4 v0, 0x2

    .line 2738
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexDirection;->constructor-impl(I)I

    move-result v0

    .line 2076
    invoke-static {p0, v0}, Landroidx/compose/foundation/layout/FlexDirection;->equals-impl0(II)Z

    move-result p0

    if-nez p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final isWrapEnabled()Z
    .locals 3

    .line 2079
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getWrap-7ziDAWk$foundation_layout()I

    move-result v0

    sget-object v1, Landroidx/compose/foundation/layout/FlexWrap;->Companion:Landroidx/compose/foundation/layout/FlexWrap$Companion;

    const/4 v1, 0x1

    .line 2739
    invoke-static {v1}, Landroidx/compose/foundation/layout/FlexWrap;->constructor-impl(I)I

    move-result v2

    .line 2079
    invoke-static {v0, v2}, Landroidx/compose/foundation/layout/FlexWrap;->equals-impl0(II)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getWrap-7ziDAWk$foundation_layout()I

    move-result p0

    sget-object v0, Landroidx/compose/foundation/layout/FlexWrap;->Companion:Landroidx/compose/foundation/layout/FlexWrap$Companion;

    const/4 v0, 0x2

    .line 2748
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexWrap;->constructor-impl(I)I

    move-result v0

    .line 2079
    invoke-static {p0, v0}, Landroidx/compose/foundation/layout/FlexWrap;->equals-impl0(II)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v1
.end method

.method public justifyContent-q3qUS_E(I)V
    .locals 0

    .line 1995
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->justifyContent:I

    return-void
.end method

.method public final mainAxisGap()I
    .locals 2

    .line 2751
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getDirection-T4wFHC8$foundation_layout()I

    move-result v0

    sget-object v1, Landroidx/compose/foundation/layout/FlexDirection;->Companion:Landroidx/compose/foundation/layout/FlexDirection$Companion;

    const/4 v1, 0x0

    .line 2752
    invoke-static {v1}, Landroidx/compose/foundation/layout/FlexDirection;->constructor-impl(I)I

    move-result v1

    .line 2751
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/FlexDirection;->equals-impl0(II)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->getDirection-T4wFHC8$foundation_layout()I

    move-result v0

    sget-object v1, Landroidx/compose/foundation/layout/FlexDirection;->Companion:Landroidx/compose/foundation/layout/FlexDirection$Companion;

    const/4 v1, 0x2

    .line 2753
    invoke-static {v1}, Landroidx/compose/foundation/layout/FlexDirection;->constructor-impl(I)I

    move-result v1

    .line 2751
    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/FlexDirection;->equals-impl0(II)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2088
    iget v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    :goto_0
    invoke-virtual {p0, v0}, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->roundToPx-0680j_4(F)I

    move-result p0

    return p0

    :cond_0
    iget v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    goto :goto_0
.end method

.method public final prepare-0kLqBqw(Landroidx/compose/ui/unit/Density;J)V
    .locals 0

    .line 2061
    iput-object p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->_density:Landroidx/compose/ui/unit/Density;

    .line 2062
    iput-wide p2, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->constraints:J

    .line 2064
    sget-object p1, Landroidx/compose/foundation/layout/FlexDirection;->Companion:Landroidx/compose/foundation/layout/FlexDirection$Companion;

    const/4 p1, 0x0

    .line 2730
    invoke-static {p1}, Landroidx/compose/foundation/layout/FlexDirection;->constructor-impl(I)I

    move-result p2

    .line 2064
    iput p2, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->direction:I

    .line 2065
    sget-object p2, Landroidx/compose/foundation/layout/FlexWrap;->Companion:Landroidx/compose/foundation/layout/FlexWrap$Companion;

    .line 2731
    invoke-static {p1}, Landroidx/compose/foundation/layout/FlexWrap;->constructor-impl(I)I

    move-result p2

    .line 2065
    iput p2, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->wrap:I

    .line 2066
    sget-object p2, Landroidx/compose/foundation/layout/FlexJustifyContent;->Companion:Landroidx/compose/foundation/layout/FlexJustifyContent$Companion;

    .line 2732
    invoke-static {p1}, Landroidx/compose/foundation/layout/FlexJustifyContent;->constructor-impl(I)I

    move-result p2

    .line 2066
    iput p2, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->justifyContent:I

    .line 2067
    sget-object p2, Landroidx/compose/foundation/layout/FlexAlignItems;->Companion:Landroidx/compose/foundation/layout/FlexAlignItems$Companion;

    .line 2733
    invoke-static {p1}, Landroidx/compose/foundation/layout/FlexAlignItems;->constructor-impl(I)I

    move-result p2

    .line 2067
    iput p2, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignItems:I

    .line 2068
    sget-object p2, Landroidx/compose/foundation/layout/FlexAlignContent;->Companion:Landroidx/compose/foundation/layout/FlexAlignContent$Companion;

    .line 2734
    invoke-static {p1}, Landroidx/compose/foundation/layout/FlexAlignContent;->constructor-impl(I)I

    move-result p1

    .line 2068
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignContent:I

    const/4 p1, 0x0

    .line 2735
    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p2

    .line 2069
    iput p2, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    .line 2736
    invoke-static {p1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result p1

    .line 2070
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    const/4 p1, 0x0

    .line 2071
    iput-object p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentLine:Landroidx/compose/ui/layout/AlignmentLine;

    .line 2072
    iput-object p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->baselineAlignmentBlock:Landroidx/compose/foundation/layout/AlignmentLineProviderBlock;

    return-void
.end method

.method public rowGap-0680j_4(F)V
    .locals 0

    .line 2024
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    return-void
.end method

.method public final setAlignContent-RVFKNBI$foundation_layout(I)V
    .locals 0

    .line 1980
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignContent:I

    return-void
.end method

.method public final setAlignItems-yvIbNKY$foundation_layout(I)V
    .locals 0

    .line 1978
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignItems:I

    return-void
.end method

.method public final setColumnGap-0680j_4$foundation_layout(F)V
    .locals 0

    .line 1984
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    return-void
.end method

.method public final setDirection-d5Yd7B0$foundation_layout(I)V
    .locals 0

    .line 1972
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->direction:I

    return-void
.end method

.method public final setJustifyContent-q3qUS_E$foundation_layout(I)V
    .locals 0

    .line 1976
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->justifyContent:I

    return-void
.end method

.method public final setRowGap-0680j_4$foundation_layout(F)V
    .locals 0

    .line 1982
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    return-void
.end method

.method public final setWrap-CLQ35Ag$foundation_layout(I)V
    .locals 0

    .line 1974
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->wrap:I

    return-void
.end method

.method public toDp-GaN1DYA(J)F
    .locals 0

    .line 1967
    iget-object p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->_density:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1, p2}, Landroidx/compose/ui/unit/Density;->toDp-GaN1DYA(J)F

    move-result p0

    return p0
.end method

.method public toSp-0xMU5do(F)J
    .locals 0

    .line 1965
    iget-object p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->_density:Landroidx/compose/ui/unit/Density;

    invoke-interface {p0, p1}, Landroidx/compose/ui/unit/Density;->toSp-0xMU5do(F)J

    move-result-wide p0

    return-wide p0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    .line 2096
    iget v0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->direction:I

    .line 2094
    invoke-static {v0}, Landroidx/compose/foundation/layout/FlexDirection;->toString-impl(I)Ljava/lang/String;

    move-result-object v0

    .line 2097
    iget v1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->wrap:I

    .line 2094
    invoke-static {v1}, Landroidx/compose/foundation/layout/FlexWrap;->toString-impl(I)Ljava/lang/String;

    move-result-object v1

    .line 2098
    iget v2, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->justifyContent:I

    .line 2094
    invoke-static {v2}, Landroidx/compose/foundation/layout/FlexJustifyContent;->toString-impl(I)Ljava/lang/String;

    move-result-object v2

    .line 2099
    iget v3, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignItems:I

    .line 2094
    invoke-static {v3}, Landroidx/compose/foundation/layout/FlexAlignItems;->toString-impl(I)Ljava/lang/String;

    move-result-object v3

    .line 2100
    iget v4, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->alignContent:I

    .line 2094
    invoke-static {v4}, Landroidx/compose/foundation/layout/FlexAlignContent;->toString-impl(I)Ljava/lang/String;

    move-result-object v4

    .line 2101
    iget v5, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->rowGap:F

    .line 2094
    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->toString-impl(F)Ljava/lang/String;

    move-result-object v5

    .line 2102
    iget p0, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->columnGap:F

    .line 2094
    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->toString-impl(F)Ljava/lang/String;

    move-result-object p0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\n        FlexBoxConfig(\n            direction = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ",\n            wrap = "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\n            justifyContent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\n            alignItems = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\n            alignContent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\n            rowGap = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\n            columnGap = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n        )\n    "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2105
    invoke-static {p0}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public wrap-CLQ35Ag(I)V
    .locals 0

    .line 1991
    iput p1, p0, Landroidx/compose/foundation/layout/ResolvedFlexBoxConfig;->wrap:I

    return-void
.end method
