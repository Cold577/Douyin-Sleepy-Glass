.class public final Lio/github/cold577/sleepydouyin/HostGlassStyleKt;
.super Ljava/lang/Object;
.source "HostGlassStyle.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u001a\u0018\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0000\u00a8\u0006\u0006"
    }
    d2 = {
        "hostGlassStyle",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;",
        "colors",
        "Landroidx/compose/material3/ColorScheme;",
        "dark",
        "",
        "douyin-module"
    }
    k = 0x2
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final hostGlassStyle(Landroidx/compose/material3/ColorScheme;Z)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;
    .locals 59

    move-object/from16 v0, p0

    move/from16 v1, p1

    const-string v2, "colors"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    sget-object v2, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle$Companion;

    invoke-virtual {v2, v0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle$Companion;->pill(Landroidx/compose/material3/ColorScheme;Z)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    move-result-object v3

    if-eqz v1, :cond_0

    .line 10
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v4

    const v0, 0x3d851eb8    # 0.065f

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroidx/compose/material3/ColorScheme;->getSurface-0d7_KjU()J

    move-result-wide v4

    const v0, 0x3e3851ec    # 0.18f

    :goto_0
    move v8, v0

    move-wide v6, v4

    const/16 v12, 0xe

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v6 .. v13}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v4

    const-wide v6, 0x3fb999999999999aL    # 0.1

    if-eqz v1, :cond_1

    const-wide v0, 0x3fd70a3d70a3d70aL    # 0.36

    const-wide v8, 0x3fbeb851eb851eb8L    # 0.12

    const-wide v10, 0x3fa47ae147ae147bL    # 0.04

    move-wide/from16 v39, v6

    move-wide/from16 v32, v10

    goto :goto_1

    :cond_1
    const-wide v0, 0x3fd3333333333333L    # 0.3

    const-wide v8, 0x3fc47ae147ae147bL    # 0.16

    const-wide v10, 0x3fcd70a3d70a3d71L    # 0.23

    move-wide/from16 v32, v6

    move-wide/from16 v39, v8

    move-wide v8, v10

    :goto_1
    move-wide/from16 v22, v0

    .line 16
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v41

    const/high16 v57, 0x1ff10000

    const/16 v58, 0x0

    const-wide/16 v6, 0x0

    const-wide/high16 v8, 0x3ff4000000000000L    # 1.25

    const-wide v10, 0x3fcc28f5c28f5c29L    # 0.22

    const-wide/high16 v12, 0x4020000000000000L    # 8.0

    const-wide/high16 v14, 0x4051000000000000L    # 68.0

    const-wide/high16 v16, 0x4032000000000000L    # 18.0

    const-wide v18, 0x3ff147ae147ae148L    # 1.08

    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    const-wide v24, 0x3ffccccccccccccdL    # 1.8

    const-wide v26, 0x3fbeb851eb851eb8L    # 0.12

    const-wide/high16 v28, 0x3fd0000000000000L    # 0.25

    const-wide v30, 0x3fc1eb851eb851ecL    # 0.14

    const-wide/16 v34, 0x0

    const/16 v36, 0x0

    const-wide v37, 0x3fdccccccccccccdL    # 0.45

    const-wide/16 v42, 0x0

    const-wide/16 v44, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const-wide/16 v48, 0x0

    const-wide/16 v50, 0x0

    const-wide/16 v52, 0x0

    const/16 v54, 0x0

    const-wide/16 v55, 0x0

    .line 9
    invoke-static/range {v3 .. v58}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;->copy-uCgthB0$default(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;JDDDDDDDDDDDDDDDLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassDispersionProfile;DDLjava/lang/Double;DDLcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRefractionShoulder;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassFrostBand;DDDLcom/lingion/sleepy/ui/component/liquidglass/DockToneResponse;DILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyle;

    move-result-object v0

    return-object v0
.end method
