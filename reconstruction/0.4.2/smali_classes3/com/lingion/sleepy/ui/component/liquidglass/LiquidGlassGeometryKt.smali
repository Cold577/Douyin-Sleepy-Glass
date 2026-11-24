.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;
.super Ljava/lang/Object;
.source "LiquidGlassGeometry.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassGeometry.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassGeometry.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 5 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 7 Rect.kt\nandroidx/compose/ui/geometry/Rect\n+ 8 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 9 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,430:1\n30#2:431\n30#2:435\n53#3,3:432\n53#3,3:436\n60#3:440\n70#3:443\n60#3:446\n70#3:449\n60#3:452\n70#3:455\n60#3:458\n70#3:461\n60#3:464\n70#3:467\n60#3:470\n70#3:473\n60#3:483\n70#3:486\n60#3:501\n70#3:504\n60#3:510\n70#3:513\n60#3:518\n70#3:521\n65#4:439\n69#4:442\n65#4:445\n69#4:448\n65#4:451\n69#4:454\n65#4:457\n69#4:460\n65#4:469\n69#4:472\n65#4:500\n69#4:503\n65#4:509\n69#4:512\n65#4:517\n69#4:520\n23#5:441\n23#5:444\n23#5:447\n23#5:450\n23#5:453\n23#5:456\n23#5:459\n23#5:462\n23#5:465\n23#5:468\n23#5:471\n23#5:474\n23#5:484\n23#5:487\n23#5:502\n23#5:505\n23#5:511\n23#5:514\n23#5:519\n23#5:522\n57#6:463\n61#6:466\n57#6:482\n61#6:485\n57#7,6:475\n57#7:506\n62#7:507\n1#8:481\n1745#9:488\n1820#9,3:489\n2199#9,2:492\n2199#9,2:494\n1745#9:496\n1820#9,3:497\n2199#9:508\n2200#9:515\n2199#9:516\n2200#9:523\n*S KotlinDebug\n*F\n+ 1 LiquidGlassGeometry.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt\n*L\n158#1:431\n159#1:435\n158#1:432,3\n159#1:436,3\n173#1:440\n174#1:443\n177#1:446\n178#1:449\n180#1:452\n181#1:455\n182#1:458\n183#1:461\n192#1:464\n193#1:467\n217#1:470\n218#1:473\n324#1:483\n325#1:486\n384#1:501\n385#1:504\n400#1:510\n401#1:513\n405#1:518\n406#1:521\n173#1:439\n174#1:442\n177#1:445\n178#1:448\n180#1:451\n181#1:454\n182#1:457\n183#1:460\n217#1:469\n218#1:472\n384#1:500\n385#1:503\n400#1:509\n401#1:512\n405#1:517\n406#1:520\n173#1:441\n174#1:444\n177#1:447\n178#1:450\n180#1:453\n181#1:456\n182#1:459\n183#1:462\n192#1:465\n193#1:468\n217#1:471\n218#1:474\n324#1:484\n325#1:487\n384#1:502\n385#1:505\n400#1:511\n401#1:514\n405#1:519\n406#1:522\n192#1:463\n193#1:466\n324#1:482\n325#1:485\n274#1:475,6\n386#1:506\n387#1:507\n348#1:488\n348#1:489,3\n350#1:492,2\n351#1:494,2\n374#1:496\n374#1:497,3\n398#1:508\n398#1:515\n404#1:516\n404#1:523\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0014\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u001a\u001c\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u000c2\u0006\u0010\r\u001a\u00020\u0007H\u0002\u001a\u0018\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u00072\u0006\u0010\u0010\u001a\u00020\u0007H\u0000\u001a \u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u00072\u0006\u0010\u0010\u001a\u00020\u0007H\u0002\u001a\u001d\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019\u00a2\u0006\u0004\u0008\u001a\u0010\u001b\u001a\u001d\u0010\u001c\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 \u00a2\u0006\u0004\u0008!\u0010\"\u001a\u000e\u0010#\u001a\u00020$2\u0006\u0010\u001d\u001a\u00020\u001e\u001a\n\u0010%\u001a\u00020&*\u00020\u001e\u001a\u001f\u0010)\u001a\u00020*2\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0010\u001a\u00020*H\u0000\u00a2\u0006\u0004\u0008+\u0010,\u001a1\u0010-\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u000c0\t2\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010.\u001a\u00020*H\u0000\u00a2\u0006\u0004\u0008/\u00100\u001a%\u00101\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u00102\u001a\u00020*2\u0006\u0010\u0010\u001a\u00020*\u00a2\u0006\u0004\u00083\u00104\u001a1\u00105\u001a\u00020\u00122\u000c\u00106\u001a\u0008\u0012\u0004\u0012\u0002070\t2\u000c\u00108\u001a\u0008\u0012\u0004\u0012\u00020\u00070\t2\u0008\u00109\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010:\u001a\u0018\u0010;\u001a\u00020\u00122\u0006\u0010<\u001a\u00020\u00072\u0006\u0010=\u001a\u00020\u0007H\u0000\u001a\u0014\u0010>\u001a\u00020**\u00020\u00072\u0006\u0010>\u001a\u00020\u0007H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000\"&\u0010\u0008\u001a\u001a\u0012\u0016\u0012\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\n0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\"&\u0010\'\u001a\u001a\u0012\u0016\u0012\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\n0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\"&\u0010(\u001a\u001a\u0012\u0016\u0012\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\n0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006?"
    }
    d2 = {
        "LIQUID_GLASS_PROFILE_TURNS",
        "",
        "LIQUID_GLASS_SHINE_SLOTS",
        "LIQUID_GLASS_GOO_PILLS",
        "NO_OCTANT",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;",
        "OCTANT_GAP",
        "",
        "OCTANT_FITS",
        "",
        "Lkotlin/Triple;",
        "octantFit",
        "Lkotlin/Pair;",
        "ratio",
        "superellipseOctant",
        "a",
        "radius",
        "cornerCurve",
        "",
        "halfWidth",
        "halfHeight",
        "liquidGlassCornerCurves",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "radii",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;",
        "liquidGlassCornerCurves-TmRCtEA",
        "(JLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;)[F",
        "liquidGlassProfile",
        "outline",
        "Landroidx/compose/ui/graphics/Path;",
        "center",
        "Landroidx/compose/ui/geometry/Offset;",
        "liquidGlassProfile-Uv8p0NA",
        "(Landroidx/compose/ui/graphics/Path;J)[F",
        "liquidGlassContourProfile",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;",
        "toAndroidPath",
        "Landroid/graphics/Path;",
        "SHINE_AROUND",
        "SHINE_BANDS",
        "liquidGlassRoundOf",
        "",
        "liquidGlassRoundOf-TmRCtEA",
        "(JF)F",
        "liquidGlassShineTurns",
        "round",
        "liquidGlassShineTurns-TmRCtEA",
        "(JF)Ljava/util/List;",
        "liquidGlassShineUniforms",
        "shine",
        "liquidGlassShineUniforms-Pq9zytI",
        "(JFF)[F",
        "liquidGlassGooUniforms",
        "pills",
        "Landroidx/compose/ui/geometry/Rect;",
        "blends",
        "firstRadius",
        "(Ljava/util/List;Ljava/util/List;Ljava/lang/Double;)[F",
        "liquidGlassOpticsMatrix",
        "saturation",
        "brightness",
        "rest",
        "SleepyDYYT:runtime"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final LIQUID_GLASS_GOO_PILLS:I = 0x6

.field public static final LIQUID_GLASS_PROFILE_TURNS:I = 0x40

.field public static final LIQUID_GLASS_SHINE_SLOTS:I = 0xc

.field private static final NO_OCTANT:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

.field private static final OCTANT_FITS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Triple<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final OCTANT_GAP:D = 0.2928932188134524

.field private static final SHINE_AROUND:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Triple<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final SHINE_BANDS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Triple<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 20

    .line 84
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    .line 86
    sget-object v1, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v3

    .line 87
    sget-object v1, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const-wide/16 v1, 0x0

    .line 84
    invoke-direct/range {v0 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;-><init>(DJJDLkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->NO_OCTANT:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    const/16 v0, 0xb

    .line 98
    new-array v0, v0, [Lkotlin/Triple;

    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-wide v3, 0x3ff21fd009c32254L    # 1.13276676

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-direct {v1, v2, v2, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x0

    aput-object v1, v0, v3

    .line 99
    new-instance v1, Lkotlin/Triple;

    const-wide v4, 0x4000cccccccccccdL    # 2.1

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const-wide v5, 0x400177cdd35d09c6L    # 2.18349805

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    const-wide v6, 0x3ff33ff9edc23aceL    # 1.20311921

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-direct {v1, v4, v5, v6}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x1

    aput-object v1, v0, v4

    .line 100
    new-instance v1, Lkotlin/Triple;

    const-wide v5, 0x400199999999999aL    # 2.2

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    const-wide v6, 0x4002b60a302f9da7L    # 2.33888662

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    const-wide v7, 0x3ff49780afe8bb6bL    # 1.28698796

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-direct {v1, v5, v6, v7}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x2

    aput-object v1, v0, v5

    .line 101
    new-instance v1, Lkotlin/Triple;

    const-wide v6, 0x4002666666666666L    # 2.3

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    const-wide v7, 0x4003e4918e325d4aL    # 2.48660575

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    const-wide v8, 0x3ff5d0f9ba969457L    # 1.36351941

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    invoke-direct {v1, v6, v7, v8}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x3

    aput-object v1, v0, v6

    .line 102
    new-instance v1, Lkotlin/Triple;

    const-wide v7, 0x4003333333333333L    # 2.4

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    const-wide v8, 0x4004fa66935ce990L    # 2.62226596

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    const-wide v9, 0x3ff727a5f6ca214cL    # 1.44717976

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-direct {v1, v7, v8, v9}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v7, 0x4

    aput-object v1, v0, v7

    .line 103
    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v8, 0x4004000000000000L    # 2.5

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    const-wide v9, 0x4006030d22fe31caL    # 2.7514899

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    const-wide v10, 0x3ff88aaee2ac072fL    # 1.53385819

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-direct {v1, v8, v9, v10}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x5

    aput-object v1, v0, v8

    .line 104
    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v9, 0x4008000000000000L    # 3.0

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    const-wide v10, 0x400ae76372961f92L    # 3.36298265

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    const-wide v11, 0x3fffb9e358aa661bL    # 1.98288283

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-direct {v1, v9, v10, v11}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v10, 0x6

    aput-object v1, v0, v10

    .line 105
    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v11, 0x400c000000000000L    # 3.5

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    const-wide v12, 0x401058934516b579L    # 4.08649929

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    const-wide v13, 0x4001e7aaa6b230eaL    # 2.23811846

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    invoke-direct {v1, v11, v12, v13}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v11, 0x7

    aput-object v1, v0, v11

    .line 106
    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v12, 0x4010000000000000L    # 4.0

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    const-wide v13, 0x40136b53a9f63323L    # 4.85481134

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    const-wide v14, 0x4003ce1987658f7cL    # 2.47563463

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    invoke-direct {v1, v12, v13, v14}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v12, 0x8

    aput-object v1, v0, v12

    .line 107
    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v13, 0x4012000000000000L    # 4.5

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    const-wide v14, 0x4016848ffc36f2b0L    # 5.62945551

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    const-wide v15, 0x4005d5fcbd8053a2L    # 2.72948597

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    invoke-direct {v1, v13, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v13, 0x9

    aput-object v1, v0, v13

    .line 108
    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v14, 0x4014000000000000L    # 5.0

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    const-wide v15, 0x4019b8904cbeca81L    # 6.43023796

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    const-wide v16, 0x4007d7754e0acfe8L    # 2.98020421

    move/from16 v18, v3

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-direct {v1, v14, v15, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v3, 0xa

    aput-object v1, v0, v3

    .line 97
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->OCTANT_FITS:Ljava/util/List;

    .line 294
    new-array v0, v10, [Lkotlin/Triple;

    new-instance v1, Lkotlin/Triple;

    const-wide v14, 0x3ff87ae147ae147bL    # 1.53

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const-wide/16 v14, 0x0

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    const-wide v15, 0x3fe5c28f5c28f5c3L    # 0.68

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    invoke-direct {v1, v3, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v18

    .line 295
    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const-wide v15, 0x3fdeb851eb851eb8L    # 0.48

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    invoke-direct {v1, v3, v14, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v4

    .line 296
    new-instance v1, Lkotlin/Triple;

    const-wide v15, 0x3fd3333333333333L    # 0.3

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    const-wide v16, 0x3fd851eb851eb852L    # 0.38

    move/from16 v19, v4

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v1, v15, v15, v4}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v5

    .line 297
    new-instance v1, Lkotlin/Triple;

    const-wide v15, 0x3fc5c28f5c28f5c3L    # 0.17

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v1, v14, v3, v4}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v6

    .line 298
    new-instance v1, Lkotlin/Triple;

    const-wide/high16 v15, 0x3ff8000000000000L    # 1.5

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const-wide v15, 0x3fb1eb851eb851ecL    # 0.07

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    invoke-direct {v1, v14, v4, v15}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v7

    .line 299
    new-instance v1, Lkotlin/Triple;

    const-wide v15, 0x3f9eb851eb851eb8L    # 0.03

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v1, v14, v2, v4}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v8

    .line 293
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->SHINE_AROUND:Ljava/util/List;

    .line 304
    new-array v0, v13, [Lkotlin/Triple;

    new-instance v1, Lkotlin/Triple;

    const-wide v15, 0x3fd5555555555555L    # 0.3333333333333333

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v1, v14, v2, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v18

    .line 305
    new-instance v1, Lkotlin/Triple;

    const-wide v13, 0x3fe6666666666666L    # 0.7

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v1, v2, v2, v4}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v19

    .line 306
    new-instance v1, Lkotlin/Triple;

    const-wide v13, 0x3fe5555555555555L    # 0.6666666666666666

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const-wide v13, 0x3fde147ae147ae14L    # 0.47

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    invoke-direct {v1, v4, v2, v13}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v5

    .line 307
    new-instance v1, Lkotlin/Triple;

    const-wide v13, 0x3fc70a3d70a3d70aL    # 0.18

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v1, v3, v4, v2}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v6

    .line 308
    new-instance v1, Lkotlin/Triple;

    const-wide v2, 0x3ffaaaaaaaaaaaabL    # 1.6666666666666667

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-wide v5, 0x3fbeb851eb851eb8L    # 0.12

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-direct {v1, v2, v4, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v7

    .line 309
    new-instance v1, Lkotlin/Triple;

    const-wide v2, 0x4002aaaaaaaaaaabL    # 2.3333333333333335

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-wide v5, 0x3fb5c28f5c28f5c3L    # 0.085

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-direct {v1, v2, v4, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v8

    .line 310
    new-instance v1, Lkotlin/Triple;

    const-wide v2, 0x3fb0a3d70a3d70a4L    # 0.065

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v1, v9, v4, v2}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v10

    .line 311
    new-instance v1, Lkotlin/Triple;

    const-wide v2, 0x400d555555555555L    # 3.6666666666666665

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-wide v5, 0x3fa70a3d70a3d70aL    # 0.045

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-direct {v1, v2, v4, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v11

    .line 312
    new-instance v1, Lkotlin/Triple;

    const-wide v2, 0x4011555555555555L    # 4.333333333333333

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-wide v5, 0x3fa1eb851eb851ecL    # 0.035

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-direct {v1, v2, v4, v3}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v12

    .line 303
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->SHINE_BANDS:Ljava/util/List;

    return-void
.end method

.method private static final cornerCurve(DDD)[F
    .locals 10

    .line 169
    invoke-static {p0, p1, p4, p5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->superellipseOctant(DD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    move-result-object p0

    .line 170
    invoke-static {p2, p3, p4, p5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->superellipseOctant(DD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    move-result-object p1

    .line 172
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getN()D

    move-result-wide p2

    double-to-float p2, p2

    .line 173
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getJoint-F1C5BW0()J

    move-result-wide p3

    const/16 p5, 0x20

    shr-long/2addr p3, p5

    long-to-int p3, p3

    .line 441
    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    .line 174
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getJoint-F1C5BW0()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int p4, v0

    .line 444
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    .line 175
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getRadius()D

    move-result-wide v0

    double-to-float v0, v0

    .line 176
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getN()D

    move-result-wide v4

    double-to-float v1, v4

    .line 177
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getJoint-F1C5BW0()J

    move-result-wide v4

    shr-long/2addr v4, p5

    long-to-int v4, v4

    .line 447
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 178
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getJoint-F1C5BW0()J

    move-result-wide v5

    and-long/2addr v5, v2

    long-to-int v5, v5

    .line 450
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 179
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getRadius()D

    move-result-wide v6

    double-to-float v6, v6

    .line 180
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getCenter-F1C5BW0()J

    move-result-wide v7

    shr-long/2addr v7, p5

    long-to-int v7, v7

    .line 453
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 181
    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getCenter-F1C5BW0()J

    move-result-wide v8

    and-long/2addr v8, v2

    long-to-int p0, v8

    .line 456
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    .line 182
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getCenter-F1C5BW0()J

    move-result-wide v8

    shr-long/2addr v8, p5

    long-to-int p5, v8

    .line 459
    invoke-static {p5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p5

    .line 183
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getCenter-F1C5BW0()J

    move-result-wide v8

    and-long/2addr v8, v2

    long-to-int p1, v8

    .line 462
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    const/16 v2, 0xc

    .line 460
    new-array v2, v2, [F

    const/4 v3, 0x0

    aput p2, v2, v3

    const/4 p2, 0x1

    aput p3, v2, p2

    const/4 p2, 0x2

    aput p4, v2, p2

    const/4 p2, 0x3

    aput v0, v2, p2

    const/4 p2, 0x4

    aput v1, v2, p2

    const/4 p2, 0x5

    aput v4, v2, p2

    const/4 p2, 0x6

    aput v5, v2, p2

    const/4 p2, 0x7

    aput v6, v2, p2

    const/16 p2, 0x8

    aput v7, v2, p2

    const/16 p2, 0x9

    aput p0, v2, p2

    const/16 p0, 0xa

    aput p5, v2, p0

    const/16 p0, 0xb

    aput p1, v2, p0

    return-object v2
.end method

.method public static final liquidGlassContourProfile(Landroidx/compose/ui/graphics/Path;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;
    .locals 4

    const-string v0, "outline"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 273
    invoke-interface {p0}, Landroidx/compose/ui/graphics/Path;->getBounds()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    .line 475
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v1

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v2

    sub-float/2addr v1, v2

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    .line 480
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v1

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v3

    sub-float/2addr v1, v3

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    .line 275
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_0

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_0

    .line 278
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J

    move-result-wide v0

    .line 279
    new-instance v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    invoke-static {p0, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassProfile-Uv8p0NA(Landroidx/compose/ui/graphics/Path;J)[F

    move-result-object p0

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, p0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;-><init>(J[FLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2

    .line 274
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "An optical contour must have finite, nonempty bounds"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final liquidGlassCornerCurves-TmRCtEA(JLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;)[F
    .locals 10

    const-string v0, "radii"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x20

    shr-long v0, p0, v0

    long-to-int v0, v0

    .line 465
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double v4, v0, v2

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    long-to-int p0, p0

    .line 468
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    float-to-double p0, p0

    div-double v6, p0, v2

    .line 195
    new-instance p0, Lkotlin/jvm/internal/FloatSpreadBuilder;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/FloatSpreadBuilder;-><init>(I)V

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getTopLeft()F

    move-result p1

    float-to-double v8, p1

    invoke-static/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->cornerCurve(DDD)[F

    move-result-object p1

    invoke-virtual {p0, p1}, Lkotlin/jvm/internal/FloatSpreadBuilder;->addSpread(Ljava/lang/Object;)V

    .line 196
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getTopRight()F

    move-result p1

    float-to-double v8, p1

    invoke-static/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->cornerCurve(DDD)[F

    move-result-object p1

    .line 195
    invoke-virtual {p0, p1}, Lkotlin/jvm/internal/FloatSpreadBuilder;->addSpread(Ljava/lang/Object;)V

    .line 197
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getBottomRight()F

    move-result p1

    float-to-double v8, p1

    invoke-static/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->cornerCurve(DDD)[F

    move-result-object p1

    .line 195
    invoke-virtual {p0, p1}, Lkotlin/jvm/internal/FloatSpreadBuilder;->addSpread(Ljava/lang/Object;)V

    .line 198
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getBottomLeft()F

    move-result p1

    float-to-double v8, p1

    invoke-static/range {v4 .. v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->cornerCurve(DDD)[F

    move-result-object p1

    .line 195
    invoke-virtual {p0, p1}, Lkotlin/jvm/internal/FloatSpreadBuilder;->addSpread(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lkotlin/jvm/internal/FloatSpreadBuilder;->toArray()[F

    move-result-object p0

    return-object p0
.end method

.method public static final liquidGlassGooUniforms(Ljava/util/List;Ljava/util/List;Ljava/lang/Double;)[F
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;",
            "Ljava/lang/Double;",
            ")[F"
        }
    .end annotation

    const-string v0, "pills"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "blends"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x6

    .line 374
    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 496
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 497
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v4, v2

    check-cast v4, Lkotlin/collections/IntIterator;

    invoke-virtual {v4}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v4

    .line 375
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 376
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/geometry/Rect;

    invoke-virtual {v5}, Landroidx/compose/ui/geometry/Rect;->getMaxDimension()F

    move-result v5

    float-to-double v5, v5

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    div-double/2addr v5, v7

    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/compose/ui/geometry/Rect;

    invoke-virtual {v4}, Landroidx/compose/ui/geometry/Rect;->getMinDimension()F

    move-result v4

    float-to-double v9, v4

    div-double/2addr v9, v7

    invoke-static {v5, v6, v9, v10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->superellipseOctant(DD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    move-result-object v4

    goto :goto_1

    .line 378
    :cond_0
    sget-object v4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->NO_OCTANT:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    .line 498
    :goto_1
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 499
    :cond_1
    check-cast v3, Ljava/util/List;

    .line 381
    new-instance v2, Ljava/util/ArrayList;

    const/16 v4, 0x44

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    move v4, v0

    :goto_2
    const/4 v5, 0x0

    const-wide v6, 0xffffffffL

    const/16 v8, 0x20

    if-ge v4, v1, :cond_4

    .line 383
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v4, v9, :cond_2

    .line 384
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/geometry/Rect;

    invoke-virtual {v5}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J

    move-result-wide v9

    shr-long/2addr v9, v8

    long-to-int v5, v9

    .line 502
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 500
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    .line 384
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 385
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/geometry/Rect;

    invoke-virtual {v5}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J

    move-result-wide v8

    and-long/2addr v8, v6

    long-to-int v5, v8

    .line 505
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 503
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    .line 385
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 386
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/geometry/Rect;

    .line 506
    invoke-virtual {v5}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v6

    invoke-virtual {v5}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v5

    sub-float/2addr v6, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v6, v5

    .line 386
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 387
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/compose/ui/geometry/Rect;

    .line 507
    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v7

    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v6

    sub-float/2addr v7, v6

    div-float/2addr v7, v5

    .line 387
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_2
    move v6, v0

    :goto_3
    const/4 v7, 0x4

    if-ge v6, v7, :cond_3

    .line 389
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_3
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 392
    :cond_4
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    :goto_5
    if-ge v0, v1, :cond_6

    .line 394
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_5

    add-int/lit8 v4, v0, -0x1

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    double-to-float v4, v9

    goto :goto_6

    :cond_5
    move v4, v5

    :goto_6
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_6
    if-eqz p2, :cond_7

    .line 396
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    goto :goto_7

    :cond_7
    const-wide/16 p0, 0x0

    :goto_7
    double-to-float p0, p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 397
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 398
    check-cast v3, Ljava/lang/Iterable;

    .line 508
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    .line 399
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getN()D

    move-result-wide v0

    double-to-float p2, v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 400
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getJoint-F1C5BW0()J

    move-result-wide v0

    shr-long/2addr v0, v8

    long-to-int p2, v0

    .line 511
    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    .line 509
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    .line 400
    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 401
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getJoint-F1C5BW0()J

    move-result-wide v0

    and-long/2addr v0, v6

    long-to-int p2, v0

    .line 514
    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    .line 512
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    .line 401
    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 402
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getRadius()D

    move-result-wide p1

    double-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 516
    :cond_8
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    .line 405
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getCenter-F1C5BW0()J

    move-result-wide v0

    shr-long/2addr v0, v8

    long-to-int p2, v0

    .line 519
    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    .line 517
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    .line 405
    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 406
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;->getCenter-F1C5BW0()J

    move-result-wide p1

    and-long/2addr p1, v6

    long-to-int p1, p1

    .line 522
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    .line 520
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 406
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 408
    :cond_9
    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toFloatArray(Ljava/util/Collection;)[F

    move-result-object p0

    return-object p0
.end method

.method public static final liquidGlassOpticsMatrix(DD)[F
    .locals 12

    const-wide v0, 0x3fcb367a0f9096bcL    # 0.2126

    mul-double/2addr v0, p2

    const-wide v2, 0x3fe6e2eb1c432ca5L    # 0.7152

    mul-double/2addr v2, p2

    const-wide v4, 0x3fb27bb2fec56d5dL    # 0.0722

    mul-double/2addr v4, p2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, p0

    mul-double/2addr p0, p2

    mul-double p2, v0, v6

    add-double/2addr p2, p0

    double-to-float p2, p2

    .line 422
    invoke-static {v2, v3, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->rest(DD)F

    move-result p3

    invoke-static {v4, v5, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->rest(DD)F

    move-result v8

    .line 423
    invoke-static {v0, v1, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->rest(DD)F

    move-result v9

    mul-double v10, v2, v6

    add-double/2addr v10, p0

    double-to-float v10, v10

    invoke-static {v4, v5, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->rest(DD)F

    move-result v11

    .line 424
    invoke-static {v0, v1, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->rest(DD)F

    move-result v0

    invoke-static {v2, v3, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->rest(DD)F

    move-result v1

    mul-double/2addr v4, v6

    add-double/2addr v4, p0

    double-to-float p0, v4

    const/16 p1, 0x14

    .line 425
    new-array p1, p1, [F

    const/4 v2, 0x0

    aput p2, p1, v2

    const/4 p2, 0x1

    aput p3, p1, p2

    const/4 p2, 0x2

    aput v8, p1, p2

    const/4 p2, 0x3

    const/4 p3, 0x0

    aput p3, p1, p2

    const/4 p2, 0x4

    aput p3, p1, p2

    const/4 p2, 0x5

    aput v9, p1, p2

    const/4 p2, 0x6

    aput v10, p1, p2

    const/4 p2, 0x7

    aput v11, p1, p2

    const/16 p2, 0x8

    aput p3, p1, p2

    const/16 p2, 0x9

    aput p3, p1, p2

    const/16 p2, 0xa

    aput v0, p1, p2

    const/16 p2, 0xb

    aput v1, p1, p2

    const/16 p2, 0xc

    aput p0, p1, p2

    const/16 p0, 0xd

    aput p3, p1, p0

    const/16 p0, 0xe

    aput p3, p1, p0

    const/16 p0, 0xf

    aput p3, p1, p0

    const/16 p0, 0x10

    aput p3, p1, p0

    const/16 p0, 0x11

    aput p3, p1, p0

    const/high16 p0, 0x3f800000    # 1.0f

    const/16 p2, 0x12

    aput p0, p1, p2

    const/16 p0, 0x13

    aput p3, p1, p0

    return-object p1
.end method

.method public static final liquidGlassProfile-Uv8p0NA(Landroidx/compose/ui/graphics/Path;J)[F
    .locals 16

    const-string v0, "outline"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x40

    .line 216
    new-array v0, v0, [F

    const/16 v2, 0x20

    shr-long v2, p1, v2

    long-to-int v2, v2

    .line 471
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    float-to-double v9, v2

    const-wide v2, 0xffffffffL

    and-long v2, p1, v2

    long-to-int v2, v2

    .line 474
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    float-to-double v11, v2

    .line 246
    new-instance v6, Landroid/graphics/PathMeasure;

    invoke-static {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->toAndroidPath(Landroidx/compose/ui/graphics/Path;)Landroid/graphics/Path;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v6, v1, v2}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    .line 248
    :cond_0
    invoke-virtual {v6}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v1

    float-to-double v3, v1

    .line 249
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/16 v2, 0x100

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v1, 0x2

    .line 250
    new-array v7, v1, [F

    .line 251
    new-array v8, v1, [F

    const/4 v13, 0x0

    .line 259
    invoke-static/range {v3 .. v13}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassProfile_Uv8p0NA$pointAt(DILandroid/graphics/PathMeasure;[F[FDDI)Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;

    move-result-object v1

    const/4 v2, 0x1

    if-gt v2, v5, :cond_1

    move v13, v2

    .line 261
    :goto_0
    invoke-static/range {v3 .. v13}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassProfile_Uv8p0NA$pointAt(DILandroid/graphics/PathMeasure;[F[FDDI)Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;

    move-result-object v2

    const-wide v14, 0x3fb921fb54442d18L    # 0.09817477042468103

    .line 262
    invoke-static {v14, v15, v0, v1, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassProfile_Uv8p0NA$cross(D[FLcom/lingion/sleepy/ui/component/liquidglass/Vec2;Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;)V

    if-eq v13, v5, :cond_1

    add-int/lit8 v1, v13, 0x1

    move v13, v1

    move-object v1, v2

    goto :goto_0

    .line 265
    :cond_1
    invoke-virtual {v6}, Landroid/graphics/PathMeasure;->nextContour()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0
.end method

.method private static final liquidGlassProfile_Uv8p0NA$cross(D[FLcom/lingion/sleepy/ui/component/liquidglass/Vec2;Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;)V
    .locals 13

    .line 221
    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getDirection()D

    move-result-wide v0

    .line 222
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getDirection()D

    move-result-wide v2

    sub-double/2addr v2, v0

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    cmpl-double v4, v2, v4

    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    if-lez v4, :cond_0

    sub-double/2addr v2, v5

    goto :goto_0

    :cond_0
    const-wide v7, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    cmpg-double v4, v2, v7

    if-gtz v4, :cond_1

    add-double/2addr v2, v5

    .line 228
    :cond_1
    :goto_0
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getX()D

    move-result-wide v4

    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getX()D

    move-result-wide v6

    sub-double/2addr v4, v6

    .line 229
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getY()D

    move-result-wide v6

    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getY()D

    move-result-wide v8

    sub-double/2addr v6, v8

    add-double/2addr v2, v0

    .line 230
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    div-double/2addr v8, p0

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v8, v8

    .line 231
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    div-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    if-gt v8, v0, :cond_3

    :goto_1
    int-to-double v1, v8

    mul-double/2addr v1, p0

    .line 233
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    .line 234
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double/2addr v9, v6

    mul-double/2addr v1, v4

    sub-double/2addr v9, v1

    and-int/lit8 v1, v8, 0x3f

    .line 238
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v11, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v2, v2, v11

    if-gez v2, :cond_2

    .line 239
    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getDistance()D

    move-result-wide v2

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getDistance()D

    move-result-wide v9

    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    goto :goto_2

    .line 241
    :cond_2
    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getX()D

    move-result-wide v2

    mul-double/2addr v2, v6

    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getY()D

    move-result-wide v11

    mul-double/2addr v11, v4

    sub-double/2addr v2, v11

    div-double/2addr v2, v9

    :goto_2
    double-to-float v2, v2

    aput v2, p2, v1

    if-eq v8, v0, :cond_3

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static final liquidGlassProfile_Uv8p0NA$pointAt(DILandroid/graphics/PathMeasure;[F[FDDI)Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;
    .locals 2

    int-to-double v0, p10

    mul-double/2addr p0, v0

    int-to-double v0, p2

    div-double/2addr p0, v0

    double-to-float p0, p0

    .line 255
    invoke-virtual {p3, p0, p4, p5}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    .line 256
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;

    const/4 p1, 0x0

    aget p1, p4, p1

    float-to-double p1, p1

    sub-double/2addr p1, p6

    const/4 p3, 0x1

    aget p3, p4, p3

    float-to-double p3, p3

    sub-double/2addr p3, p8

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;-><init>(DD)V

    return-object p0
.end method

.method public static final liquidGlassRoundOf-TmRCtEA(JF)F
    .locals 1

    const/4 v0, 0x0

    .line 317
    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p0, p1}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result p0

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method public static final liquidGlassShineTurns-TmRCtEA(JF)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JF)",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;>;"
        }
    .end annotation

    const/16 v0, 0x20

    shr-long v0, p0, v0

    long-to-int v0, v0

    .line 484
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    const-wide v4, 0xffffffffL

    and-long v4, p0, v4

    long-to-int v4, v4

    .line 487
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    float-to-double v4, v4

    div-double/2addr v4, v2

    const/4 v2, 0x1

    .line 326
    new-array v2, v2, [Lkotlin/Pair;

    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v2, v7

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 327
    sget-object v6, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->SHINE_AROUND:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lkotlin/Triple;

    invoke-virtual {v7}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    invoke-virtual {v7}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v10

    invoke-virtual {v7}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    move/from16 v7, p2

    float-to-double v14, v7

    mul-double/2addr v8, v14

    .line 329
    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    sub-double v8, v0, v8

    mul-double/2addr v10, v14

    .line 330
    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10

    sub-double v10, v4, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v8

    .line 332
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lkotlin/Pair;

    invoke-virtual {v10}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v10

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 334
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2
.end method

.method public static final liquidGlassShineUniforms-Pq9zytI(JFF)[F
    .locals 5

    .line 346
    invoke-static {p0, p1, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassRoundOf-TmRCtEA(JF)F

    move-result p3

    .line 347
    invoke-static {p0, p1, p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassShineTurns-TmRCtEA(JF)Ljava/util/List;

    move-result-object p0

    .line 348
    sget-object p1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->SHINE_BANDS:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 488
    new-instance p3, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p3, Ljava/util/Collection;

    .line 489
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 490
    check-cast v0, Lkotlin/Triple;

    invoke-virtual {v0}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    add-double/2addr v1, v3

    .line 348
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 490
    invoke-interface {p3, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 491
    :cond_0
    check-cast p3, Ljava/util/List;

    .line 349
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    shl-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x18

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 350
    check-cast p0, Ljava/lang/Iterable;

    .line 492
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    double-to-float v1, v1

    .line 350
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 494
    :cond_1
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Pair;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    float-to-double v2, p2

    mul-double/2addr v2, v0

    double-to-float v0, v2

    .line 351
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    move p2, p0

    :goto_3
    const/16 v0, 0xc

    if-ge p2, v0, :cond_3

    .line 353
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    double-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_3
    :goto_4
    if-ge p0, v0, :cond_5

    .line 356
    sget-object p2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->SHINE_BANDS:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-ge p0, p3, :cond_4

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lkotlin/Triple;

    invoke-virtual {p2}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p2

    double-to-float p2, p2

    goto :goto_5

    :cond_4
    const/4 p2, 0x0

    :goto_5
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_4

    .line 358
    :cond_5
    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toFloatArray(Ljava/util/Collection;)[F

    move-result-object p0

    return-object p0
.end method

.method private static final octantFit(D)Lkotlin/Pair;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(D)",
            "Lkotlin/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 115
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->OCTANT_FITS:Ljava/util/List;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Triple;

    invoke-virtual {v0}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v0}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    sub-double v0, p0, v1

    const-wide/16 v7, 0x0

    cmpl-double v2, v0, v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    if-lez v2, :cond_0

    const-wide v7, 0x3ff8f41e7d29dd85L    # 1.559599389

    mul-double/2addr v7, v0

    add-double/2addr v3, v7

    .line 118
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-wide v3, 0x3fe0bad622360ad4L    # 0.522807185

    mul-double/2addr v0, v3

    add-double/2addr v5, v0

    div-double v0, v9, v5

    sub-double/2addr v9, v0

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v2, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 121
    :goto_0
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->OCTANT_FITS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    if-ge v0, v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Triple;

    invoke-virtual {v3}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    cmpl-double v3, p0, v3

    if-lez v3, :cond_1

    move v0, v2

    goto :goto_0

    .line 124
    :cond_1
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/Triple;

    invoke-virtual {v2}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v2}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    invoke-virtual {v2}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    add-int/lit8 v0, v0, 0x1

    .line 125
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Triple;

    invoke-virtual {v0}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v13

    invoke-virtual {v0}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v15

    sub-double v17, p0, v3

    sub-double/2addr v1, v3

    div-double v0, v17, v1

    .line 126
    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    sub-double v2, v9, v0

    mul-double/2addr v5, v2

    mul-double/2addr v13, v0

    add-double/2addr v5, v13

    .line 129
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    mul-double/2addr v11, v2

    mul-double/2addr v15, v0

    add-double/2addr v11, v15

    div-double v0, v9, v11

    sub-double/2addr v9, v0

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v4, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static final rest(DD)F
    .locals 0

    mul-double/2addr p0, p2

    double-to-float p0, p0

    return p0
.end method

.method public static final superellipseOctant(DD)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;
    .locals 21

    const-wide v0, 0x3f50624dd2f1a9fcL    # 0.001

    cmpg-double v0, p2, v0

    if-gtz v0, :cond_0

    .line 140
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->NO_OCTANT:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    return-object v0

    :cond_0
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double v2, p0, v0

    div-double v2, v2, p2

    .line 141
    invoke-static {v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->octantFit(D)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 142
    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;

    mul-double v7, v2, p0

    .line 144
    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    sub-double v2, v9, v2

    div-double v11, v9, v5

    invoke-static {v2, v3, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    mul-double v2, v2, p0

    .line 142
    invoke-direct {v4, v7, v8, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;-><init>(DD)V

    .line 146
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getX()D

    move-result-wide v2

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getY()D

    move-result-wide v7

    div-double/2addr v2, v7

    sub-double v7, v5, v9

    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    .line 147
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getX()D

    move-result-wide v7

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getY()D

    move-result-wide v11

    mul-double/2addr v11, v2

    sub-double/2addr v7, v11

    sub-double/2addr v9, v2

    div-double/2addr v7, v9

    const-wide v2, 0x3fd2bec333018866L    # 0.2928932188134524

    mul-double v2, v2, p2

    sub-double v2, p0, v2

    sub-double v7, v2, v7

    .line 149
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    mul-double v11, v7, v9

    .line 150
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getX()D

    move-result-wide v7

    sub-double v7, v2, v7

    .line 151
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getY()D

    move-result-wide v9

    sub-double v9, v2, v9

    mul-double v13, v7, v7

    mul-double v15, v9, v9

    add-double/2addr v13, v15

    .line 152
    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v15

    mul-double v17, v11, v11

    const-wide/high16 v19, 0x4010000000000000L    # 4.0

    div-double v13, v13, v19

    sub-double v13, v17, v13

    move-wide/from16 v17, v0

    const-wide/16 v0, 0x0

    .line 153
    invoke-static {v0, v1, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 154
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getX()D

    move-result-wide v13

    add-double/2addr v13, v2

    div-double v13, v13, v17

    div-double/2addr v9, v15

    mul-double/2addr v9, v0

    add-double/2addr v13, v9

    .line 155
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getY()D

    move-result-wide v9

    add-double/2addr v9, v2

    div-double v9, v9, v17

    div-double/2addr v7, v15

    mul-double/2addr v7, v0

    sub-double/2addr v9, v7

    move-object v0, v4

    .line 156
    new-instance v4, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;

    .line 158
    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getX()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/Vec2;->getY()D

    move-result-wide v2

    double-to-float v0, v2

    .line 432
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    .line 433
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v7, v0

    const/16 v0, 0x20

    shl-long/2addr v1, v0

    const-wide v15, 0xffffffffL

    and-long/2addr v7, v15

    or-long/2addr v1, v7

    .line 431
    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    double-to-float v1, v13

    double-to-float v2, v9

    .line 436
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v9, v1

    .line 437
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long/2addr v9, v0

    and-long/2addr v1, v15

    or-long/2addr v9, v1

    .line 435
    invoke-static {v9, v10}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v9

    const/4 v13, 0x0

    .line 156
    invoke-direct/range {v4 .. v13}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassOctant;-><init>(DJJDLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v4
.end method

.method public static final toAndroidPath(Landroidx/compose/ui/graphics/Path;)Landroid/graphics/Path;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 287
    instance-of v0, p0, Landroidx/compose/ui/graphics/AndroidPath;

    if-eqz v0, :cond_0

    check-cast p0, Landroidx/compose/ui/graphics/AndroidPath;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    .line 289
    invoke-virtual {p0}, Landroidx/compose/ui/graphics/AndroidPath;->getInternalPath()Landroid/graphics/Path;

    move-result-object p0

    return-object p0

    .line 288
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo v0, "\u8f6e\u5ed3\u8def\u5f84\u5fc5\u987b\u662f AndroidPath \u624d\u80fd\u5ea6\u91cf"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
