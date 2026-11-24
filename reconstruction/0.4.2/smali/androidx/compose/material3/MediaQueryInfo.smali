.class public final Landroidx/compose/material3/MediaQueryInfo;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\u0008\u0001\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0002\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0008R\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Landroidx/compose/material3/MediaQueryInfo;",
        "",
        "isLaptop",
        "",
        "isTv",
        "isAuto",
        "<init>",
        "(ZZZ)V",
        "()Z",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final isAuto:Z

.field private final isLaptop:Z

.field private final isTv:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZZZ)V
    .locals 0

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Landroidx/compose/material3/MediaQueryInfo;->isLaptop:Z

    iput-boolean p2, p0, Landroidx/compose/material3/MediaQueryInfo;->isTv:Z

    iput-boolean p3, p0, Landroidx/compose/material3/MediaQueryInfo;->isAuto:Z

    return-void
.end method


# virtual methods
.method public final isAuto()Z
    .locals 0

    .line 168
    iget-boolean p0, p0, Landroidx/compose/material3/MediaQueryInfo;->isAuto:Z

    return p0
.end method

.method public final isLaptop()Z
    .locals 0

    .line 168
    iget-boolean p0, p0, Landroidx/compose/material3/MediaQueryInfo;->isLaptop:Z

    return p0
.end method

.method public final isTv()Z
    .locals 0

    .line 168
    iget-boolean p0, p0, Landroidx/compose/material3/MediaQueryInfo;->isTv:Z

    return p0
.end method
