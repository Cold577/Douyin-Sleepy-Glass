.class public final Lcom/kyant/backdrop/DrawBackdropModifierKt;
.super Ljava/lang/Object;
.source "DrawBackdropModifier.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\\\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\u001a\u00fa\u0001\u0010\u000b\u001a\u00020\u000c*\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u00012\u0017\u0010\u0011\u001a\u0013\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0002\u0008\n2\u001b\u0008\u0002\u0010\u0013\u001a\u0015\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\n2\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u001b\u0008\u0002\u0010\u0017\u001a\u0015\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\n2?\u0008\u0002\u0010\u0018\u001a9\u0012\u0004\u0012\u00020\u0007\u0012$\u0012\"\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0002\u0008\n\u00a2\u0006\u000c\u0008\u0019\u0012\u0008\u0008\u001a\u0012\u0004\u0008\u0008(\u001b\u0012\u0004\u0012\u00020\t0\u0006\u00a2\u0006\u0002\u0008\n2\u001b\u0008\u0002\u0010\u001c\u001a\u0015\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\n2\u001b\u0008\u0002\u0010\u001d\u001a\u0015\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\n\u001a\u00b6\u0002\u0010\u001b\u001a\u00020\u000c*\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u00012\u0017\u0010\u0011\u001a\u0013\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0002\u0008\n2\u0012\u0008\u0002\u0010\u001e\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0002\u0018\u00010\u00012\u0012\u0008\u0002\u0010\u001f\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0004\u0018\u00010\u00012\u0012\u0008\u0002\u0010 \u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010!\u0018\u00010\u00012\u001b\u0008\u0002\u0010\u0013\u001a\u0015\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\n2\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u001b\u0008\u0002\u0010\u0017\u001a\u0015\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\n2?\u0008\u0002\u0010\u0018\u001a9\u0012\u0004\u0012\u00020\u0007\u0012$\u0012\"\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0002\u0008\n\u00a2\u0006\u000c\u0008\u0019\u0012\u0008\u0008\u001a\u0012\u0004\u0008\u0008(\u001b\u0012\u0004\u0012\u00020\t0\u0006\u00a2\u0006\u0002\u0008\n2\u001b\u0008\u0002\u0010\u001c\u001a\u0015\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\n2\u001b\u0008\u0002\u0010\u001d\u001a\u0015\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0002\u0008\n\"\u0014\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"6\u0010\u0005\u001a*\u0012\u0004\u0012\u00020\u0007\u0012\u0015\u0012\u0013\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0002\u0008\n\u0012\u0004\u0012\u00020\t0\u0006\u00a2\u0006\u0002\u0008\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "DefaultHighlight",
        "Lkotlin/Function0;",
        "Lcom/kyant/backdrop/highlight/Highlight;",
        "DefaultShadow",
        "Lcom/kyant/backdrop/shadow/Shadow;",
        "DefaultOnDrawBackdrop",
        "Lkotlin/Function2;",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "Lkotlin/Function1;",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "drawPlainBackdrop",
        "Landroidx/compose/ui/Modifier;",
        "backdrop",
        "Lcom/kyant/backdrop/Backdrop;",
        "shape",
        "Landroidx/compose/ui/graphics/Shape;",
        "effects",
        "Lcom/kyant/backdrop/BackdropEffectScope;",
        "layerBlock",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "exportedBackdrop",
        "Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
        "onDrawBehind",
        "onDrawBackdrop",
        "Lkotlin/ParameterName;",
        "name",
        "drawBackdrop",
        "onDrawSurface",
        "onDrawFront",
        "highlight",
        "shadow",
        "innerShadow",
        "Lcom/kyant/backdrop/shadow/InnerShadow;",
        "SleepyDYYT:backdrop"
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
.field private static final DefaultHighlight:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/kyant/backdrop/highlight/Highlight;",
            ">;"
        }
    .end annotation
.end field

.field private static final DefaultOnDrawBackdrop:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static final DefaultShadow:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/kyant/backdrop/shadow/Shadow;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Lcom/kyant/backdrop/DrawBackdropModifierKt$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/kyant/backdrop/DrawBackdropModifierKt$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/kyant/backdrop/DrawBackdropModifierKt;->DefaultHighlight:Lkotlin/jvm/functions/Function0;

    .line 47
    new-instance v0, Lcom/kyant/backdrop/DrawBackdropModifierKt$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/kyant/backdrop/DrawBackdropModifierKt$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/kyant/backdrop/DrawBackdropModifierKt;->DefaultShadow:Lkotlin/jvm/functions/Function0;

    .line 48
    new-instance v0, Lcom/kyant/backdrop/DrawBackdropModifierKt$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/kyant/backdrop/DrawBackdropModifierKt$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/kyant/backdrop/DrawBackdropModifierKt;->DefaultOnDrawBackdrop:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method static final DefaultHighlight$lambda$0()Lcom/kyant/backdrop/highlight/Highlight;
    .locals 1

    .line 46
    sget-object v0, Lcom/kyant/backdrop/highlight/Highlight;->Companion:Lcom/kyant/backdrop/highlight/Highlight$Companion;

    invoke-virtual {v0}, Lcom/kyant/backdrop/highlight/Highlight$Companion;->getDefault()Lcom/kyant/backdrop/highlight/Highlight;

    move-result-object v0

    return-object v0
.end method

.method static final DefaultOnDrawBackdrop$lambda$0(Landroidx/compose/ui/graphics/drawscope/DrawScope;Lkotlin/jvm/functions/Function1;)Lkotlin/Unit;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final DefaultShadow$lambda$0()Lcom/kyant/backdrop/shadow/Shadow;
    .locals 1

    .line 47
    sget-object v0, Lcom/kyant/backdrop/shadow/Shadow;->Companion:Lcom/kyant/backdrop/shadow/Shadow$Companion;

    invoke-virtual {v0}, Lcom/kyant/backdrop/shadow/Shadow$Companion;->getDefault()Lcom/kyant/backdrop/shadow/Shadow;

    move-result-object v0

    return-object v0
.end method

.method public static final drawBackdrop(Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "Lcom/kyant/backdrop/Backdrop;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroidx/compose/ui/graphics/Shape;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/kyant/backdrop/BackdropEffectScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/kyant/backdrop/highlight/Highlight;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/kyant/backdrop/shadow/Shadow;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/kyant/backdrop/shadow/InnerShadow;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "-",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;)",
            "Landroidx/compose/ui/Modifier;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shape"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "effects"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDrawBackdrop"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p2

    .line 99
    new-instance p2, Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-direct {p2, v0}, Lcom/kyant/backdrop/internal/ShapeProvider;-><init>(Lkotlin/jvm/functions/Function0;)V

    if-eqz p7, :cond_0

    .line 103
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    invoke-static {v0, p7}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    goto :goto_0

    .line 105
    :cond_0
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    .line 101
    :goto_0
    invoke-interface {p0, v0}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    if-eqz p6, :cond_1

    .line 110
    new-instance v0, Lcom/kyant/backdrop/shadow/InnerShadowElement;

    invoke-direct {v0, p2, p6}, Lcom/kyant/backdrop/shadow/InnerShadowElement;-><init>(Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function0;)V

    check-cast v0, Landroidx/compose/ui/Modifier;

    goto :goto_1

    .line 115
    :cond_1
    sget-object p6, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object v0, p6

    check-cast v0, Landroidx/compose/ui/Modifier;

    .line 108
    :goto_1
    invoke-interface {p0, v0}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    if-eqz p5, :cond_2

    .line 120
    new-instance p6, Lcom/kyant/backdrop/shadow/ShadowElement;

    invoke-direct {p6, p2, p5}, Lcom/kyant/backdrop/shadow/ShadowElement;-><init>(Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function0;)V

    check-cast p6, Landroidx/compose/ui/Modifier;

    goto :goto_2

    .line 125
    :cond_2
    sget-object p5, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object p6, p5

    check-cast p6, Landroidx/compose/ui/Modifier;

    .line 118
    :goto_2
    invoke-interface {p0, p6}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    if-eqz p4, :cond_3

    .line 130
    new-instance p5, Lcom/kyant/backdrop/highlight/HighlightElement;

    invoke-direct {p5, p2, p4}, Lcom/kyant/backdrop/highlight/HighlightElement;-><init>(Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function0;)V

    check-cast p5, Landroidx/compose/ui/Modifier;

    goto :goto_3

    .line 135
    :cond_3
    sget-object p4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object p5, p4

    check-cast p5, Landroidx/compose/ui/Modifier;

    .line 128
    :goto_3
    invoke-interface {p0, p5}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 139
    new-instance p0, Lcom/kyant/backdrop/DrawBackdropElement;

    move-object p4, p7

    move-object p5, p8

    move-object p6, p9

    move-object p7, p10

    move-object p8, p11

    move-object p9, p12

    invoke-direct/range {p0 .. p9}, Lcom/kyant/backdrop/DrawBackdropElement;-><init>(Lcom/kyant/backdrop/Backdrop;Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast p0, Landroidx/compose/ui/Modifier;

    .line 138
    invoke-interface {v0, p0}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic drawBackdrop$default(Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;
    .locals 15

    move/from16 v0, p13

    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_0

    .line 89
    sget-object v1, Lcom/kyant/backdrop/DrawBackdropModifierKt;->DefaultHighlight:Lkotlin/jvm/functions/Function0;

    move-object v6, v1

    goto :goto_0

    :cond_0
    move-object/from16 v6, p4

    :goto_0
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_1

    .line 90
    sget-object v1, Lcom/kyant/backdrop/DrawBackdropModifierKt;->DefaultShadow:Lkotlin/jvm/functions/Function0;

    move-object v7, v1

    goto :goto_1

    :cond_1
    move-object/from16 v7, p5

    :goto_1
    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    move-object v8, v2

    goto :goto_2

    :cond_2
    move-object/from16 v8, p6

    :goto_2
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_3

    move-object v9, v2

    goto :goto_3

    :cond_3
    move-object/from16 v9, p7

    :goto_3
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_4

    move-object v10, v2

    goto :goto_4

    :cond_4
    move-object/from16 v10, p8

    :goto_4
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_5

    move-object v11, v2

    goto :goto_5

    :cond_5
    move-object/from16 v11, p9

    :goto_5
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_6

    .line 95
    sget-object v1, Lcom/kyant/backdrop/DrawBackdropModifierKt;->DefaultOnDrawBackdrop:Lkotlin/jvm/functions/Function2;

    move-object v12, v1

    goto :goto_6

    :cond_6
    move-object/from16 v12, p10

    :goto_6
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_7

    move-object v13, v2

    goto :goto_7

    :cond_7
    move-object/from16 v13, p11

    :goto_7
    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_8

    move-object v14, v2

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object v2, p0

    goto :goto_8

    :cond_8
    move-object/from16 v14, p12

    move-object v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    .line 85
    :goto_8
    invoke-static/range {v2 .. v14}, Lcom/kyant/backdrop/DrawBackdropModifierKt;->drawBackdrop(Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method

.method public static final drawPlainBackdrop(Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "Lcom/kyant/backdrop/Backdrop;",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroidx/compose/ui/graphics/Shape;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/kyant/backdrop/BackdropEffectScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/kyant/backdrop/backdrops/LayerBackdrop;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "-",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "Lkotlin/Unit;",
            ">;)",
            "Landroidx/compose/ui/Modifier;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shape"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "effects"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDrawBackdrop"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p2

    .line 61
    new-instance p2, Lcom/kyant/backdrop/internal/ShapeProvider;

    invoke-direct {p2, v0}, Lcom/kyant/backdrop/internal/ShapeProvider;-><init>(Lkotlin/jvm/functions/Function0;)V

    if-eqz p4, :cond_0

    .line 65
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    invoke-static {v0, p4}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    goto :goto_0

    .line 67
    :cond_0
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    .line 63
    :goto_0
    invoke-interface {p0, v0}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 71
    new-instance p0, Lcom/kyant/backdrop/DrawBackdropElement;

    invoke-direct/range {p0 .. p9}, Lcom/kyant/backdrop/DrawBackdropElement;-><init>(Lcom/kyant/backdrop/Backdrop;Lcom/kyant/backdrop/internal/ShapeProvider;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast p0, Landroidx/compose/ui/Modifier;

    .line 70
    invoke-interface {v0, p0}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic drawPlainBackdrop$default(Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;
    .locals 1

    and-int/lit8 p11, p10, 0x8

    const/4 v0, 0x0

    if-eqz p11, :cond_0

    move-object p4, v0

    :cond_0
    and-int/lit8 p11, p10, 0x10

    if-eqz p11, :cond_1

    move-object p5, v0

    :cond_1
    and-int/lit8 p11, p10, 0x20

    if-eqz p11, :cond_2

    move-object p6, v0

    :cond_2
    and-int/lit8 p11, p10, 0x40

    if-eqz p11, :cond_3

    .line 57
    sget-object p7, Lcom/kyant/backdrop/DrawBackdropModifierKt;->DefaultOnDrawBackdrop:Lkotlin/jvm/functions/Function2;

    :cond_3
    and-int/lit16 p11, p10, 0x80

    if-eqz p11, :cond_4

    move-object p8, v0

    :cond_4
    and-int/lit16 p10, p10, 0x100

    if-eqz p10, :cond_5

    move-object p9, v0

    .line 50
    :cond_5
    invoke-static/range {p0 .. p9}, Lcom/kyant/backdrop/DrawBackdropModifierKt;->drawPlainBackdrop(Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/kyant/backdrop/backdrops/LayerBackdrop;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method
