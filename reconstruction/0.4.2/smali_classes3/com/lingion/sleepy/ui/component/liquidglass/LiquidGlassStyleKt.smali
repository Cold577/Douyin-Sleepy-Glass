.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassStyleKt;
.super Ljava/lang/Object;
.source "LiquidGlassStyle.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0003\u001a\u0019\u0010\u0000\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "shiftTone",
        "Landroidx/compose/ui/graphics/Color;",
        "delta",
        "",
        "shiftTone-DxMtmZc",
        "(JD)J",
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


# direct methods
.method public static final shiftTone-DxMtmZc(JD)J
    .locals 10

    .line 694
    invoke-static {p0, p1}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result p0

    invoke-static {p0}, Lmaterial/Hct;->fromInt(I)Lmaterial/Hct;

    move-result-object p0

    .line 695
    invoke-virtual {p0}, Lmaterial/Hct;->getHue()D

    move-result-wide v0

    invoke-virtual {p0}, Lmaterial/Hct;->getChroma()D

    move-result-wide v2

    invoke-virtual {p0}, Lmaterial/Hct;->getTone()D

    move-result-wide p0

    add-double v4, p0, p2

    const-wide/16 v6, 0x0

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    invoke-static/range {v4 .. v9}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v4

    invoke-static/range {v0 .. v5}, Lmaterial/Hct;->from(DDD)Lmaterial/Hct;

    move-result-object p0

    .line 696
    invoke-virtual {p0}, Lmaterial/Hct;->toInt()I

    move-result p0

    invoke-static {p0}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide p0

    return-wide p0
.end method
