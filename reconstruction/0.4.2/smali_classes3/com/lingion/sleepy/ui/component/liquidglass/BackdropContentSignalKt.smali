.class public final Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt;
.super Ljava/lang/Object;
.source "BackdropContentSignal.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u0000\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u0012\u0010\u0004\u001a\u00020\u0005*\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003\u00a8\u0006\u0006"
    }
    d2 = {
        "withContentSignal",
        "Lcom/kyant/backdrop/Backdrop;",
        "signal",
        "Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;",
        "notifyBackdropDraw",
        "Landroidx/compose/ui/Modifier;",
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
.method public static final notifyBackdropDraw(Landroidx/compose/ui/Modifier;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)Landroidx/compose/ui/Modifier;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "signal"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;

    invoke-direct {v0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropDrawSignalElement;-><init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V

    check-cast v0, Landroidx/compose/ui/Modifier;

    invoke-interface {p0, v0}, Landroidx/compose/ui/Modifier;->then(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object p0

    return-object p0
.end method

.method public static final withContentSignal(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)Lcom/kyant/backdrop/Backdrop;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "signal"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1;

    invoke-direct {v0, p0, p1}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignalKt$withContentSignal$1;-><init>(Lcom/kyant/backdrop/Backdrop;Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V

    check-cast v0, Lcom/kyant/backdrop/Backdrop;

    return-object v0
.end method
