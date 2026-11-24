.class public final Landroidx/compose/material3/DynamicTonalPaletteKt;
.super Ljava/lang/Object;
.source "DynamicTonalPalette.android.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDynamicTonalPalette.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DynamicTonalPalette.android.kt\nandroidx/compose/material3/DynamicTonalPaletteKt\n*L\n1#1,484:1\n472#1,7:485\n472#1,7:492\n472#1,7:499\n*S KotlinDebug\n*F\n+ 1 DynamicTonalPalette.android.kt\nandroidx/compose/material3/DynamicTonalPaletteKt\n*L\n36#1:485,7\n294#1:492,7\n406#1:499,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\n\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u001a\u0010\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0001\u001a\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003H\u0007\u001a\u0010\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003H\u0007\u001a\u001d\u0010\u0007\u001a\u00020\u0008*\u00020\u00082\u0008\u0008\u0001\u0010\t\u001a\u00020\nH\u0000\u00a2\u0006\u0004\u0008\u000b\u0010\u000c\u001a\u0010\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u0001H\u0001\u001a\u0010\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003H\u0001\u001a\u0010\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u0001H\u0001\u001a\u0010\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003H\u0001\u001a@\u0010\u0012\u001a\u0002H\u0013\"\u0004\u0008\u0000\u0010\u0013*\u00020\u00032\u0008\u0008\u0001\u0010\u0014\u001a\u00020\u00152\u0008\u0008\u0001\u0010\u0016\u001a\u00020\u00172\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u001a\u0012\u0004\u0012\u0002H\u00130\u0019H\u0082\u0008\u00a2\u0006\u0002\u0010\u001b\u001a\u001b\u0010\u001c\u001a\u00020\u0008*\u00020\u001a2\u0008\u0008\u0001\u0010\u001d\u001a\u00020\u0015H\u0002\u00a2\u0006\u0002\u0010\u001e\u00a8\u0006\u001f"
    }
    d2 = {
        "dynamicTonalPalette",
        "Landroidx/compose/material3/TonalPalette;",
        "context",
        "Landroid/content/Context;",
        "dynamicLightColorScheme",
        "Landroidx/compose/material3/ColorScheme;",
        "dynamicDarkColorScheme",
        "setLuminance",
        "Landroidx/compose/ui/graphics/Color;",
        "newLuminance",
        "",
        "setLuminance-DxMtmZc",
        "(JF)J",
        "dynamicLightColorScheme31",
        "tonalPalette",
        "dynamicLightColorScheme34",
        "dynamicDarkColorScheme31",
        "dynamicDarkColorScheme34",
        "obtainStyledAttributesSafe",
        "R",
        "resId",
        "",
        "attrs",
        "",
        "block",
        "Lkotlin/Function1;",
        "Landroid/content/res/TypedArray;",
        "(Landroid/content/Context;I[ILkotlin/jvm/functions/Function1;)Ljava/lang/Object;",
        "getColor",
        "index",
        "(Landroid/content/res/TypedArray;I)J",
        "androidx.compose.material3:material3"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final dynamicDarkColorScheme(Landroid/content/Context;)Landroidx/compose/material3/ColorScheme;
    .locals 2

    .line 215
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    .line 217
    invoke-static {p0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->dynamicDarkColorScheme34(Landroid/content/Context;)Landroidx/compose/material3/ColorScheme;

    move-result-object p0

    return-object p0

    .line 221
    :cond_0
    invoke-static {p0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->dynamicTonalPalette(Landroid/content/Context;)Landroidx/compose/material3/TonalPalette;

    move-result-object p0

    .line 222
    invoke-static {p0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->dynamicDarkColorScheme31(Landroidx/compose/material3/TonalPalette;)Landroidx/compose/material3/ColorScheme;

    move-result-object p0

    return-object p0
.end method

.method public static final dynamicDarkColorScheme31(Landroidx/compose/material3/TonalPalette;)Landroidx/compose/material3/ColorScheme;
    .locals 100

    .line 358
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary80-0d7_KjU()J

    move-result-wide v1

    .line 359
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary20-0d7_KjU()J

    move-result-wide v3

    .line 360
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary30-0d7_KjU()J

    move-result-wide v5

    .line 361
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary90-0d7_KjU()J

    move-result-wide v7

    .line 362
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary40-0d7_KjU()J

    move-result-wide v9

    .line 363
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary80-0d7_KjU()J

    move-result-wide v11

    .line 364
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary20-0d7_KjU()J

    move-result-wide v13

    .line 365
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary30-0d7_KjU()J

    move-result-wide v15

    .line 366
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary90-0d7_KjU()J

    move-result-wide v17

    .line 367
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary80-0d7_KjU()J

    move-result-wide v19

    .line 368
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary20-0d7_KjU()J

    move-result-wide v21

    .line 369
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary30-0d7_KjU()J

    move-result-wide v23

    .line 370
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary90-0d7_KjU()J

    move-result-wide v25

    .line 371
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant6-0d7_KjU()J

    move-result-wide v27

    .line 372
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant90-0d7_KjU()J

    move-result-wide v29

    .line 373
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant6-0d7_KjU()J

    move-result-wide v31

    .line 374
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant90-0d7_KjU()J

    move-result-wide v33

    .line 375
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant30-0d7_KjU()J

    move-result-wide v35

    .line 376
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant80-0d7_KjU()J

    move-result-wide v37

    .line 377
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant90-0d7_KjU()J

    move-result-wide v41

    .line 378
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant20-0d7_KjU()J

    move-result-wide v43

    .line 379
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant60-0d7_KjU()J

    move-result-wide v53

    .line 380
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant30-0d7_KjU()J

    move-result-wide v55

    .line 381
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant0-0d7_KjU()J

    move-result-wide v57

    .line 382
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant24-0d7_KjU()J

    move-result-wide v59

    .line 383
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant6-0d7_KjU()J

    move-result-wide v71

    .line 384
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant12-0d7_KjU()J

    move-result-wide v61

    .line 385
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant17-0d7_KjU()J

    move-result-wide v63

    .line 386
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant22-0d7_KjU()J

    move-result-wide v65

    .line 387
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant10-0d7_KjU()J

    move-result-wide v67

    .line 388
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant4-0d7_KjU()J

    move-result-wide v69

    .line 389
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary80-0d7_KjU()J

    move-result-wide v39

    .line 390
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary90-0d7_KjU()J

    move-result-wide v73

    .line 391
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary80-0d7_KjU()J

    move-result-wide v75

    .line 392
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary10-0d7_KjU()J

    move-result-wide v77

    .line 393
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary30-0d7_KjU()J

    move-result-wide v79

    .line 394
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary90-0d7_KjU()J

    move-result-wide v81

    .line 395
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary80-0d7_KjU()J

    move-result-wide v83

    .line 396
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary10-0d7_KjU()J

    move-result-wide v85

    .line 397
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary30-0d7_KjU()J

    move-result-wide v87

    .line 398
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary90-0d7_KjU()J

    move-result-wide v89

    .line 399
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary80-0d7_KjU()J

    move-result-wide v91

    .line 400
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary10-0d7_KjU()J

    move-result-wide v93

    .line 401
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary30-0d7_KjU()J

    move-result-wide v95

    const/16 v98, 0x0

    const/16 v99, 0x0

    const-wide/16 v45, 0x0

    const-wide/16 v47, 0x0

    const-wide/16 v49, 0x0

    const-wide/16 v51, 0x0

    const/high16 v97, 0x3c00000

    .line 357
    invoke-static/range {v1 .. v99}, Landroidx/compose/material3/ColorSchemeKt;->darkColorScheme-_VG5OTI$default(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJIILjava/lang/Object;)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    return-object v0
.end method

.method public static final dynamicDarkColorScheme34(Landroid/content/Context;)Landroidx/compose/material3/ColorScheme;
    .locals 101

    .line 406
    sget v0, Landroidx/compose/material3/R$style;->mc3_dark_scheme:I

    sget-object v1, Landroidx/compose/material3/R$styleable;->mc3_scheme:[I

    .line 499
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    .line 500
    :cond_0
    invoke-virtual {v2, v0, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 409
    :try_start_0
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_primary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    .line 410
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_primary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v4

    .line 411
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_primary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v6

    .line 413
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_primary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v8

    .line 414
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_inverse_primary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v10

    .line 415
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_secondary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v12

    .line 416
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_secondary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v14

    .line 418
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_secondary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v16

    .line 420
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_secondary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v18

    .line 421
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_tertiary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v20

    .line 422
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_tertiary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v22

    .line 423
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_tertiary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v24

    .line 425
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_tertiary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v26

    .line 426
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_background:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v28

    .line 427
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_background:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v30

    .line 428
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v32

    .line 429
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_surface:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v34

    .line 430
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v36

    .line 431
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_surface_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v38

    .line 432
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_inverse_surface:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v42

    .line 433
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_inverse_on_surface:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v44

    .line 434
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_outline:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v54

    .line 435
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_outline_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v56

    .line 436
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_bright:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v60

    .line 437
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_dim:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v72

    .line 438
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v62

    .line 440
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container_high:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v64

    .line 442
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container_highest:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v66

    .line 444
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container_low:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v68

    .line 446
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container_lowest:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v70

    .line 447
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_tint:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v40

    .line 448
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_primary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v74

    .line 449
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_primary_fixed_dim:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v76

    .line 450
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_primary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v78

    .line 452
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_primary_fixed_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v80

    .line 453
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_secondary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v82

    .line 454
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_secondary_fixed_dim:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v84

    .line 455
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_secondary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v86

    .line 457
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_secondary_fixed_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v88

    .line 458
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_tertiary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v90

    .line 459
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_tertiary_fixed_dim:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v92

    .line 460
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_tertiary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v94

    .line 462
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_tertiary_fixed_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v96

    const/16 v99, 0x0

    const/16 v100, 0x0

    const-wide/16 v46, 0x0

    const-wide/16 v48, 0x0

    const-wide/16 v50, 0x0

    const-wide/16 v52, 0x0

    const-wide/16 v58, 0x0

    const/high16 v98, 0x13c00000

    .line 408
    invoke-static/range {v2 .. v100}, Landroidx/compose/material3/ColorSchemeKt;->darkColorScheme-_VG5OTI$default(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJIILjava/lang/Object;)Landroidx/compose/material3/ColorScheme;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 504
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    throw v0
.end method

.method public static final dynamicLightColorScheme(Landroid/content/Context;)Landroidx/compose/material3/ColorScheme;
    .locals 2

    .line 193
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    .line 195
    invoke-static {p0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->dynamicLightColorScheme34(Landroid/content/Context;)Landroidx/compose/material3/ColorScheme;

    move-result-object p0

    return-object p0

    .line 199
    :cond_0
    invoke-static {p0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->dynamicTonalPalette(Landroid/content/Context;)Landroidx/compose/material3/TonalPalette;

    move-result-object p0

    .line 200
    invoke-static {p0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->dynamicLightColorScheme31(Landroidx/compose/material3/TonalPalette;)Landroidx/compose/material3/ColorScheme;

    move-result-object p0

    return-object p0
.end method

.method public static final dynamicLightColorScheme31(Landroidx/compose/material3/TonalPalette;)Landroidx/compose/material3/ColorScheme;
    .locals 100

    .line 246
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary40-0d7_KjU()J

    move-result-wide v1

    .line 247
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary100-0d7_KjU()J

    move-result-wide v3

    .line 248
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary90-0d7_KjU()J

    move-result-wide v5

    .line 249
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary10-0d7_KjU()J

    move-result-wide v7

    .line 250
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary80-0d7_KjU()J

    move-result-wide v9

    .line 251
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary40-0d7_KjU()J

    move-result-wide v11

    .line 252
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary100-0d7_KjU()J

    move-result-wide v13

    .line 253
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary90-0d7_KjU()J

    move-result-wide v15

    .line 254
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary10-0d7_KjU()J

    move-result-wide v17

    .line 255
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary40-0d7_KjU()J

    move-result-wide v19

    .line 256
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary100-0d7_KjU()J

    move-result-wide v21

    .line 257
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary90-0d7_KjU()J

    move-result-wide v23

    .line 258
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary10-0d7_KjU()J

    move-result-wide v25

    .line 259
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant98-0d7_KjU()J

    move-result-wide v27

    .line 260
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant10-0d7_KjU()J

    move-result-wide v29

    .line 261
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant98-0d7_KjU()J

    move-result-wide v31

    .line 262
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant10-0d7_KjU()J

    move-result-wide v33

    .line 263
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant90-0d7_KjU()J

    move-result-wide v35

    .line 264
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant30-0d7_KjU()J

    move-result-wide v37

    .line 265
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant20-0d7_KjU()J

    move-result-wide v41

    .line 266
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant95-0d7_KjU()J

    move-result-wide v43

    .line 267
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant50-0d7_KjU()J

    move-result-wide v53

    .line 268
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant80-0d7_KjU()J

    move-result-wide v55

    .line 269
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant0-0d7_KjU()J

    move-result-wide v57

    .line 270
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant98-0d7_KjU()J

    move-result-wide v59

    .line 271
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant87-0d7_KjU()J

    move-result-wide v71

    .line 272
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant94-0d7_KjU()J

    move-result-wide v61

    .line 273
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant92-0d7_KjU()J

    move-result-wide v63

    .line 274
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant90-0d7_KjU()J

    move-result-wide v65

    .line 275
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant96-0d7_KjU()J

    move-result-wide v67

    .line 276
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getNeutralVariant100-0d7_KjU()J

    move-result-wide v69

    .line 277
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary40-0d7_KjU()J

    move-result-wide v39

    .line 278
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary90-0d7_KjU()J

    move-result-wide v73

    .line 279
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary80-0d7_KjU()J

    move-result-wide v75

    .line 280
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary10-0d7_KjU()J

    move-result-wide v77

    .line 281
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getPrimary30-0d7_KjU()J

    move-result-wide v79

    .line 282
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary90-0d7_KjU()J

    move-result-wide v81

    .line 283
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary80-0d7_KjU()J

    move-result-wide v83

    .line 284
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary10-0d7_KjU()J

    move-result-wide v85

    .line 285
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getSecondary30-0d7_KjU()J

    move-result-wide v87

    .line 286
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary90-0d7_KjU()J

    move-result-wide v89

    .line 287
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary80-0d7_KjU()J

    move-result-wide v91

    .line 288
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary10-0d7_KjU()J

    move-result-wide v93

    .line 289
    invoke-virtual/range {p0 .. p0}, Landroidx/compose/material3/TonalPalette;->getTertiary30-0d7_KjU()J

    move-result-wide v95

    const/16 v98, 0x0

    const/16 v99, 0x0

    const-wide/16 v45, 0x0

    const-wide/16 v47, 0x0

    const-wide/16 v49, 0x0

    const-wide/16 v51, 0x0

    const/high16 v97, 0x3c00000

    .line 245
    invoke-static/range {v1 .. v99}, Landroidx/compose/material3/ColorSchemeKt;->lightColorScheme-_VG5OTI$default(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJIILjava/lang/Object;)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    return-object v0
.end method

.method public static final dynamicLightColorScheme34(Landroid/content/Context;)Landroidx/compose/material3/ColorScheme;
    .locals 101

    .line 294
    sget v0, Landroidx/compose/material3/R$style;->mc3_light_scheme:I

    sget-object v1, Landroidx/compose/material3/R$styleable;->mc3_scheme:[I

    .line 492
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    .line 493
    :cond_0
    invoke-virtual {v2, v0, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 297
    :try_start_0
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_primary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    .line 298
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_primary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v4

    .line 299
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_primary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v6

    .line 301
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_primary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v8

    .line 302
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_inverse_primary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v10

    .line 303
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_secondary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v12

    .line 304
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_secondary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v14

    .line 306
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_secondary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v16

    .line 308
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_secondary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v18

    .line 309
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_tertiary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v20

    .line 310
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_tertiary:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v22

    .line 311
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_tertiary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v24

    .line 313
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_tertiary_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v26

    .line 314
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_background:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v28

    .line 315
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_background:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v30

    .line 316
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v32

    .line 317
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_surface:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v34

    .line 318
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v36

    .line 319
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_surface_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v38

    .line 320
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_inverse_surface:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v42

    .line 321
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_inverse_on_surface:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v44

    .line 322
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_outline:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v54

    .line 323
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_outline_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v56

    .line 324
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_bright:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v60

    .line 325
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_dim:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v72

    .line 326
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v62

    .line 328
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container_high:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v64

    .line 330
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container_highest:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v66

    .line 332
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container_low:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v68

    .line 334
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_container_lowest:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v70

    .line 335
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_surface_tint:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v40

    .line 336
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_primary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v74

    .line 337
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_primary_fixed_dim:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v76

    .line 338
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_primary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v78

    .line 340
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_primary_fixed_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v80

    .line 341
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_secondary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v82

    .line 342
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_secondary_fixed_dim:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v84

    .line 343
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_secondary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v86

    .line 345
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_secondary_fixed_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v88

    .line 346
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_tertiary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v90

    .line 347
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_tertiary_fixed_dim:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v92

    .line 348
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_tertiary_fixed:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v94

    .line 350
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_scheme_mc3_on_tertiary_fixed_variant:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v96

    const/16 v99, 0x0

    const/16 v100, 0x0

    const-wide/16 v46, 0x0

    const-wide/16 v48, 0x0

    const-wide/16 v50, 0x0

    const-wide/16 v52, 0x0

    const-wide/16 v58, 0x0

    const/high16 v98, 0x13c00000

    .line 296
    invoke-static/range {v2 .. v100}, Landroidx/compose/material3/ColorSchemeKt;->lightColorScheme-_VG5OTI$default(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJIILjava/lang/Object;)Landroidx/compose/material3/ColorScheme;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 497
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    throw v0
.end method

.method public static final dynamicTonalPalette(Landroid/content/Context;)Landroidx/compose/material3/TonalPalette;
    .locals 191

    .line 36
    sget v0, Landroidx/compose/material3/R$style;->mc3_palette:I

    sget-object v1, Landroidx/compose/material3/R$styleable;->mc3_palette:[I

    .line 485
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    .line 486
    :cond_0
    invoke-virtual {v2, v0, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 40
    :try_start_0
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_100:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v99

    .line 41
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_99:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v101

    .line 42
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_95:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v103

    .line 43
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_90:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v105

    .line 44
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_80:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v107

    .line 45
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_70:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v109

    .line 46
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_60:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v111

    .line 47
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_50:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v113

    .line 48
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_40:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v115

    .line 49
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_30:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v117

    .line 50
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_20:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v119

    .line 51
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_10:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v121

    .line 52
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_primary_0:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v123

    .line 55
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_100:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v125

    .line 56
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_99:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v127

    .line 57
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_95:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v129

    .line 58
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_90:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v131

    .line 59
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_80:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v133

    .line 60
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_70:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v135

    .line 61
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_60:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v137

    .line 62
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_50:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v139

    .line 63
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_40:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v141

    .line 64
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_30:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v143

    .line 65
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_20:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v145

    .line 66
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_10:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v147

    .line 67
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_secondary_0:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v149

    .line 70
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_100:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v151

    .line 71
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_99:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v153

    .line 72
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_95:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v155

    .line 73
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_90:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v157

    .line 74
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_80:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v159

    .line 75
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_70:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v161

    .line 76
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_60:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v163

    .line 77
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_50:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v165

    .line 78
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_40:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v167

    .line 79
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_30:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v169

    .line 80
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_20:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v171

    .line 81
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_10:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v173

    .line 82
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_tertiary_0:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v175

    .line 85
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_100:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v3

    .line 86
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_99:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v5

    .line 88
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v7

    const/high16 v0, 0x42c40000    # 98.0f

    invoke-static {v7, v8, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v7

    .line 90
    sget v2, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    invoke-static {v1, v2}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v9

    const/high16 v2, 0x42c00000    # 96.0f

    invoke-static {v9, v10, v2}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v9

    .line 91
    sget v11, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_95:I

    invoke-static {v1, v11}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v11

    .line 93
    sget v13, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    invoke-static {v1, v13}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v13

    const/high16 v15, 0x42bc0000    # 94.0f

    invoke-static {v13, v14, v15}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v13

    .line 95
    sget v15, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    move-wide/from16 v16, v3

    invoke-static {v1, v15}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v15, 0x42b80000    # 92.0f

    invoke-static {v2, v3, v15}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 96
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_90:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v19

    .line 98
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    move-wide/from16 v21, v2

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v4, 0x42ae0000    # 87.0f

    invoke-static {v2, v3, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 99
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_80:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v24

    .line 100
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_70:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v26

    .line 101
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_60:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v28

    .line 102
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_50:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v30

    .line 103
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v32

    .line 104
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_30:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v34

    .line 106
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    move-wide/from16 v36, v2

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v2, v3, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 108
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    move-wide/from16 v39, v2

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v2, v3, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 109
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_20:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v42

    .line 111
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    move-wide/from16 v44, v2

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v4, 0x41880000    # 17.0f

    invoke-static {v2, v3, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 113
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    move-wide/from16 v47, v2

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v3, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 114
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_10:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v50

    .line 115
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    move-wide/from16 v52, v2

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v2, v3, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 116
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_40:I

    move-wide/from16 v55, v2

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v2, v3, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 117
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_0:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v58

    .line 121
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_100:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v60

    .line 122
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_99:I

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v62

    .line 125
    sget v4, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v64, v2

    invoke-static {v1, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    .line 126
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 129
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v66, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v4, 0x42c00000    # 96.0f

    .line 130
    invoke-static {v2, v3, v4}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 131
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_95:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v68

    .line 134
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v70, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v0, 0x42bc0000    # 94.0f

    .line 135
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 138
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v72, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    .line 139
    invoke-static {v2, v3, v15}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 140
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_90:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v74

    .line 143
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v76, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v0, 0x42ae0000    # 87.0f

    .line 144
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 145
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_80:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v78

    .line 146
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_70:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v80

    .line 147
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_60:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v82

    .line 148
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_50:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v84

    .line 149
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v86

    .line 150
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_30:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v88

    .line 153
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v90, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v0, 0x41c00000    # 24.0f

    .line 154
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 157
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v92, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v0, 0x41b00000    # 22.0f

    .line 158
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 159
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_20:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v94

    .line 162
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v96, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v0, 0x41880000    # 17.0f

    .line 163
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 166
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v177, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v0, 0x41400000    # 12.0f

    .line 167
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 168
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_10:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v179

    .line 171
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v181, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v0, 0x40c00000    # 6.0f

    .line 172
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 175
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_40:I

    move-wide/from16 v183, v2

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v2

    const/high16 v0, 0x40800000    # 4.0f

    .line 176
    invoke-static {v2, v3, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->setLuminance-DxMtmZc(JF)J

    move-result-wide v2

    .line 177
    sget v0, Landroidx/compose/material3/R$styleable;->mc3_palette_mc3_neutral_variant_0:I

    invoke-static {v1, v0}, Landroidx/compose/material3/DynamicTonalPaletteKt;->getColor(Landroid/content/res/TypedArray;I)J

    move-result-wide v185

    move-wide/from16 v187, v94

    move-wide/from16 v189, v96

    move-wide/from16 v95, v2

    move-wide/from16 v3, v16

    move-wide/from16 v17, v19

    move-wide/from16 v15, v21

    move-wide/from16 v21, v24

    move-wide/from16 v23, v26

    move-wide/from16 v25, v28

    move-wide/from16 v27, v30

    move-wide/from16 v29, v32

    move-wide/from16 v31, v34

    move-wide/from16 v19, v36

    move-wide/from16 v33, v39

    move-wide/from16 v37, v42

    move-wide/from16 v35, v44

    move-wide/from16 v39, v47

    move-wide/from16 v43, v50

    move-wide/from16 v41, v52

    move-wide/from16 v45, v55

    move-wide/from16 v49, v58

    move-wide/from16 v51, v60

    move-wide/from16 v53, v62

    move-wide/from16 v47, v64

    move-wide/from16 v55, v66

    move-wide/from16 v59, v68

    move-wide/from16 v57, v70

    move-wide/from16 v61, v72

    move-wide/from16 v65, v74

    move-wide/from16 v63, v76

    move-wide/from16 v69, v78

    move-wide/from16 v73, v82

    move-wide/from16 v75, v84

    move-wide/from16 v77, v86

    move-wide/from16 v85, v187

    move-wide/from16 v83, v189

    .line 38
    new-instance v2, Landroidx/compose/material3/TonalPalette;

    move-wide/from16 v71, v80

    move-wide/from16 v79, v88

    move-wide/from16 v87, v177

    const/16 v177, 0x0

    move-wide/from16 v67, v90

    move-wide/from16 v81, v92

    move-wide/from16 v91, v179

    move-wide/from16 v89, v181

    move-wide/from16 v93, v183

    move-wide/from16 v97, v185

    invoke-direct/range {v2 .. v177}, Landroidx/compose/material3/TonalPalette;-><init>(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJLkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 490
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v2

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    throw v0
.end method

.method private static final getColor(Landroid/content/res/TypedArray;I)J
    .locals 1

    const/4 v0, 0x0

    .line 482
    invoke-virtual {p0, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p0

    invoke-static {p0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide p0

    return-wide p0
.end method

.method private static final obtainStyledAttributesSafe(Landroid/content/Context;I[ILkotlin/jvm/functions/Function1;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "I[I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/content/res/TypedArray;",
            "+TR;>;)TR;"
        }
    .end annotation

    .line 472
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    .line 473
    :cond_0
    invoke-virtual {v0, p1, p2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 475
    :try_start_0
    invoke-interface {p3, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 477
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    throw p1
.end method

.method public static final setLuminance-DxMtmZc(JF)J
    .locals 7

    float-to-double v0, p2

    const-wide v2, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpg-double v2, v0, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    const-wide v5, 0x4058fffe5c91d14eL    # 99.9999

    cmpl-double v5, v0, v5

    if-gtz v5, :cond_1

    move v3, v4

    :cond_1
    or-int/2addr v2, v3

    if-eqz v2, :cond_2

    .line 234
    sget-object p0, Landroidx/compose/material3/internal/colorUtil/CamUtils;->INSTANCE:Landroidx/compose/material3/internal/colorUtil/CamUtils;

    invoke-virtual {p0, v0, v1}, Landroidx/compose/material3/internal/colorUtil/CamUtils;->argbFromLstar(D)I

    move-result p0

    invoke-static {p0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide p0

    return-wide p0

    .line 237
    :cond_2
    sget-object v0, Landroidx/compose/material3/internal/colorUtil/Cam;->Companion:Landroidx/compose/material3/internal/colorUtil/Cam$Companion;

    invoke-static {p0, p1}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result p0

    invoke-virtual {v0, p0}, Landroidx/compose/material3/internal/colorUtil/Cam$Companion;->fromInt(I)Landroidx/compose/material3/internal/colorUtil/Cam;

    move-result-object p0

    .line 238
    sget-object p1, Landroidx/compose/material3/internal/colorUtil/Cam;->Companion:Landroidx/compose/material3/internal/colorUtil/Cam$Companion;

    invoke-virtual {p0}, Landroidx/compose/material3/internal/colorUtil/Cam;->getHue()F

    move-result v0

    invoke-virtual {p0}, Landroidx/compose/material3/internal/colorUtil/Cam;->getChroma()F

    move-result p0

    invoke-virtual {p1, v0, p0, p2}, Landroidx/compose/material3/internal/colorUtil/Cam$Companion;->getInt(FFF)I

    move-result p0

    .line 240
    invoke-static {p0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide p0

    return-wide p0
.end method
