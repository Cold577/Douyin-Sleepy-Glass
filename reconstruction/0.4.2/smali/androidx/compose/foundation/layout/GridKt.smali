.class public final Landroidx/compose/foundation/layout/GridKt;
.super Ljava/lang/Object;
.source "Grid.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGrid.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Grid.kt\nandroidx/compose/foundation/layout/GridKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 4 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 5 LongList.kt\nandroidx/collection/LongList\n+ 6 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n+ 7 ObjectLongMap.kt\nandroidx/collection/ObjectLongMap\n+ 8 Grid.kt\nandroidx/compose/foundation/layout/GridFlow$Companion\n+ 9 IntSize.kt\nandroidx/compose/ui/unit/IntSizeKt\n+ 10 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 11 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 12 ObjectList.kt\nandroidx/collection/ObjectList\n+ 13 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 14 IntList.kt\nandroidx/collection/IntList\n*L\n1#1,2455:1\n1047#2,6:2456\n81#3,6:2462\n88#3,6:2477\n96#3:2486\n402#4,9:2468\n411#4,3:2483\n65#5:2487\n65#5:2488\n65#5:2508\n65#5:2512\n65#5:2516\n65#5:2557\n65#5:2558\n35#6,3:2489\n39#6:2498\n438#7:2492\n544#8:2493\n549#8:2494\n544#8:2495\n544#8:2496\n544#8:2497\n30#9:2499\n30#9:2574\n30#9:2576\n80#10:2500\n80#10:2575\n80#10:2577\n1#11:2501\n287#12,6:2502\n287#12,6:2517\n287#12,6:2523\n287#12,6:2529\n287#12,6:2535\n287#12,6:2541\n287#12,6:2547\n287#12,4:2553\n292#12:2559\n287#12,4:2570\n292#12:2578\n128#13:2509\n128#13:2510\n128#13:2513\n128#13:2514\n366#14:2511\n366#14:2515\n363#14:2560\n65#14:2561\n251#14,6:2562\n74#14:2568\n74#14:2569\n*S KotlinDebug\n*F\n+ 1 Grid.kt\nandroidx/compose/foundation/layout/GridKt\n*L\n108#1:2456,6\n110#1:2462,6\n110#1:2477,6\n110#1:2486\n110#1:2468,9\n110#1:2483,3\n1131#1:2487\n1132#1:2488\n1621#1:2508\n1793#1:2512\n1959#1:2516\n2195#1:2557\n2252#1:2558\n1171#1:2489,3\n1171#1:2498\n1189#1:2492\n1236#1:2493\n1253#1:2494\n1273#1:2495\n1302#1:2496\n1346#1:2497\n1361#1:2499\n2413#1:2574\n2414#1:2576\n1361#1:2500\n2413#1:2575\n2414#1:2577\n1480#1:2502,6\n1989#1:2517,6\n2001#1:2523,6\n2018#1:2529,6\n2036#1:2535,6\n2059#1:2541,6\n2091#1:2547,6\n2175#1:2553,4\n2175#1:2559\n2379#1:2570,4\n2379#1:2578\n1627#1:2509\n1673#1:2510\n1799#1:2513\n1881#1:2514\n1698#1:2511\n1912#1:2515\n2307#1:2560\n2320#1:2561\n2323#1:2562,6\n2337#1:2568\n2345#1:2569\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00ca\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0015\n\u0002\u0008\u000b\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0010\t\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001aQ\u0010\u0000\u001a\u00020\u00012\u0019\u0008\u0008\u0010\u0002\u001a\u0013\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00010\u0003\u00a2\u0006\u0002\u0008\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u001c\u0010\u0008\u001a\u0018\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00010\u0003\u00a2\u0006\u0002\u0008\n\u00a2\u0006\u0002\u0008\u0005H\u0087\u0008\u00a2\u0006\u0002\u0010\u000b\u001a%\u0010\u000c\u001a\u00020\u0001*\u00020\u00042\u0012\u0010\r\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u000f0\u000e\"\u00020\u000fH\u0007\u00a2\u0006\u0002\u0010\u0010\u001a%\u0010\u0011\u001a\u00020\u0001*\u00020\u00042\u0012\u0010\r\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u000f0\u000e\"\u00020\u000fH\u0007\u00a2\u0006\u0002\u0010\u0010\u001aE\u0010\u0012\u001a\u00020\u00132\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u001a\u001a\u00020\u001b2\u000e\u0010\u001c\u001a\n\u0012\u0004\u0012\u00020\u001e\u0018\u00010\u001dH\u0002\u00a2\u0006\u0004\u0008\u001f\u0010 \u001a0\u0010%\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010&*\u0008\u0012\u0004\u0012\u0002H&0\'2\u0016\u0010(\u001a\u0012\u0012\u0004\u0012\u0002H&0\"j\u0008\u0012\u0004\u0012\u0002H&`$H\u0002\u001a\u0018\u0010+\u001a\u00020*2\u0006\u0010,\u001a\u00020*2\u0006\u0010-\u001a\u00020*H\u0002\u001a]\u0010.\u001a\u00020/2\u0006\u00100\u001a\u0002012\u000c\u00102\u001a\u0008\u0012\u0004\u0012\u00020#0\'2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00182\u0006\u00103\u001a\u00020*2\u0006\u00104\u001a\u00020*2\u0006\u00105\u001a\u0002062\u0006\u00107\u001a\u0002082\u0006\u00109\u001a\u000208H\u0002\u00a2\u0006\u0004\u0008:\u0010;\u001ak\u0010<\u001a\u00020*2\u0006\u00100\u001a\u0002012\u0006\u0010=\u001a\u00020\u00182\u0006\u0010>\u001a\u00020*2\u0006\u0010?\u001a\u00020*2\u0006\u0010@\u001a\u00020A2\u0014\u0010B\u001a\u0010\u0012\u000c\u0012\n\u0012\u0004\u0012\u00020#\u0018\u00010\'0\u000e2\u0006\u00105\u001a\u0002062\u000c\u00102\u001a\u0008\u0012\u0004\u0012\u00020#0\'2\u0006\u00107\u001a\u00020*H\u0002\u00a2\u0006\u0004\u0008C\u0010D\u001a{\u0010E\u001a\u00020*2\u0006\u00100\u001a\u0002012\u0006\u0010=\u001a\u00020\u00182\u0006\u0010>\u001a\u00020*2\u0006\u0010?\u001a\u00020*2\u0006\u0010@\u001a\u00020A2\u0014\u0010F\u001a\u0010\u0012\u000c\u0012\n\u0012\u0004\u0012\u00020#\u0018\u00010\'0\u000e2\u0006\u00105\u001a\u0002062\u0006\u0010G\u001a\u00020A2\u000c\u00102\u001a\u0008\u0012\u0004\u0012\u00020#0\'2\u0006\u00109\u001a\u00020*2\u0006\u00107\u001a\u00020*H\u0002\u00a2\u0006\u0004\u0008H\u0010I\u001a0\u0010J\u001a\u00020*2\u0006\u0010@\u001a\u00020A2\u0006\u0010K\u001a\u00020*2\u0006\u0010L\u001a\u00020M2\u0006\u0010>\u001a\u00020*2\u0006\u0010=\u001a\u00020\u0018H\u0002\u001a\u0018\u0010N\u001a\u00020*2\u000e\u0010O\u001a\n\u0012\u0004\u0012\u00020#\u0018\u00010\'H\u0002\u001a\u0018\u0010P\u001a\u00020*2\u000e\u0010O\u001a\n\u0012\u0004\u0012\u00020#\u0018\u00010\'H\u0002\u001a0\u0010Q\u001a\u00020*2\u000e\u0010O\u001a\n\u0012\u0004\u0012\u00020#\u0018\u00010\'2\u0006\u0010G\u001a\u00020A2\u0006\u0010R\u001a\u00020*2\u0006\u00107\u001a\u00020*H\u0002\u001a0\u0010S\u001a\u00020*2\u000e\u0010O\u001a\n\u0012\u0004\u0012\u00020#\u0018\u00010\'2\u0006\u0010G\u001a\u00020A2\u0006\u0010R\u001a\u00020*2\u0006\u00107\u001a\u00020*H\u0002\u001a\u0018\u0010T\u001a\u00020U2\u000e\u0010O\u001a\n\u0012\u0004\u0012\u00020#\u0018\u00010\'H\u0002\u001a0\u0010V\u001a\u00020U2\u000e\u0010O\u001a\n\u0012\u0004\u0012\u00020#\u0018\u00010\'2\u0006\u0010G\u001a\u00020A2\u0006\u0010R\u001a\u00020*2\u0006\u00107\u001a\u00020*H\u0002\u001a(\u0010W\u001a\u00020*2\u0006\u0010X\u001a\u00020#2\u0006\u0010G\u001a\u00020A2\u0006\u0010R\u001a\u00020*2\u0006\u00107\u001a\u00020*H\u0002\u001aW\u0010Y\u001a\u00020\u00012\u0006\u0010=\u001a\u00020\u00182\u0006\u0010Z\u001a\u00020A2\u000c\u00102\u001a\u0008\u0012\u0004\u0012\u00020#0\'2\u0006\u0010[\u001a\u00020\\2\u0006\u00105\u001a\u0002062\u0008\u0010]\u001a\u0004\u0018\u00010A2\u0006\u0010^\u001a\u00020*2\u0006\u0010_\u001a\u00020*H\u0002\u00a2\u0006\u0004\u0008`\u0010a\u001a(\u0010b\u001a\u00020\u00012\u0006\u0010c\u001a\u00020d2\u0006\u0010@\u001a\u00020A2\u0006\u0010e\u001a\u00020A2\u0006\u0010?\u001a\u00020*H\u0002\u001a&\u0010f\u001a\u00020\u00012\u000c\u00102\u001a\u0008\u0012\u0004\u0012\u00020#0\'2\u0006\u0010g\u001a\u00020/2\u0006\u0010h\u001a\u00020iH\u0002\u001a\u0018\u0010j\u001a\u00020A2\u0006\u0010Z\u001a\u00020A2\u0006\u0010k\u001a\u00020*H\u0002\"\u001e\u0010!\u001a\u0012\u0012\u0004\u0012\u00020#0\"j\u0008\u0012\u0004\u0012\u00020#`$X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010)\u001a\u00020*X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006l"
    }
    d2 = {
        "Grid",
        "",
        "config",
        "Lkotlin/Function1;",
        "Landroidx/compose/foundation/layout/GridConfigurationScope;",
        "Lkotlin/ExtensionFunctionType;",
        "modifier",
        "Landroidx/compose/ui/Modifier;",
        "content",
        "Landroidx/compose/foundation/layout/GridScope;",
        "Landroidx/compose/runtime/Composable;",
        "(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V",
        "columns",
        "specs",
        "",
        "Landroidx/compose/foundation/layout/GridTrackSpec;",
        "(Landroidx/compose/foundation/layout/GridConfigurationScope;[Landroidx/compose/foundation/layout/GridTrackSpec;)V",
        "rows",
        "resolveGridItemIndices",
        "Landroidx/compose/foundation/layout/ResolvedGridItemIndicesResult;",
        "measurables",
        "",
        "Landroidx/compose/ui/layout/Measurable;",
        "columnSpecs",
        "Landroidx/collection/LongList;",
        "rowSpecs",
        "flow",
        "Landroidx/compose/foundation/layout/GridFlow;",
        "namedAreas",
        "Landroidx/collection/ObjectLongMap;",
        "",
        "resolveGridItemIndices-XZ-fnow",
        "(Ljava/util/List;Landroidx/collection/LongList;Landroidx/collection/LongList;ILandroidx/collection/ObjectLongMap;)Landroidx/compose/foundation/layout/ResolvedGridItemIndicesResult;",
        "GridItemsComparator",
        "Ljava/util/Comparator;",
        "Landroidx/compose/foundation/layout/GridItem;",
        "Lkotlin/Comparator;",
        "sortWith",
        "T",
        "Landroidx/collection/MutableObjectList;",
        "comparator",
        "UnspecifiedResolvedIndex",
        "",
        "resolveToZeroBasedIndex",
        "index",
        "maxCount",
        "calculateGridTrackSizes",
        "Landroidx/compose/foundation/layout/GridTrackSizes;",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "gridItems",
        "totalColCount",
        "totalRowCount",
        "constraints",
        "Landroidx/compose/ui/unit/Constraints;",
        "columnGap",
        "Landroidx/compose/ui/unit/Dp;",
        "rowGap",
        "calculateGridTrackSizes-cMe430U",
        "(Landroidx/compose/ui/unit/Density;Landroidx/collection/MutableObjectList;Landroidx/collection/LongList;Landroidx/collection/LongList;IIJFF)Landroidx/compose/foundation/layout/GridTrackSizes;",
        "calculateColumnWidths",
        "explicitSpecs",
        "totalCount",
        "availableSpace",
        "outSizes",
        "",
        "itemsByColumn",
        "calculateColumnWidths-O3s9Psw",
        "(Landroidx/compose/ui/unit/Density;Landroidx/collection/LongList;II[I[Landroidx/collection/MutableObjectList;JLandroidx/collection/MutableObjectList;I)I",
        "calculateRowHeights",
        "itemsByRow",
        "columnWidths",
        "calculateRowHeights-G-0elyg",
        "(Landroidx/compose/ui/unit/Density;Landroidx/collection/LongList;II[I[Landroidx/collection/MutableObjectList;J[ILandroidx/collection/MutableObjectList;II)I",
        "distributeFlexSpaceAndGetTotal",
        "availableTrackSpace",
        "totalFlex",
        "",
        "calculateMaxIntrinsicWidth",
        "items",
        "calculateMinIntrinsicWidth",
        "calculateMaxIntrinsicHeight",
        "fallbackWidth",
        "calculateMinIntrinsicHeight",
        "calculateMinMaxIntrinsicWidth",
        "",
        "calculateMinMaxIntrinsicHeight",
        "getSpannedWidth",
        "item",
        "distributeSpanningSpace",
        "sizes",
        "isRowAxis",
        "",
        "crossAxisSizes",
        "mainAxisGap",
        "crossAxisGap",
        "distributeSpanningSpace-7Fe8Tnw",
        "(Landroidx/collection/LongList;[ILandroidx/collection/MutableObjectList;ZJ[III)V",
        "expandAutoTracks",
        "autoTrackIndices",
        "Landroidx/collection/MutableIntList;",
        "maxSizes",
        "measureItems",
        "trackSizes",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "calculateTrackOffsets",
        "gapPx",
        "foundation-layout"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final GridItemsComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;"
        }
    .end annotation
.end field

.field private static final UnspecifiedResolvedIndex:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1369
    new-instance v0, Landroidx/compose/foundation/layout/GridKt$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/compose/foundation/layout/GridKt$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Landroidx/compose/foundation/layout/GridKt;->GridItemsComparator:Ljava/util/Comparator;

    return-void
.end method

.method public static final Grid(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/foundation/layout/GridConfigurationScope;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/ui/Modifier;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Landroidx/compose/foundation/layout/GridScope;",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "II)V"
        }
    .end annotation

    const v0, 0x5ead1b6a

    const-string v1, "CC(Grid)N(config,modifier,content)101@4528L28,107@4832L45,109@4883L132:Grid.kt#2w3rfo"

    .line 99
    invoke-static {p3, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_0

    .line 97
    sget-object p1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast p1, Landroidx/compose/ui/Modifier;

    :cond_0
    and-int/lit8 p5, p4, 0xe

    .line 102
    invoke-static {p0, p3, p5}, Landroidx/compose/runtime/SnapshotStateKt;->rememberUpdatedState(Ljava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/State;

    move-result-object p0

    const p5, 0x67d43837

    const-string v0, "CC(remember):Grid.kt#9igjgp"

    .line 108
    invoke-static {p3, p5, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 2456
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p5

    .line 2457
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne p5, v0, :cond_1

    .line 108
    new-instance p5, Landroidx/compose/foundation/layout/GridMeasurePolicy;

    invoke-direct {p5, p0}, Landroidx/compose/foundation/layout/GridMeasurePolicy;-><init>(Landroidx/compose/runtime/State;)V

    .line 2459
    invoke-interface {p3, p5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 108
    :cond_1
    check-cast p5, Landroidx/compose/foundation/layout/GridMeasurePolicy;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 113
    check-cast p5, Landroidx/compose/ui/layout/MeasurePolicy;

    const p0, -0x451e1427

    .line 110
    const-string v0, "CC(Layout)N(content,modifier,measurePolicy)81@3355L27,84@3521L415:Layout.kt#80mrfh"

    .line 2462
    invoke-static {p3, p0, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const/4 p0, 0x0

    .line 2463
    invoke-static {p3, p0}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHashCode(Landroidx/compose/runtime/Composer;I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    .line 2464
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v0

    .line 2465
    invoke-static {p3, p1}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p1

    .line 2467
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v1

    const v2, -0x20f7d59c

    .line 2466
    const-string v3, "CC(ReusableComposeNode)N(factory,update,content)410@16216L9:Composables.kt#9igjgp"

    .line 2468
    invoke-static {p3, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 2469
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v2

    instance-of v2, v2, Landroidx/compose/runtime/Applier;

    if-nez v2, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 2470
    :cond_2
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 2471
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2472
    invoke-interface {p3, v1}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    .line 2474
    :cond_3
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 2476
    :goto_0
    invoke-static {p3}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v1

    .line 2477
    sget-object v2, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-static {v1, p5, v2}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 2478
    sget-object p5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object p5

    invoke-static {v1, v0, p5}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 2479
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    sget-object p5, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p5}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object p5

    invoke-static {v1, p0, p5}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 2480
    sget-object p0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getApplyOnDeactivatedNodeAssertion()Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-static {v1, p0}, Landroidx/compose/runtime/Updater;->reconcile-impl(Landroidx/compose/runtime/Composer;Lkotlin/jvm/functions/Function1;)V

    .line 2481
    sget-object p0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object p0

    invoke-static {v1, p1, p0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    const p0, 0x4f73e95

    .line 2483
    const-string p1, "C110@4929L9:Grid.kt#2w3rfo"

    .line 111
    invoke-static {p3, p0, p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object p0, Landroidx/compose/foundation/layout/GridScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/GridScopeInstance;

    shr-int/lit8 p4, p4, 0x3

    and-int/lit8 p4, p4, 0x70

    or-int/lit8 p4, p4, 0x6

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p0, p3, p1}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 2484
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 2468
    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 2462
    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 99
    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-void
.end method

.method static final GridItemsComparator$lambda$0(Landroidx/compose/foundation/layout/GridItem;Landroidx/compose/foundation/layout/GridItem;)I
    .locals 2

    .line 1370
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/GridItem;->getRow()I

    move-result v0

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/GridItem;->getRow()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 1371
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result p0

    invoke-virtual {p1}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$calculateGridTrackSizes-cMe430U(Landroidx/compose/ui/unit/Density;Landroidx/collection/MutableObjectList;Landroidx/collection/LongList;Landroidx/collection/LongList;IIJFF)Landroidx/compose/foundation/layout/GridTrackSizes;
    .locals 0

    .line 1
    invoke-static/range {p0 .. p9}, Landroidx/compose/foundation/layout/GridKt;->calculateGridTrackSizes-cMe430U(Landroidx/compose/ui/unit/Density;Landroidx/collection/MutableObjectList;Landroidx/collection/LongList;Landroidx/collection/LongList;IIJFF)Landroidx/compose/foundation/layout/GridTrackSizes;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$calculateTrackOffsets([II)[I
    .locals 0

    .line 1
    invoke-static {p0, p1}, Landroidx/compose/foundation/layout/GridKt;->calculateTrackOffsets([II)[I

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$measureItems(Landroidx/collection/MutableObjectList;Landroidx/compose/foundation/layout/GridTrackSizes;Landroidx/compose/ui/unit/LayoutDirection;)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Landroidx/compose/foundation/layout/GridKt;->measureItems(Landroidx/collection/MutableObjectList;Landroidx/compose/foundation/layout/GridTrackSizes;Landroidx/compose/ui/unit/LayoutDirection;)V

    return-void
.end method

.method public static final synthetic access$resolveGridItemIndices-XZ-fnow(Ljava/util/List;Landroidx/collection/LongList;Landroidx/collection/LongList;ILandroidx/collection/ObjectLongMap;)Landroidx/compose/foundation/layout/ResolvedGridItemIndicesResult;
    .locals 0

    .line 1
    invoke-static {p0, p1, p2, p3, p4}, Landroidx/compose/foundation/layout/GridKt;->resolveGridItemIndices-XZ-fnow(Ljava/util/List;Landroidx/collection/LongList;Landroidx/collection/LongList;ILandroidx/collection/ObjectLongMap;)Landroidx/compose/foundation/layout/ResolvedGridItemIndicesResult;

    move-result-object p0

    return-object p0
.end method

.method private static final calculateColumnWidths-O3s9Psw(Landroidx/compose/ui/unit/Density;Landroidx/collection/LongList;II[I[Landroidx/collection/MutableObjectList;JLandroidx/collection/MutableObjectList;I)I
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/collection/LongList;",
            "II[I[",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;J",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;I)I"
        }
    .end annotation

    move-object/from16 v0, p1

    move/from16 v9, p2

    move/from16 v1, p3

    const/4 v2, 0x0

    if-nez v9, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v9, -0x1

    mul-int v3, v3, p9

    .line 1599
    invoke-static {v3, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    const v10, 0x7fffffff

    if-ne v1, v10, :cond_1

    move v11, v10

    goto :goto_0

    :cond_1
    sub-int/2addr v1, v3

    .line 1607
    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    move v11, v1

    .line 1611
    :goto_0
    new-instance v12, Landroidx/collection/MutableIntList;

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-direct {v12, v2, v3, v1}, Landroidx/collection/MutableIntList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1614
    new-array v13, v9, [I

    const/4 v1, 0x0

    move v14, v1

    :goto_1
    if-ge v2, v9, :cond_5

    .line 2508
    iget v1, v0, Landroidx/collection/LongList;->_size:I

    if-ge v2, v1, :cond_2

    .line 1621
    invoke-virtual {v0, v2}, Landroidx/collection/LongList;->get(I)J

    move-result-wide v3

    goto :goto_2

    .line 1622
    :cond_2
    sget-object v1, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v1}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->getAuto-eyNpfc4()J

    move-result-wide v3

    .line 1623
    :goto_2
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/GridTrackSize;->constructor-impl(J)J

    move-result-wide v3

    .line 1626
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/GridTrackSize;->getType-impl$foundation_layout(J)I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 1676
    aget-object v1, p5, v2

    invoke-static {v1}, Landroidx/compose/foundation/layout/GridKt;->calculateMaxIntrinsicWidth(Landroidx/collection/MutableObjectList;)I

    move-result v1

    goto/16 :goto_3

    .line 1671
    :pswitch_0
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/GridTrackSize;->getMaxValue-impl$foundation_layout(J)F

    move-result v1

    add-float/2addr v14, v1

    .line 1673
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/GridTrackSize;->getMinValue-impl$foundation_layout(J)F

    move-result v1

    .line 2510
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1673
    invoke-interface {p0, v1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v1

    goto :goto_3

    :pswitch_1
    if-ne v11, v10, :cond_3

    .line 1654
    aget-object v1, p5, v2

    invoke-static {v1}, Landroidx/compose/foundation/layout/GridKt;->calculateMaxIntrinsicWidth(Landroidx/collection/MutableObjectList;)I

    move-result v1

    goto :goto_3

    .line 1657
    :cond_3
    aget-object v1, p5, v2

    invoke-static {v1}, Landroidx/compose/foundation/layout/GridKt;->calculateMinMaxIntrinsicWidth(Landroidx/collection/MutableObjectList;)J

    move-result-wide v3

    const/16 v1, 0x20

    ushr-long v5, v3, v1

    long-to-int v1, v5

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int v3, v3

    .line 1662
    invoke-virtual {v12, v2}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1664
    aput v1, v13, v2

    move v1, v3

    goto :goto_3

    .line 1650
    :pswitch_2
    aget-object v1, p5, v2

    invoke-static {v1}, Landroidx/compose/foundation/layout/GridKt;->calculateMaxIntrinsicWidth(Landroidx/collection/MutableObjectList;)I

    move-result v1

    goto :goto_3

    .line 1649
    :pswitch_3
    aget-object v1, p5, v2

    invoke-static {v1}, Landroidx/compose/foundation/layout/GridKt;->calculateMinIntrinsicWidth(Landroidx/collection/MutableObjectList;)I

    move-result v1

    goto :goto_3

    .line 1641
    :pswitch_4
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/GridTrackSize;->getValue-impl$foundation_layout(J)F

    move-result v1

    add-float/2addr v14, v1

    .line 1646
    aget-object v1, p5, v2

    invoke-static {v1}, Landroidx/compose/foundation/layout/GridKt;->calculateMinIntrinsicWidth(Landroidx/collection/MutableObjectList;)I

    move-result v1

    goto :goto_3

    :pswitch_5
    if-eq v11, v10, :cond_4

    .line 1631
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/GridTrackSize;->getValue-impl$foundation_layout(J)F

    move-result v1

    int-to-float v3, v11

    mul-float/2addr v1, v3

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    goto :goto_3

    .line 1636
    :cond_4
    aget-object v1, p5, v2

    invoke-static {v1}, Landroidx/compose/foundation/layout/GridKt;->calculateMaxIntrinsicWidth(Landroidx/collection/MutableObjectList;)I

    move-result v1

    goto :goto_3

    .line 1627
    :pswitch_6
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/GridTrackSize;->getValue-impl$foundation_layout(J)F

    move-result v1

    .line 2509
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1627
    invoke-interface {p0, v1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v1

    .line 1678
    :goto_3
    aput v1, p4, v2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_5
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p4

    move-wide/from16 v4, p6

    move-object/from16 v2, p8

    move/from16 v7, p9

    .line 1684
    invoke-static/range {v0 .. v8}, Landroidx/compose/foundation/layout/GridKt;->distributeSpanningSpace-7Fe8Tnw(Landroidx/collection/LongList;[ILandroidx/collection/MutableObjectList;ZJ[III)V

    if-eq v11, v10, :cond_6

    .line 1698
    move-object p0, v12

    check-cast p0, Landroidx/collection/IntList;

    .line 2511
    iget p0, p0, Landroidx/collection/IntList;->_size:I

    if-eqz p0, :cond_6

    .line 1699
    invoke-static {v12, v1, v13, v11}, Landroidx/compose/foundation/layout/GridKt;->expandAutoTracks(Landroidx/collection/MutableIntList;[I[II)V

    .line 1708
    :cond_6
    invoke-static {v1, v11, v14, v9, v0}, Landroidx/compose/foundation/layout/GridKt;->distributeFlexSpaceAndGetTotal([IIFILandroidx/collection/LongList;)I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final calculateGridTrackSizes-cMe430U(Landroidx/compose/ui/unit/Density;Landroidx/collection/MutableObjectList;Landroidx/collection/LongList;Landroidx/collection/LongList;IIJFF)Landroidx/compose/foundation/layout/GridTrackSizes;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;",
            "Landroidx/collection/LongList;",
            "Landroidx/collection/LongList;",
            "IIJFF)",
            "Landroidx/compose/foundation/layout/GridTrackSizes;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v2, p4

    move/from16 v10, p5

    move/from16 v1, p8

    .line 1471
    invoke-interface {v0, v1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v9

    move/from16 v1, p9

    .line 1472
    invoke-interface {v0, v1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v11

    .line 1476
    new-array v5, v2, [Landroidx/collection/MutableObjectList;

    .line 1478
    new-array v12, v10, [Landroidx/collection/MutableObjectList;

    .line 1480
    move-object/from16 v1, p1

    check-cast v1, Landroidx/collection/ObjectList;

    .line 2503
    iget-object v3, v1, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2504
    iget v1, v1, Landroidx/collection/ObjectList;->_size:I

    const/4 v13, 0x0

    move v4, v13

    :goto_0
    const/4 v14, 0x1

    if-ge v4, v1, :cond_4

    .line 2505
    aget-object v6, v3, v4

    check-cast v6, Landroidx/compose/foundation/layout/GridItem;

    .line 1482
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result v7

    const/4 v8, 0x0

    if-ge v7, v2, :cond_1

    .line 1484
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result v7

    aget-object v7, v5, v7

    if-nez v7, :cond_0

    .line 1485
    new-instance v7, Landroidx/collection/MutableObjectList;

    invoke-direct {v7, v13, v14, v8}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result v15

    aput-object v7, v5, v15

    .line 1486
    :cond_0
    invoke-virtual {v7, v6}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    .line 1489
    :cond_1
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getRow()I

    move-result v7

    if-ge v7, v10, :cond_3

    .line 1491
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getRow()I

    move-result v7

    aget-object v7, v12, v7

    if-nez v7, :cond_2

    .line 1492
    new-instance v7, Landroidx/collection/MutableObjectList;

    invoke-direct {v7, v13, v14, v8}, Landroidx/collection/MutableObjectList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getRow()I

    move-result v8

    aput-object v7, v12, v8

    .line 1493
    :cond_2
    invoke-virtual {v7, v6}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1499
    :cond_4
    new-array v8, v2, [I

    .line 1506
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v3

    move-object/from16 v1, p2

    move-wide/from16 v6, p6

    move-object v4, v8

    move-object/from16 v8, p1

    .line 1502
    invoke-static/range {v0 .. v9}, Landroidx/compose/foundation/layout/GridKt;->calculateColumnWidths-O3s9Psw(Landroidx/compose/ui/unit/Density;Landroidx/collection/LongList;II[I[Landroidx/collection/MutableObjectList;JLandroidx/collection/MutableObjectList;I)I

    move-result v15

    move-object v8, v4

    .line 1515
    new-array v4, v10, [I

    .line 1522
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v3

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v2, v10

    move v10, v11

    move-object v5, v12

    move v11, v9

    move-object/from16 v9, p1

    .line 1518
    invoke-static/range {v0 .. v11}, Landroidx/compose/foundation/layout/GridKt;->calculateRowHeights-G-0elyg(Landroidx/compose/ui/unit/Density;Landroidx/collection/LongList;II[I[Landroidx/collection/MutableObjectList;J[ILandroidx/collection/MutableObjectList;II)I

    move-result v0

    move v9, v11

    add-int/lit8 v1, p4, -0x1

    .line 1534
    invoke-static {v13, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-int/2addr v1, v9

    add-int/lit8 v2, p5, -0x1

    .line 1535
    invoke-static {v13, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    mul-int/2addr v2, v10

    add-int/2addr v15, v1

    add-int/2addr v0, v2

    .line 1537
    new-instance v1, Landroidx/compose/foundation/layout/GridTrackSizes;

    move/from16 p4, v0

    move-object/from16 p0, v1

    move-object/from16 p2, v4

    move-object/from16 p1, v8

    move/from16 p5, v9

    move/from16 p6, v10

    move/from16 p3, v15

    invoke-direct/range {p0 .. p6}, Landroidx/compose/foundation/layout/GridTrackSizes;-><init>([I[IIIII)V

    move-object/from16 v0, p0

    return-object v0
.end method

.method private static final calculateMaxIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;[III)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2018
    :cond_0
    check-cast p0, Landroidx/collection/ObjectList;

    .line 2530
    iget-object v1, p0, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2531
    iget p0, p0, Landroidx/collection/ObjectList;->_size:I

    move v2, v0

    :goto_0
    if-ge v0, p0, :cond_2

    .line 2532
    aget-object v3, v1, v0

    check-cast v3, Landroidx/compose/foundation/layout/GridItem;

    .line 2019
    invoke-virtual {v3}, Landroidx/compose/foundation/layout/GridItem;->getRowSpan()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 2020
    invoke-static {v3, p1, p2, p3}, Landroidx/compose/foundation/layout/GridKt;->getSpannedWidth(Landroidx/compose/foundation/layout/GridItem;[III)I

    move-result v4

    .line 2021
    invoke-virtual {v3}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v3

    invoke-interface {v3, v4}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicHeight(I)I

    move-result v3

    if-le v3, v2, :cond_1

    move v2, v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private static final calculateMaxIntrinsicWidth(Landroidx/collection/MutableObjectList;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1989
    :cond_0
    check-cast p0, Landroidx/collection/ObjectList;

    .line 2518
    iget-object v1, p0, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2519
    iget p0, p0, Landroidx/collection/ObjectList;->_size:I

    move v2, v0

    :goto_0
    if-ge v0, p0, :cond_2

    .line 2520
    aget-object v3, v1, v0

    check-cast v3, Landroidx/compose/foundation/layout/GridItem;

    .line 1990
    invoke-virtual {v3}, Landroidx/compose/foundation/layout/GridItem;->getColumnSpan()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 1991
    invoke-virtual {v3}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v3

    const v4, 0x7fffffff

    invoke-interface {v3, v4}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicWidth(I)I

    move-result v3

    if-le v3, v2, :cond_1

    move v2, v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private static final calculateMinIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;[III)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2036
    :cond_0
    check-cast p0, Landroidx/collection/ObjectList;

    .line 2536
    iget-object v1, p0, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2537
    iget p0, p0, Landroidx/collection/ObjectList;->_size:I

    move v2, v0

    :goto_0
    if-ge v0, p0, :cond_2

    .line 2538
    aget-object v3, v1, v0

    check-cast v3, Landroidx/compose/foundation/layout/GridItem;

    .line 2037
    invoke-virtual {v3}, Landroidx/compose/foundation/layout/GridItem;->getRowSpan()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 2038
    invoke-static {v3, p1, p2, p3}, Landroidx/compose/foundation/layout/GridKt;->getSpannedWidth(Landroidx/compose/foundation/layout/GridItem;[III)I

    move-result v4

    .line 2039
    invoke-virtual {v3}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v3

    invoke-interface {v3, v4}, Landroidx/compose/ui/layout/Measurable;->minIntrinsicHeight(I)I

    move-result v3

    if-le v3, v2, :cond_1

    move v2, v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private static final calculateMinIntrinsicWidth(Landroidx/collection/MutableObjectList;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2001
    :cond_0
    check-cast p0, Landroidx/collection/ObjectList;

    .line 2524
    iget-object v1, p0, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2525
    iget p0, p0, Landroidx/collection/ObjectList;->_size:I

    move v2, v0

    :goto_0
    if-ge v0, p0, :cond_2

    .line 2526
    aget-object v3, v1, v0

    check-cast v3, Landroidx/compose/foundation/layout/GridItem;

    .line 2002
    invoke-virtual {v3}, Landroidx/compose/foundation/layout/GridItem;->getColumnSpan()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 2003
    invoke-virtual {v3}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v3

    const v4, 0x7fffffff

    invoke-interface {v3, v4}, Landroidx/compose/ui/layout/Measurable;->minIntrinsicWidth(I)I

    move-result v3

    if-le v3, v2, :cond_1

    move v2, v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private static final calculateMinMaxIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)J
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;[III)J"
        }
    .end annotation

    if-nez p0, :cond_0

    const-wide/16 p0, 0x0

    return-wide p0

    .line 2091
    :cond_0
    check-cast p0, Landroidx/collection/ObjectList;

    .line 2548
    iget-object v0, p0, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2549
    iget p0, p0, Landroidx/collection/ObjectList;->_size:I

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v1, p0, :cond_3

    .line 2550
    aget-object v4, v0, v1

    check-cast v4, Landroidx/compose/foundation/layout/GridItem;

    .line 2092
    invoke-virtual {v4}, Landroidx/compose/foundation/layout/GridItem;->getRowSpan()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    .line 2093
    invoke-static {v4, p1, p2, p3}, Landroidx/compose/foundation/layout/GridKt;->getSpannedWidth(Landroidx/compose/foundation/layout/GridItem;[III)I

    move-result v5

    .line 2094
    invoke-virtual {v4}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v6

    invoke-interface {v6, v5}, Landroidx/compose/ui/layout/Measurable;->minIntrinsicHeight(I)I

    move-result v6

    .line 2095
    invoke-virtual {v4}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v4

    invoke-interface {v4, v5}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicHeight(I)I

    move-result v4

    if-le v6, v3, :cond_1

    move v3, v6

    :cond_1
    if-le v4, v2, :cond_2

    move v2, v4

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    int-to-long p0, v2

    const/16 p2, 0x20

    shl-long/2addr p0, p2

    int-to-long p2, v3

    const-wide v0, 0xffffffffL

    and-long/2addr p2, v0

    or-long/2addr p0, p2

    return-wide p0
.end method

.method private static final calculateMinMaxIntrinsicWidth(Landroidx/collection/MutableObjectList;)J
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;)J"
        }
    .end annotation

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 2059
    :cond_0
    check-cast p0, Landroidx/collection/ObjectList;

    .line 2542
    iget-object v0, p0, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2543
    iget p0, p0, Landroidx/collection/ObjectList;->_size:I

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v1, p0, :cond_3

    .line 2544
    aget-object v4, v0, v1

    check-cast v4, Landroidx/compose/foundation/layout/GridItem;

    .line 2060
    invoke-virtual {v4}, Landroidx/compose/foundation/layout/GridItem;->getColumnSpan()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    .line 2061
    invoke-virtual {v4}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v5

    const v6, 0x7fffffff

    invoke-interface {v5, v6}, Landroidx/compose/ui/layout/Measurable;->minIntrinsicWidth(I)I

    move-result v5

    .line 2062
    invoke-virtual {v4}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v4

    invoke-interface {v4, v6}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicWidth(I)I

    move-result v4

    if-le v5, v3, :cond_1

    move v3, v5

    :cond_1
    if-le v4, v2, :cond_2

    move v2, v4

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    int-to-long v0, v2

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    int-to-long v2, v3

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method private static final calculateRowHeights-G-0elyg(Landroidx/compose/ui/unit/Density;Landroidx/collection/LongList;II[I[Landroidx/collection/MutableObjectList;J[ILandroidx/collection/MutableObjectList;II)I
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/collection/LongList;",
            "II[I[",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;J[I",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;II)I"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p2

    move/from16 v2, p3

    move-object/from16 v6, p8

    move/from16 v8, p11

    const/4 v3, 0x0

    if-nez v9, :cond_0

    return v3

    :cond_0
    add-int/lit8 v4, v9, -0x1

    mul-int v4, v4, p10

    .line 1772
    invoke-static {v4, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    const v10, 0x7fffffff

    if-ne v2, v10, :cond_1

    move v11, v10

    goto :goto_0

    :cond_1
    sub-int/2addr v2, v4

    .line 1780
    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    move v11, v2

    .line 1784
    :goto_0
    new-instance v12, Landroidx/collection/MutableIntList;

    const/4 v2, 0x0

    const/4 v4, 0x1

    invoke-direct {v12, v3, v4, v2}, Landroidx/collection/MutableIntList;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1786
    new-array v13, v9, [I

    const/4 v2, 0x0

    move v14, v2

    :goto_1
    if-ge v3, v9, :cond_5

    .line 2512
    iget v2, v1, Landroidx/collection/LongList;->_size:I

    if-ge v3, v2, :cond_2

    .line 1793
    invoke-virtual {v1, v3}, Landroidx/collection/LongList;->get(I)J

    move-result-wide v4

    goto :goto_2

    .line 1794
    :cond_2
    sget-object v2, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v2}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->getAuto-eyNpfc4()J

    move-result-wide v4

    .line 1795
    :goto_2
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/GridTrackSize;->constructor-impl(J)J

    move-result-wide v4

    .line 1798
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/GridTrackSize;->getType-impl$foundation_layout(J)I

    move-result v2

    packed-switch v2, :pswitch_data_0

    move v10, v11

    .line 1886
    aget-object v2, p5, v3

    .line 1888
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v4

    .line 1885
    invoke-static {v2, v6, v4, v8}, Landroidx/compose/foundation/layout/GridKt;->calculateMaxIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)I

    move-result v2

    goto/16 :goto_5

    .line 1879
    :pswitch_0
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/GridTrackSize;->getMaxValue-impl$foundation_layout(J)F

    move-result v2

    add-float/2addr v14, v2

    .line 1881
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/GridTrackSize;->getMinValue-impl$foundation_layout(J)F

    move-result v2

    .line 2514
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 1881
    invoke-interface {v0, v2}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v2

    :goto_3
    move v10, v11

    goto/16 :goto_5

    :pswitch_1
    if-ne v11, v10, :cond_3

    .line 1851
    aget-object v2, p5, v3

    .line 1853
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v4

    .line 1850
    invoke-static {v2, v6, v4, v8}, Landroidx/compose/foundation/layout/GridKt;->calculateMaxIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)I

    move-result v2

    goto :goto_3

    .line 1860
    :cond_3
    aget-object v2, p5, v3

    .line 1862
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v4

    .line 1859
    invoke-static {v2, v6, v4, v8}, Landroidx/compose/foundation/layout/GridKt;->calculateMinMaxIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)J

    move-result-wide v4

    const/16 v2, 0x20

    move/from16 p3, v11

    ushr-long v10, v4, v2

    long-to-int v2, v10

    const-wide v10, 0xffffffffL

    and-long/2addr v4, v10

    long-to-int v4, v4

    .line 1869
    invoke-virtual {v12, v3}, Landroidx/collection/MutableIntList;->add(I)Z

    .line 1871
    aput v2, v13, v3

    move/from16 v10, p3

    move v2, v4

    goto :goto_5

    :pswitch_2
    move/from16 p3, v11

    .line 1841
    aget-object v2, p5, v3

    .line 1843
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v4

    .line 1840
    invoke-static {v2, v6, v4, v8}, Landroidx/compose/foundation/layout/GridKt;->calculateMaxIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)I

    move-result v2

    goto :goto_4

    :pswitch_3
    move/from16 p3, v11

    .line 1833
    aget-object v2, p5, v3

    .line 1835
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v4

    .line 1832
    invoke-static {v2, v6, v4, v8}, Landroidx/compose/foundation/layout/GridKt;->calculateMinIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)I

    move-result v2

    goto :goto_4

    :pswitch_4
    move/from16 p3, v11

    .line 1818
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/GridTrackSize;->getValue-impl$foundation_layout(J)F

    move-result v2

    add-float/2addr v14, v2

    .line 1824
    aget-object v2, p5, v3

    .line 1826
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v4

    .line 1823
    invoke-static {v2, v6, v4, v8}, Landroidx/compose/foundation/layout/GridKt;->calculateMinIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)I

    move-result v2

    :goto_4
    move/from16 v10, p3

    goto :goto_5

    :pswitch_5
    move v15, v10

    move v10, v11

    if-eq v10, v15, :cond_4

    .line 1803
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/GridTrackSize;->getValue-impl$foundation_layout(J)F

    move-result v2

    int-to-float v4, v10

    mul-float/2addr v2, v4

    invoke-static {v2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v2

    goto :goto_5

    .line 1809
    :cond_4
    aget-object v2, p5, v3

    .line 1811
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v4

    .line 1808
    invoke-static {v2, v6, v4, v8}, Landroidx/compose/foundation/layout/GridKt;->calculateMaxIntrinsicHeight(Landroidx/collection/MutableObjectList;[III)I

    move-result v2

    goto :goto_5

    :pswitch_6
    move v10, v11

    .line 1799
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/GridTrackSize;->getValue-impl$foundation_layout(J)F

    move-result v2

    .line 2513
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 1799
    invoke-interface {v0, v2}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v2

    .line 1892
    :goto_5
    aput v2, p4, v3

    add-int/lit8 v3, v3, 0x1

    move v11, v10

    const v10, 0x7fffffff

    goto/16 :goto_1

    :cond_5
    move v10, v11

    const/4 v3, 0x1

    move-wide/from16 v4, p6

    move-object/from16 v2, p9

    move/from16 v7, p10

    move-object v0, v1

    move-object/from16 v1, p4

    .line 1898
    invoke-static/range {v0 .. v8}, Landroidx/compose/foundation/layout/GridKt;->distributeSpanningSpace-7Fe8Tnw(Landroidx/collection/LongList;[ILandroidx/collection/MutableObjectList;ZJ[III)V

    const v15, 0x7fffffff

    if-eq v10, v15, :cond_6

    .line 1912
    move-object v2, v12

    check-cast v2, Landroidx/collection/IntList;

    .line 2515
    iget v2, v2, Landroidx/collection/IntList;->_size:I

    if-eqz v2, :cond_6

    .line 1913
    invoke-static {v12, v1, v13, v10}, Landroidx/compose/foundation/layout/GridKt;->expandAutoTracks(Landroidx/collection/MutableIntList;[I[II)V

    .line 1922
    :cond_6
    invoke-static {v1, v10, v14, v9, v0}, Landroidx/compose/foundation/layout/GridKt;->distributeFlexSpaceAndGetTotal([IIFILandroidx/collection/LongList;)I

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final calculateTrackOffsets([II)[I
    .locals 5

    .line 2447
    array-length v0, p0

    new-array v0, v0, [I

    .line 2449
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_0

    .line 2450
    aput v3, v0, v2

    .line 2451
    aget v4, p0, v2

    add-int/2addr v4, p1

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static final varargs columns(Landroidx/compose/foundation/layout/GridConfigurationScope;[Landroidx/compose/foundation/layout/GridTrackSpec;)V
    .locals 4

    .line 518
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 519
    instance-of v3, v2, Landroidx/compose/foundation/layout/GridTrackSize;

    if-eqz v3, :cond_0

    .line 520
    check-cast v2, Landroidx/compose/foundation/layout/GridTrackSize;

    invoke-virtual {v2}, Landroidx/compose/foundation/layout/GridTrackSize;->unbox-impl()J

    move-result-wide v2

    invoke-interface {p0, v2, v3}, Landroidx/compose/foundation/layout/GridConfigurationScope;->column-118E5d0(J)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static final distributeFlexSpaceAndGetTotal([IIFILandroidx/collection/LongList;)I
    .locals 11

    .line 1943
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_0

    aget v4, p0, v2

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const v0, 0x7fffffff

    if-ne p1, v0, :cond_1

    move p1, v1

    goto :goto_1

    :cond_1
    sub-int/2addr p1, v3

    .line 1950
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_1
    const/4 v0, 0x0

    cmpl-float v2, p2, v0

    if-lez v2, :cond_7

    if-lez p1, :cond_7

    move v5, v0

    move v2, v1

    move v4, v2

    move v6, v4

    :goto_2
    if-ge v2, p3, :cond_6

    .line 2516
    iget v7, p4, Landroidx/collection/LongList;->_size:I

    if-ge v2, v7, :cond_2

    .line 1959
    invoke-virtual {p4, v2}, Landroidx/collection/LongList;->get(I)J

    move-result-wide v7

    goto :goto_3

    .line 1960
    :cond_2
    sget-object v7, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->getAuto-eyNpfc4()J

    move-result-wide v7

    .line 1961
    :goto_3
    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/GridTrackSize;->constructor-impl(J)J

    move-result-wide v7

    .line 1963
    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/GridTrackSize;->getType-impl$foundation_layout(J)I

    move-result v9

    const/4 v10, 0x3

    if-eq v9, v10, :cond_4

    const/4 v10, 0x7

    if-eq v9, v10, :cond_3

    move v7, v0

    goto :goto_4

    .line 1965
    :cond_3
    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/GridTrackSize;->getMaxValue-impl$foundation_layout(J)F

    move-result v7

    goto :goto_4

    .line 1964
    :cond_4
    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/GridTrackSize;->getValue-impl$foundation_layout(J)F

    move-result v7

    :goto_4
    cmpl-float v8, v7, v0

    if-lez v8, :cond_5

    add-float/2addr v5, v7

    div-float v4, v5, p2

    int-to-float v7, p1

    mul-float/2addr v4, v7

    .line 1973
    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    sub-int/2addr v4, v6

    .line 1974
    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1976
    aget v7, p0, v2

    add-int/2addr v7, v4

    aput v7, p0, v2

    add-int/2addr v4, v6

    move v6, v4

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    move v1, v4

    :cond_7
    add-int/2addr v3, v1

    return v3
.end method

.method private static final distributeSpanningSpace-7Fe8Tnw(Landroidx/collection/LongList;[ILandroidx/collection/MutableObjectList;ZJ[III)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/LongList;",
            "[I",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;ZJ[III)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p6

    .line 2175
    move-object/from16 v3, p2

    check-cast v3, Landroidx/collection/ObjectList;

    .line 2554
    iget-object v4, v3, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2555
    iget v3, v3, Landroidx/collection/ObjectList;->_size:I

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v3, :cond_b

    .line 2556
    aget-object v7, v4, v6

    check-cast v7, Landroidx/compose/foundation/layout/GridItem;

    if-eqz p3, :cond_0

    .line 2176
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getRow()I

    move-result v8

    .line 2177
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getRowSpan()I

    move-result v9

    goto :goto_1

    .line 2176
    :cond_0
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result v8

    .line 2177
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getColumnSpan()I

    move-result v9

    :goto_1
    const/4 v10, 0x1

    if-le v9, v10, :cond_a

    add-int v11, v8, v9

    .line 2182
    array-length v12, v1

    invoke-static {v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v11

    move v12, v8

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_2
    const/4 v15, 0x2

    if-ge v12, v11, :cond_3

    .line 2191
    aget v16, v1, v12

    add-int v13, v13, v16

    .line 2557
    iget v5, v0, Landroidx/collection/LongList;->_size:I

    if-ge v12, v5, :cond_1

    .line 2195
    invoke-virtual {v0, v12}, Landroidx/collection/LongList;->get(I)J

    move-result-wide v16

    goto :goto_3

    :cond_1
    sget-object v5, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v5}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->getAuto-eyNpfc4()J

    move-result-wide v16

    .line 2196
    :goto_3
    invoke-static/range {v16 .. v17}, Landroidx/compose/foundation/layout/GridTrackSize;->constructor-impl(J)J

    move-result-wide v16

    .line 2201
    invoke-static/range {v16 .. v17}, Landroidx/compose/foundation/layout/GridTrackSize;->getType-impl$foundation_layout(J)I

    move-result v5

    if-eq v5, v10, :cond_2

    invoke-static/range {v16 .. v17}, Landroidx/compose/foundation/layout/GridTrackSize;->getType-impl$foundation_layout(J)I

    move-result v5

    if-eq v5, v15, :cond_2

    add-int/lit8 v14, v14, 0x1

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v9, v9, -0x1

    const/4 v5, 0x0

    .line 2209
    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    mul-int v9, v9, p7

    add-int/2addr v13, v9

    if-eqz p3, :cond_6

    if-eqz v2, :cond_5

    .line 2221
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result v5

    .line 2222
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getColumnSpan()I

    move-result v9

    add-int/2addr v9, v5

    array-length v12, v2

    invoke-static {v9, v12}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v9

    const/4 v12, 0x0

    :goto_4
    if-ge v5, v9, :cond_4

    .line 2224
    aget v16, v2, v5

    add-int v12, v12, v16

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 2227
    :cond_4
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getColumnSpan()I

    move-result v5

    sub-int/2addr v5, v10

    const/4 v9, 0x0

    invoke-static {v9, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    mul-int v5, v5, p8

    add-int/2addr v12, v5

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    .line 2231
    invoke-static/range {p4 .. p5}, Landroidx/compose/ui/unit/Constraints;->getMaxWidth-impl(J)I

    move-result v12

    .line 2233
    :goto_5
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v5

    invoke-interface {v5, v12}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicHeight(I)I

    move-result v5

    goto :goto_6

    :cond_6
    const/4 v9, 0x0

    .line 2238
    invoke-virtual {v7}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v5

    const v7, 0x7fffffff

    invoke-interface {v5, v7}, Landroidx/compose/ui/layout/Measurable;->maxIntrinsicWidth(I)I

    move-result v5

    :goto_6
    sub-int/2addr v5, v13

    if-lez v5, :cond_a

    if-lez v14, :cond_a

    .line 2247
    div-int v7, v5, v14

    .line 2248
    rem-int/2addr v5, v14

    :goto_7
    if-ge v8, v11, :cond_a

    .line 2558
    iget v12, v0, Landroidx/collection/LongList;->_size:I

    if-ge v8, v12, :cond_7

    .line 2252
    invoke-virtual {v0, v8}, Landroidx/collection/LongList;->get(I)J

    move-result-wide v12

    goto :goto_8

    .line 2253
    :cond_7
    sget-object v12, Landroidx/compose/foundation/layout/GridTrackSize;->Companion:Landroidx/compose/foundation/layout/GridTrackSize$Companion;

    invoke-virtual {v12}, Landroidx/compose/foundation/layout/GridTrackSize$Companion;->getAuto-eyNpfc4()J

    move-result-wide v12

    .line 2254
    :goto_8
    invoke-static {v12, v13}, Landroidx/compose/foundation/layout/GridTrackSize;->constructor-impl(J)J

    move-result-wide v12

    .line 2258
    invoke-static {v12, v13}, Landroidx/compose/foundation/layout/GridTrackSize;->getType-impl$foundation_layout(J)I

    move-result v14

    if-eq v14, v10, :cond_9

    .line 2259
    invoke-static {v12, v13}, Landroidx/compose/foundation/layout/GridTrackSize;->getType-impl$foundation_layout(J)I

    move-result v12

    if-eq v12, v15, :cond_9

    if-lez v5, :cond_8

    move v12, v10

    goto :goto_9

    :cond_8
    move v12, v9

    :goto_9
    add-int/2addr v12, v7

    .line 2264
    aget v13, v1, v8

    add-int/2addr v13, v12

    aput v13, v1, v8

    if-lez v5, :cond_9

    add-int/lit8 v5, v5, -0x1

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_b
    return-void
.end method

.method private static final expandAutoTracks(Landroidx/collection/MutableIntList;[I[II)V
    .locals 9

    .line 2307
    move-object v0, p0

    check-cast v0, Landroidx/collection/IntList;

    .line 2560
    iget v1, v0, Landroidx/collection/IntList;->_size:I

    if-nez v1, :cond_0

    return-void

    .line 2311
    :cond_0
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_1

    aget v5, p1, v3

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    sub-int/2addr p3, v4

    if-lez p3, :cond_4

    .line 2561
    iget v1, v0, Landroidx/collection/IntList;->_size:I

    new-array v1, v1, [I

    .line 2563
    iget-object v3, v0, Landroidx/collection/IntList;->content:[I

    .line 2564
    iget v4, v0, Landroidx/collection/IntList;->_size:I

    move v5, v2

    move v6, v5

    :goto_1
    if-ge v5, v4, :cond_2

    .line 2565
    aget v7, v3, v5

    .line 2324
    aget v8, p1, v7

    .line 2325
    aget v7, p2, v7

    sub-int/2addr v7, v8

    .line 2326
    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 2327
    aput v7, v1, v5

    add-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    if-eqz v6, :cond_4

    if-lt p3, v6, :cond_3

    .line 2568
    iget p2, v0, Landroidx/collection/IntList;->_size:I

    invoke-static {v2, p2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object p2

    .line 2337
    invoke-virtual {p2}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result p3

    invoke-virtual {p2}, Lkotlin/ranges/IntRange;->getLast()I

    move-result p2

    if-gt p3, p2, :cond_4

    .line 2338
    :goto_2
    invoke-virtual {p0, p3}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v0

    .line 2339
    aget v2, p1, v0

    aget v3, v1, p3

    add-int/2addr v2, v3

    aput v2, p1, v0

    if-eq p3, p2, :cond_4

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 2569
    :cond_3
    iget p2, v0, Landroidx/collection/IntList;->_size:I

    invoke-static {v2, p2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object p2

    .line 2345
    invoke-virtual {p2}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v0

    invoke-virtual {p2}, Lkotlin/ranges/IntRange;->getLast()I

    move-result p2

    if-gt v0, p2, :cond_4

    .line 2346
    :goto_3
    invoke-virtual {p0, v0}, Landroidx/collection/MutableIntList;->get(I)I

    move-result v2

    .line 2348
    aget v3, v1, v0

    int-to-float v3, v3

    int-to-float v4, v6

    div-float/2addr v3, v4

    int-to-float v4, p3

    mul-float/2addr v3, v4

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v3

    .line 2349
    aget v4, p1, v2

    add-int/2addr v4, v3

    aput v4, p1, v2

    if-eq v0, p2, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method private static final getSpannedWidth(Landroidx/compose/foundation/layout/GridItem;[III)I
    .locals 4

    .line 2122
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result v0

    .line 2123
    array-length v1, p1

    if-lt v0, v1, :cond_0

    return p2

    .line 2126
    :cond_0
    invoke-virtual {p0}, Landroidx/compose/foundation/layout/GridItem;->getColumnSpan()I

    move-result p0

    add-int/2addr p0, v0

    array-length p2, p1

    invoke-static {p0, p2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p0

    const/4 p2, 0x0

    move v2, p2

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_1

    .line 2128
    aget v3, p1, v1

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    sub-int/2addr p0, v0

    add-int/lit8 p0, p0, -0x1

    .line 2131
    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    mul-int/2addr p0, p3

    add-int/2addr v2, p0

    return v2
.end method

.method private static final measureItems(Landroidx/collection/MutableObjectList;Landroidx/compose/foundation/layout/GridTrackSizes;Landroidx/compose/ui/unit/LayoutDirection;)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/collection/MutableObjectList<",
            "Landroidx/compose/foundation/layout/GridItem;",
            ">;",
            "Landroidx/compose/foundation/layout/GridTrackSizes;",
            "Landroidx/compose/ui/unit/LayoutDirection;",
            ")V"
        }
    .end annotation

    .line 2376
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/layout/GridTrackSizes;->getRowHeights()[I

    move-result-object v0

    array-length v0, v0

    .line 2377
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/layout/GridTrackSizes;->getColumnWidths()[I

    move-result-object v1

    array-length v1, v1

    .line 2379
    move-object/from16 v2, p0

    check-cast v2, Landroidx/collection/ObjectList;

    .line 2571
    iget-object v3, v2, Landroidx/collection/ObjectList;->content:[Ljava/lang/Object;

    .line 2572
    iget v2, v2, Landroidx/collection/ObjectList;->_size:I

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v2, :cond_5

    .line 2573
    aget-object v6, v3, v5

    check-cast v6, Landroidx/compose/foundation/layout/GridItem;

    .line 2380
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getRow()I

    move-result v7

    .line 2381
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getColumn()I

    move-result v8

    if-ge v7, v0, :cond_4

    if-ge v8, v1, :cond_4

    .line 2385
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getColumnSpan()I

    move-result v9

    add-int/2addr v9, v8

    invoke-static {v9, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v9

    move v11, v4

    move v10, v8

    :goto_1
    if-ge v10, v9, :cond_0

    .line 2387
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/layout/GridTrackSizes;->getColumnWidths()[I

    move-result-object v12

    aget v12, v12, v10

    add-int/2addr v11, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_0
    sub-int/2addr v9, v8

    const/4 v8, 0x1

    if-le v9, v8, :cond_1

    add-int/lit8 v9, v9, -0x1

    .line 2392
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/layout/GridTrackSizes;->getColumnGapPx()I

    move-result v10

    mul-int/2addr v9, v10

    add-int/2addr v11, v9

    :cond_1
    move v13, v11

    .line 2396
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getRowSpan()I

    move-result v9

    add-int/2addr v9, v7

    invoke-static {v9, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v9

    move v11, v4

    move v10, v7

    :goto_2
    if-ge v10, v9, :cond_2

    .line 2398
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/layout/GridTrackSizes;->getRowHeights()[I

    move-result-object v12

    aget v12, v12, v10

    add-int/2addr v11, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_2
    sub-int/2addr v9, v7

    if-le v9, v8, :cond_3

    add-int/lit8 v9, v9, -0x1

    .line 2403
    invoke-virtual/range {p1 .. p1}, Landroidx/compose/foundation/layout/GridTrackSizes;->getRowGapPx()I

    move-result v7

    mul-int/2addr v9, v7

    add-int/2addr v11, v9

    :cond_3
    move v15, v11

    const/16 v16, 0x5

    const/16 v17, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    .line 2409
    invoke-static/range {v12 .. v17}, Landroidx/compose/ui/unit/ConstraintsKt;->Constraints$default(IIIIILjava/lang/Object;)J

    move-result-wide v7

    .line 2410
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getMeasurable()Landroidx/compose/ui/layout/Measurable;

    move-result-object v9

    invoke-interface {v9, v7, v8}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object v7

    int-to-long v8, v13

    const/16 v10, 0x20

    shl-long/2addr v8, v10

    int-to-long v11, v15

    const-wide v13, 0xffffffffL

    and-long/2addr v11, v13

    or-long/2addr v8, v11

    .line 2574
    invoke-static {v8, v9}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v18

    .line 2414
    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v8

    invoke-virtual {v7}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v9

    int-to-long v11, v8

    shl-long/2addr v11, v10

    int-to-long v8, v9

    and-long/2addr v8, v13

    or-long/2addr v11, v8

    .line 2576
    invoke-static {v11, v12}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v16

    .line 2416
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItem;->getAlignment()Landroidx/compose/ui/Alignment;

    move-result-object v15

    move-object/from16 v20, p2

    invoke-interface/range {v15 .. v20}, Landroidx/compose/ui/Alignment;->align-KFBX0sM(JJLandroidx/compose/ui/unit/LayoutDirection;)J

    move-result-wide v8

    .line 2422
    invoke-virtual {v6, v7}, Landroidx/compose/foundation/layout/GridItem;->setPlaceable(Landroidx/compose/ui/layout/Placeable;)V

    .line 2424
    invoke-static {v8, v9}, Landroidx/compose/ui/unit/IntOffset;->getX-impl(J)I

    move-result v7

    invoke-virtual {v6, v7}, Landroidx/compose/foundation/layout/GridItem;->setOffsetX(I)V

    .line 2425
    invoke-static {v8, v9}, Landroidx/compose/ui/unit/IntOffset;->getY-impl(J)I

    move-result v7

    invoke-virtual {v6, v7}, Landroidx/compose/foundation/layout/GridItem;->setOffsetY(I)V

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method private static final resolveGridItemIndices-XZ-fnow(Ljava/util/List;Landroidx/collection/LongList;Landroidx/collection/LongList;ILandroidx/collection/ObjectLongMap;)Landroidx/compose/foundation/layout/ResolvedGridItemIndicesResult;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/layout/Measurable;",
            ">;",
            "Landroidx/collection/LongList;",
            "Landroidx/collection/LongList;",
            "I",
            "Landroidx/collection/ObjectLongMap<",
            "Ljava/lang/Object;",
            ">;)",
            "Landroidx/compose/foundation/layout/ResolvedGridItemIndicesResult;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p3

    move-object/from16 v2, p4

    .line 1125
    new-instance v3, Landroidx/collection/MutableObjectList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Landroidx/collection/MutableObjectList;-><init>(I)V

    .line 1129
    new-instance v4, Landroidx/collection/MutableIntSet;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-direct {v4, v5, v6, v7}, Landroidx/collection/MutableIntSet;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v8, p1

    .line 2487
    iget v8, v8, Landroidx/collection/LongList;->_size:I

    move-object/from16 v9, p2

    .line 2488
    iget v9, v9, Landroidx/collection/LongList;->_size:I

    .line 2489
    move-object v10, v0

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v10

    move v11, v5

    move v14, v11

    move v15, v14

    move v12, v8

    move v13, v9

    :goto_0
    const/16 v16, 0x20

    if-ge v11, v10, :cond_15

    .line 2490
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    .line 2491
    move-object/from16 v19, v17

    check-cast v19, Landroidx/compose/ui/layout/Measurable;

    move/from16 v17, v6

    .line 1172
    invoke-interface/range {v19 .. v19}, Landroidx/compose/ui/layout/Measurable;->getParentData()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Landroidx/compose/foundation/layout/GridItemNode;

    if-eqz v7, :cond_0

    check-cast v6, Landroidx/compose/foundation/layout/GridItemNode;

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    .line 1177
    :goto_1
    sget-object v7, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/Alignment$Companion;->getTopStart()Landroidx/compose/ui/Alignment;

    move-result-object v7

    move/from16 v30, v5

    if-eqz v6, :cond_3

    .line 1180
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItemNode;->getAlignment()Landroidx/compose/ui/Alignment;

    move-result-object v7

    .line 1185
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItemNode;->getAreaId()Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_2

    if-eqz v2, :cond_1

    .line 2492
    invoke-virtual {v2, v5}, Landroidx/collection/ObjectLongMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1190
    invoke-virtual {v2, v5}, Landroidx/collection/ObjectLongMap;->get(Ljava/lang/Object;)J

    move-result-wide v5

    const/16 v18, 0x30

    move-wide/from16 v20, v5

    ushr-long v5, v20, v18

    long-to-int v5, v5

    int-to-short v5, v5

    ushr-long v22, v20, v16

    const-wide/32 v24, 0xffff

    move/from16 v18, v5

    and-long v5, v22, v24

    long-to-int v5, v5

    int-to-short v5, v5

    const/16 v6, 0x10

    ushr-long v22, v20, v6

    move/from16 v16, v5

    and-long v5, v22, v24

    long-to-int v5, v5

    int-to-short v5, v5

    move/from16 v22, v5

    and-long v5, v20, v24

    long-to-int v5, v5

    int-to-short v5, v5

    move v6, v5

    move/from16 v2, v16

    move/from16 v0, v18

    move/from16 v5, v22

    goto :goto_2

    :cond_1
    move/from16 v5, v17

    move v6, v5

    move/from16 v0, v30

    move v2, v0

    goto :goto_2

    .line 1208
    :cond_2
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItemNode;->getRow()I

    move-result v5

    .line 1209
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItemNode;->getColumn()I

    move-result v16

    .line 1210
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItemNode;->getRowSpan()I

    move-result v18

    .line 1211
    invoke-virtual {v6}, Landroidx/compose/foundation/layout/GridItemNode;->getColumnSpan()I

    move-result v6

    move v0, v5

    move/from16 v2, v16

    move/from16 v5, v18

    .line 1216
    :goto_2
    invoke-static {v0, v9}, Landroidx/compose/foundation/layout/GridKt;->resolveToZeroBasedIndex(II)I

    move-result v0

    .line 1217
    invoke-static {v2, v8}, Landroidx/compose/foundation/layout/GridKt;->resolveToZeroBasedIndex(II)I

    move-result v2

    goto :goto_3

    :cond_3
    move/from16 v5, v17

    move v6, v5

    const/4 v0, -0x1

    const/4 v2, -0x1

    :goto_3
    move-object/from16 v24, v7

    const/4 v7, -0x1

    if-eq v0, v7, :cond_5

    if-eq v2, v7, :cond_5

    move v7, v0

    move/from16 p2, v10

    :cond_4
    move/from16 v31, v11

    move/from16 v10, v30

    :goto_4
    move v11, v2

    goto/16 :goto_a

    :cond_5
    move/from16 p2, v10

    const/16 v10, 0x3e8

    if-eq v0, v7, :cond_9

    .line 1236
    sget-object v7, Landroidx/compose/foundation/layout/GridFlow;->Companion:Landroidx/compose/foundation/layout/GridFlow$Companion;

    .line 2493
    invoke-static/range {v30 .. v30}, Landroidx/compose/foundation/layout/GridFlow;->constructor-impl(I)I

    move-result v7

    .line 1236
    invoke-static {v1, v7}, Landroidx/compose/foundation/layout/GridFlow;->equals-impl0(II)Z

    move-result v7

    if-eqz v7, :cond_6

    if-ne v0, v14, :cond_6

    move v7, v15

    goto :goto_5

    :cond_6
    move/from16 v7, v30

    :goto_5
    if-ge v7, v10, :cond_8

    .line 1240
    invoke-static {v4, v0, v7, v5, v6}, Landroidx/compose/foundation/layout/GridKt;->resolveGridItemIndices_XZ_fnow$isAreaOccupied(Landroidx/collection/MutableIntSet;IIII)Z

    move-result v16

    if-nez v16, :cond_7

    move/from16 v31, v11

    move/from16 v10, v30

    move v11, v7

    move v7, v0

    goto/16 :goto_a

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_8
    move v7, v0

    move/from16 v31, v11

    move/from16 v10, v30

    :goto_6
    const/4 v11, -0x1

    goto/16 :goto_a

    :cond_9
    if-eq v2, v7, :cond_c

    .line 1253
    sget-object v7, Landroidx/compose/foundation/layout/GridFlow;->Companion:Landroidx/compose/foundation/layout/GridFlow$Companion;

    .line 2494
    invoke-static/range {v17 .. v17}, Landroidx/compose/foundation/layout/GridFlow;->constructor-impl(I)I

    move-result v7

    .line 1253
    invoke-static {v1, v7}, Landroidx/compose/foundation/layout/GridFlow;->equals-impl0(II)Z

    move-result v7

    if-eqz v7, :cond_a

    if-ne v2, v15, :cond_a

    move v7, v14

    goto :goto_7

    :cond_a
    move/from16 v7, v30

    :goto_7
    if-ge v7, v10, :cond_b

    .line 1257
    invoke-static {v4, v7, v2, v5, v6}, Landroidx/compose/foundation/layout/GridKt;->resolveGridItemIndices_XZ_fnow$isAreaOccupied(Landroidx/collection/MutableIntSet;IIII)Z

    move-result v16

    if-eqz v16, :cond_4

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_b
    move/from16 v31, v11

    move/from16 v10, v30

    const/4 v7, -0x1

    goto :goto_4

    :cond_c
    move/from16 v31, v11

    move v7, v14

    move v11, v15

    :cond_d
    :goto_8
    if-ge v7, v10, :cond_12

    if-ge v11, v10, :cond_12

    .line 1273
    sget-object v16, Landroidx/compose/foundation/layout/GridFlow;->Companion:Landroidx/compose/foundation/layout/GridFlow$Companion;

    .line 2495
    invoke-static/range {v30 .. v30}, Landroidx/compose/foundation/layout/GridFlow;->constructor-impl(I)I

    move-result v10

    .line 1273
    invoke-static {v1, v10}, Landroidx/compose/foundation/layout/GridFlow;->equals-impl0(II)Z

    move-result v10

    if-eqz v10, :cond_e

    if-lez v8, :cond_f

    add-int v10, v11, v6

    if-le v10, v8, :cond_f

    if-lez v11, :cond_f

    add-int/lit8 v7, v7, 0x1

    move/from16 v11, v30

    goto :goto_9

    :cond_e
    if-lez v9, :cond_f

    add-int v10, v7, v5

    if-le v10, v9, :cond_f

    if-lez v7, :cond_f

    add-int/lit8 v11, v11, 0x1

    move/from16 v7, v30

    :goto_9
    const/16 v10, 0x3e8

    goto :goto_8

    .line 1295
    :cond_f
    invoke-static {v4, v7, v11, v5, v6}, Landroidx/compose/foundation/layout/GridKt;->resolveGridItemIndices_XZ_fnow$isAreaOccupied(Landroidx/collection/MutableIntSet;IIII)Z

    move-result v10

    if-nez v10, :cond_10

    move/from16 v10, v30

    goto :goto_a

    .line 1302
    :cond_10
    sget-object v10, Landroidx/compose/foundation/layout/GridFlow;->Companion:Landroidx/compose/foundation/layout/GridFlow$Companion;

    .line 2496
    invoke-static/range {v30 .. v30}, Landroidx/compose/foundation/layout/GridFlow;->constructor-impl(I)I

    move-result v10

    .line 1302
    invoke-static {v1, v10}, Landroidx/compose/foundation/layout/GridFlow;->equals-impl0(II)Z

    move-result v10

    if-eqz v10, :cond_11

    add-int/lit8 v11, v11, 0x1

    const/16 v10, 0x3e8

    if-le v11, v10, :cond_d

    add-int/lit8 v7, v7, 0x1

    move/from16 v11, v30

    goto :goto_8

    :cond_11
    const/16 v10, 0x3e8

    add-int/lit8 v7, v7, 0x1

    if-le v7, v10, :cond_d

    add-int/lit8 v11, v11, 0x1

    move/from16 v7, v30

    goto :goto_8

    :cond_12
    move/from16 v10, v30

    const/4 v7, -0x1

    goto/16 :goto_6

    .line 1321
    :goto_a
    invoke-static {v10, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 1322
    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 1324
    invoke-static {v4, v7, v11, v5, v6}, Landroidx/compose/foundation/layout/GridKt;->resolveGridItemIndices_XZ_fnow$markAreaOccupied(Landroidx/collection/MutableIntSet;IIII)V

    .line 1328
    new-instance v18, Landroidx/compose/foundation/layout/GridItem;

    const/16 v28, 0x1c0

    const/16 v29, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move/from16 v22, v5

    move/from16 v23, v6

    move/from16 v20, v7

    move/from16 v21, v11

    invoke-direct/range {v18 .. v29}, Landroidx/compose/foundation/layout/GridItem;-><init>(Landroidx/compose/ui/layout/Measurable;IIIILandroidx/compose/ui/Alignment;Landroidx/compose/ui/layout/Placeable;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v5, v18

    .line 1327
    invoke-virtual {v3, v5}, Landroidx/collection/MutableObjectList;->add(Ljava/lang/Object;)Z

    add-int v7, v20, v22

    .line 1339
    invoke-static {v13, v7}, Ljava/lang/Math;->max(II)I

    move-result v13

    add-int v11, v21, v23

    .line 1340
    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v12

    const/4 v5, -0x1

    if-ne v0, v5, :cond_14

    if-ne v2, v5, :cond_14

    .line 1346
    sget-object v0, Landroidx/compose/foundation/layout/GridFlow;->Companion:Landroidx/compose/foundation/layout/GridFlow$Companion;

    const/16 v30, 0x0

    .line 2497
    invoke-static/range {v30 .. v30}, Landroidx/compose/foundation/layout/GridFlow;->constructor-impl(I)I

    move-result v0

    .line 1346
    invoke-static {v1, v0}, Landroidx/compose/foundation/layout/GridFlow;->equals-impl0(II)Z

    move-result v0

    if-eqz v0, :cond_13

    move v15, v11

    move/from16 v14, v20

    goto :goto_b

    :cond_13
    move v14, v7

    move/from16 v15, v21

    goto :goto_b

    :cond_14
    const/16 v30, 0x0

    :goto_b
    add-int/lit8 v11, v31, 0x1

    move-object/from16 v0, p0

    move/from16 v10, p2

    move-object/from16 v2, p4

    move/from16 v6, v17

    move/from16 v5, v30

    goto/16 :goto_0

    .line 1359
    :cond_15
    sget-object v0, Landroidx/compose/foundation/layout/GridKt;->GridItemsComparator:Ljava/util/Comparator;

    invoke-static {v3, v0}, Landroidx/compose/foundation/layout/GridKt;->sortWith(Landroidx/collection/MutableObjectList;Ljava/util/Comparator;)V

    .line 1361
    new-instance v0, Landroidx/compose/foundation/layout/ResolvedGridItemIndicesResult;

    int-to-long v1, v12

    shl-long v1, v1, v16

    int-to-long v4, v13

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    or-long/2addr v1, v4

    .line 2499
    invoke-static {v1, v2}, Landroidx/compose/ui/unit/IntSize;->constructor-impl(J)J

    move-result-wide v1

    const/4 v4, 0x0

    .line 1361
    invoke-direct {v0, v3, v1, v2, v4}, Landroidx/compose/foundation/layout/ResolvedGridItemIndicesResult;-><init>(Landroidx/collection/MutableObjectList;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method private static final resolveGridItemIndices_XZ_fnow$isAreaOccupied(Landroidx/collection/MutableIntSet;IIII)Z
    .locals 3

    add-int/2addr p3, p1

    const/4 v0, 0x1

    const/16 v1, 0x3e8

    if-gt p3, v1, :cond_3

    add-int/2addr p4, p2

    if-gt p4, v1, :cond_3

    :goto_0
    if-ge p1, p3, :cond_2

    move v1, p2

    :goto_1
    if-ge v1, p4, :cond_1

    .line 1150
    invoke-static {p1, v1}, Landroidx/compose/foundation/layout/GridKt;->resolveGridItemIndices_XZ_fnow$packCoordinate(II)I

    move-result v2

    invoke-virtual {p0, v2}, Landroidx/collection/MutableIntSet;->contains(I)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    return v0
.end method

.method private static final resolveGridItemIndices_XZ_fnow$markAreaOccupied(Landroidx/collection/MutableIntSet;IIII)V
    .locals 3

    add-int/2addr p3, p1

    :goto_0
    if-ge p1, p3, :cond_1

    add-int v0, p2, p4

    move v1, p2

    :goto_1
    if-ge v1, v0, :cond_0

    .line 1160
    invoke-static {p1, v1}, Landroidx/compose/foundation/layout/GridKt;->resolveGridItemIndices_XZ_fnow$packCoordinate(II)I

    move-result v2

    invoke-virtual {p0, v2}, Landroidx/collection/MutableIntSet;->add(I)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static final resolveGridItemIndices_XZ_fnow$packCoordinate(II)I
    .locals 1

    shl-int/lit8 p0, p0, 0x10

    const v0, 0xffff

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static final resolveToZeroBasedIndex(II)I
    .locals 1

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    if-lez p0, :cond_1

    add-int/lit8 p0, p0, -0x1

    return p0

    :cond_1
    add-int/2addr p1, p0

    if-ltz p1, :cond_2

    return p1

    :cond_2
    return v0
.end method

.method public static final varargs rows(Landroidx/compose/foundation/layout/GridConfigurationScope;[Landroidx/compose/foundation/layout/GridTrackSpec;)V
    .locals 4

    .line 528
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 529
    instance-of v3, v2, Landroidx/compose/foundation/layout/GridTrackSize;

    if-eqz v3, :cond_0

    .line 530
    check-cast v2, Landroidx/compose/foundation/layout/GridTrackSize;

    invoke-virtual {v2}, Landroidx/compose/foundation/layout/GridTrackSize;->unbox-impl()J

    move-result-wide v2

    invoke-interface {p0, v2, v3}, Landroidx/compose/foundation/layout/GridConfigurationScope;->row-118E5d0(J)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static final sortWith(Landroidx/collection/MutableObjectList;Ljava/util/Comparator;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/collection/MutableObjectList<",
            "TT;>;",
            "Ljava/util/Comparator<",
            "TT;>;)V"
        }
    .end annotation

    .line 1382
    invoke-virtual {p0}, Landroidx/collection/MutableObjectList;->getSize()I

    move-result v0

    const/4 v1, 0x1

    :goto_0
    if-ge v1, v0, :cond_1

    .line 1383
    invoke-virtual {p0, v1}, Landroidx/collection/MutableObjectList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v1, -0x1

    :goto_1
    if-ltz v3, :cond_0

    .line 1386
    invoke-virtual {p0, v3}, Landroidx/collection/MutableObjectList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v4, v2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v4

    if-lez v4, :cond_0

    add-int/lit8 v4, v3, 0x1

    .line 1387
    invoke-virtual {p0, v3}, Landroidx/collection/MutableObjectList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Landroidx/collection/MutableObjectList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 1390
    invoke-virtual {p0, v3, v2}, Landroidx/collection/MutableObjectList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
