.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim$Companion;
.super Ljava/lang/Object;
.source "LiquidGlassStyle.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u0004\u001a\u00020\u0005J\u000e\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0008J\u000e\u0010\t\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0008\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim$Companion;",
        "",
        "<init>",
        "()V",
        "sheet",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;",
        "alert",
        "dark",
        "",
        "menu",
        "SleepyDYYT:runtime"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 651
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final alert(Z)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;
    .locals 16

    if-eqz p1, :cond_0

    .line 658
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;

    const/16 v13, 0x70

    const/4 v14, 0x0

    const-wide/high16 v1, 0x3fe8000000000000L    # 0.75

    const-wide v3, 0x3fb999999999999aL    # 0.1

    const-wide v5, 0x3f9eb851eb851eb8L    # 0.03

    const-wide v7, 0x3fcc28f5c28f5c29L    # 0.22

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v0 .. v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;-><init>(DDDDDZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    .line 660
    :cond_0
    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;

    const/16 v14, 0x70

    const/4 v15, 0x0

    const-wide v2, 0x3fd6666666666666L    # 0.35

    const-wide v4, 0x3fcc28f5c28f5c29L    # 0.22

    const-wide v6, 0x3fbeb851eb851eb8L    # 0.12

    const-wide v8, 0x3fc47ae147ae147bL    # 0.16

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v1 .. v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;-><init>(DDDDDZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public final menu(Z)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;
    .locals 16

    if-eqz p1, :cond_0

    .line 665
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;

    const/16 v13, 0x70

    const/4 v14, 0x0

    const-wide v1, 0x3fd147ae147ae148L    # 0.27

    const-wide v3, 0x3fb999999999999aL    # 0.1

    const-wide v5, 0x3f947ae147ae147bL    # 0.02

    const-wide v7, 0x3fcc28f5c28f5c29L    # 0.22

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v0 .. v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;-><init>(DDDDDZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    .line 667
    :cond_0
    new-instance v1, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;

    const/16 v14, 0x70

    const/4 v15, 0x0

    const-wide/high16 v2, 0x3fd0000000000000L    # 0.25

    const-wide v4, 0x3fc3333333333333L    # 0.15

    const-wide v6, 0x3fb70a3d70a3d70aL    # 0.09

    const-wide v8, 0x3fc47ae147ae147bL    # 0.16

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v1 .. v15}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;-><init>(DDDDDZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public final sheet()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;
    .locals 15

    .line 654
    new-instance v0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;

    const/16 v13, 0x60

    const/4 v14, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const-wide v7, 0x3fceb851eb851eb8L    # 0.24

    const-wide v9, 0x3fb999999999999aL    # 0.1

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v0 .. v14}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassRim;-><init>(DDDDDZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
