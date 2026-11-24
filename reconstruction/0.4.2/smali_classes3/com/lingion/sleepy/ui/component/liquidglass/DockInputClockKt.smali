.class public final Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClockKt;
.super Ljava/lang/Object;
.source "DockInputClock.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\"\u001d\u0010\u0000\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "LocalDockInputTimeNanos",
        "Landroidx/compose/runtime/ProvidableCompositionLocal;",
        "Lkotlin/Function0;",
        "",
        "getLocalDockInputTimeNanos",
        "()Landroidx/compose/runtime/ProvidableCompositionLocal;",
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


# static fields
.field private static final LocalDockInputTimeNanos:Landroidx/compose/runtime/ProvidableCompositionLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/ProvidableCompositionLocal<",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClockKt$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClockKt$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Landroidx/compose/runtime/CompositionLocalKt;->staticCompositionLocalOf(Lkotlin/jvm/functions/Function0;)Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClockKt;->LocalDockInputTimeNanos:Landroidx/compose/runtime/ProvidableCompositionLocal;

    return-void
.end method

.method static final LocalDockInputTimeNanos$lambda$0()Lkotlin/jvm/functions/Function0;
    .locals 1

    .line 9
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClockKt$LocalDockInputTimeNanos$1$1;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClockKt$LocalDockInputTimeNanos$1$1;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public static final getLocalDockInputTimeNanos()Landroidx/compose/runtime/ProvidableCompositionLocal;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/runtime/ProvidableCompositionLocal<",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    .line 9
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/DockInputClockKt;->LocalDockInputTimeNanos:Landroidx/compose/runtime/ProvidableCompositionLocal;

    return-object v0
.end method
