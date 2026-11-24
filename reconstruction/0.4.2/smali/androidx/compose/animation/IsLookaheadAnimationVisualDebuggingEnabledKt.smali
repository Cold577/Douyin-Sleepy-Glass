.class public final Landroidx/compose/animation/IsLookaheadAnimationVisualDebuggingEnabledKt;
.super Ljava/lang/Object;
.source "IsLookaheadAnimationVisualDebuggingEnabled.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\"\u0015\u0010\u0000\u001a\u00020\u00018\u00c0\u0002X\u0080\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0000\u0010\u0002\"\u0014\u0010\u0003\u001a\u00020\u0001X\u0080D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0003\u0010\u0002\"\u0014\u0010\u0004\u001a\u00020\u0001X\u0080D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0002\u00a8\u0006\u0005"
    }
    d2 = {
        "isLookaheadAnimationVisualDebuggingEnabled",
        "",
        "()Z",
        "isLookaheadAnimationVisualDebuggingEnabledDefault",
        "isLookaheadAnimationVisualDebuggingForceEnabled",
        "animation"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final isLookaheadAnimationVisualDebuggingEnabledDefault:Z = true

.field private static final isLookaheadAnimationVisualDebuggingForceEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static final isLookaheadAnimationVisualDebuggingEnabled()Z
    .locals 1

    .line 30
    invoke-static {}, Landroidx/compose/animation/IsLookaheadAnimationVisualDebuggingEnabledKt;->isLookaheadAnimationVisualDebuggingEnabledDefault()Z

    move-result v0

    if-nez v0, :cond_0

    .line 31
    invoke-static {}, Landroidx/compose/animation/IsLookaheadAnimationVisualDebuggingEnabledKt;->isLookaheadAnimationVisualDebuggingForceEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static final isLookaheadAnimationVisualDebuggingEnabledDefault()Z
    .locals 1

    .line 33
    sget-boolean v0, Landroidx/compose/animation/IsLookaheadAnimationVisualDebuggingEnabledKt;->isLookaheadAnimationVisualDebuggingEnabledDefault:Z

    return v0
.end method

.method public static final isLookaheadAnimationVisualDebuggingForceEnabled()Z
    .locals 1

    .line 35
    sget-boolean v0, Landroidx/compose/animation/IsLookaheadAnimationVisualDebuggingEnabledKt;->isLookaheadAnimationVisualDebuggingForceEnabled:Z

    return v0
.end method
