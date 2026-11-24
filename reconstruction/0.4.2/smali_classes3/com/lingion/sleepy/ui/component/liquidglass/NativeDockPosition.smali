.class public final Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;
.super Ljava/lang/Object;
.source "GlassDockMotion.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00ca\u0001\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;",
        "",
        "<init>",
        "()V",
        "FOLLOW_STIFFNESS",
        "",
        "FOLLOW_DAMPING_RATIO",
        "FollowSpring",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;",
        "getFollowSpring",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;",
        "SleepyDYYT:runtime",
        "Landroidx/compose/runtime/internal/StabilityInferred;",
        "parameters"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x0

.field public static final FOLLOW_DAMPING_RATIO:D = 0.78158

.field public static final FOLLOW_STIFFNESS:D = 325.36

.field private static final FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field public static final INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;-><init>()V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;

    .line 14
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide v4, 0x407455c28f5c28f6L    # 325.36

    const-wide v6, 0x3fe902b40f66a551L    # 0.78158

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;->FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getFollowSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 14
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/NativeDockPosition;->FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method
