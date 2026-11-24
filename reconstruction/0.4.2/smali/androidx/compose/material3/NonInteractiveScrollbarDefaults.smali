.class public final Landroidx/compose/material3/NonInteractiveScrollbarDefaults;
.super Ljava/lang/Object;
.source "Scrollbar.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nScrollbar.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Scrollbar.kt\nandroidx/compose/material3/NonInteractiveScrollbarDefaults\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,585:1\n118#2:586\n118#2:587\n118#2:588\n118#2:589\n*S KotlinDebug\n*F\n+ 1 Scrollbar.kt\nandroidx/compose/material3/NonInteractiveScrollbarDefaults\n*L\n135#1:586\n138#1:587\n144#1:588\n147#1:589\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\u0008\u001a\u00020\tX\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0014\u0010\u000c\u001a\u00020\tX\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u000e\u001a\u00020\u000f8G\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011R\u0013\u0010\u0012\u001a\u00020\u0013\u00a2\u0006\n\n\u0002\u0010\u0015\u001a\u0004\u0008\u0014\u0010\u0007R\u0013\u0010\u0016\u001a\u00020\u0013\u00a2\u0006\n\n\u0002\u0010\u0015\u001a\u0004\u0008\u0017\u0010\u0007R\u0014\u0010\u0018\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0007R\u0013\u0010\u001a\u001a\u00020\u0013\u00a2\u0006\n\n\u0002\u0010\u0015\u001a\u0004\u0008\u001b\u0010\u0007R\u0013\u0010\u001c\u001a\u00020\u0013\u00a2\u0006\n\n\u0002\u0010\u0015\u001a\u0004\u0008\u001d\u0010\u0007\u00a8\u0006\u001e"
    }
    d2 = {
        "Landroidx/compose/material3/NonInteractiveScrollbarDefaults;",
        "",
        "<init>",
        "()V",
        "ThumbOpacity",
        "",
        "getThumbOpacity",
        "()F",
        "ThumbFadeDurationMillis",
        "",
        "getThumbFadeDurationMillis",
        "()I",
        "ThumbFadeDelayMillis",
        "getThumbFadeDelayMillis",
        "thumbColor",
        "Landroidx/compose/ui/graphics/Color;",
        "getThumbColor",
        "(Landroidx/compose/runtime/Composer;I)J",
        "Thickness",
        "Landroidx/compose/ui/unit/Dp;",
        "getThickness-D9Ej5fM",
        "F",
        "ThumbMinLength",
        "getThumbMinLength-D9Ej5fM",
        "ThumbMaxLengthFraction",
        "getThumbMaxLengthFraction",
        "MainAxisTrackInset",
        "getMainAxisTrackInset-D9Ej5fM",
        "CrossAxisTrackInset",
        "getCrossAxisTrackInset-D9Ej5fM",
        "androidx.compose.material3:material3"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field private static final CrossAxisTrackInset:F

.field public static final INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

.field private static final MainAxisTrackInset:F

.field private static final Thickness:F

.field private static final ThumbFadeDelayMillis:I

.field private static final ThumbFadeDurationMillis:I

.field private static final ThumbMaxLengthFraction:F

.field private static final ThumbMinLength:F

.field private static final ThumbOpacity:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    invoke-direct {v0}, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;-><init>()V

    sput-object v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->INSTANCE:Landroidx/compose/material3/NonInteractiveScrollbarDefaults;

    const v0, 0x3f333333    # 0.7f

    .line 122
    sput v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbOpacity:F

    const/16 v0, 0xfa

    .line 125
    sput v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbFadeDurationMillis:I

    const/16 v0, 0x190

    .line 128
    sput v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbFadeDelayMillis:I

    const/high16 v0, 0x40800000    # 4.0f

    .line 586
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 135
    sput v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->Thickness:F

    const/high16 v0, 0x41c00000    # 24.0f

    .line 587
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 138
    sput v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbMinLength:F

    const v0, 0x3f666666    # 0.9f

    .line 141
    sput v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbMaxLengthFraction:F

    const/high16 v0, 0x40000000    # 2.0f

    .line 588
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 144
    sput v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->MainAxisTrackInset:F

    const/4 v0, 0x0

    .line 589
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 147
    sput v0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->CrossAxisTrackInset:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getCrossAxisTrackInset-D9Ej5fM()F
    .locals 0

    .line 147
    sget p0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->CrossAxisTrackInset:F

    return p0
.end method

.method public final getMainAxisTrackInset-D9Ej5fM()F
    .locals 0

    .line 144
    sget p0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->MainAxisTrackInset:F

    return p0
.end method

.method public final getThickness-D9Ej5fM()F
    .locals 0

    .line 135
    sget p0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->Thickness:F

    return p0
.end method

.method public final getThumbColor(Landroidx/compose/runtime/Composer;I)J
    .locals 8

    const-string p0, "C(<get-thumbColor>)131@6401L11:Scrollbar.kt#uh7d8r"

    const v0, -0x5096d97a

    .line 132
    invoke-static {p1, v0, p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    const-string v1, "androidx.compose.material3.NonInteractiveScrollbarDefaults.<get-thumbColor> (Scrollbar.kt:131)"

    invoke-static {v0, p2, p0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    sget-object p0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    const/4 p2, 0x6

    invoke-virtual {p0, p1, p2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/compose/material3/ColorScheme;->getOutline-0d7_KjU()J

    move-result-wide v0

    sget v2, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbOpacity:F

    const/16 v6, 0xe

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_1
    invoke-static {p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-wide v0
.end method

.method public final getThumbFadeDelayMillis()I
    .locals 0

    .line 128
    sget p0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbFadeDelayMillis:I

    return p0
.end method

.method public final getThumbFadeDurationMillis()I
    .locals 0

    .line 125
    sget p0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbFadeDurationMillis:I

    return p0
.end method

.method public final getThumbMaxLengthFraction()F
    .locals 0

    .line 141
    sget p0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbMaxLengthFraction:F

    return p0
.end method

.method public final getThumbMinLength-D9Ej5fM()F
    .locals 0

    .line 138
    sget p0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbMinLength:F

    return p0
.end method

.method public final getThumbOpacity()F
    .locals 0

    .line 122
    sget p0, Landroidx/compose/material3/NonInteractiveScrollbarDefaults;->ThumbOpacity:F

    return p0
.end method
