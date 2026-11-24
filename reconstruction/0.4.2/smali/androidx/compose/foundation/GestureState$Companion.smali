.class public final Landroidx/compose/foundation/GestureState$Companion;
.super Ljava/lang/Object;
.source "GestureNode.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/compose/foundation/GestureState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0013\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0006\u0010\u0007R\u0013\u0010\t\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\n\u0010\u0007R\u0013\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u000c\u0010\u0007\u00a8\u0006\r"
    }
    d2 = {
        "Landroidx/compose/foundation/GestureState$Companion;",
        "",
        "<init>",
        "()V",
        "Idle",
        "Landroidx/compose/foundation/GestureState;",
        "getIdle-7meUWtM",
        "()Ljava/lang/String;",
        "Ljava/lang/String;",
        "Waiting",
        "getWaiting-7meUWtM",
        "Recognized",
        "getRecognized-7meUWtM",
        "foundation"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Landroidx/compose/foundation/GestureState$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getIdle-7meUWtM()Ljava/lang/String;
    .locals 0

    .line 110
    invoke-static {}, Landroidx/compose/foundation/GestureState;->access$getIdle$cp()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getRecognized-7meUWtM()Ljava/lang/String;
    .locals 0

    .line 116
    invoke-static {}, Landroidx/compose/foundation/GestureState;->access$getRecognized$cp()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getWaiting-7meUWtM()Ljava/lang/String;
    .locals 0

    .line 113
    invoke-static {}, Landroidx/compose/foundation/GestureState;->access$getWaiting$cp()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
