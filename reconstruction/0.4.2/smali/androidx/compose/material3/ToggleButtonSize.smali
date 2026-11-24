.class public final Landroidx/compose/material3/ToggleButtonSize;
.super Ljava/lang/Object;
.source "ToggleButton.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/ToggleButtonSize$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nToggleButton.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ToggleButton.kt\nandroidx/compose/material3/ToggleButtonSize\n+ 2 ButtonSmallTokens.kt\nandroidx/compose/material3/tokens/ButtonSmallTokens\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,1752:1\n25#2:1753\n123#3:1754\n*S KotlinDebug\n*F\n+ 1 ToggleButton.kt\nandroidx/compose/material3/ToggleButtonSize\n*L\n498#1:1753\n498#1:1754\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0087@\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010B\u0011\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0014\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u000c\u001a\u00020\rH\u00d6\u0081\u0004J\n\u0010\u000e\u001a\u00020\u000fH\u00d6\u0081\u0004R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0006\u0010\u0007\u0088\u0001\u0002\u00a8\u0006\u0011"
    }
    d2 = {
        "Landroidx/compose/material3/ToggleButtonSize;",
        "",
        "height",
        "Landroidx/compose/ui/unit/Dp;",
        "constructor-impl",
        "(F)F",
        "getHeight-D9Ej5fM",
        "()F",
        "F",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "Companion",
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

.annotation runtime Lkotlin/jvm/JvmInline;
.end annotation


# static fields
.field public static final Companion:Landroidx/compose/material3/ToggleButtonSize$Companion;

.field private static final ExtraLarge:F

.field private static final ExtraSmall:F

.field private static final Large:F

.field private static final Medium:F

.field private static final Small:F


# instance fields
.field private final height:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/compose/material3/ToggleButtonSize$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/ToggleButtonSize$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/ToggleButtonSize;->Companion:Landroidx/compose/material3/ToggleButtonSize$Companion;

    .line 495
    sget-object v0, Landroidx/compose/material3/ButtonDefaults;->INSTANCE:Landroidx/compose/material3/ButtonDefaults;

    invoke-virtual {v0}, Landroidx/compose/material3/ButtonDefaults;->getExtraSmallContainerHeight-D9Ej5fM()F

    move-result v0

    invoke-static {v0}, Landroidx/compose/material3/ToggleButtonSize;->constructor-impl(F)F

    move-result v0

    sput v0, Landroidx/compose/material3/ToggleButtonSize;->ExtraSmall:F

    .line 498
    sget-object v0, Landroidx/compose/material3/tokens/ButtonSmallTokens;->INSTANCE:Landroidx/compose/material3/tokens/ButtonSmallTokens;

    const/high16 v0, 0x42200000    # 40.0f

    .line 1754
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 498
    invoke-static {v0}, Landroidx/compose/material3/ToggleButtonSize;->constructor-impl(F)F

    move-result v0

    sput v0, Landroidx/compose/material3/ToggleButtonSize;->Small:F

    .line 501
    sget-object v0, Landroidx/compose/material3/ButtonDefaults;->INSTANCE:Landroidx/compose/material3/ButtonDefaults;

    invoke-virtual {v0}, Landroidx/compose/material3/ButtonDefaults;->getMediumContainerHeight-D9Ej5fM()F

    move-result v0

    invoke-static {v0}, Landroidx/compose/material3/ToggleButtonSize;->constructor-impl(F)F

    move-result v0

    sput v0, Landroidx/compose/material3/ToggleButtonSize;->Medium:F

    .line 504
    sget-object v0, Landroidx/compose/material3/ButtonDefaults;->INSTANCE:Landroidx/compose/material3/ButtonDefaults;

    invoke-virtual {v0}, Landroidx/compose/material3/ButtonDefaults;->getLargeContainerHeight-D9Ej5fM()F

    move-result v0

    invoke-static {v0}, Landroidx/compose/material3/ToggleButtonSize;->constructor-impl(F)F

    move-result v0

    sput v0, Landroidx/compose/material3/ToggleButtonSize;->Large:F

    .line 508
    sget-object v0, Landroidx/compose/material3/ButtonDefaults;->INSTANCE:Landroidx/compose/material3/ButtonDefaults;

    invoke-virtual {v0}, Landroidx/compose/material3/ButtonDefaults;->getExtraLargeContainerHeight-D9Ej5fM()F

    move-result v0

    invoke-static {v0}, Landroidx/compose/material3/ToggleButtonSize;->constructor-impl(F)F

    move-result v0

    sput v0, Landroidx/compose/material3/ToggleButtonSize;->ExtraLarge:F

    return-void
.end method

.method private synthetic constructor <init>(F)V
    .locals 0

    .line 491
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/material3/ToggleButtonSize;->height:F

    return-void
.end method

.method public static final synthetic access$getExtraLarge$cp()F
    .locals 1

    .line 489
    sget v0, Landroidx/compose/material3/ToggleButtonSize;->ExtraLarge:F

    return v0
.end method

.method public static final synthetic access$getExtraSmall$cp()F
    .locals 1

    .line 489
    sget v0, Landroidx/compose/material3/ToggleButtonSize;->ExtraSmall:F

    return v0
.end method

.method public static final synthetic access$getLarge$cp()F
    .locals 1

    .line 489
    sget v0, Landroidx/compose/material3/ToggleButtonSize;->Large:F

    return v0
.end method

.method public static final synthetic access$getMedium$cp()F
    .locals 1

    .line 489
    sget v0, Landroidx/compose/material3/ToggleButtonSize;->Medium:F

    return v0
.end method

.method public static final synthetic access$getSmall$cp()F
    .locals 1

    .line 489
    sget v0, Landroidx/compose/material3/ToggleButtonSize;->Small:F

    return v0
.end method

.method public static final synthetic box-impl(F)Landroidx/compose/material3/ToggleButtonSize;
    .locals 1

    new-instance v0, Landroidx/compose/material3/ToggleButtonSize;

    invoke-direct {v0, p0}, Landroidx/compose/material3/ToggleButtonSize;-><init>(F)V

    return-object v0
.end method

.method public static constructor-impl(F)F
    .locals 0

    return p0
.end method

.method public static equals-impl(FLjava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Landroidx/compose/material3/ToggleButtonSize;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Landroidx/compose/material3/ToggleButtonSize;

    invoke-virtual {p1}, Landroidx/compose/material3/ToggleButtonSize;->unbox-impl()F

    move-result p1

    invoke-static {p0, p1}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static final equals-impl0(FF)Z
    .locals 0

    invoke-static {p0, p1}, Landroidx/compose/ui/unit/Dp;->equals-impl0(FF)Z

    move-result p0

    return p0
.end method

.method public static hashCode-impl(F)I
    .locals 0

    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->hashCode-impl(F)I

    move-result p0

    return p0
.end method

.method public static toString-impl(F)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Landroidx/compose/ui/unit/Dp;->toString-impl(F)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ToggleButtonSize(height="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    iget p0, p0, Landroidx/compose/material3/ToggleButtonSize;->height:F

    invoke-static {p0, p1}, Landroidx/compose/material3/ToggleButtonSize;->equals-impl(FLjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getHeight-D9Ej5fM()F
    .locals 0

    .line 491
    iget p0, p0, Landroidx/compose/material3/ToggleButtonSize;->height:F

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget p0, p0, Landroidx/compose/material3/ToggleButtonSize;->height:F

    invoke-static {p0}, Landroidx/compose/material3/ToggleButtonSize;->hashCode-impl(F)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    iget p0, p0, Landroidx/compose/material3/ToggleButtonSize;->height:F

    invoke-static {p0}, Landroidx/compose/material3/ToggleButtonSize;->toString-impl(F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final synthetic unbox-impl()F
    .locals 0

    iget p0, p0, Landroidx/compose/material3/ToggleButtonSize;->height:F

    return p0
.end method
