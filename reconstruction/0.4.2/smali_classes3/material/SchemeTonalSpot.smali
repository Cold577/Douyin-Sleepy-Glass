.class public Lmaterial/SchemeTonalSpot;
.super Lmaterial/DynamicScheme;
.source "SchemeTonalSpot.java"


# direct methods
.method public constructor <init>(Lmaterial/Hct;ZD)V
    .locals 11

    .line 22
    sget-object v2, Lmaterial/Variant;->TONAL_SPOT:Lmaterial/Variant;

    .line 27
    invoke-virtual {p1}, Lmaterial/Hct;->getHue()D

    move-result-wide v0

    const-wide/high16 v3, 0x4042000000000000L    # 36.0

    invoke-static {v0, v1, v3, v4}, Lmaterial/TonalPalette;->fromHueAndChroma(DD)Lmaterial/TonalPalette;

    move-result-object v6

    .line 28
    invoke-virtual {p1}, Lmaterial/Hct;->getHue()D

    move-result-wide v0

    const-wide/high16 v3, 0x4030000000000000L    # 16.0

    invoke-static {v0, v1, v3, v4}, Lmaterial/TonalPalette;->fromHueAndChroma(DD)Lmaterial/TonalPalette;

    move-result-object v7

    .line 30
    invoke-virtual {p1}, Lmaterial/Hct;->getHue()D

    move-result-wide v0

    const-wide/high16 v3, 0x404e000000000000L    # 60.0

    add-double/2addr v0, v3

    invoke-static {v0, v1}, Lmaterial/MathUtils;->sanitizeDegreesDouble(D)D

    move-result-wide v0

    const-wide/high16 v3, 0x4038000000000000L    # 24.0

    .line 29
    invoke-static {v0, v1, v3, v4}, Lmaterial/TonalPalette;->fromHueAndChroma(DD)Lmaterial/TonalPalette;

    move-result-object v8

    .line 31
    invoke-virtual {p1}, Lmaterial/Hct;->getHue()D

    move-result-wide v0

    const-wide/high16 v3, 0x4018000000000000L    # 6.0

    invoke-static {v0, v1, v3, v4}, Lmaterial/TonalPalette;->fromHueAndChroma(DD)Lmaterial/TonalPalette;

    move-result-object v9

    .line 32
    invoke-virtual {p1}, Lmaterial/Hct;->getHue()D

    move-result-wide v0

    const-wide/high16 v3, 0x4020000000000000L    # 8.0

    invoke-static {v0, v1, v3, v4}, Lmaterial/TonalPalette;->fromHueAndChroma(DD)Lmaterial/TonalPalette;

    move-result-object v10

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move-wide v4, p3

    .line 22
    invoke-direct/range {v0 .. v10}, Lmaterial/DynamicScheme;-><init>(Lmaterial/Hct;Lmaterial/Variant;ZDLmaterial/TonalPalette;Lmaterial/TonalPalette;Lmaterial/TonalPalette;Lmaterial/TonalPalette;Lmaterial/TonalPalette;)V

    return-void
.end method
