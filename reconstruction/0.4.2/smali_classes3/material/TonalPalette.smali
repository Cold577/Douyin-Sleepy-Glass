.class public final Lmaterial/TonalPalette;
.super Ljava/lang/Object;
.source "TonalPalette.java"


# instance fields
.field cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field chroma:D

.field hue:D

.field keyColor:Lmaterial/Hct;


# direct methods
.method private constructor <init>(DDLmaterial/Hct;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmaterial/TonalPalette;->cache:Ljava/util/Map;

    .line 64
    iput-wide p1, p0, Lmaterial/TonalPalette;->hue:D

    .line 65
    iput-wide p3, p0, Lmaterial/TonalPalette;->chroma:D

    .line 66
    iput-object p5, p0, Lmaterial/TonalPalette;->keyColor:Lmaterial/Hct;

    return-void
.end method

.method private static createKeyColor(DD)Lmaterial/Hct;
    .locals 15

    const-wide/high16 v4, 0x4049000000000000L    # 50.0

    move-wide v0, p0

    move-wide/from16 v2, p2

    .line 74
    invoke-static/range {v0 .. v5}, Lmaterial/Hct;->from(DDD)Lmaterial/Hct;

    move-result-object v6

    .line 75
    invoke-virtual {v6}, Lmaterial/Hct;->getChroma()D

    move-result-wide v0

    sub-double v0, v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    move-wide v13, v2

    :goto_0
    const-wide/high16 v7, 0x4049000000000000L    # 50.0

    cmpg-double v7, v13, v7

    if-gez v7, :cond_2

    .line 87
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    invoke-virtual {v6}, Lmaterial/Hct;->getChroma()D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    cmp-long v7, v7, v9

    if-eqz v7, :cond_2

    add-double v11, v4, v13

    move-wide v7, p0

    move-wide/from16 v9, p2

    .line 91
    invoke-static/range {v7 .. v12}, Lmaterial/Hct;->from(DDD)Lmaterial/Hct;

    move-result-object v11

    .line 92
    invoke-virtual {v11}, Lmaterial/Hct;->getChroma()D

    move-result-wide v7

    sub-double v7, v7, p2

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v9, v7, v0

    if-gez v9, :cond_0

    move-wide v0, v7

    move-object v6, v11

    :cond_0
    sub-double v11, v4, v13

    move-wide v7, p0

    move-wide/from16 v9, p2

    .line 98
    invoke-static/range {v7 .. v12}, Lmaterial/Hct;->from(DDD)Lmaterial/Hct;

    move-result-object v11

    .line 99
    invoke-virtual {v11}, Lmaterial/Hct;->getChroma()D

    move-result-wide v7

    sub-double v7, v7, p2

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v9, v7, v0

    if-gez v9, :cond_1

    move-wide v0, v7

    move-object v6, v11

    :cond_1
    add-double/2addr v13, v2

    goto :goto_0

    :cond_2
    return-object v6
.end method

.method public static fromHct(Lmaterial/Hct;)Lmaterial/TonalPalette;
    .locals 6

    .line 48
    new-instance v0, Lmaterial/TonalPalette;

    invoke-virtual {p0}, Lmaterial/Hct;->getHue()D

    move-result-wide v1

    invoke-virtual {p0}, Lmaterial/Hct;->getChroma()D

    move-result-wide v3

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lmaterial/TonalPalette;-><init>(DDLmaterial/Hct;)V

    return-object v0
.end method

.method public static fromHueAndChroma(DD)Lmaterial/TonalPalette;
    .locals 6

    .line 59
    new-instance v0, Lmaterial/TonalPalette;

    invoke-static {p0, p1, p2, p3}, Lmaterial/TonalPalette;->createKeyColor(DD)Lmaterial/Hct;

    move-result-object v5

    move-wide v1, p0

    move-wide v3, p2

    invoke-direct/range {v0 .. v5}, Lmaterial/TonalPalette;-><init>(DDLmaterial/Hct;)V

    return-object v0
.end method

.method public static fromInt(I)Lmaterial/TonalPalette;
    .locals 0

    .line 38
    invoke-static {p0}, Lmaterial/Hct;->fromInt(I)Lmaterial/Hct;

    move-result-object p0

    invoke-static {p0}, Lmaterial/TonalPalette;->fromHct(Lmaterial/Hct;)Lmaterial/TonalPalette;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getChroma()D
    .locals 2

    .line 137
    iget-wide v0, p0, Lmaterial/TonalPalette;->chroma:D

    return-wide v0
.end method

.method public getHct(D)Lmaterial/Hct;
    .locals 6

    .line 130
    iget-wide v0, p0, Lmaterial/TonalPalette;->hue:D

    iget-wide v2, p0, Lmaterial/TonalPalette;->chroma:D

    move-wide v4, p1

    invoke-static/range {v0 .. v5}, Lmaterial/Hct;->from(DDD)Lmaterial/Hct;

    move-result-object p0

    return-object p0
.end method

.method public getHue()D
    .locals 2

    .line 144
    iget-wide v0, p0, Lmaterial/TonalPalette;->hue:D

    return-wide v0
.end method

.method public getKeyColor()Lmaterial/Hct;
    .locals 0

    .line 151
    iget-object p0, p0, Lmaterial/TonalPalette;->keyColor:Lmaterial/Hct;

    return-object p0
.end method

.method public tone(I)I
    .locals 7

    .line 118
    iget-object v0, p0, Lmaterial/TonalPalette;->cache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 120
    iget-wide v1, p0, Lmaterial/TonalPalette;->hue:D

    iget-wide v3, p0, Lmaterial/TonalPalette;->chroma:D

    int-to-double v5, p1

    invoke-static/range {v1 .. v6}, Lmaterial/Hct;->from(DDD)Lmaterial/Hct;

    move-result-object v0

    invoke-virtual {v0}, Lmaterial/Hct;->toInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 121
    iget-object p0, p0, Lmaterial/TonalPalette;->cache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method
