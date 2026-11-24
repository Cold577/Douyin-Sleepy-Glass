.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;
.super Ljava/lang/Object;
.source "LiquidGlassShader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;,
        Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLiquidGlassShader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiquidGlassShader.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Size.kt\nandroidx/compose/ui/geometry/SizeKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 7 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 8 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 9 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,533:1\n57#2:534\n61#2:537\n57#2:539\n61#2:542\n57#2:545\n61#2:548\n57#2:564\n61#2:567\n57#2:574\n61#2:577\n57#2:601\n61#2:604\n57#2:620\n60#3:535\n70#3:538\n60#3:540\n70#3:543\n60#3:546\n70#3:549\n53#3,3:551\n53#3,3:555\n60#3:560\n70#3:563\n60#3:565\n70#3:568\n60#3:570\n70#3:573\n60#3:575\n70#3:578\n60#3:583\n70#3:586\n60#3:602\n70#3:605\n53#3,3:607\n60#3:611\n70#3:614\n60#3:616\n70#3:619\n60#3:621\n23#4:536\n23#4:541\n23#4:544\n23#4:547\n23#4:561\n23#4:566\n23#4:571\n23#4:576\n23#4:584\n23#4:603\n23#4:612\n23#4:617\n23#4:622\n33#5:550\n30#6:554\n30#6:606\n1#7:558\n1#7:598\n65#8:559\n69#8:562\n65#8:569\n69#8:572\n65#8:582\n69#8:585\n65#8:610\n69#8:613\n65#8:615\n69#8:618\n1945#9,3:579\n1801#9,10:587\n2199#9:597\n2200#9:599\n1811#9:600\n*S KotlinDebug\n*F\n+ 1 LiquidGlassShader.kt\ncom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader\n*L\n83#1:534\n83#1:537\n86#1:539\n87#1:542\n96#1:545\n96#1:548\n290#1:564\n290#1:567\n315#1:574\n315#1:577\n480#1:601\n480#1:604\n491#1:620\n83#1:535\n83#1:538\n86#1:540\n87#1:543\n96#1:546\n96#1:549\n96#1:551,3\n97#1:555,3\n224#1:560\n224#1:563\n290#1:565\n290#1:568\n294#1:570\n294#1:573\n315#1:575\n315#1:578\n423#1:583\n423#1:586\n480#1:602\n480#1:605\n480#1:607,3\n484#1:611\n484#1:614\n485#1:616\n485#1:619\n491#1:621\n83#1:536\n86#1:541\n87#1:544\n96#1:547\n224#1:561\n290#1:566\n294#1:571\n315#1:576\n423#1:584\n480#1:603\n484#1:612\n485#1:617\n491#1:622\n96#1:550\n97#1:554\n480#1:606\n448#1:598\n224#1:559\n224#1:562\n294#1:569\n294#1:572\n423#1:582\n423#1:585\n484#1:610\n484#1:613\n485#1:615\n485#1:618\n346#1:579,3\n448#1:587,10\n448#1:597\n448#1:599\n448#1:600\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009e\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0002GHB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J7\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\r\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\u000e\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u001aJ%\u0010\u001f\u001a\u00020\u001c2\u0006\u0010 \u001a\u00020\u000b2\u0006\u0010!\u001a\u00020\r2\u0006\u0010\"\u001a\u00020#\u00a2\u0006\u0004\u0008$\u0010%J\u00f7\u0001\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u001c0\u00132\u0006\u0010\'\u001a\u00020\t2\u0006\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020+2\u0008\u0008\u0002\u0010,\u001a\u00020-2\u0008\u0008\u0002\u0010 \u001a\u00020\u000b2\u0008\u0008\u0002\u0010.\u001a\u00020\r2\u0008\u0008\u0002\u0010/\u001a\u00020\r2\u0006\u00100\u001a\u00020\t2\u0006\u0010\u001f\u001a\u00020\u001c2\u0008\u0008\u0002\u00101\u001a\u00020\r2\n\u0008\u0002\u00102\u001a\u0004\u0018\u00010\u001c2\n\u0008\u0002\u00103\u001a\u0004\u0018\u0001042\u0016\u0008\u0002\u00105\u001a\u0010\u0012\u0004\u0012\u000204\u0012\u0004\u0012\u000204\u0018\u0001062\n\u0008\u0002\u00107\u001a\u0004\u0018\u0001082\n\u0008\u0002\u00109\u001a\u0004\u0018\u00010:2\u0008\u0008\u0002\u0010;\u001a\u00020<2\u0008\u0008\u0002\u0010=\u001a\u00020>2\u0010\u0008\u0002\u0010?\u001a\n\u0012\u0004\u0012\u00020A\u0018\u00010@2\n\u0008\u0002\u0010B\u001a\u0004\u0018\u00010C2\u0008\u0008\u0002\u0010D\u001a\u00020>\u00a2\u0006\u0004\u0008E\u0010FR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u001d\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00140\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008J\u0012\u0008\u0008K\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006I"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;",
        "",
        "<init>",
        "()V",
        "HAZE_ATLAS_SHADER",
        "",
        "hazeAtlas",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;",
        "sizePx",
        "Landroidx/compose/ui/geometry/Size;",
        "effectOriginPx",
        "Landroidx/compose/ui/geometry/Offset;",
        "hazeBlurPx",
        "",
        "sampledBlurPx",
        "minimumPaddingPx",
        "hazeAtlas-PncvROg",
        "(JJFFF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;",
        "SIZES",
        "",
        "",
        "getSIZES",
        "()Ljava/util/Map;",
        "cachedSource",
        "shaderSource",
        "context",
        "Landroid/content/Context;",
        "NO_HAZE_SAMPLE",
        "",
        "NO_HAZE_CLAMP",
        "FLAT_PROFILE",
        "sampling",
        "originPx",
        "texelsPerDp",
        "clampPx",
        "Landroidx/compose/ui/geometry/Rect;",
        "sampling-9KIMszo",
        "(JFLandroidx/compose/ui/geometry/Rect;)[F",
        "build",
        "size",
        "corners",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;",
        "style",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;",
        "glow",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;",
        "density",
        "stretch",
        "atlasSizePx",
        "heldFrostTexelPx",
        "hazeSampling",
        "outline",
        "Landroidx/compose/ui/graphics/Path;",
        "dualContours",
        "Lkotlin/Pair;",
        "goo",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;",
        "rim",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;",
        "veil",
        "Landroidx/compose/ui/graphics/Color;",
        "circularCorners",
        "",
        "exactContours",
        "",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
        "cachedOutlineProfile",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;",
        "frostRadiusSampling",
        "build-MEW4od4",
        "(JLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;JFFJ[FF[FLandroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JZLjava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;Z)Ljava/util/Map;",
        "HazeAtlas",
        "Goo",
        "SleepyDYYT:runtime",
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
.field public static final $stable:I = 0x0

.field private static final FLAT_PROFILE:[F

.field public static final HAZE_ATLAS_SHADER:Ljava/lang/String; = "\n        uniform shader uTexture;\n        uniform float4 uSlot;\n\n        half4 main(float2 point) {\n            float2 local = point - uSlot.xy;\n            if (local.x < 0.0 || local.y < 0.0 ||\n                local.x >= uSlot.z || local.y >= uSlot.w) {\n                return half4(0.0);\n            }\n            return uTexture.eval(point);\n        }\n    "

.field public static final INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;

.field private static final NO_HAZE_CLAMP:[F

.field private static final NO_HAZE_SAMPLE:[F

.field private static final SIZES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedSource:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;-><init>()V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;

    const/16 v0, 0x41

    .line 112
    new-array v0, v0, [Lkotlin/Pair;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "uSize"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v0, v4

    const/4 v3, 0x4

    .line 113
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string/jumbo v5, "uFrame"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x1

    .line 117
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 113
    aput-object v5, v0, v6

    .line 114
    const-string/jumbo v5, "uSample"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v0, v1

    .line 115
    const-string/jumbo v1, "uClamp"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x3

    .line 126
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 115
    aput-object v1, v0, v5

    .line 116
    const-string/jumbo v1, "uTexels"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v0, v3

    .line 117
    const-string/jumbo v1, "uFrostRadiusMode"

    invoke-static {v1, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x5

    aput-object v1, v0, v5

    .line 118
    const-string/jumbo v1, "uHazeSample"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x6

    aput-object v1, v0, v5

    .line 119
    const-string/jumbo v1, "uHazeClamp"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x7

    aput-object v1, v0, v5

    .line 120
    const-string/jumbo v1, "uHaze"

    invoke-static {v1, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x8

    .line 168
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 120
    aput-object v1, v0, v5

    .line 121
    const-string/jumbo v1, "uVeil"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x9

    aput-object v1, v0, v5

    .line 122
    const-string/jumbo v1, "uShape"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xa

    aput-object v1, v0, v5

    .line 123
    const-string/jumbo v1, "uCorners"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xb

    aput-object v1, v0, v5

    .line 124
    const-string/jumbo v1, "uCircularCorners"

    invoke-static {v1, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0xc

    .line 171
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 124
    aput-object v1, v0, v5

    const/16 v1, 0x30

    .line 125
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string/jumbo v10, "uCurves"

    invoke-static {v10, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0xd

    aput-object v5, v0, v10

    .line 126
    const-string/jumbo v5, "uOptics"

    invoke-static {v5, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0xe

    aput-object v5, v0, v10

    .line 127
    const-string/jumbo v5, "uRefractionLimit"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0xf

    aput-object v5, v0, v10

    .line 128
    const-string/jumbo v5, "uRefractionProfilePower"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x10

    aput-object v5, v0, v10

    .line 129
    const-string/jumbo v5, "uRefractionShoulder"

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x11

    aput-object v5, v0, v10

    .line 130
    const-string/jumbo v5, "uFrostBand"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x12

    aput-object v5, v0, v10

    .line 131
    const-string/jumbo v5, "uFrostBandBlend"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x13

    aput-object v5, v0, v10

    .line 132
    const-string/jumbo v5, "uLateralRefractionGain"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x14

    aput-object v5, v0, v10

    .line 133
    const-string/jumbo v5, "uEdgeFrost"

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x15

    aput-object v5, v0, v10

    .line 134
    const-string/jumbo v5, "uContourStroke"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x16

    aput-object v5, v0, v10

    .line 135
    const-string/jumbo v5, "uDockTone"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x17

    aput-object v5, v0, v10

    .line 136
    const-string/jumbo v5, "uDockToneBright"

    invoke-static {v5, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x18

    .line 173
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 136
    aput-object v5, v0, v10

    .line 137
    const-string/jumbo v5, "uDockToneDark"

    invoke-static {v5, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x19

    aput-object v5, v0, v10

    .line 138
    const-string/jumbo v5, "uDockDarkLowTone"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x1a

    aput-object v5, v0, v10

    .line 139
    const-string/jumbo v5, "uDockDarkLowToneBlend"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x1b

    aput-object v5, v0, v10

    .line 140
    const-string/jumbo v5, "uDockBrightRim"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x1c

    aput-object v5, v0, v10

    .line 141
    const-string/jumbo v5, "uDockBrightRimChroma"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x1d

    aput-object v5, v0, v10

    .line 142
    const-string/jumbo v5, "uDockBrightRimAngular"

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x1e

    aput-object v5, v0, v10

    .line 143
    const-string/jumbo v5, "uDockBrightRimCosine"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x1f

    aput-object v5, v0, v10

    .line 144
    const-string/jumbo v5, "uDockBrightRimCubicShoulder"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x20

    aput-object v5, v0, v10

    .line 145
    const-string/jumbo v5, "uDockBrightRimLogit"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x21

    aput-object v5, v0, v10

    .line 146
    const-string/jumbo v5, "uDockBrightRimHeadroom"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x22

    aput-object v5, v0, v10

    .line 147
    const-string/jumbo v5, "uDockDarkRim"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x23

    aput-object v5, v0, v10

    .line 148
    const-string/jumbo v5, "uDockDarkRimChroma"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x24

    aput-object v5, v0, v10

    .line 149
    const-string/jumbo v5, "uDockDarkRimAngular"

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x25

    aput-object v5, v0, v10

    .line 150
    const-string/jumbo v5, "uDockDarkRimCosine"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x26

    aput-object v5, v0, v10

    .line 151
    const-string/jumbo v5, "uDockDarkRimCubicShoulder"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x27

    aput-object v5, v0, v10

    .line 152
    const-string/jumbo v5, "uDockDarkRimLogit"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x28

    aput-object v5, v0, v10

    .line 153
    const-string/jumbo v5, "uDockDarkRimHeadroom"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x29

    aput-object v5, v0, v10

    .line 154
    const-string/jumbo v5, "uDockBaseRimCubicShoulder"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x2a

    aput-object v5, v0, v10

    .line 155
    const-string/jumbo v5, "uTint"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x2b

    aput-object v5, v0, v10

    .line 156
    const-string/jumbo v5, "uLight"

    invoke-static {v5, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x2c

    aput-object v5, v0, v10

    .line 157
    const-string/jumbo v5, "uGlow"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x2d

    aput-object v5, v0, v10

    .line 158
    const-string/jumbo v5, "uGlowSpread"

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v10, 0x2e

    aput-object v5, v0, v10

    .line 159
    const-string/jumbo v5, "uEdge"

    invoke-static {v5, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v6, 0x2f

    aput-object v5, v0, v6

    .line 160
    const-string/jumbo v5, "uDispersionProfile"

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v0, v1

    .line 161
    const-string/jumbo v1, "uRim"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x31

    aput-object v1, v0, v2

    .line 162
    const-string/jumbo v1, "uOutlined"

    invoke-static {v1, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x32

    aput-object v1, v0, v2

    const/16 v1, 0x40

    .line 163
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v5, "uProfile"

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/16 v6, 0x33

    aput-object v5, v0, v6

    .line 164
    const-string/jumbo v5, "uProfile2"

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v5, 0x34

    aput-object v2, v0, v5

    .line 165
    const-string/jumbo v2, "uProfileCenters"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x35

    aput-object v2, v0, v4

    const/16 v2, 0x90

    .line 166
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v4, "uExact1"

    invoke-static {v4, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v5, 0x36

    aput-object v4, v0, v5

    .line 167
    const-string/jumbo v4, "uExact2"

    invoke-static {v4, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x37

    aput-object v2, v0, v4

    .line 168
    const-string/jumbo v2, "uShineTurns"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x38

    aput-object v2, v0, v4

    .line 169
    const-string/jumbo v2, "uShineLit"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x39

    aput-object v2, v0, v4

    .line 170
    const-string/jumbo v2, "uShineFloorLit"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x3a

    aput-object v2, v0, v4

    .line 171
    const-string/jumbo v2, "uShineEnds"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x3b

    aput-object v2, v0, v4

    .line 172
    const-string/jumbo v2, "uShineShares"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x3c

    aput-object v2, v0, v4

    .line 173
    const-string/jumbo v2, "uPills"

    invoke-static {v2, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x3d

    aput-object v2, v0, v4

    .line 174
    const-string/jumbo v2, "uGoo"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x3e

    aput-object v2, v0, v4

    .line 175
    const-string/jumbo v2, "uPillCurves"

    invoke-static {v2, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v4, 0x3f

    aput-object v2, v0, v4

    .line 176
    const-string/jumbo v2, "uPillCenters"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v0, v1

    .line 111
    invoke-static {v0}, Lkotlin/collections/MapsKt;->linkedMapOf([Lkotlin/Pair;)Ljava/util/LinkedHashMap;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->SIZES:Ljava/util/Map;

    .line 195
    new-array v0, v3, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->NO_HAZE_SAMPLE:[F

    .line 196
    new-array v0, v3, [F

    fill-array-data v0, :array_1

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->NO_HAZE_CLAMP:[F

    .line 199
    new-array v0, v1, [F

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->FLAT_PROFILE:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic build-MEW4od4$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;JLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;JFFJ[FF[FLandroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JZLjava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;ZILjava/lang/Object;)Ljava/util/Map;
    .locals 27

    move/from16 v0, p25

    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_0

    .line 258
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow$Companion;

    invoke-virtual {v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow$Companion;->getNone()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;

    move-result-object v1

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object/from16 v7, p5

    :goto_0
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_1

    .line 259
    sget-object v1, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v1

    move-wide v8, v1

    goto :goto_1

    :cond_1
    move-wide/from16 v8, p6

    :goto_1
    and-int/lit8 v1, v0, 0x20

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_2

    move v10, v2

    goto :goto_2

    :cond_2
    move/from16 v10, p8

    :goto_2
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_3

    move v11, v2

    goto :goto_3

    :cond_3
    move/from16 v11, p9

    :goto_3
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    move v15, v1

    goto :goto_4

    :cond_4
    move/from16 v15, p13

    :goto_4
    and-int/lit16 v1, v0, 0x400

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    move-object/from16 v16, v2

    goto :goto_5

    :cond_5
    move-object/from16 v16, p14

    :goto_5
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_6

    move-object/from16 v17, v2

    goto :goto_6

    :cond_6
    move-object/from16 v17, p15

    :goto_6
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_7

    move-object/from16 v18, v2

    goto :goto_7

    :cond_7
    move-object/from16 v18, p16

    :goto_7
    and-int/lit16 v1, v0, 0x2000

    if-eqz v1, :cond_8

    move-object/from16 v19, v2

    goto :goto_8

    :cond_8
    move-object/from16 v19, p17

    :goto_8
    and-int/lit16 v1, v0, 0x4000

    if-eqz v1, :cond_9

    move-object/from16 v20, v2

    goto :goto_9

    :cond_9
    move-object/from16 v20, p18

    :goto_9
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_a

    .line 270
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getTransparent-0d7_KjU()J

    move-result-wide v3

    move-wide/from16 v21, v3

    goto :goto_a

    :cond_a
    move-wide/from16 v21, p19

    :goto_a
    const/high16 v1, 0x10000

    and-int/2addr v1, v0

    const/4 v3, 0x0

    if-eqz v1, :cond_b

    move/from16 v23, v3

    goto :goto_b

    :cond_b
    move/from16 v23, p21

    :goto_b
    const/high16 v1, 0x20000

    and-int/2addr v1, v0

    if-eqz v1, :cond_c

    move-object/from16 v24, v2

    goto :goto_c

    :cond_c
    move-object/from16 v24, p22

    :goto_c
    const/high16 v1, 0x40000

    and-int/2addr v1, v0

    if-eqz v1, :cond_d

    move-object/from16 v25, v2

    goto :goto_d

    :cond_d
    move-object/from16 v25, p23

    :goto_d
    const/high16 v1, 0x80000

    and-int/2addr v0, v1

    if-eqz v0, :cond_e

    move/from16 v26, v3

    move-object/from16 v2, p0

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-wide/from16 v12, p10

    move-object/from16 v14, p12

    move-wide/from16 v3, p1

    goto :goto_e

    :cond_e
    move/from16 v26, p24

    move-object/from16 v2, p0

    move-wide/from16 v3, p1

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-wide/from16 v12, p10

    move-object/from16 v14, p12

    .line 254
    :goto_e
    invoke-virtual/range {v2 .. v26}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build-MEW4od4(JLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;JFFJ[FF[FLandroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JZLjava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;Z)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private static final build_MEW4od4$opacity(D)F
    .locals 7

    .line 489
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_0

    const-wide/16 v3, 0x0

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    move-wide v1, p0

    invoke-static/range {v1 .. v6}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide p0

    double-to-float p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static final varargs build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "[F>;",
            "Ljava/lang/String;",
            "[F)V"
        }
    .end annotation

    .line 282
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->SIZES:Ljava/util/Map;

    invoke-static {v0, p1}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 283
    array-length v1, p2

    if-ne v1, v0, :cond_0

    .line 286
    check-cast p0, Ljava/util/Map;

    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object p2

    const-string v0, "copyOf(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 284
    :cond_0
    array-length p0, p2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u987b\u4e3a "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u4e2a float, \u5b9e\u4e3a "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 283
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static synthetic hazeAtlas-PncvROg$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;JJFFFILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;
    .locals 9

    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v8, v0

    goto :goto_0

    :cond_0
    move/from16 v8, p7

    :goto_0
    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move v6, p5

    move v7, p6

    .line 76
    invoke-virtual/range {v1 .. v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->hazeAtlas-PncvROg(JJFFF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final build-MEW4od4(JLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;JFFJ[FF[FLandroidx/compose/ui/graphics/Path;Lkotlin/Pair;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;JZLjava/util/List;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;Z)Ljava/util/Map;
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;",
            "JFFJ[FF[F",
            "Landroidx/compose/ui/graphics/Path;",
            "Lkotlin/Pair<",
            "+",
            "Landroidx/compose/ui/graphics/Path;",
            "+",
            "Landroidx/compose/ui/graphics/Path;",
            ">;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;",
            "JZ",
            "Ljava/util/List<",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;",
            ">;",
            "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation

    move-wide/from16 v0, p1

    move/from16 v2, p8

    move-object/from16 v3, p12

    move-object/from16 v4, p14

    const-string v6, "corners"

    move-object/from16 v7, p3

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v6, "style"

    move-object/from16 v8, p4

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "glow"

    move-object/from16 v9, p5

    invoke-static {v9, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "sampling"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 276
    array-length v6, v3

    const/16 v10, 0x8

    if-ne v6, v10, :cond_5f

    if-eqz v4, :cond_1

    .line 277
    array-length v11, v4

    if-eq v11, v10, :cond_1

    if-eqz v4, :cond_0

    .line 278
    array-length v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hazeSampling \u987b\u4e3a 8 \u4e2a float, \u5b9e\u4e3a "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 277
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 280
    :cond_1
    new-instance v11, Ljava/util/LinkedHashMap;

    sget-object v12, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->SIZES:Ljava/util/Map;

    invoke-interface {v12}, Ljava/util/Map;->size()I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/16 v12, 0x20

    shr-long v13, p10, v12

    long-to-int v13, v13

    .line 566
    invoke-static {v13}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    const-wide v14, 0xffffffffL

    and-long v6, p10, v14

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    const/4 v7, 0x2

    move-wide/from16 v16, v14

    .line 567
    new-array v14, v7, [F

    const/4 v15, 0x0

    aput v13, v14, v15

    const/4 v13, 0x1

    aput v6, v14, v13

    .line 290
    const-string/jumbo v6, "uSize"

    invoke-static {v11, v6, v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    move v6, v12

    move/from16 p10, v13

    shr-long v12, p6, v6

    long-to-int v12, v12

    .line 571
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    neg-float v12, v12

    div-float/2addr v12, v2

    and-long v13, p6, v16

    long-to-int v13, v13

    invoke-static {v13}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    neg-float v13, v13

    div-float/2addr v13, v2

    const/high16 v14, 0x3f800000    # 1.0f

    div-float v18, v14, v2

    move/from16 p11, v6

    const/4 v6, 0x4

    move/from16 p6, v14

    .line 295
    new-array v14, v6, [F

    aput v12, v14, v15

    aput v13, v14, p10

    aput v18, v14, v7

    const/4 v12, 0x3

    aput v18, v14, v12

    .line 292
    const-string/jumbo v13, "uFrame"

    invoke-static {v11, v13, v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 297
    aget v13, v3, v15

    aget v14, v3, p10

    aget v18, v3, v7

    aget v19, v3, v12

    move/from16 v20, v15

    new-array v15, v6, [F

    aput v13, v15, v20

    aput v14, v15, p10

    aput v18, v15, v7

    aput v19, v15, v12

    const-string/jumbo v13, "uSample"

    invoke-static {v11, v13, v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 298
    aget v13, v3, v6

    const/4 v14, 0x5

    aget v15, v3, v14

    const/16 v18, 0x6

    aget v19, v3, v18

    const/16 v21, 0x7

    aget v3, v3, v21

    new-array v10, v6, [F

    aput v13, v10, v20

    aput v15, v10, p10

    aput v19, v10, v7

    aput v3, v10, v12

    const-string/jumbo v3, "uClamp"

    invoke-static {v11, v3, v10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    mul-float v3, v2, p9

    div-float v3, p6, v3

    .line 300
    new-array v10, v7, [F

    aput v3, v10, v20

    aput p13, v10, p10

    const-string/jumbo v3, "uTexels"

    invoke-static {v11, v3, v10}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz p24, :cond_2

    move/from16 v10, p6

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    :goto_1
    move/from16 v13, p10

    .line 301
    new-array v15, v13, [F

    aput v10, v15, v20

    const-string/jumbo v10, "uFrostRadiusMode"

    invoke-static {v11, v10, v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_3

    .line 303
    aget v10, v4, v20

    aget v15, v4, v13

    aget v19, v4, v7

    aget v22, v4, v12

    const/16 p7, 0x0

    new-array v3, v6, [F

    aput v10, v3, v20

    aput v15, v3, v13

    aput v19, v3, v7

    aput v22, v3, v12

    const-string/jumbo v10, "uHazeSample"

    invoke-static {v11, v10, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 304
    aget v3, v4, v6

    aget v10, v4, v14

    aget v15, v4, v18

    aget v4, v4, v21

    new-array v14, v6, [F

    aput v3, v14, v20

    aput v10, v14, v13

    aput v15, v14, v7

    aput v4, v14, v12

    const-string/jumbo v3, "uHazeClamp"

    invoke-static {v11, v3, v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 305
    invoke-virtual {v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getHaze()D

    move-result-wide v3

    double-to-float v3, v3

    new-array v4, v13, [F

    aput v3, v4, v20

    const-string/jumbo v3, "uHaze"

    invoke-static {v11, v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    const/4 v13, 0x1

    goto :goto_2

    :cond_3
    const/16 p7, 0x0

    .line 307
    sget-object v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->NO_HAZE_SAMPLE:[F

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v3

    const-string/jumbo v4, "uHazeSample"

    invoke-static {v11, v4, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 308
    sget-object v3, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->NO_HAZE_CLAMP:[F

    array-length v4, v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v3

    const-string/jumbo v4, "uHazeClamp"

    invoke-static {v11, v4, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    const/4 v13, 0x1

    .line 309
    new-array v3, v13, [F

    aput p7, v3, v20

    const-string/jumbo v4, "uHaze"

    invoke-static {v11, v4, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 311
    :goto_2
    invoke-static/range {p19 .. p20}, Landroidx/compose/ui/graphics/Color;->getRed-impl(J)F

    move-result v3

    invoke-static/range {p19 .. p20}, Landroidx/compose/ui/graphics/Color;->getGreen-impl(J)F

    move-result v4

    invoke-static/range {p19 .. p20}, Landroidx/compose/ui/graphics/Color;->getBlue-impl(J)F

    move-result v10

    invoke-static/range {p19 .. p20}, Landroidx/compose/ui/graphics/Color;->getAlpha-impl(J)F

    move-result v14

    new-array v15, v6, [F

    aput v3, v15, v20

    aput v4, v15, v13

    aput v10, v15, v7

    aput v14, v15, v12

    const-string/jumbo v3, "uVeil"

    invoke-static {v11, v3, v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    shr-long v3, v0, p11

    long-to-int v3, v3

    .line 576
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    and-long v13, v0, v16

    long-to-int v10, v13

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    .line 316
    invoke-virtual {v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBevel()D

    move-result-wide v14

    double-to-float v14, v14

    move v15, v7

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBlur()D

    move-result-wide v7

    double-to-float v7, v7

    new-array v8, v6, [F

    aput v4, v8, v20

    const/4 v4, 0x1

    aput v13, v8, v4

    aput v14, v8, v15

    aput v7, v8, v12

    .line 313
    const-string/jumbo v7, "uShape"

    invoke-static {v11, v7, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 320
    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getTopLeft()F

    move-result v7

    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getTopRight()F

    move-result v8

    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getBottomRight()F

    move-result v13

    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getBottomLeft()F

    move-result v14

    move/from16 p10, v4

    new-array v4, v6, [F

    aput v7, v4, v20

    aput v8, v4, p10

    aput v13, v4, v15

    aput v14, v4, v12

    .line 318
    const-string/jumbo v7, "uCorners"

    invoke-static {v11, v7, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 322
    invoke-static/range {p1 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassCornerCurves-TmRCtEA(JLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;)[F

    move-result-object v4

    array-length v7, v4

    invoke-static {v4, v7}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v4

    const-string/jumbo v7, "uCurves"

    invoke-static {v11, v7, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz p21, :cond_4

    move/from16 v4, p6

    goto :goto_3

    :cond_4
    move/from16 v4, p7

    :goto_3
    const/4 v13, 0x1

    .line 323
    new-array v7, v13, [F

    aput v4, v7, v20

    const-string/jumbo v4, "uCircularCorners"

    invoke-static {v11, v4, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 326
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRefraction()D

    move-result-wide v7

    double-to-float v4, v7

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getSaturation()D

    move-result-wide v7

    double-to-float v7, v7

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getBrightness()D

    move-result-wide v13

    double-to-float v8, v13

    new-array v13, v12, [F

    aput v4, v13, v20

    const/4 v4, 0x1

    aput v7, v13, v4

    aput v8, v13, v15

    .line 324
    const-string/jumbo v7, "uOptics"

    invoke-static {v11, v7, v13}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 328
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRefractionLimit()D

    move-result-wide v7

    double-to-float v7, v7

    new-array v8, v4, [F

    aput v7, v8, v20

    const-string/jumbo v4, "uRefractionLimit"

    invoke-static {v11, v4, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 331
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRefractionProfilePower()D

    move-result-wide v22

    .line 334
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    const-wide v13, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double v4, v7, v13

    if-gtz v4, :cond_5

    const-wide v24, 0x3f50624dd2f1a9fcL    # 0.001

    const-wide v26, 0x47efffffe0000000L    # 3.4028234663852886E38

    .line 335
    invoke-static/range {v22 .. v27}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v7

    double-to-float v4, v7

    goto :goto_4

    :cond_5
    move/from16 v4, p6

    :goto_4
    const/4 v7, 0x1

    .line 336
    new-array v8, v7, [F

    aput v4, v8, v20

    .line 332
    const-string/jumbo v4, "uRefractionProfilePower"

    invoke-static {v11, v4, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 338
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRefractionShoulder()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRefractionShoulder;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 339
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRefractionShoulder;->getWidthDp()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v7, v7, v13

    if-gtz v7, :cond_6

    .line 340
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRefractionShoulder;->getWidthDp()D

    move-result-wide v7

    const-wide v22, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v7, v7, v22

    if-ltz v7, :cond_6

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRefractionShoulder;->getBlend()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v7, v7, v13

    if-gtz v7, :cond_6

    const/4 v7, 0x1

    goto :goto_5

    :cond_6
    move/from16 v7, v20

    .line 342
    :goto_5
    const-string v8, "Required value was null."

    move-wide/from16 p12, v13

    const-wide/high16 v13, 0x4040000000000000L    # 32.0

    if-eqz v7, :cond_8

    if-eqz v4, :cond_7

    move/from16 v19, v6

    move/from16 p9, v7

    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRefractionShoulder;->getWidthDp()D

    move-result-wide v6

    invoke-static {v6, v7, v13, v14}, Lkotlin/ranges/RangesKt;->coerceAtMost(DD)D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_6

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    move/from16 v19, v6

    move/from16 p9, v7

    move/from16 v6, p7

    :goto_6
    if-eqz p9, :cond_a

    if-eqz v4, :cond_9

    .line 343
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRefractionShoulder;->getBlend()D

    move-result-wide v22

    const-wide/16 v24, 0x0

    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    move v4, v12

    move-wide/from16 p19, v13

    invoke-static/range {v22 .. v27}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v12

    double-to-float v7, v12

    goto :goto_7

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    move v4, v12

    move-wide/from16 p19, v13

    move/from16 v7, p7

    :goto_7
    new-array v12, v15, [F

    aput v6, v12, v20

    const/4 v13, 0x1

    aput v7, v12, v13

    .line 341
    const-string/jumbo v6, "uRefractionShoulder"

    invoke-static {v11, v6, v12}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 344
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getFrostBand()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;

    move-result-object v6

    const-wide/16 v12, 0x0

    if-eqz v6, :cond_f

    const/4 v7, 0x5

    .line 345
    new-array v7, v7, [Ljava/lang/Double;

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getStartDp()D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    aput-object v14, v7, v20

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getEndDp()D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    const/16 v18, 0x1

    aput-object v14, v7, v18

    .line 346
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getFeatherDp()D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    const/4 v15, 0x2

    aput-object v14, v7, v15

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getBlurDp()D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    aput-object v14, v7, v4

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getBlend()D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    aput-object v14, v7, v19

    .line 345
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .line 579
    instance-of v14, v7, Ljava/util/Collection;

    if-eqz v14, :cond_b

    move-object v14, v7

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_d

    .line 580
    :cond_b
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v22

    .line 346
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->abs(D)D

    move-result-wide v22

    cmpg-double v14, v22, p12

    if-lez v14, :cond_c

    move/from16 p9, v4

    move-wide/from16 v22, v12

    move/from16 v5, v19

    goto/16 :goto_8

    .line 347
    :cond_d
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getStartDp()D

    move-result-wide v22

    cmpl-double v7, v22, v12

    if-ltz v7, :cond_f

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getEndDp()D

    move-result-wide v22

    cmpg-double v7, v22, p19

    if-gtz v7, :cond_f

    .line 348
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getFeatherDp()D

    move-result-wide v22

    const-wide v24, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v7, v22, v24

    if-ltz v7, :cond_f

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getBlurDp()D

    move-result-wide v22

    cmpl-double v7, v22, v12

    if-ltz v7, :cond_f

    .line 349
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getEndDp()D

    move-result-wide v22

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getStartDp()D

    move-result-wide v24

    sub-double v22, v22, v24

    const-wide/high16 v24, 0x4000000000000000L    # 2.0

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getFeatherDp()D

    move-result-wide v26

    mul-double v26, v26, v24

    cmpl-double v7, v22, v26

    if-ltz v7, :cond_f

    if-eqz v6, :cond_e

    .line 352
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getStartDp()D

    move-result-wide v7

    double-to-float v7, v7

    move-wide/from16 v22, v12

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getEndDp()D

    move-result-wide v12

    double-to-float v8, v12

    .line 353
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getFeatherDp()D

    move-result-wide v12

    double-to-float v12, v12

    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getBlurDp()D

    move-result-wide v13

    move/from16 p9, v4

    move-wide/from16 v4, p19

    invoke-static {v13, v14, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtMost(DD)D

    move-result-wide v4

    double-to-float v4, v4

    move/from16 v5, v19

    new-array v13, v5, [F

    aput v7, v13, v20

    const/4 v7, 0x1

    aput v8, v13, v7

    const/4 v15, 0x2

    aput v12, v13, v15

    aput v4, v13, p9

    .line 352
    const-string/jumbo v4, "uFrostBand"

    invoke-static {v11, v4, v13}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 354
    invoke-virtual {v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;->getBlend()D

    move-result-wide v24

    const-wide/16 v26, 0x0

    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v24 .. v29}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v4

    double-to-float v4, v4

    new-array v5, v7, [F

    aput v4, v5, v20

    const-string/jumbo v4, "uFrostBandBlend"

    invoke-static {v11, v4, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    goto :goto_9

    .line 351
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    move/from16 p9, v4

    move-wide/from16 v22, v12

    const/4 v5, 0x4

    .line 356
    :goto_8
    new-array v4, v5, [F

    fill-array-data v4, :array_0

    const-string/jumbo v5, "uFrostBand"

    invoke-static {v11, v5, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    const/4 v13, 0x1

    .line 357
    new-array v4, v13, [F

    aput p7, v4, v20

    const-string/jumbo v5, "uFrostBandBlend"

    invoke-static {v11, v5, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 359
    :goto_9
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getDockToneResponse()Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;

    move-result-object v5

    .line 360
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getLateralRefractionGain()D

    move-result-wide v24

    .line 361
    invoke-static/range {v24 .. v25}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double v4, v6, p12

    if-gtz v4, :cond_10

    const-wide/16 v26, 0x0

    const-wide/high16 v28, 0x3fe0000000000000L    # 0.5

    invoke-static/range {v24 .. v29}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v6

    double-to-float v4, v6

    goto :goto_a

    :cond_10
    move/from16 v4, p7

    :goto_a
    const/4 v13, 0x1

    new-array v6, v13, [F

    aput v4, v6, v20

    const-string/jumbo v4, "uLateralRefractionGain"

    invoke-static {v11, v4, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 363
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getEdgeFrostWidth()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double v4, v6, p12

    if-gtz v4, :cond_11

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getEdgeFrostWidth()D

    move-result-wide v24

    const-wide/16 v26, 0x0

    const-wide/high16 v28, 0x4020000000000000L    # 8.0

    invoke-static/range {v24 .. v29}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v6

    double-to-float v4, v6

    goto :goto_b

    :cond_11
    move/from16 v4, p7

    .line 364
    :goto_b
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getEdgeFrostBlur()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double v6, v6, p12

    if-gtz v6, :cond_12

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getEdgeFrostBlur()D

    move-result-wide v24

    const-wide/16 v26, 0x0

    const-wide/high16 v28, 0x4040000000000000L    # 32.0

    invoke-static/range {v24 .. v29}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_c

    :cond_12
    move/from16 v6, p7

    :goto_c
    const/4 v15, 0x2

    new-array v7, v15, [F

    aput v4, v7, v20

    const/4 v13, 0x1

    aput v6, v7, v13

    .line 362
    const-string/jumbo v4, "uEdgeFrost"

    invoke-static {v11, v4, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v5, :cond_13

    .line 365
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getDarkLowTone()Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;

    move-result-object v4

    goto :goto_d

    :cond_13
    const/4 v4, 0x0

    :goto_d
    if-eqz v4, :cond_14

    .line 366
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->getLinearIntercept()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_e

    :cond_14
    move/from16 v6, p7

    :goto_e
    if-eqz v4, :cond_15

    .line 367
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->getLinearGain()D

    move-result-wide v7

    double-to-float v7, v7

    goto :goto_f

    :cond_15
    move/from16 v7, p7

    :goto_f
    if-eqz v4, :cond_16

    .line 368
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->getTransition()Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    move-result-object v8

    if-eqz v8, :cond_16

    invoke-virtual {v8}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;->getLow()D

    move-result-wide v12

    double-to-float v8, v12

    goto :goto_10

    :cond_16
    move/from16 v8, p7

    :goto_10
    if-eqz v4, :cond_17

    .line 369
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->getTransition()Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    move-result-object v12

    if-eqz v12, :cond_17

    invoke-virtual {v12}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;->getHigh()D

    move-result-wide v12

    double-to-float v12, v12

    goto :goto_11

    :cond_17
    move/from16 v12, p7

    :goto_11
    const/4 v13, 0x4

    new-array v14, v13, [F

    aput v6, v14, v20

    const/4 v13, 0x1

    aput v7, v14, v13

    const/4 v15, 0x2

    aput v8, v14, v15

    aput v12, v14, p9

    .line 366
    const-string/jumbo v6, "uDockDarkLowTone"

    invoke-static {v11, v6, v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_18

    .line 370
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockDarkLowToneResponse;->getBlend()D

    move-result-wide v6

    double-to-float v4, v6

    goto :goto_12

    :cond_18
    move/from16 v4, p7

    :goto_12
    new-array v6, v13, [F

    aput v4, v6, v20

    const-string/jumbo v4, "uDockDarkLowToneBlend"

    invoke-static {v11, v4, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v5, :cond_19

    .line 371
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getBrightRim()Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;

    move-result-object v4

    goto :goto_13

    :cond_19
    const/4 v4, 0x0

    :goto_13
    if-eqz v4, :cond_1a

    .line 372
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_14

    :cond_1a
    move/from16 v6, p7

    :goto_14
    if-eqz v4, :cond_1b

    .line 373
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getWidthDp()D

    move-result-wide v7

    double-to-float v7, v7

    goto :goto_15

    :cond_1b
    move/from16 v7, p7

    :goto_15
    if-eqz v4, :cond_1c

    .line 374
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getIntercept()D

    move-result-wide v12

    double-to-float v8, v12

    goto :goto_16

    :cond_1c
    move/from16 v8, p7

    :goto_16
    if-eqz v4, :cond_1d

    .line 375
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getLumaGain()D

    move-result-wide v12

    double-to-float v12, v12

    goto :goto_17

    :cond_1d
    move/from16 v12, p7

    :goto_17
    const/4 v13, 0x4

    new-array v14, v13, [F

    aput v6, v14, v20

    const/4 v13, 0x1

    aput v7, v14, v13

    const/4 v15, 0x2

    aput v8, v14, v15

    aput v12, v14, p9

    .line 372
    const-string/jumbo v6, "uDockBrightRim"

    invoke-static {v11, v6, v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_1e

    .line 376
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getChromaGain()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_18

    :cond_1e
    move/from16 v6, p7

    :goto_18
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockBrightRimChroma"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_1f

    .line 377
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getCosineBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_19

    :cond_1f
    move/from16 v6, p7

    :goto_19
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockBrightRimCosine"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_20

    .line 378
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getCubicShoulderBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_1a

    :cond_20
    move/from16 v6, p7

    :goto_1a
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockBrightRimCubicShoulder"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_21

    .line 379
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getLogitBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_1b

    :cond_21
    move/from16 v6, p7

    :goto_1b
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockBrightRimLogit"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_22

    .line 380
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getHeadroomBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_1c

    :cond_22
    move/from16 v6, p7

    :goto_1c
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockBrightRimHeadroom"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_23

    .line 381
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getAngularBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_1d

    :cond_23
    move/from16 v6, p7

    :goto_1d
    if-eqz v4, :cond_24

    .line 382
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getNormalCrossGain()D

    move-result-wide v7

    double-to-float v4, v7

    goto :goto_1e

    :cond_24
    move/from16 v4, p7

    :goto_1e
    const/4 v15, 0x2

    new-array v7, v15, [F

    aput v6, v7, v20

    const/4 v13, 0x1

    aput v4, v7, v13

    .line 381
    const-string/jumbo v4, "uDockBrightRimAngular"

    invoke-static {v11, v4, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v5, :cond_25

    .line 383
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getDarkRim()Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;

    move-result-object v4

    goto :goto_1f

    :cond_25
    const/4 v4, 0x0

    :goto_1f
    if-eqz v4, :cond_26

    .line 384
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_20

    :cond_26
    move/from16 v6, p7

    :goto_20
    if-eqz v4, :cond_27

    .line 385
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getWidthDp()D

    move-result-wide v7

    double-to-float v7, v7

    goto :goto_21

    :cond_27
    move/from16 v7, p7

    :goto_21
    if-eqz v4, :cond_28

    .line 386
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getIntercept()D

    move-result-wide v12

    double-to-float v8, v12

    goto :goto_22

    :cond_28
    move/from16 v8, p7

    :goto_22
    if-eqz v4, :cond_29

    .line 387
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getLumaGain()D

    move-result-wide v12

    double-to-float v12, v12

    goto :goto_23

    :cond_29
    move/from16 v12, p7

    :goto_23
    const/4 v13, 0x4

    new-array v14, v13, [F

    aput v6, v14, v20

    const/4 v13, 0x1

    aput v7, v14, v13

    const/4 v15, 0x2

    aput v8, v14, v15

    aput v12, v14, p9

    .line 384
    const-string/jumbo v6, "uDockDarkRim"

    invoke-static {v11, v6, v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_2a

    .line 388
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getChromaGain()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_24

    :cond_2a
    move/from16 v6, p7

    :goto_24
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockDarkRimChroma"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_2b

    .line 389
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getAngularBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_25

    :cond_2b
    move/from16 v6, p7

    :goto_25
    if-eqz v4, :cond_2c

    .line 390
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getNormalCrossGain()D

    move-result-wide v7

    double-to-float v7, v7

    goto :goto_26

    :cond_2c
    move/from16 v7, p7

    :goto_26
    const/4 v15, 0x2

    new-array v8, v15, [F

    aput v6, v8, v20

    const/4 v13, 0x1

    aput v7, v8, v13

    .line 389
    const-string/jumbo v6, "uDockDarkRimAngular"

    invoke-static {v11, v6, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_2d

    .line 391
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getCosineBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_27

    :cond_2d
    move/from16 v6, p7

    :goto_27
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockDarkRimCosine"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_2e

    .line 392
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getCubicShoulderBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_28

    :cond_2e
    move/from16 v6, p7

    :goto_28
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockDarkRimCubicShoulder"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_2f

    .line 393
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getLogitBlend()D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_29

    :cond_2f
    move/from16 v6, p7

    :goto_29
    new-array v7, v13, [F

    aput v6, v7, v20

    const-string/jumbo v6, "uDockDarkRimLogit"

    invoke-static {v11, v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v4, :cond_30

    .line 394
    invoke-virtual {v4}, Lcom/lingion/sleepy/ui/component/liquidglass/DockBrightRimResponse;->getHeadroomBlend()D

    move-result-wide v6

    double-to-float v4, v6

    goto :goto_2a

    :cond_30
    move/from16 v4, p7

    :goto_2a
    new-array v6, v13, [F

    aput v4, v6, v20

    const-string/jumbo v4, "uDockDarkRimHeadroom"

    invoke-static {v11, v4, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-nez v5, :cond_31

    const/4 v13, 0x4

    .line 396
    new-array v4, v13, [F

    fill-array-data v4, :array_1

    const-string/jumbo v5, "uDockTone"

    invoke-static {v11, v5, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    move/from16 v4, p9

    .line 397
    new-array v5, v4, [F

    fill-array-data v5, :array_2

    const-string/jumbo v6, "uDockToneBright"

    invoke-static {v11, v6, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 398
    new-array v5, v4, [F

    fill-array-data v5, :array_3

    const-string/jumbo v6, "uDockToneDark"

    invoke-static {v11, v6, v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    goto/16 :goto_2d

    .line 401
    :cond_31
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getBlend()D

    move-result-wide v6

    double-to-float v6, v6

    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getBrightWeight()D

    move-result-wide v7

    double-to-float v7, v7

    .line 402
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getAdaptiveThresholds()Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    move-result-object v8

    if-eqz v8, :cond_32

    invoke-virtual {v8}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;->getLow()D

    move-result-wide v12

    double-to-float v8, v12

    goto :goto_2b

    :cond_32
    move/from16 v8, p7

    .line 403
    :goto_2b
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getAdaptiveThresholds()Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;

    move-result-object v12

    if-eqz v12, :cond_33

    invoke-virtual {v12}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneThresholds;->getHigh()D

    move-result-wide v12

    double-to-float v12, v12

    goto :goto_2c

    :cond_33
    move/from16 v12, p7

    :goto_2c
    const/4 v13, 0x4

    new-array v14, v13, [F

    aput v6, v14, v20

    const/4 v13, 0x1

    aput v7, v14, v13

    const/4 v15, 0x2

    aput v8, v14, v15

    const/4 v4, 0x3

    aput v12, v14, v4

    .line 400
    const-string/jumbo v6, "uDockTone"

    invoke-static {v11, v6, v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 406
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getBrightIntercept()D

    move-result-wide v6

    double-to-float v6, v6

    .line 407
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getBrightGain()D

    move-result-wide v7

    double-to-float v7, v7

    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getBrightChromaGain()D

    move-result-wide v12

    double-to-float v8, v12

    new-array v12, v4, [F

    aput v6, v12, v20

    const/4 v13, 0x1

    aput v7, v12, v13

    const/4 v15, 0x2

    aput v8, v12, v15

    .line 405
    const-string/jumbo v6, "uDockToneBright"

    invoke-static {v11, v6, v12}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 410
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getDarkIntercept()D

    move-result-wide v6

    double-to-float v6, v6

    .line 411
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getDarkGain()D

    move-result-wide v7

    double-to-float v7, v7

    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;->getDarkChromaGain()D

    move-result-wide v12

    double-to-float v5, v12

    const/4 v4, 0x3

    new-array v8, v4, [F

    aput v6, v8, v20

    const/4 v13, 0x1

    aput v7, v8, v13

    const/4 v15, 0x2

    aput v5, v8, v15

    .line 409
    const-string/jumbo v5, "uDockToneDark"

    invoke-static {v11, v5, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 414
    :goto_2d
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getTint-0d7_KjU()J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/Color;->getRed-impl(J)F

    move-result v5

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getTint-0d7_KjU()J

    move-result-wide v6

    invoke-static {v6, v7}, Landroidx/compose/ui/graphics/Color;->getGreen-impl(J)F

    move-result v6

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getTint-0d7_KjU()J

    move-result-wide v7

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/Color;->getBlue-impl(J)F

    move-result v7

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getTint-0d7_KjU()J

    move-result-wide v12

    invoke-static {v12, v13}, Landroidx/compose/ui/graphics/Color;->getAlpha-impl(J)F

    move-result v8

    const/4 v13, 0x4

    new-array v12, v13, [F

    aput v5, v12, v20

    const/4 v13, 0x1

    aput v6, v12, v13

    const/4 v15, 0x2

    aput v7, v12, v15

    const/4 v4, 0x3

    aput v8, v12, v4

    const-string/jumbo v5, "uTint"

    invoke-static {v11, v5, v12}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 415
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRim()D

    move-result-wide v5

    double-to-float v5, v5

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRimWidth()D

    move-result-wide v6

    double-to-float v6, v6

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getEndShade()D

    move-result-wide v7

    double-to-float v7, v7

    new-array v8, v4, [F

    aput v5, v8, v20

    const/4 v13, 0x1

    aput v6, v8, v13

    const/4 v15, 0x2

    aput v7, v8, v15

    const-string/jumbo v5, "uLight"

    invoke-static {v11, v5, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 416
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getDockBaseRimCubicShoulderBlend()D

    move-result-wide v24

    .line 417
    invoke-static/range {v24 .. v25}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    cmpg-double v5, v5, p12

    if-gtz v5, :cond_34

    const-wide/16 v26, 0x0

    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    .line 418
    invoke-static/range {v24 .. v29}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v5

    double-to-float v5, v5

    goto :goto_2e

    :cond_34
    move/from16 v5, p7

    :goto_2e
    const/4 v13, 0x1

    .line 419
    new-array v6, v13, [F

    aput v5, v6, v20

    .line 417
    const-string/jumbo v5, "uDockBaseRimCubicShoulder"

    invoke-static {v11, v5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 423
    invoke-virtual {v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;->getCenter-F1C5BW0()J

    move-result-wide v5

    shr-long v5, v5, p11

    long-to-int v5, v5

    .line 584
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 423
    invoke-virtual {v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;->getCenter-F1C5BW0()J

    move-result-wide v6

    and-long v6, v6, v16

    long-to-int v6, v6

    .line 584
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 423
    invoke-virtual {v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;->getStrength()D

    move-result-wide v7

    double-to-float v7, v7

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getContrast()D

    move-result-wide v12

    double-to-float v8, v12

    const/4 v13, 0x4

    new-array v12, v13, [F

    aput v5, v12, v20

    const/4 v13, 0x1

    aput v6, v12, v13

    const/4 v15, 0x2

    aput v7, v12, v15

    const/4 v4, 0x3

    aput v8, v12, v4

    .line 421
    const-string/jumbo v5, "uGlow"

    invoke-static {v11, v5, v12}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 425
    invoke-virtual {v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;->getReach()D

    move-result-wide v5

    double-to-float v5, v5

    invoke-virtual {v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGlow;->getWash()D

    move-result-wide v6

    double-to-float v6, v6

    new-array v7, v15, [F

    aput v5, v7, v20

    aput v6, v7, v13

    const-string/jumbo v5, "uGlowSpread"

    invoke-static {v11, v5, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 426
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getHairline()D

    move-result-wide v5

    double-to-float v5, v5

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getDispersion()D

    move-result-wide v6

    double-to-float v6, v6

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRimBlur()D

    move-result-wide v7

    double-to-float v7, v7

    const/4 v4, 0x3

    new-array v8, v4, [F

    aput v5, v8, v20

    aput v6, v8, v13

    const/4 v15, 0x2

    aput v7, v8, v15

    const-string/jumbo v5, "uEdge"

    invoke-static {v11, v5, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 427
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getDispersionProfile()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassDispersionProfile;

    move-result-object v5

    if-eqz v5, :cond_35

    .line 428
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassDispersionProfile;->getWidthDp()D

    move-result-wide v6

    move-wide/from16 v24, v6

    goto :goto_2f

    :cond_35
    move-wide/from16 v24, v22

    .line 429
    :goto_2f
    invoke-static/range {v24 .. v25}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double v6, v6, p12

    if-gtz v6, :cond_36

    const-wide/16 v26, 0x0

    const-wide/high16 v28, 0x4040000000000000L    # 32.0

    .line 430
    invoke-static/range {v24 .. v29}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_30

    :cond_36
    move/from16 v6, p7

    :goto_30
    const v7, 0x3a83126f    # 0.001f

    cmpl-float v7, v6, v7

    if-ltz v7, :cond_37

    const/4 v7, 0x1

    goto :goto_31

    :cond_37
    move/from16 v7, v20

    :goto_31
    if-eqz v5, :cond_38

    .line 435
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassDispersionProfile;->getBlend()D

    move-result-wide v8

    move-wide/from16 v24, v8

    goto :goto_32

    :cond_38
    move-wide/from16 v24, v22

    :goto_32
    if-nez v7, :cond_39

    move/from16 v6, p7

    :cond_39
    if-eqz v7, :cond_3a

    .line 438
    invoke-static/range {v24 .. v25}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v5, v7, p12

    if-gtz v5, :cond_3a

    const-wide/16 v26, 0x0

    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    .line 439
    invoke-static/range {v24 .. v29}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v7

    double-to-float v5, v7

    goto :goto_33

    :cond_3a
    move/from16 v5, p7

    :goto_33
    const/4 v15, 0x2

    .line 440
    new-array v7, v15, [F

    aput v6, v7, v20

    const/4 v13, 0x1

    aput v5, v7, v13

    .line 436
    const-string/jumbo v5, "uDispersionProfile"

    invoke-static {v11, v5, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 444
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRimTail()D

    move-result-wide v5

    double-to-float v5, v5

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRimFocus()D

    move-result-wide v6

    double-to-float v6, v6

    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getRimAdded()D

    move-result-wide v7

    double-to-float v7, v7

    .line 445
    invoke-virtual/range {p4 .. p4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->getHairlineSideOrHairline()D

    move-result-wide v8

    double-to-float v8, v8

    const/4 v13, 0x4

    new-array v9, v13, [F

    aput v5, v9, v20

    const/4 v13, 0x1

    aput v6, v9, v13

    const/4 v15, 0x2

    aput v7, v9, v15

    const/4 v4, 0x3

    aput v8, v9, v4

    .line 442
    const-string/jumbo v5, "uRim"

    invoke-static {v11, v5, v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz p22, :cond_3e

    .line 448
    move-object/from16 v5, p22

    check-cast v5, Ljava/lang/Iterable;

    .line 587
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 597
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3b
    :goto_34
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 596
    check-cast v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    .line 448
    invoke-virtual {v7, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;->pack(F)[F

    move-result-object v7

    if-eqz v7, :cond_3b

    .line 596
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_34

    .line 600
    :cond_3c
    check-cast v6, Ljava/util/List;

    .line 449
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface/range {p22 .. p22}, Ljava/util/List;->size()I

    move-result v5

    if-ne v2, v5, :cond_3e

    if-nez p17, :cond_3e

    .line 450
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    const/4 v13, 0x1

    if-ne v2, v13, :cond_3d

    if-nez p16, :cond_3d

    if-nez p15, :cond_3f

    .line 451
    :cond_3d
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    const/4 v15, 0x2

    if-ne v2, v15, :cond_3e

    if-nez p16, :cond_3f

    :cond_3e
    const/4 v6, 0x0

    :cond_3f
    if-eqz p16, :cond_40

    .line 456
    invoke-virtual/range {p16 .. p16}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/graphics/Path;

    if-nez v2, :cond_42

    :cond_40
    if-eqz p15, :cond_41

    if-eqz v6, :cond_41

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    const/4 v13, 0x1

    if-ne v2, v13, :cond_41

    move-object/from16 v2, p15

    goto :goto_35

    :cond_41
    const/4 v2, 0x0

    :cond_42
    :goto_35
    if-eqz v2, :cond_46

    if-eqz p23, :cond_45

    if-nez p16, :cond_43

    if-eqz v6, :cond_43

    .line 458
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v5

    const/4 v13, 0x1

    if-ne v5, v13, :cond_43

    move-object/from16 v5, p23

    goto :goto_36

    :cond_43
    const/4 v5, 0x0

    :goto_36
    if-eqz v5, :cond_45

    if-eqz p22, :cond_44

    .line 459
    invoke-static/range {p22 .. p22}, Lkotlin/collections/CollectionsKt;->singleOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;

    goto :goto_37

    :cond_44
    const/4 v7, 0x0

    :goto_37
    invoke-virtual {v5, v2, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCachedOutlineProfile;->matchingProfile(Landroidx/compose/ui/graphics/Path;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassExactContour;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    move-result-object v5

    if-nez v5, :cond_47

    .line 460
    :cond_45
    invoke-static {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassContourProfile(Landroidx/compose/ui/graphics/Path;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    move-result-object v5

    goto :goto_38

    :cond_46
    const/4 v5, 0x0

    :cond_47
    :goto_38
    if-eqz p16, :cond_48

    .line 462
    invoke-virtual/range {p16 .. p16}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/graphics/Path;

    if-eqz v2, :cond_48

    invoke-static {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassContourProfile(Landroidx/compose/ui/graphics/Path;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;

    move-result-object v2

    goto :goto_39

    :cond_48
    const/4 v2, 0x0

    :goto_39
    const/high16 v7, 0x40000000    # 2.0f

    if-eqz v6, :cond_4a

    .line 467
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    const/4 v15, 0x2

    if-ne v8, v15, :cond_49

    const/high16 v14, 0x40a00000    # 5.0f

    :goto_3a
    const/4 v13, 0x1

    goto :goto_3b

    .line 468
    :cond_49
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    const/4 v13, 0x1

    if-ne v8, v13, :cond_4a

    const/high16 v14, 0x40800000    # 4.0f

    goto :goto_3a

    :cond_4a
    if-eqz p16, :cond_4b

    const/high16 v14, 0x40400000    # 3.0f

    goto :goto_3a

    :cond_4b
    if-nez p15, :cond_4c

    move/from16 v14, p7

    goto :goto_3a

    :cond_4c
    if-nez p17, :cond_4d

    move/from16 v14, p6

    goto :goto_3a

    :cond_4d
    move v14, v7

    goto :goto_3a

    .line 472
    :goto_3b
    new-array v8, v13, [F

    aput v14, v8, v20

    .line 464
    const-string/jumbo v9, "uOutlined"

    invoke-static {v11, v9, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v5, :cond_4e

    .line 478
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->getRadii()[F

    move-result-object v7

    goto :goto_3c

    :cond_4e
    if-nez p15, :cond_4f

    .line 479
    sget-object v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->FLAT_PROFILE:[F

    goto :goto_3c

    .line 603
    :cond_4f
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    div-float/2addr v8, v7

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    div-float/2addr v9, v7

    .line 607
    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 608
    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    shl-long v7, v7, p11

    and-long v9, v9, v16

    or-long/2addr v7, v9

    .line 606
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    move-object/from16 v9, p15

    .line 480
    invoke-static {v9, v7, v8}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassProfile-Uv8p0NA(Landroidx/compose/ui/graphics/Path;J)[F

    move-result-object v7

    .line 477
    :goto_3c
    array-length v8, v7

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v7

    .line 475
    const-string/jumbo v8, "uProfile"

    invoke-static {v11, v8, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v2, :cond_50

    .line 483
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->getRadii()[F

    move-result-object v7

    if-nez v7, :cond_51

    :cond_50
    sget-object v7, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->FLAT_PROFILE:[F

    :cond_51
    array-length v8, v7

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v7

    const-string/jumbo v8, "uProfile2"

    invoke-static {v11, v8, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v5, :cond_52

    .line 484
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->getCenter-F1C5BW0()J

    move-result-wide v7

    shr-long v7, v7, p11

    long-to-int v7, v7

    .line 612
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    goto :goto_3d

    :cond_52
    move/from16 v7, p7

    :goto_3d
    if-eqz v5, :cond_53

    .line 484
    invoke-virtual {v5}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->getCenter-F1C5BW0()J

    move-result-wide v8

    and-long v8, v8, v16

    long-to-int v5, v8

    .line 612
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    goto :goto_3e

    :cond_53
    move/from16 v5, p7

    :goto_3e
    if-eqz v2, :cond_54

    .line 485
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->getCenter-F1C5BW0()J

    move-result-wide v8

    shr-long v8, v8, p11

    long-to-int v8, v8

    .line 617
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    goto :goto_3f

    :cond_54
    move/from16 v8, p7

    :goto_3f
    if-eqz v2, :cond_55

    .line 485
    invoke-virtual {v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassContourProfile;->getCenter-F1C5BW0()J

    move-result-wide v9

    and-long v9, v9, v16

    long-to-int v2, v9

    .line 617
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    goto :goto_40

    :cond_55
    move/from16 v2, p7

    :goto_40
    const/4 v13, 0x4

    .line 485
    new-array v9, v13, [F

    aput v7, v9, v20

    const/4 v13, 0x1

    aput v5, v9, v13

    const/4 v15, 0x2

    aput v8, v9, v15

    const/4 v4, 0x3

    aput v2, v9, v4

    .line 484
    const-string/jumbo v2, "uProfileCenters"

    invoke-static {v11, v2, v9}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v6, :cond_56

    .line 486
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    if-nez v2, :cond_57

    :cond_56
    const/16 v2, 0x90

    new-array v2, v2, [F

    :cond_57
    array-length v5, v2

    invoke-static {v2, v5}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v2

    const-string/jumbo v5, "uExact1"

    invoke-static {v11, v5, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz v6, :cond_58

    const/4 v13, 0x1

    .line 487
    invoke-static {v6, v13}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    if-nez v2, :cond_59

    :cond_58
    const/16 v2, 0x90

    new-array v2, v2, [F

    :cond_59
    array-length v5, v2

    invoke-static {v2, v5}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v2

    const-string/jumbo v5, "uExact2"

    invoke-static {v11, v5, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    if-eqz p18, :cond_5a

    .line 488
    invoke-virtual/range {p18 .. p18}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;->getAnalyticStroke()Z

    move-result v2

    const/4 v13, 0x1

    if-ne v2, v13, :cond_5a

    .line 490
    invoke-virtual/range {p18 .. p18}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;->getSide()D

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$opacity(D)F

    move-result v2

    invoke-virtual/range {p18 .. p18}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;->getCorner()D

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$opacity(D)F

    move-result v5

    invoke-virtual/range {p18 .. p18}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;->getFlat()D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$opacity(D)F

    move-result v6

    .line 491
    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getTopLeft()F

    move-result v7

    .line 622
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    div-float/2addr v7, v3

    const v3, 0x3ecccccd    # 0.4f

    move/from16 v8, p7

    .line 491
    invoke-static {v7, v8, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    const/4 v13, 0x4

    new-array v7, v13, [F

    aput v2, v7, v20

    const/4 v13, 0x1

    aput v5, v7, v13

    const/4 v15, 0x2

    aput v6, v7, v15

    const/4 v4, 0x3

    aput v3, v7, v4

    .line 490
    const-string/jumbo v2, "uContourStroke"

    invoke-static {v11, v2, v7}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    goto :goto_41

    :cond_5a
    const/4 v13, 0x4

    .line 492
    new-array v2, v13, [F

    fill-array-data v2, :array_4

    const-string/jumbo v3, "uContourStroke"

    invoke-static {v11, v3, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    :goto_41
    const/16 v2, 0xc

    if-nez p18, :cond_5b

    .line 494
    const-string/jumbo v0, "uShineTurns"

    const/16 v1, 0x8

    new-array v3, v1, [F

    invoke-static {v11, v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 495
    const-string/jumbo v0, "uShineLit"

    new-array v3, v1, [F

    invoke-static {v11, v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 496
    const-string/jumbo v0, "uShineFloorLit"

    new-array v3, v1, [F

    invoke-static {v11, v0, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 497
    const-string/jumbo v0, "uShineEnds"

    new-array v1, v2, [F

    invoke-static {v11, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 498
    const-string/jumbo v0, "uShineShares"

    new-array v1, v2, [F

    invoke-static {v11, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    goto/16 :goto_43

    .line 500
    :cond_5b
    invoke-virtual/range {p18 .. p18}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;->getShine()D

    move-result-wide v3

    double-to-float v3, v3

    invoke-virtual/range {p3 .. p3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassCornerRadii;->getTopLeft()F

    move-result v4

    invoke-static {v0, v1, v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassShineUniforms-Pq9zytI(JFF)[F

    move-result-object v0

    const/16 v1, 0x8

    .line 501
    new-array v3, v1, [F

    .line 505
    invoke-virtual/range {p18 .. p18}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;->getMinimumShine()D

    move-result-wide v4

    cmpl-double v1, v4, v22

    const/16 v4, 0x10

    if-lez v1, :cond_5d

    const/16 v1, 0x8

    :goto_42
    if-ge v1, v4, :cond_5d

    .line 507
    aget v5, v0, v1

    .line 508
    invoke-virtual/range {p18 .. p18}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;->getMinimumShine()D

    move-result-wide v6

    double-to-float v6, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    aput v6, v0, v1

    .line 509
    invoke-virtual/range {p18 .. p18}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;->getScreenMinimumShine()Z

    move-result v6

    if-eqz v6, :cond_5c

    add-int/lit8 v6, v1, -0x8

    aget v7, v0, v1

    sub-float/2addr v7, v5

    aput v7, v3, v6

    :cond_5c
    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    :cond_5d
    move/from16 v1, v20

    const/16 v5, 0x8

    .line 512
    invoke-static {v0, v1, v5}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v6

    array-length v1, v6

    invoke-static {v6, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    const-string/jumbo v6, "uShineTurns"

    invoke-static {v11, v6, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 513
    invoke-static {v0, v5, v4}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v1

    array-length v6, v1

    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    const-string/jumbo v6, "uShineLit"

    invoke-static {v11, v6, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 514
    const-string/jumbo v1, "uShineFloorLit"

    invoke-static {v3, v5}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v3

    invoke-static {v11, v1, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    const/16 v1, 0x1c

    .line 515
    invoke-static {v0, v4, v1}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v1

    array-length v3, v1

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    const-string/jumbo v3, "uShineEnds"

    invoke-static {v11, v3, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    const/16 v1, 0x1c

    const/16 v3, 0x28

    .line 516
    invoke-static {v0, v1, v3}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v0

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    const-string/jumbo v1, "uShineShares"

    invoke-static {v11, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    :goto_43
    const/16 v0, 0x18

    if-nez p17, :cond_5e

    .line 519
    const-string/jumbo v1, "uPills"

    new-array v3, v0, [F

    invoke-static {v11, v1, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 520
    const-string/jumbo v1, "uGoo"

    const/16 v5, 0x8

    new-array v3, v5, [F

    invoke-static {v11, v1, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 521
    const-string/jumbo v1, "uPillCurves"

    new-array v0, v0, [F

    invoke-static {v11, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 522
    const-string/jumbo v0, "uPillCenters"

    new-array v1, v2, [F

    invoke-static {v11, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    goto :goto_44

    .line 524
    :cond_5e
    invoke-virtual/range {p17 .. p17}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;->getPills()Ljava/util/List;

    move-result-object v1

    invoke-virtual/range {p17 .. p17}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;->getBlends()Ljava/util/List;

    move-result-object v2

    invoke-virtual/range {p17 .. p17}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$Goo;->getFirstRadius()Ljava/lang/Double;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassGeometryKt;->liquidGlassGooUniforms(Ljava/util/List;Ljava/util/List;Ljava/lang/Double;)[F

    move-result-object v1

    const/4 v2, 0x0

    .line 525
    invoke-static {v1, v2, v0}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v2

    array-length v3, v2

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v2

    const-string/jumbo v3, "uPills"

    invoke-static {v11, v3, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    move/from16 v6, p11

    .line 526
    invoke-static {v1, v0, v6}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    const-string/jumbo v2, "uGoo"

    invoke-static {v11, v2, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    const/16 v0, 0x38

    .line 527
    invoke-static {v1, v6, v0}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    const-string/jumbo v2, "uPillCurves"

    invoke-static {v11, v2, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    const/16 v0, 0x38

    const/16 v2, 0x44

    .line 528
    invoke-static {v1, v0, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([FII)[F

    move-result-object v0

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    const-string/jumbo v1, "uPillCenters"

    invoke-static {v11, v1, v0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->build_MEW4od4$put(Ljava/util/LinkedHashMap;Ljava/lang/String;[F)V

    .line 530
    :goto_44
    check-cast v11, Ljava/util/Map;

    return-object v11

    .line 276
    :cond_5f
    array-length v0, v3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sampling \u987b\u4e3a 8 \u4e2a float, \u5b9e\u4e3a "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public final getSIZES()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 111
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->SIZES:Ljava/util/Map;

    return-object p0
.end method

.method public final hazeAtlas-PncvROg(JJFFF)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;
    .locals 22

    const/16 v0, 0x20

    shr-long v1, p1, v0

    long-to-int v1, v1

    .line 536
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 83
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v2, v2, v3

    const-string v4, "Failed requirement."

    if-gtz v2, :cond_5

    const-wide v5, 0xffffffffL

    and-long v7, p1, v5

    long-to-int v2, v7

    .line 536
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 83
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_5

    invoke-static/range {p1 .. p2}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result v2

    const/4 v7, 0x0

    cmpl-float v2, v2, v7

    if-lez v2, :cond_5

    .line 84
    invoke-static/range {p5 .. p5}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_4

    cmpl-float v2, p5, v7

    if-ltz v2, :cond_4

    .line 85
    invoke-static/range {p6 .. p6}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_3

    cmpl-float v2, p6, v7

    if-ltz v2, :cond_3

    .line 541
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    float-to-double v2, v2

    .line 86
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-float v2, v2

    and-long v3, p1, v5

    long-to-int v3, v3

    .line 544
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    float-to-double v8, v4

    .line 87
    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-float v4, v8

    cmpg-float v8, v2, v4

    if-gtz v8, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    if-eqz v8, :cond_1

    move v9, v2

    goto :goto_1

    :cond_1
    move v9, v4

    :goto_1
    mul-float v10, p5, p5

    mul-float v11, p6, p6

    sub-float/2addr v10, v11

    .line 90
    invoke-static {v10, v7}, Ljava/lang/Math;->max(FF)F

    move-result v10

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v9, v11

    const/high16 v11, 0x40400000    # 3.0f

    mul-float/2addr v11, v10

    .line 93
    invoke-static {v9, v11}, Ljava/lang/Math;->max(FF)F

    move-result v9

    move/from16 v11, p7

    invoke-static {v9, v11}, Ljava/lang/Math;->max(FF)F

    move-result v9

    float-to-double v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-float v13, v11

    .line 94
    new-instance v12, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;

    .line 547
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    const/high16 v9, 0x40000000    # 2.0f

    mul-float v11, v13, v9

    add-float/2addr v1, v11

    float-to-double v14, v1

    .line 96
    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v14

    double-to-float v1, v14

    .line 547
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    add-float/2addr v3, v11

    float-to-double v14, v3

    .line 96
    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v14

    double-to-float v3, v14

    .line 551
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v14, v1

    .line 552
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    move/from16 p0, v0

    int-to-long v0, v1

    shl-long v14, v14, p0

    and-long/2addr v0, v5

    or-long/2addr v14, v0

    .line 550
    invoke-static {v14, v15}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v14

    .line 555
    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    .line 556
    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    move-wide/from16 v16, v5

    int-to-long v5, v3

    shl-long v0, v0, p0

    and-long v5, v5, v16

    or-long/2addr v0, v5

    .line 554
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v0

    move-wide/from16 v5, p3

    .line 97
    invoke-static {v5, v6, v0, v1}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v16

    .line 98
    new-instance v0, Landroidx/compose/ui/geometry/Rect;

    invoke-direct {v0, v7, v7, v2, v4}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    if-eqz v8, :cond_2

    .line 99
    new-instance v1, Landroidx/compose/ui/geometry/Rect;

    mul-float/2addr v9, v2

    invoke-direct {v1, v2, v7, v9, v4}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    goto :goto_2

    .line 100
    :cond_2
    new-instance v1, Landroidx/compose/ui/geometry/Rect;

    mul-float/2addr v9, v4

    invoke-direct {v1, v7, v4, v2, v9}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    :goto_2
    move-object/from16 v19, v1

    const/16 v21, 0x0

    move-object/from16 v18, v0

    move/from16 v20, v10

    .line 94
    invoke-direct/range {v12 .. v21}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader$HazeAtlas;-><init>(FJJLandroidx/compose/ui/geometry/Rect;Landroidx/compose/ui/geometry/Rect;FLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v12

    .line 85
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 84
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final sampling-9KIMszo(JFLandroidx/compose/ui/geometry/Rect;)[F
    .locals 4

    const-string p0, "clampPx"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 p0, 0x3f800000    # 1.0f

    div-float/2addr p0, p3

    const/16 p3, 0x20

    shr-long v0, p1, p3

    long-to-int p3, v0

    .line 561
    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    neg-float p3, p3

    mul-float/2addr p3, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    neg-float p1, p1

    mul-float/2addr p1, p0

    .line 226
    invoke-virtual {p4}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result p2

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p2, v0

    invoke-virtual {p4}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v1

    add-float/2addr v1, v0

    .line 227
    invoke-virtual {p4}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v2

    sub-float/2addr v2, v0

    invoke-virtual {p4}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result p4

    sub-float/2addr p4, v0

    const/16 v0, 0x8

    new-array v0, v0, [F

    const/4 v3, 0x0

    aput p3, v0, v3

    const/4 p3, 0x1

    aput p1, v0, p3

    const/4 p1, 0x2

    aput p0, v0, p1

    const/4 p1, 0x3

    aput p0, v0, p1

    const/4 p0, 0x4

    aput p2, v0, p0

    const/4 p0, 0x5

    aput v1, v0, p0

    const/4 p0, 0x6

    aput v2, v0, p0

    const/4 p0, 0x7

    aput p4, v0, p0

    return-object v0
.end method

.method public final shaderSource(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 183
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->cachedSource:Ljava/lang/String;

    if-nez v0, :cond_2

    monitor-enter p0

    .line 184
    :try_start_0
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->cachedSource:Ljava/lang/String;

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "shaders/liquid_glass.agsl"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    const-string v0, "open(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v1, Ljava/io/Reader;

    instance-of p1, v1, Ljava/io/BufferedReader;

    if-eqz p1, :cond_0

    check-cast v1, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/BufferedReader;

    const/16 v0, 0x2000

    invoke-direct {p1, v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v1, p1

    :goto_0
    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 186
    :try_start_1
    move-object p1, v1

    check-cast p1, Ljava/io/BufferedReader;

    check-cast p1, Ljava/io/Reader;

    invoke-static {p1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x0

    :try_start_2
    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 187
    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassShader;->cachedSource:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 186
    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 183
    :cond_1
    :goto_1
    monitor-exit p0

    return-object v0

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_2
    return-object v0
.end method
