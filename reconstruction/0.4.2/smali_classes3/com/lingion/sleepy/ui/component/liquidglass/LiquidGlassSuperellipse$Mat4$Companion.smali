.class public final Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;
.super Ljava/lang/Object;
.source "LiquidGlassSuperellipse.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u0016\u0010\u0008\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u0007R\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;",
        "",
        "<init>",
        "()V",
        "makeTranslation",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;",
        "t",
        "Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;",
        "makeTranslateScale",
        "s",
        "kFlip",
        "getKFlip",
        "()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;",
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

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getKFlip()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;
    .locals 0

    .line 355
    invoke-static {}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;->access$getKFlip$cp()Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    move-result-object p0

    return-object p0
.end method

.method public final makeTranslateScale(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;
    .locals 4

    const-string p0, "s"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p0, "t"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 345
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    .line 347
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v0

    .line 348
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p1

    .line 350
    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v1

    invoke-virtual {p2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p2

    const/16 v2, 0x10

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    const/4 v3, 0x0

    aput v3, v2, v0

    const/4 v0, 0x2

    aput v3, v2, v0

    const/4 v0, 0x3

    aput v3, v2, v0

    const/4 v0, 0x4

    aput v3, v2, v0

    const/4 v0, 0x5

    aput p1, v2, v0

    const/4 p1, 0x6

    aput v3, v2, p1

    const/4 p1, 0x7

    aput v3, v2, p1

    const/16 p1, 0x8

    aput v3, v2, p1

    const/16 p1, 0x9

    aput v3, v2, p1

    const/16 p1, 0xa

    const/high16 v0, 0x3f800000    # 1.0f

    aput v0, v2, p1

    const/16 p1, 0xb

    aput v3, v2, p1

    const/16 p1, 0xc

    aput v1, v2, p1

    const/16 p1, 0xd

    aput p2, v2, p1

    const/16 p1, 0xe

    aput v3, v2, p1

    const/16 p1, 0xf

    aput v0, v2, p1

    .line 345
    invoke-direct {p0, v2}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;-><init>([F)V

    return-object p0
.end method

.method public final makeTranslation(Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;)Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;
    .locals 5

    const-string/jumbo p0, "t"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 336
    new-instance p0, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;

    .line 341
    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Vec;->getY()F

    move-result p1

    const/16 v1, 0x10

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v1, v2

    const/4 v2, 0x1

    const/4 v4, 0x0

    aput v4, v1, v2

    const/4 v2, 0x2

    aput v4, v1, v2

    const/4 v2, 0x3

    aput v4, v1, v2

    const/4 v2, 0x4

    aput v4, v1, v2

    const/4 v2, 0x5

    aput v3, v1, v2

    const/4 v2, 0x6

    aput v4, v1, v2

    const/4 v2, 0x7

    aput v4, v1, v2

    const/16 v2, 0x8

    aput v4, v1, v2

    const/16 v2, 0x9

    aput v4, v1, v2

    const/16 v2, 0xa

    aput v3, v1, v2

    const/16 v2, 0xb

    aput v4, v1, v2

    const/16 v2, 0xc

    aput v0, v1, v2

    const/16 v0, 0xd

    aput p1, v1, v0

    const/16 p1, 0xe

    aput v4, v1, p1

    const/16 p1, 0xf

    aput v3, v1, p1

    .line 336
    invoke-direct {p0, v1}, Lcom/lingion/sleepy/ui/component/liquidglass/LiquidGlassSuperellipse$Mat4;-><init>([F)V

    return-object p0
.end method
