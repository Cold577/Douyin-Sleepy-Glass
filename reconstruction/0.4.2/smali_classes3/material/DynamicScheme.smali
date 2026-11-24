.class public Lmaterial/DynamicScheme;
.super Ljava/lang/Object;
.source "DynamicScheme.java"


# instance fields
.field public final contrastLevel:D

.field public final errorPalette:Lmaterial/TonalPalette;

.field public final isDark:Z

.field public final neutralPalette:Lmaterial/TonalPalette;

.field public final neutralVariantPalette:Lmaterial/TonalPalette;

.field public final primaryPalette:Lmaterial/TonalPalette;

.field public final secondaryPalette:Lmaterial/TonalPalette;

.field public final sourceColorArgb:I

.field public final sourceColorHct:Lmaterial/Hct;

.field public final tertiaryPalette:Lmaterial/TonalPalette;

.field public final variant:Lmaterial/Variant;


# direct methods
.method public constructor <init>(Lmaterial/Hct;Lmaterial/Variant;ZDLmaterial/TonalPalette;Lmaterial/TonalPalette;Lmaterial/TonalPalette;Lmaterial/TonalPalette;Lmaterial/TonalPalette;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-virtual {p1}, Lmaterial/Hct;->toInt()I

    move-result v0

    iput v0, p0, Lmaterial/DynamicScheme;->sourceColorArgb:I

    .line 49
    iput-object p1, p0, Lmaterial/DynamicScheme;->sourceColorHct:Lmaterial/Hct;

    .line 50
    iput-object p2, p0, Lmaterial/DynamicScheme;->variant:Lmaterial/Variant;

    .line 51
    iput-boolean p3, p0, Lmaterial/DynamicScheme;->isDark:Z

    .line 52
    iput-wide p4, p0, Lmaterial/DynamicScheme;->contrastLevel:D

    .line 54
    iput-object p6, p0, Lmaterial/DynamicScheme;->primaryPalette:Lmaterial/TonalPalette;

    .line 55
    iput-object p7, p0, Lmaterial/DynamicScheme;->secondaryPalette:Lmaterial/TonalPalette;

    .line 56
    iput-object p8, p0, Lmaterial/DynamicScheme;->tertiaryPalette:Lmaterial/TonalPalette;

    .line 57
    iput-object p9, p0, Lmaterial/DynamicScheme;->neutralPalette:Lmaterial/TonalPalette;

    .line 58
    iput-object p10, p0, Lmaterial/DynamicScheme;->neutralVariantPalette:Lmaterial/TonalPalette;

    const-wide/high16 p1, 0x4039000000000000L    # 25.0

    const-wide/high16 p3, 0x4055000000000000L    # 84.0

    .line 59
    invoke-static {p1, p2, p3, p4}, Lmaterial/TonalPalette;->fromHueAndChroma(DD)Lmaterial/TonalPalette;

    move-result-object p1

    iput-object p1, p0, Lmaterial/DynamicScheme;->errorPalette:Lmaterial/TonalPalette;

    return-void
.end method

.method public static getRotatedHue(Lmaterial/Hct;[D[D)D
    .locals 8

    .line 73
    invoke-virtual {p0}, Lmaterial/Hct;->getHue()D

    move-result-wide v0

    .line 74
    array-length p0, p2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p0, v2, :cond_0

    .line 75
    aget-wide p0, p2, v3

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Lmaterial/MathUtils;->sanitizeDegreesDouble(D)D

    move-result-wide p0

    return-wide p0

    .line 77
    :cond_0
    array-length p0, p1

    :goto_0
    add-int/lit8 v2, p0, -0x2

    if-gt v3, v2, :cond_2

    .line 79
    aget-wide v4, p1, v3

    add-int/lit8 v2, v3, 0x1

    .line 80
    aget-wide v6, p1, v2

    cmpg-double v4, v4, v0

    if-gez v4, :cond_1

    cmpg-double v4, v0, v6

    if-gez v4, :cond_1

    .line 82
    aget-wide p0, p2, v3

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Lmaterial/MathUtils;->sanitizeDegreesDouble(D)D

    move-result-wide p0

    return-wide p0

    :cond_1
    move v3, v2

    goto :goto_0

    :cond_2
    return-wide v0
.end method
