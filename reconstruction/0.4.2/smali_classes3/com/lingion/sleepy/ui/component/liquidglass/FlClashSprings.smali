.class public final Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;
.super Ljava/lang/Object;
.source "LiquidGlassPhysics.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0017\n\u0002\u0018\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007R\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007R\u0011\u0010\u000c\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0007R\u0011\u0010\u000e\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0007R\u0011\u0010\u0010\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0007R\u0011\u0010\u0012\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0007R\u0011\u0010\u0014\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0007R\u0011\u0010\u0016\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0007R\u0011\u0010\u0018\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0007R\u0011\u0010\u001a\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0007\u00ca\u0001\u000c\u0008\u001d\u0012\u0008\u0008\u001e\u0012\u0004\u0008\u0003\u0010\u0002\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;",
        "",
        "<init>",
        "()V",
        "TrackSpring",
        "Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;",
        "getTrackSpring",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;",
        "PressSpring",
        "getPressSpring",
        "FollowSpring",
        "getFollowSpring",
        "LiftSpring",
        "getLiftSpring",
        "TravelSpring",
        "getTravelSpring",
        "JellySpring",
        "getJellySpring",
        "SettleSpring",
        "getSettleSpring",
        "HoverSpring",
        "getHoverSpring",
        "FadeSpring",
        "getFadeSpring",
        "GlowInSpring",
        "getGlowInSpring",
        "GlowOutSpring",
        "getGlowOutSpring",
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
.field public static final $stable:I

.field private static final FadeSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final GlowInSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final GlowOutSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final HoverSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field public static final INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

.field private static final JellySpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final LiftSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final PressSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final SettleSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final TrackSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

.field private static final TravelSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    invoke-direct {v0}, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;-><init>()V

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->INSTANCE:Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;

    .line 306
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-wide/16 v2, 0x78

    const-wide/16 v4, 0x0

    invoke-static/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce$default(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;JDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->TrackSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 311
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide v4, 0x4073700000000000L    # 311.0

    const-wide v6, 0x3fe2f9db22d0e560L    # 0.593

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->PressSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 318
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide/high16 v4, 0x4090000000000000L    # 1024.0

    const-wide v6, 0x3feccccccccccccdL    # 0.9

    invoke-virtual/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 325
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-wide/16 v2, 0xfa

    const-wide/16 v4, 0x0

    invoke-static/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce$default(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;JDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->LiftSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 330
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide/16 v1, 0x190

    const-wide v3, 0x3fc3333333333333L    # 0.15

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce(JD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->TravelSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 336
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    const-wide v6, 0x3fd999999999999aL    # 0.4

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDampingRatio(DDD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->JellySpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 343
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide/16 v1, 0x1f4

    const-wide v3, 0x3fd47ae147ae147bL    # 0.32

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce(JD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->SettleSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 349
    sget-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide/16 v1, 0x104

    const-wide v3, 0x3fc70a3d70a3d70aL    # 0.18

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce(JD)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->HoverSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 355
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-wide/16 v2, 0xc8

    const-wide/16 v4, 0x0

    invoke-static/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce$default(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;JDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->FadeSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 360
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide/16 v2, 0x64

    invoke-static/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce$default(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;JDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->GlowInSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    .line 365
    sget-object v1, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;->Companion:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;

    const-wide/16 v2, 0x1f4

    invoke-static/range {v1 .. v7}, Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;->withDurationAndBounce$default(Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription$Companion;JDILjava/lang/Object;)Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    move-result-object v0

    sput-object v0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->GlowOutSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 304
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getFadeSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 355
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->FadeSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getFollowSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 318
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->FollowSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getGlowInSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 360
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->GlowInSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getGlowOutSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 365
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->GlowOutSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getHoverSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 349
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->HoverSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getJellySpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 336
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->JellySpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getLiftSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 325
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->LiftSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getPressSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 311
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->PressSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getSettleSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 343
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->SettleSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getTrackSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 306
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->TrackSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method

.method public final getTravelSpring()Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;
    .locals 0

    .line 330
    sget-object p0, Lcom/lingion/sleepy/ui/component/liquidglass/FlClashSprings;->TravelSpring:Lcom/lingion/sleepy/ui/component/liquidglass/SpringDescription;

    return-object p0
.end method
