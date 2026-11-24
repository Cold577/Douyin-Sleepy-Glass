.class final Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;
.super Landroidx/compose/ui/Modifier$Node;
.source "TextFieldDefaultSizeModifier.kt"

# interfaces
.implements Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;
.implements Landroidx/compose/ui/node/LayoutModifierNode;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTextFieldDefaultSizeModifier.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TextFieldDefaultSizeModifier.kt\nandroidx/compose/foundation/text/TextFieldSizeConstrainerNode\n+ 2 InlineClassHelper.kt\nandroidx/compose/foundation/internal/InlineClassHelperKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 MathHelpers.kt\nandroidx/compose/ui/util/MathHelpersKt\n*L\n1#1,390:1\n109#2,5:391\n109#2,5:396\n118#3:401\n118#3:402\n101#4,10:403\n101#4,10:413\n*S KotlinDebug\n*F\n+ 1 TextFieldDefaultSizeModifier.kt\nandroidx/compose/foundation/text/TextFieldSizeConstrainerNode\n*L\n163#1:391,5\n166#1:396,5\n200#1:401\n205#1:402\n237#1:403,10\n251#1:413,10\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u0003B/\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\u0008\u0010\u0018\u001a\u00020\u0005H\u0002J\u000e\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J\u0008\u0010\u001d\u001a\u00020\u001eH\u0016J#\u0010\u001f\u001a\u00020 *\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%H\u0016\u00a2\u0006\u0004\u0008&\u0010\'J\u001c\u0010(\u001a\u00020\u0007*\u00020)2\u0006\u0010\"\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0007H\u0016J\u001c\u0010,\u001a\u00020\u0007*\u00020)2\u0006\u0010\"\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0007H\u0016J\u0008\u0010-\u001a\u00020\u001eH\u0016J\u0008\u0010.\u001a\u00020\u001eH\u0016J\u0008\u0010/\u001a\u00020\u001eH\u0016J\u000e\u00100\u001a\u00020\u001e2\u0006\u0010\u0017\u001a\u00020\u0016J.\u00101\u001a\u00020\u001e2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0018\u00102\u001a\u00020\u001e2\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u00103\u001a\u000204H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0014\u001a\n\u0012\u0004\u0012\u00020\u0016\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001a\u001a\u00020\nX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\u00a8\u00065"
    }
    d2 = {
        "Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;",
        "Landroidx/compose/ui/Modifier$Node;",
        "Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;",
        "Landroidx/compose/ui/node/LayoutModifierNode;",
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
        "dirty",
        "precomputedMinWidth",
        "precomputedMinLinesHeight",
        "precomputedMaxLinesHeight",
        "resolvedStyle",
        "fontResolutionState",
        "Landroidx/compose/runtime/State;",
        "",
        "typeface",
        "requireResolvedStyle",
        "requireFontResolutionState",
        "shouldAutoInvalidate",
        "getShouldAutoInvalidate",
        "()Z",
        "onAttach",
        "",
        "measure",
        "Landroidx/compose/ui/layout/MeasureResult;",
        "Landroidx/compose/ui/layout/MeasureScope;",
        "measurable",
        "Landroidx/compose/ui/layout/Measurable;",
        "constraints",
        "Landroidx/compose/ui/unit/Constraints;",
        "measure-3p2s80s",
        "(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;",
        "minIntrinsicHeight",
        "Landroidx/compose/ui/layout/IntrinsicMeasureScope;",
        "Landroidx/compose/ui/layout/IntrinsicMeasurable;",
        "width",
        "maxIntrinsicHeight",
        "onLayoutDirectionChange",
        "onDensityChange",
        "onDetach",
        "computeDefaultSizeIfNeeded",
        "update",
        "updateFontResolutionState",
        "fontFamilyResolver",
        "Landroidx/compose/ui/text/font/FontFamily$Resolver;",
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
.field private dirty:Z

.field private fontResolutionState:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private maxLines:I

.field private minLines:I

.field private precomputedMaxLinesHeight:I

.field private precomputedMinLinesHeight:I

.field private precomputedMinWidth:I

.field private resolvedStyle:Landroidx/compose/ui/text/TextStyle;

.field private final shouldAutoInvalidate:Z

.field private singleLine:Z

.field private singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

.field private textStyle:Landroidx/compose/ui/text/TextStyle;

.field private typeface:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/compose/ui/text/TextStyle;IIZLandroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;)V
    .locals 0

    .line 132
    invoke-direct {p0}, Landroidx/compose/ui/Modifier$Node;-><init>()V

    .line 133
    iput-object p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->textStyle:Landroidx/compose/ui/text/TextStyle;

    .line 134
    iput p2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->minLines:I

    .line 135
    iput p3, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->maxLines:I

    .line 136
    iput-boolean p4, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->singleLine:Z

    .line 137
    iput-object p5, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    const/4 p1, -0x1

    .line 146
    iput p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinWidth:I

    .line 151
    iput p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    .line 156
    iput p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMaxLinesHeight:I

    return-void
.end method

.method static final measure_3p2s80s$lambda$0(Landroidx/compose/ui/layout/Placeable;Landroidx/compose/ui/layout/Placeable$PlacementScope;)Lkotlin/Unit;
    .locals 7

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v0, p1

    .line 224
    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/layout/Placeable$PlacementScope;->placeRelative$default(Landroidx/compose/ui/layout/Placeable$PlacementScope;Landroidx/compose/ui/layout/Placeable;IIFILjava/lang/Object;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final requireFontResolutionState()Landroidx/compose/runtime/State;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 166
    iget-object p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->fontResolutionState:Landroidx/compose/runtime/State;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "Font resolution state is not set."

    .line 397
    invoke-static {p0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentExceptionForNullCheck(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p0, Lkotlin/KotlinNothingValueException;

    invoke-direct {p0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p0
.end method

.method private final requireResolvedStyle()Landroidx/compose/ui/text/TextStyle;
    .locals 0

    .line 163
    iget-object p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->resolvedStyle:Landroidx/compose/ui/text/TextStyle;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "Resolved style is not set."

    .line 392
    invoke-static {p0}, Landroidx/compose/foundation/internal/InlineClassHelperKt;->throwIllegalArgumentExceptionForNullCheck(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p0, Lkotlin/KotlinNothingValueException;

    invoke-direct {p0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p0
.end method

.method private final updateFontResolutionState(Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/text/font/FontFamily$Resolver;)V
    .locals 3

    .line 351
    invoke-virtual {p1}, Landroidx/compose/ui/text/TextStyle;->getFontFamily()Landroidx/compose/ui/text/font/FontFamily;

    move-result-object v0

    .line 352
    invoke-virtual {p1}, Landroidx/compose/ui/text/TextStyle;->getFontWeight()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v1, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getNormal()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v1

    .line 353
    :cond_0
    invoke-virtual {p1}, Landroidx/compose/ui/text/TextStyle;->getFontStyle-4Lr2A7w()Landroidx/compose/ui/text/font/FontStyle;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroidx/compose/ui/text/font/FontStyle;->unbox-impl()I

    move-result v2

    goto :goto_0

    :cond_1
    sget-object v2, Landroidx/compose/ui/text/font/FontStyle;->Companion:Landroidx/compose/ui/text/font/FontStyle$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/text/font/FontStyle$Companion;->getNormal-_-LCdwA()I

    move-result v2

    .line 354
    :goto_0
    invoke-virtual {p1}, Landroidx/compose/ui/text/TextStyle;->getFontSynthesis-ZQGJjVo()Landroidx/compose/ui/text/font/FontSynthesis;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroidx/compose/ui/text/font/FontSynthesis;->unbox-impl()I

    move-result p1

    goto :goto_1

    :cond_2
    sget-object p1, Landroidx/compose/ui/text/font/FontSynthesis;->Companion:Landroidx/compose/ui/text/font/FontSynthesis$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/text/font/FontSynthesis$Companion;->getAll-GVVA2EU()I

    move-result p1

    .line 350
    :goto_1
    invoke-interface {p2, v0, v1, v2, p1}, Landroidx/compose/ui/text/font/FontFamily$Resolver;->resolve-DPcqOEQ(Landroidx/compose/ui/text/font/FontFamily;Landroidx/compose/ui/text/font/FontWeight;II)Landroidx/compose/runtime/State;

    move-result-object p1

    .line 349
    iput-object p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->fontResolutionState:Landroidx/compose/runtime/State;

    return-void
.end method


# virtual methods
.method public final computeDefaultSizeIfNeeded(Ljava/lang/Object;)V
    .locals 36

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 274
    iget-object v2, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->typeface:Ljava/lang/Object;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    .line 275
    iput-object v1, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->typeface:Ljava/lang/Object;

    .line 276
    iput-boolean v3, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    .line 278
    :cond_0
    iget-boolean v1, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    if-eqz v1, :cond_6

    .line 279
    iget v1, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->minLines:I

    const v2, 0x7fffffff

    if-ne v1, v3, :cond_2

    iget v1, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->maxLines:I

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_2

    :cond_1
    move v1, v3

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    .line 283
    :goto_0
    invoke-direct {v0}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->requireResolvedStyle()Landroidx/compose/ui/text/TextStyle;

    move-result-object v4

    sget-object v5, Landroidx/compose/ui/text/style/TextDirection;->Companion:Landroidx/compose/ui/text/style/TextDirection$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/text/style/TextDirection$Companion;->getLtr-s_7X-co()I

    move-result v25

    const v34, 0xfeffff

    const/16 v35, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    invoke-static/range {v4 .. v35}, Landroidx/compose/ui/text/TextStyle;->copy-p1EtxEg$default(Landroidx/compose/ui/text/TextStyle;JJLandroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontSynthesis;Landroidx/compose/ui/text/font/FontFamily;Ljava/lang/String;JLandroidx/compose/ui/text/style/BaselineShift;Landroidx/compose/ui/text/style/TextGeometricTransform;Landroidx/compose/ui/text/intl/LocaleList;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/graphics/Shadow;Landroidx/compose/ui/graphics/drawscope/DrawStyle;IIJLandroidx/compose/ui/text/style/TextIndent;Landroidx/compose/ui/text/PlatformTextStyle;Landroidx/compose/ui/text/style/LineHeightStyle;IILandroidx/compose/ui/text/style/TextMotion;ILjava/lang/Object;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v4

    .line 284
    move-object v5, v0

    check-cast v5, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v5}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireDensity(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/unit/Density;

    move-result-object v5

    .line 285
    move-object v6, v0

    check-cast v6, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;

    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalFontFamilyResolver()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v7

    check-cast v7, Landroidx/compose/runtime/CompositionLocal;

    invoke-static {v6, v7}, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNodeKt;->currentValueOf(Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/compose/ui/text/font/FontFamily$Resolver;

    const/4 v7, 0x0

    if-le v1, v3, :cond_3

    move v8, v3

    goto :goto_1

    :cond_3
    move v8, v7

    .line 282
    :goto_1
    invoke-static {v4, v5, v6, v1, v8}, Landroidx/compose/foundation/text/TextFieldDelegateKt;->paragraphForDefaultText(Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/unit/Density;Landroidx/compose/ui/text/font/FontFamily$Resolver;IZ)Landroidx/compose/ui/text/Paragraph;

    move-result-object v4

    if-ne v1, v3, :cond_5

    .line 290
    invoke-interface {v4}, Landroidx/compose/ui/text/Paragraph;->getHeight()F

    move-result v1

    invoke-static {v1}, Landroidx/compose/foundation/text/TextDelegateKt;->ceilToIntPx(F)I

    move-result v1

    iput v1, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    .line 292
    iget v5, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->maxLines:I

    if-ne v5, v3, :cond_4

    move v2, v1

    .line 291
    :cond_4
    iput v2, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMaxLinesHeight:I

    goto :goto_2

    .line 294
    :cond_5
    invoke-interface {v4, v7}, Landroidx/compose/ui/text/Paragraph;->getLineHeight(I)F

    move-result v1

    .line 295
    invoke-interface {v4, v3}, Landroidx/compose/ui/text/Paragraph;->getLineHeight(I)F

    move-result v2

    const/4 v3, 0x2

    .line 296
    invoke-interface {v4, v3}, Landroidx/compose/ui/text/Paragraph;->getLineHeight(I)F

    move-result v3

    .line 299
    iget v5, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->minLines:I

    invoke-static {v1, v2, v3, v5}, Landroidx/compose/foundation/text/TextFieldDefaultSizeModifierKt;->access$computeHeightFromThreeLines(FFFI)I

    move-result v5

    .line 298
    iput v5, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    .line 302
    iget v5, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->maxLines:I

    invoke-static {v1, v2, v3, v5}, Landroidx/compose/foundation/text/TextFieldDefaultSizeModifierKt;->access$computeHeightFromThreeLines(FFFI)I

    move-result v1

    .line 301
    iput v1, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMaxLinesHeight:I

    .line 308
    :goto_2
    invoke-interface {v4}, Landroidx/compose/ui/text/Paragraph;->getMaxIntrinsicWidth()F

    move-result v1

    invoke-static {v1}, Landroidx/compose/foundation/text/TextDelegateKt;->ceilToIntPx(F)I

    move-result v1

    iput v1, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinWidth:I

    .line 309
    iput-boolean v7, v0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    :cond_6
    return-void
.end method

.method public getShouldAutoInvalidate()Z
    .locals 0

    .line 168
    iget-boolean p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->shouldAutoInvalidate:Z

    return p0
.end method

.method public maxIntrinsicHeight(Landroidx/compose/ui/layout/IntrinsicMeasureScope;Landroidx/compose/ui/layout/IntrinsicMeasurable;I)I
    .locals 1

    .line 245
    invoke-direct {p0}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->requireFontResolutionState()Landroidx/compose/runtime/State;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->computeDefaultSizeIfNeeded(Ljava/lang/Object;)V

    .line 246
    iget p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    iget v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMaxLinesHeight:I

    if-ne p1, v0, :cond_0

    return v0

    .line 250
    :cond_0
    invoke-interface {p2, p3}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->maxIntrinsicHeight(I)I

    move-result p1

    .line 251
    iget p2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    iget p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMaxLinesHeight:I

    if-ge p1, p2, :cond_1

    move p1, p2

    :cond_1
    if-le p1, p0, :cond_2

    return p0

    :cond_2
    return p1
.end method

.method public measure-3p2s80s(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;
    .locals 8

    .line 189
    invoke-direct {p0}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->requireFontResolutionState()Landroidx/compose/runtime/State;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->computeDefaultSizeIfNeeded(Ljava/lang/Object;)V

    .line 192
    iget-boolean v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->singleLine:Z

    if-eqz v0, :cond_2

    .line 194
    iget-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    invoke-interface {v0}, Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;->getHeightForSingleLineField-D9Ej5fM()F

    move-result v0

    .line 195
    invoke-interface {p1, v0}, Landroidx/compose/ui/layout/MeasureScope;->roundToPx-0680j_4(F)I

    move-result v1

    .line 197
    iget v2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinWidth:I

    const/4 v3, 0x0

    .line 401
    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 200
    invoke-static {v0, v4}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 201
    iget p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    goto :goto_0

    :cond_0
    move p0, v1

    .line 402
    :goto_0
    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 205
    invoke-static {v0, v3}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result v0

    const v3, 0x7fffffff

    if-eqz v0, :cond_1

    move v1, v3

    .line 196
    :cond_1
    invoke-static {v2, v3, p0, v1}, Landroidx/compose/ui/unit/ConstraintsKt;->Constraints(IIII)J

    move-result-wide v0

    goto :goto_1

    .line 209
    :cond_2
    iget v2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinWidth:I

    .line 211
    iget v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    .line 212
    invoke-static {p3, p4}, Landroidx/compose/ui/unit/Constraints;->getMinHeight-impl(J)I

    move-result v1

    .line 213
    invoke-static {p3, p4}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v3

    .line 211
    invoke-static {v0, v1, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    .line 216
    iget p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMaxLinesHeight:I

    .line 217
    invoke-static {p3, p4}, Landroidx/compose/ui/unit/Constraints;->getMinHeight-impl(J)I

    move-result v0

    .line 218
    invoke-static {p3, p4}, Landroidx/compose/ui/unit/Constraints;->getMaxHeight-impl(J)I

    move-result v1

    .line 216
    invoke-static {p0, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v3, 0x0

    .line 208
    invoke-static/range {v2 .. v7}, Landroidx/compose/ui/unit/ConstraintsKt;->Constraints$default(IIIIILjava/lang/Object;)J

    move-result-wide v0

    .line 223
    :goto_1
    invoke-static {p3, p4, v0, v1}, Landroidx/compose/ui/unit/ConstraintsKt;->constrain-N9IONVI(JJ)J

    move-result-wide p3

    invoke-interface {p2, p3, p4}, Landroidx/compose/ui/layout/Measurable;->measure-BRTryo0(J)Landroidx/compose/ui/layout/Placeable;

    move-result-object p0

    .line 224
    invoke-virtual {p0}, Landroidx/compose/ui/layout/Placeable;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroidx/compose/ui/layout/Placeable;->getHeight()I

    move-result v2

    new-instance v4, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/ui/layout/Placeable;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/layout/MeasureScope;->layout$default(Landroidx/compose/ui/layout/MeasureScope;IILjava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroidx/compose/ui/layout/MeasureResult;

    move-result-object p0

    return-object p0
.end method

.method public minIntrinsicHeight(Landroidx/compose/ui/layout/IntrinsicMeasureScope;Landroidx/compose/ui/layout/IntrinsicMeasurable;I)I
    .locals 1

    .line 231
    invoke-direct {p0}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->requireFontResolutionState()Landroidx/compose/runtime/State;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->computeDefaultSizeIfNeeded(Ljava/lang/Object;)V

    .line 232
    iget p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    iget v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMaxLinesHeight:I

    if-ne p1, v0, :cond_0

    return p1

    .line 236
    :cond_0
    invoke-interface {p2, p3}, Landroidx/compose/ui/layout/IntrinsicMeasurable;->minIntrinsicHeight(I)I

    move-result p1

    .line 237
    iget p2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMinLinesHeight:I

    iget p0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->precomputedMaxLinesHeight:I

    if-ge p1, p2, :cond_1

    move p1, p2

    :cond_1
    if-le p1, p0, :cond_2

    return p0

    :cond_2
    return p1
.end method

.method public onAttach()V
    .locals 3

    .line 171
    invoke-super {p0}, Landroidx/compose/ui/Modifier$Node;->onAttach()V

    .line 174
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;

    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalFontFamilyResolver()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v1

    check-cast v1, Landroidx/compose/runtime/CompositionLocal;

    invoke-static {v0, v1}, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNodeKt;->currentValueOf(Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/compose/ui/text/font/FontFamily$Resolver;

    .line 175
    iget-object v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->textStyle:Landroidx/compose/ui/text/TextStyle;

    move-object v2, p0

    check-cast v2, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v2}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireLayoutDirection(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/compose/ui/text/TextStyleKt;->resolveDefaults(Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/unit/LayoutDirection;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v1

    iput-object v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->resolvedStyle:Landroidx/compose/ui/text/TextStyle;

    .line 177
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1, v0}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->updateFontResolutionState(Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/text/font/FontFamily$Resolver;)V

    const/4 v0, 0x1

    .line 179
    iput-boolean v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    return-void
.end method

.method public onDensityChange()V
    .locals 1

    const/4 v0, 0x1

    .line 262
    iput-boolean v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    .line 263
    check-cast p0, Landroidx/compose/ui/node/LayoutModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/LayoutModifierNodeKt;->invalidateMeasurement(Landroidx/compose/ui/node/LayoutModifierNode;)V

    return-void
.end method

.method public onDetach()V
    .locals 1

    const/4 v0, 0x0

    .line 267
    iput-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->resolvedStyle:Landroidx/compose/ui/text/TextStyle;

    .line 268
    iput-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->fontResolutionState:Landroidx/compose/runtime/State;

    .line 269
    iput-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->typeface:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 270
    iput-boolean v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    return-void
.end method

.method public onLayoutDirectionChange()V
    .locals 2

    .line 256
    iget-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->textStyle:Landroidx/compose/ui/text/TextStyle;

    move-object v1, p0

    check-cast v1, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v1}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireLayoutDirection(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/compose/ui/text/TextStyleKt;->resolveDefaults(Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/unit/LayoutDirection;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->resolvedStyle:Landroidx/compose/ui/text/TextStyle;

    const/4 v0, 0x1

    .line 257
    iput-boolean v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    .line 258
    check-cast p0, Landroidx/compose/ui/node/LayoutModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/LayoutModifierNodeKt;->invalidateMeasurement(Landroidx/compose/ui/node/LayoutModifierNode;)V

    return-void
.end method

.method public final update(Landroidx/compose/ui/text/TextStyle;IIZLandroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;)V
    .locals 4

    .line 320
    iget-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->textStyle:Landroidx/compose/ui/text/TextStyle;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 321
    move-object v0, p0

    check-cast v0, Landroidx/compose/ui/node/DelegatableNode;

    invoke-static {v0}, Landroidx/compose/ui/node/DelegatableNodeKt;->requireLayoutDirection(Landroidx/compose/ui/node/DelegatableNode;)Landroidx/compose/ui/unit/LayoutDirection;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/compose/ui/text/TextStyleKt;->resolveDefaults(Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/unit/LayoutDirection;)Landroidx/compose/ui/text/TextStyle;

    move-result-object v0

    .line 322
    move-object v2, p0

    check-cast v2, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;

    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalFontFamilyResolver()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v3

    check-cast v3, Landroidx/compose/runtime/CompositionLocal;

    invoke-static {v2, v3}, Landroidx/compose/ui/node/CompositionLocalConsumerModifierNodeKt;->currentValueOf(Landroidx/compose/ui/node/CompositionLocalConsumerModifierNode;Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/text/font/FontFamily$Resolver;

    invoke-direct {p0, v0, v2}, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->updateFontResolutionState(Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/text/font/FontFamily$Resolver;)V

    .line 323
    iput-object v0, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->resolvedStyle:Landroidx/compose/ui/text/TextStyle;

    .line 324
    iput-object p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->textStyle:Landroidx/compose/ui/text/TextStyle;

    .line 325
    iput-boolean v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    .line 328
    :cond_0
    iget p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->minLines:I

    if-ne p1, p2, :cond_1

    .line 329
    iget p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->maxLines:I

    if-ne p1, p3, :cond_1

    .line 330
    iget-boolean p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->singleLine:Z

    if-ne p1, p4, :cond_1

    .line 331
    iget-object p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    invoke-interface {p1}, Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;->getHeightForSingleLineField-D9Ej5fM()F

    move-result p1

    .line 332
    invoke-interface {p5}, Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;->getHeightForSingleLineField-D9Ej5fM()F

    move-result v0

    .line 331
    invoke-static {p1, v0}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result p1

    if-nez p1, :cond_2

    .line 334
    :cond_1
    iput p2, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->minLines:I

    .line 335
    iput p3, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->maxLines:I

    .line 336
    iput-boolean p4, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->singleLine:Z

    .line 337
    iput-object p5, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->singleLineHeightProvider:Landroidx/compose/foundation/text/input/internal/HeightForSingleLineFieldProvider;

    .line 338
    iput-boolean v1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    .line 340
    :cond_2
    iget-boolean p1, p0, Landroidx/compose/foundation/text/TextFieldSizeConstrainerNode;->dirty:Z

    if-eqz p1, :cond_3

    .line 341
    check-cast p0, Landroidx/compose/ui/node/LayoutModifierNode;

    invoke-static {p0}, Landroidx/compose/ui/node/LayoutModifierNodeKt;->invalidateMeasurement(Landroidx/compose/ui/node/LayoutModifierNode;)V

    :cond_3
    return-void
.end method
