.class public final Landroidx/compose/material3/ComponentStyles_androidKt;
.super Ljava/lang/Object;
.source "ComponentStyles.android.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComponentStyles.android.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ComponentStyles.android.kt\nandroidx/compose/material3/ComponentStyles_androidKt\n+ 2 CompositionLocal.kt\nandroidx/compose/runtime/CompositionLocal\n*L\n1#1,37:1\n75#2:38\n*S KotlinDebug\n*F\n+ 1 ComponentStyles.android.kt\nandroidx/compose/material3/ComponentStyles_androidKt\n*L\n27#1:38\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\u001a\r\u0010\u0000\u001a\u00020\u0001H\u0001\u00a2\u0006\u0002\u0010\u0002\u001a\u000c\u0010\u0003\u001a\u00020\u0004*\u00020\u0005H\u0003\u00a8\u0006\u0006"
    }
    d2 = {
        "mediaQueryInfo",
        "Landroidx/compose/material3/MediaQueryInfo;",
        "(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/MediaQueryInfo;",
        "isLaptop",
        "",
        "Landroid/content/pm/PackageManager;",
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
.method private static final isLaptop(Landroid/content/pm/PackageManager;)Z
    .locals 1

    .line 36
    const-string v0, "android.hardware.type.pc"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final mediaQueryInfo(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/MediaQueryInfo;
    .locals 4

    const-string v0, "C(mediaQueryInfo)26@955L7:ComponentStyles.android.kt#uh7d8r"

    const v1, 0x5c6aefc1

    .line 26
    invoke-static {p0, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const-string v2, "androidx.compose.material3.mediaQueryInfo (ComponentStyles.android.kt:25)"

    invoke-static {v1, p1, v0, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 27
    :cond_0
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p1

    check-cast p1, Landroidx/compose/runtime/CompositionLocal;

    const v0, 0x789c5f52

    const-string v1, "CC(<get-current>):CompositionLocal.kt#9igjgp"

    .line 38
    invoke-static {p0, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p0, p1}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    check-cast p1, Landroid/content/Context;

    .line 27
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 28
    new-instance v0, Landroidx/compose/material3/MediaQueryInfo;

    .line 29
    invoke-static {p1}, Landroidx/compose/material3/ComponentStyles_androidKt;->isLaptop(Landroid/content/pm/PackageManager;)Z

    move-result v1

    .line 30
    const-string v2, "android.software.leanback"

    invoke-virtual {p1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    .line 31
    const-string v3, "android.hardware.type.automotive"

    invoke-virtual {p1, v3}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    .line 28
    invoke-direct {v0, v1, v2, p1}, Landroidx/compose/material3/MediaQueryInfo;-><init>(ZZZ)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 26
    :cond_1
    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object v0
.end method
