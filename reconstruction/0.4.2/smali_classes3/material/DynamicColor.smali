.class public final Lmaterial/DynamicColor;
.super Ljava/lang/Object;
.source "DynamicColor.java"


# instance fields
.field public final background:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/DynamicColor;",
            ">;"
        }
    .end annotation
.end field

.field public final contrastCurve:Lmaterial/ContrastCurve;

.field private final hctCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/Hct;",
            ">;"
        }
    .end annotation
.end field

.field public final isBackground:Z

.field public final name:Ljava/lang/String;

.field public final opacity:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field public final palette:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/TonalPalette;",
            ">;"
        }
    .end annotation
.end field

.field public final secondBackground:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/DynamicColor;",
            ">;"
        }
    .end annotation
.end field

.field public final tone:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field public final toneDeltaPair:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/ToneDeltaPair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;ZLjava/util/function/Function;Ljava/util/function/Function;Lmaterial/ContrastCurve;Ljava/util/function/Function;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/TonalPalette;",
            ">;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Ljava/lang/Double;",
            ">;Z",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/DynamicColor;",
            ">;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/DynamicColor;",
            ">;",
            "Lmaterial/ContrastCurve;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/ToneDeltaPair;",
            ">;)V"
        }
    .end annotation

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmaterial/DynamicColor;->hctCache:Ljava/util/HashMap;

    .line 103
    iput-object p1, p0, Lmaterial/DynamicColor;->name:Ljava/lang/String;

    .line 104
    iput-object p2, p0, Lmaterial/DynamicColor;->palette:Ljava/util/function/Function;

    .line 105
    iput-object p3, p0, Lmaterial/DynamicColor;->tone:Ljava/util/function/Function;

    .line 106
    iput-boolean p4, p0, Lmaterial/DynamicColor;->isBackground:Z

    .line 107
    iput-object p5, p0, Lmaterial/DynamicColor;->background:Ljava/util/function/Function;

    .line 108
    iput-object p6, p0, Lmaterial/DynamicColor;->secondBackground:Ljava/util/function/Function;

    .line 109
    iput-object p7, p0, Lmaterial/DynamicColor;->contrastCurve:Lmaterial/ContrastCurve;

    .line 110
    iput-object p8, p0, Lmaterial/DynamicColor;->toneDeltaPair:Ljava/util/function/Function;

    const/4 p1, 0x0

    .line 111
    iput-object p1, p0, Lmaterial/DynamicColor;->opacity:Ljava/util/function/Function;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;ZLjava/util/function/Function;Ljava/util/function/Function;Lmaterial/ContrastCurve;Ljava/util/function/Function;Ljava/util/function/Function;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/TonalPalette;",
            ">;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Ljava/lang/Double;",
            ">;Z",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/DynamicColor;",
            ">;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/DynamicColor;",
            ">;",
            "Lmaterial/ContrastCurve;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/ToneDeltaPair;",
            ">;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmaterial/DynamicColor;->hctCache:Ljava/util/HashMap;

    .line 154
    iput-object p1, p0, Lmaterial/DynamicColor;->name:Ljava/lang/String;

    .line 155
    iput-object p2, p0, Lmaterial/DynamicColor;->palette:Ljava/util/function/Function;

    .line 156
    iput-object p3, p0, Lmaterial/DynamicColor;->tone:Ljava/util/function/Function;

    .line 157
    iput-boolean p4, p0, Lmaterial/DynamicColor;->isBackground:Z

    .line 158
    iput-object p5, p0, Lmaterial/DynamicColor;->background:Ljava/util/function/Function;

    .line 159
    iput-object p6, p0, Lmaterial/DynamicColor;->secondBackground:Ljava/util/function/Function;

    .line 160
    iput-object p7, p0, Lmaterial/DynamicColor;->contrastCurve:Lmaterial/ContrastCurve;

    .line 161
    iput-object p8, p0, Lmaterial/DynamicColor;->toneDeltaPair:Ljava/util/function/Function;

    .line 162
    iput-object p9, p0, Lmaterial/DynamicColor;->opacity:Ljava/util/function/Function;

    return-void
.end method

.method public static enableLightForeground(D)D
    .locals 1

    .line 514
    invoke-static {p0, p1}, Lmaterial/DynamicColor;->tonePrefersLightForeground(D)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lmaterial/DynamicColor;->toneAllowsLightForeground(D)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide p0, 0x4048800000000000L    # 49.0

    :cond_0
    return-wide p0
.end method

.method public static foregroundTone(DD)D
    .locals 10

    .line 483
    invoke-static {p0, p1, p2, p3}, Lmaterial/Contrast;->lighterUnsafe(DD)D

    move-result-wide v0

    .line 484
    invoke-static {p0, p1, p2, p3}, Lmaterial/Contrast;->darkerUnsafe(DD)D

    move-result-wide v2

    .line 485
    invoke-static {v0, v1, p0, p1}, Lmaterial/Contrast;->ratioOfTones(DD)D

    move-result-wide v4

    .line 486
    invoke-static {v2, v3, p0, p1}, Lmaterial/Contrast;->ratioOfTones(DD)D

    move-result-wide v6

    .line 487
    invoke-static {p0, p1}, Lmaterial/DynamicColor;->tonePrefersLightForeground(D)Z

    move-result p0

    if-eqz p0, :cond_1

    sub-double p0, v4, v6

    .line 498
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    const-wide v8, 0x3fb999999999999aL    # 0.1

    cmpg-double p0, p0, v8

    if-gez p0, :cond_0

    cmpg-double p0, v4, p2

    if-gez p0, :cond_0

    cmpg-double p0, v6, p2

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    cmpl-double p1, v4, p2

    if-gez p1, :cond_2

    cmpl-double p1, v4, v6

    if-gez p1, :cond_2

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_1
    cmpl-double p0, v6, p2

    if-gez p0, :cond_3

    cmpl-double p0, v6, v4

    if-gez p0, :cond_3

    :cond_2
    :goto_1
    return-wide v0

    :cond_3
    return-wide v2
.end method

.method public static fromArgb(Ljava/lang/String;I)Lmaterial/DynamicColor;
    .locals 2

    .line 252
    invoke-static {p1}, Lmaterial/Hct;->fromInt(I)Lmaterial/Hct;

    move-result-object v0

    .line 253
    invoke-static {p1}, Lmaterial/TonalPalette;->fromInt(I)Lmaterial/TonalPalette;

    move-result-object p1

    .line 254
    new-instance v1, Lmaterial/DynamicColor$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lmaterial/DynamicColor$$ExternalSyntheticLambda0;-><init>(Lmaterial/TonalPalette;)V

    new-instance p1, Lmaterial/DynamicColor$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0}, Lmaterial/DynamicColor$$ExternalSyntheticLambda1;-><init>(Lmaterial/Hct;)V

    invoke-static {p0, v1, p1}, Lmaterial/DynamicColor;->fromPalette(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;)Lmaterial/DynamicColor;

    move-result-object p0

    return-object p0
.end method

.method public static fromPalette(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;)Lmaterial/DynamicColor;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/TonalPalette;",
            ">;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Ljava/lang/Double;",
            ">;)",
            "Lmaterial/DynamicColor;"
        }
    .end annotation

    .line 191
    new-instance v0, Lmaterial/DynamicColor;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v8}, Lmaterial/DynamicColor;-><init>(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;ZLjava/util/function/Function;Ljava/util/function/Function;Lmaterial/ContrastCurve;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public static fromPalette(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;Z)Lmaterial/DynamicColor;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Lmaterial/TonalPalette;",
            ">;",
            "Ljava/util/function/Function<",
            "Lmaterial/DynamicScheme;",
            "Ljava/lang/Double;",
            ">;Z)",
            "Lmaterial/DynamicColor;"
        }
    .end annotation

    .line 231
    new-instance v0, Lmaterial/DynamicColor;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v8}, Lmaterial/DynamicColor;-><init>(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;ZLjava/util/function/Function;Ljava/util/function/Function;Lmaterial/ContrastCurve;Ljava/util/function/Function;)V

    return-object v0
.end method

.method static synthetic lambda$fromArgb$0(Lmaterial/TonalPalette;Lmaterial/DynamicScheme;)Lmaterial/TonalPalette;
    .locals 0

    return-object p0
.end method

.method static synthetic lambda$fromArgb$1(Lmaterial/Hct;Lmaterial/DynamicScheme;)Ljava/lang/Double;
    .locals 0

    .line 254
    invoke-virtual {p0}, Lmaterial/Hct;->getTone()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public static toneAllowsLightForeground(D)Z
    .locals 2

    .line 538
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    const-wide/16 v0, 0x31

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static tonePrefersLightForeground(D)Z
    .locals 2

    .line 531
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    const-wide/16 v0, 0x3c

    cmp-long p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getArgb(Lmaterial/DynamicScheme;)I
    .locals 3

    .line 264
    invoke-virtual {p0, p1}, Lmaterial/DynamicColor;->getHct(Lmaterial/DynamicScheme;)Lmaterial/Hct;

    move-result-object v0

    invoke-virtual {v0}, Lmaterial/Hct;->toInt()I

    move-result v0

    .line 265
    iget-object p0, p0, Lmaterial/DynamicColor;->opacity:Ljava/util/function/Function;

    if-nez p0, :cond_0

    return v0

    .line 268
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    const-wide v1, 0x406fe00000000000L    # 255.0

    mul-double/2addr p0, v1

    .line 269
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    const/4 p1, 0x0

    const/16 v1, 0xff

    invoke-static {p1, v1, p0}, Lmaterial/MathUtils;->clampInt(III)I

    move-result p0

    const p1, 0xffffff

    and-int/2addr v0, p1

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr v0, p0

    return v0
.end method

.method public getHct(Lmaterial/DynamicScheme;)Lmaterial/Hct;
    .locals 3

    .line 281
    iget-object v0, p0, Lmaterial/DynamicColor;->hctCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmaterial/Hct;

    if-eqz v0, :cond_0

    return-object v0

    .line 291
    :cond_0
    invoke-virtual {p0, p1}, Lmaterial/DynamicColor;->getTone(Lmaterial/DynamicScheme;)D

    move-result-wide v0

    .line 292
    iget-object v2, p0, Lmaterial/DynamicColor;->palette:Ljava/util/function/Function;

    invoke-interface {v2, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmaterial/TonalPalette;

    invoke-virtual {v2, v0, v1}, Lmaterial/TonalPalette;->getHct(D)Lmaterial/Hct;

    move-result-object v0

    .line 294
    iget-object v1, p0, Lmaterial/DynamicColor;->hctCache:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    const/4 v2, 0x4

    if-le v1, v2, :cond_1

    .line 295
    iget-object v1, p0, Lmaterial/DynamicColor;->hctCache:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 298
    :cond_1
    iget-object p0, p0, Lmaterial/DynamicColor;->hctCache:Ljava/util/HashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public getTone(Lmaterial/DynamicScheme;)D
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 306
    iget-wide v2, v1, Lmaterial/DynamicScheme;->contrastLevel:D

    const-wide/16 v4, 0x0

    cmpg-double v2, v2, v4

    const/4 v3, 0x1

    const/4 v6, 0x0

    if-gez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v6

    .line 309
    :goto_0
    iget-object v7, v0, Lmaterial/DynamicColor;->toneDeltaPair:Ljava/util/function/Function;

    const-wide v12, 0x4048800000000000L    # 49.0

    if-eqz v7, :cond_11

    .line 310
    invoke-interface {v7, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmaterial/ToneDeltaPair;

    .line 311
    invoke-virtual {v7}, Lmaterial/ToneDeltaPair;->getRoleA()Lmaterial/DynamicColor;

    move-result-object v16

    .line 312
    invoke-virtual {v7}, Lmaterial/ToneDeltaPair;->getRoleB()Lmaterial/DynamicColor;

    move-result-object v17

    .line 313
    invoke-virtual {v7}, Lmaterial/ToneDeltaPair;->getDelta()D

    move-result-wide v18

    move-wide/from16 v20, v4

    .line 314
    invoke-virtual {v7}, Lmaterial/ToneDeltaPair;->getPolarity()Lmaterial/TonePolarity;

    move-result-object v4

    .line 315
    invoke-virtual {v7}, Lmaterial/ToneDeltaPair;->getStayTogether()Z

    move-result v5

    .line 317
    iget-object v7, v0, Lmaterial/DynamicColor;->background:Ljava/util/function/Function;

    invoke-interface {v7, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmaterial/DynamicColor;

    const-wide/high16 v22, -0x4010000000000000L    # -1.0

    .line 318
    invoke-virtual {v7, v1}, Lmaterial/DynamicColor;->getTone(Lmaterial/DynamicScheme;)D

    move-result-wide v8

    .line 320
    sget-object v7, Lmaterial/TonePolarity;->NEARER:Lmaterial/TonePolarity;

    if-eq v4, v7, :cond_3

    sget-object v7, Lmaterial/TonePolarity;->LIGHTER:Lmaterial/TonePolarity;

    if-ne v4, v7, :cond_1

    iget-boolean v7, v1, Lmaterial/DynamicScheme;->isDark:Z

    if-eqz v7, :cond_3

    :cond_1
    sget-object v7, Lmaterial/TonePolarity;->DARKER:Lmaterial/TonePolarity;

    if-ne v4, v7, :cond_2

    iget-boolean v4, v1, Lmaterial/DynamicScheme;->isDark:Z

    if-nez v4, :cond_3

    :cond_2
    move v3, v6

    :cond_3
    if-eqz v3, :cond_4

    move-object/from16 v4, v16

    move-object/from16 v3, v17

    goto :goto_1

    :cond_4
    move-object/from16 v3, v16

    move-object/from16 v4, v17

    .line 326
    :goto_1
    iget-object v0, v0, Lmaterial/DynamicColor;->name:Ljava/lang/String;

    iget-object v6, v4, Lmaterial/DynamicColor;->name:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 327
    iget-boolean v6, v1, Lmaterial/DynamicScheme;->isDark:Z

    if-eqz v6, :cond_5

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    move-wide/from16 v22, v6

    .line 330
    :cond_5
    iget-object v6, v4, Lmaterial/DynamicColor;->contrastCurve:Lmaterial/ContrastCurve;

    const-wide/high16 v16, 0x4049000000000000L    # 50.0

    iget-wide v10, v1, Lmaterial/DynamicScheme;->contrastLevel:D

    invoke-virtual {v6, v10, v11}, Lmaterial/ContrastCurve;->get(D)D

    move-result-wide v6

    .line 331
    iget-object v10, v3, Lmaterial/DynamicColor;->contrastCurve:Lmaterial/ContrastCurve;

    const-wide/high16 v24, 0x404e000000000000L    # 60.0

    iget-wide v14, v1, Lmaterial/DynamicScheme;->contrastLevel:D

    invoke-virtual {v10, v14, v15}, Lmaterial/ContrastCurve;->get(D)D

    move-result-wide v10

    .line 335
    iget-object v4, v4, Lmaterial/DynamicColor;->tone:Ljava/util/function/Function;

    invoke-interface {v4, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v14

    .line 337
    invoke-static {v8, v9, v14, v15}, Lmaterial/Contrast;->ratioOfTones(DD)D

    move-result-wide v26

    cmpl-double v4, v26, v6

    if-gez v4, :cond_6

    .line 339
    invoke-static {v8, v9, v6, v7}, Lmaterial/DynamicColor;->foregroundTone(DD)D

    move-result-wide v14

    .line 341
    :cond_6
    iget-object v3, v3, Lmaterial/DynamicColor;->tone:Ljava/util/function/Function;

    invoke-interface {v3, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 343
    invoke-static {v8, v9, v3, v4}, Lmaterial/Contrast;->ratioOfTones(DD)D

    move-result-wide v26

    cmpl-double v1, v26, v10

    if-gez v1, :cond_7

    .line 345
    invoke-static {v8, v9, v10, v11}, Lmaterial/DynamicColor;->foregroundTone(DD)D

    move-result-wide v3

    :cond_7
    if-eqz v2, :cond_8

    .line 350
    invoke-static {v8, v9, v6, v7}, Lmaterial/DynamicColor;->foregroundTone(DD)D

    move-result-wide v14

    .line 351
    invoke-static {v8, v9, v10, v11}, Lmaterial/DynamicColor;->foregroundTone(DD)D

    move-result-wide v3

    :cond_8
    sub-double v1, v3, v14

    mul-double v1, v1, v22

    cmpg-double v1, v1, v18

    if-gez v1, :cond_9

    mul-double v1, v18, v22

    add-double v10, v14, v1

    const-wide/16 v6, 0x0

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    .line 357
    invoke-static/range {v6 .. v11}, Lmaterial/MathUtils;->clampDouble(DDD)D

    move-result-wide v3

    sub-double v6, v3, v14

    mul-double v6, v6, v22

    cmpg-double v6, v6, v18

    if-gez v6, :cond_9

    const-wide/high16 v28, 0x4059000000000000L    # 100.0

    sub-double v30, v3, v1

    const-wide/16 v26, 0x0

    .line 361
    invoke-static/range {v26 .. v31}, Lmaterial/MathUtils;->clampDouble(DDD)D

    move-result-wide v14

    :cond_9
    cmpg-double v1, v16, v14

    if-gtz v1, :cond_b

    cmpg-double v1, v14, v24

    if-gez v1, :cond_b

    cmpl-double v1, v22, v20

    mul-double v18, v18, v22

    if-lez v1, :cond_a

    add-double v1, v18, v24

    .line 371
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    :goto_2
    move-wide/from16 v14, v24

    goto :goto_4

    :cond_a
    add-double v1, v18, v12

    .line 374
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    :goto_3
    move-wide v14, v12

    move-wide v12, v1

    goto :goto_4

    :cond_b
    cmpg-double v1, v16, v3

    if-gtz v1, :cond_e

    cmpg-double v1, v3, v24

    if-gez v1, :cond_e

    cmpl-double v1, v22, v20

    if-eqz v5, :cond_d

    mul-double v18, v18, v22

    if-lez v1, :cond_c

    add-double v1, v18, v24

    .line 382
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    goto :goto_2

    :cond_c
    add-double v1, v18, v12

    .line 385
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    goto :goto_3

    :cond_d
    if-lez v1, :cond_f

    move-wide/from16 v12, v24

    goto :goto_4

    :cond_e
    move-wide v12, v3

    :cond_f
    :goto_4
    if-eqz v0, :cond_10

    return-wide v14

    :cond_10
    return-wide v12

    :cond_11
    move-wide/from16 v20, v4

    const-wide/high16 v16, 0x4049000000000000L    # 50.0

    const-wide/high16 v22, -0x4010000000000000L    # -1.0

    const-wide/high16 v24, 0x404e000000000000L    # 60.0

    .line 401
    iget-object v4, v0, Lmaterial/DynamicColor;->tone:Ljava/util/function/Function;

    invoke-interface {v4, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    .line 403
    iget-object v7, v0, Lmaterial/DynamicColor;->background:Ljava/util/function/Function;

    if-nez v7, :cond_12

    return-wide v4

    .line 407
    :cond_12
    invoke-interface {v7, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmaterial/DynamicColor;

    invoke-virtual {v7, v1}, Lmaterial/DynamicColor;->getTone(Lmaterial/DynamicScheme;)D

    move-result-wide v7

    .line 409
    iget-object v9, v0, Lmaterial/DynamicColor;->contrastCurve:Lmaterial/ContrastCurve;

    iget-wide v10, v1, Lmaterial/DynamicScheme;->contrastLevel:D

    invoke-virtual {v9, v10, v11}, Lmaterial/ContrastCurve;->get(D)D

    move-result-wide v9

    .line 411
    invoke-static {v7, v8, v4, v5}, Lmaterial/Contrast;->ratioOfTones(DD)D

    move-result-wide v14

    cmpl-double v11, v14, v9

    if-gez v11, :cond_13

    .line 415
    invoke-static {v7, v8, v9, v10}, Lmaterial/DynamicColor;->foregroundTone(DD)D

    move-result-wide v4

    :cond_13
    if-eqz v2, :cond_14

    .line 419
    invoke-static {v7, v8, v9, v10}, Lmaterial/DynamicColor;->foregroundTone(DD)D

    move-result-wide v4

    .line 422
    :cond_14
    iget-boolean v2, v0, Lmaterial/DynamicColor;->isBackground:Z

    if-eqz v2, :cond_15

    cmpg-double v2, v16, v4

    if-gtz v2, :cond_15

    cmpg-double v2, v4, v24

    if-gez v2, :cond_15

    .line 424
    invoke-static {v12, v13, v7, v8}, Lmaterial/Contrast;->ratioOfTones(DD)D

    move-result-wide v4

    cmpl-double v2, v4, v9

    if-gez v2, :cond_16

    move-wide/from16 v12, v24

    goto :goto_5

    :cond_15
    move-wide v12, v4

    .line 431
    :cond_16
    :goto_5
    iget-object v2, v0, Lmaterial/DynamicColor;->secondBackground:Ljava/util/function/Function;

    if-eqz v2, :cond_1e

    .line 434
    iget-object v2, v0, Lmaterial/DynamicColor;->background:Ljava/util/function/Function;

    invoke-interface {v2, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmaterial/DynamicColor;

    invoke-virtual {v2, v1}, Lmaterial/DynamicColor;->getTone(Lmaterial/DynamicScheme;)D

    move-result-wide v4

    .line 435
    iget-object v0, v0, Lmaterial/DynamicColor;->secondBackground:Ljava/util/function/Function;

    invoke-interface {v0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmaterial/DynamicColor;

    invoke-virtual {v0, v1}, Lmaterial/DynamicColor;->getTone(Lmaterial/DynamicScheme;)D

    move-result-wide v0

    .line 437
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 438
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v14

    .line 440
    invoke-static {v7, v8, v12, v13}, Lmaterial/Contrast;->ratioOfTones(DD)D

    move-result-wide v16

    cmpl-double v2, v16, v9

    if-ltz v2, :cond_17

    .line 441
    invoke-static {v14, v15, v12, v13}, Lmaterial/Contrast;->ratioOfTones(DD)D

    move-result-wide v16

    cmpl-double v2, v16, v9

    if-gez v2, :cond_1e

    .line 447
    :cond_17
    invoke-static {v7, v8, v9, v10}, Lmaterial/Contrast;->lighter(DD)D

    move-result-wide v7

    .line 451
    invoke-static {v14, v15, v9, v10}, Lmaterial/Contrast;->darker(DD)D

    move-result-wide v9

    .line 454
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    cmpl-double v11, v7, v22

    if-eqz v11, :cond_18

    .line 456
    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_18
    cmpl-double v12, v9, v22

    if-eqz v12, :cond_19

    .line 459
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 463
    :cond_19
    invoke-static {v4, v5}, Lmaterial/DynamicColor;->tonePrefersLightForeground(D)Z

    move-result v4

    if-nez v4, :cond_1c

    .line 464
    invoke-static {v0, v1}, Lmaterial/DynamicColor;->tonePrefersLightForeground(D)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 468
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v3, :cond_1a

    .line 469
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0

    :cond_1a
    if-nez v12, :cond_1b

    return-wide v20

    :cond_1b
    return-wide v9

    :cond_1c
    if-nez v11, :cond_1d

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    return-wide v0

    :cond_1d
    return-wide v7

    :cond_1e
    return-wide v12
.end method
