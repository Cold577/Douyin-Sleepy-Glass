.class public final Landroidx/compose/material3/FloatingToolbarExitDirection;
.super Ljava/lang/Object;
.source "FloatingToolbar.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087@\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010B\u0011\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000f\u0010\u0008\u001a\u00020\tH\u0016\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u0014\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u000f\u001a\u00020\u0003H\u00d6\u0081\u0004R\u0014\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0008\n\u0000\u0012\u0004\u0008\u0006\u0010\u0007\u0088\u0001\u0002\u0092\u0001\u00020\u0003\u00a8\u0006\u0011"
    }
    d2 = {
        "Landroidx/compose/material3/FloatingToolbarExitDirection;",
        "",
        "value",
        "",
        "constructor-impl",
        "(I)I",
        "getValue$annotations",
        "()V",
        "toString",
        "",
        "toString-impl",
        "(I)Ljava/lang/String;",
        "equals",
        "",
        "other",
        "hashCode",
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
.field public static final Companion:Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/compose/material3/FloatingToolbarExitDirection;->Companion:Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;

    return-void
.end method

.method private synthetic constructor <init>(I)V
    .locals 0

    .line 1445
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/compose/material3/FloatingToolbarExitDirection;->value:I

    return-void
.end method

.method public static final synthetic box-impl(I)Landroidx/compose/material3/FloatingToolbarExitDirection;
    .locals 1

    new-instance v0, Landroidx/compose/material3/FloatingToolbarExitDirection;

    invoke-direct {v0, p0}, Landroidx/compose/material3/FloatingToolbarExitDirection;-><init>(I)V

    return-object v0
.end method

.method public static constructor-impl(I)I
    .locals 0

    return p0
.end method

.method public static equals-impl(ILjava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Landroidx/compose/material3/FloatingToolbarExitDirection;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Landroidx/compose/material3/FloatingToolbarExitDirection;

    invoke-virtual {p1}, Landroidx/compose/material3/FloatingToolbarExitDirection;->unbox-impl()I

    move-result p1

    if-eq p0, p1, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static final equals-impl0(II)Z
    .locals 0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic getValue$annotations()V
    .locals 0

    return-void
.end method

.method public static hashCode-impl(I)I
    .locals 0

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    return p0
.end method

.method public static toString-impl(I)Ljava/lang/String;
    .locals 2

    .line 1466
    sget-object v0, Landroidx/compose/material3/FloatingToolbarExitDirection;->Companion:Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;

    invoke-virtual {v0}, Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;->getBottom-8LIK8-E()I

    move-result v1

    invoke-static {p0, v1}, Landroidx/compose/material3/FloatingToolbarExitDirection;->equals-impl0(II)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "FloatingToolbarExitDirection.Bottom"

    return-object p0

    .line 1467
    :cond_0
    invoke-virtual {v0}, Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;->getTop-8LIK8-E()I

    move-result v1

    invoke-static {p0, v1}, Landroidx/compose/material3/FloatingToolbarExitDirection;->equals-impl0(II)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "FloatingToolbarExitDirection.Top"

    return-object p0

    .line 1468
    :cond_1
    invoke-virtual {v0}, Landroidx/compose/material3/FloatingToolbarExitDirection$Companion;->getStart-8LIK8-E()I

    move-result v0

    invoke-static {p0, v0}, Landroidx/compose/material3/FloatingToolbarExitDirection;->equals-impl0(II)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "FloatingToolbarExitDirection.Start"

    return-object p0

    .line 1469
    :cond_2
    const-string p0, "FloatingToolbarExitDirection.End"

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 0

    iget p0, p0, Landroidx/compose/material3/FloatingToolbarExitDirection;->value:I

    invoke-static {p0, p1}, Landroidx/compose/material3/FloatingToolbarExitDirection;->equals-impl(ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget p0, p0, Landroidx/compose/material3/FloatingToolbarExitDirection;->value:I

    invoke-static {p0}, Landroidx/compose/material3/FloatingToolbarExitDirection;->hashCode-impl(I)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 1464
    iget p0, p0, Landroidx/compose/material3/FloatingToolbarExitDirection;->value:I

    invoke-static {p0}, Landroidx/compose/material3/FloatingToolbarExitDirection;->toString-impl(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final synthetic unbox-impl()I
    .locals 0

    iget p0, p0, Landroidx/compose/material3/FloatingToolbarExitDirection;->value:I

    return p0
.end method
