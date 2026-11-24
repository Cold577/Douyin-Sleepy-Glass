.class public final Lcom/kyant/backdrop/shadow/InnerShadow$Companion;
.super Ljava/lang/Object;
.source "InnerShadow.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kyant/backdrop/shadow/InnerShadow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R \u0010\u0004\u001a\u00020\u00058\u0006X\u0087\u0004r\u0002\u0008\t\u00a2\u0006\u000e\n\u0000\u0012\u0004\u0008\u0006\u0010\u0003\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/kyant/backdrop/shadow/InnerShadow$Companion;",
        "",
        "<init>",
        "()V",
        "Default",
        "Lcom/kyant/backdrop/shadow/InnerShadow;",
        "getDefault$annotations",
        "getDefault",
        "()Lcom/kyant/backdrop/shadow/InnerShadow;",
        "Landroidx/compose/runtime/Stable;",
        "SleepyDYYT:backdrop"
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

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/kyant/backdrop/shadow/InnerShadow$Companion;-><init>()V

    return-void
.end method

.method public static synthetic getDefault$annotations()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final getDefault()Lcom/kyant/backdrop/shadow/InnerShadow;
    .locals 0

    .line 28
    invoke-static {}, Lcom/kyant/backdrop/shadow/InnerShadow;->access$getDefault$cp()Lcom/kyant/backdrop/shadow/InnerShadow;

    move-result-object p0

    return-object p0
.end method
