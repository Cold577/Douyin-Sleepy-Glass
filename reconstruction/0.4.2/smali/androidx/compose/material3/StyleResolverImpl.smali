.class final Landroidx/compose/material3/StyleResolverImpl;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"

# interfaces
.implements Landroidx/compose/material3/StyleResolver;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\n\u001a\u00020\u00072\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u0016R\u001a\u0010\u0004\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00070\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Landroidx/compose/material3/StyleResolverImpl;",
        "Landroidx/compose/material3/StyleResolver;",
        "<init>",
        "()V",
        "pendingBlocks",
        "",
        "Lkotlin/Function0;",
        "",
        "resolvingIndex",
        "",
        "resolve",
        "block",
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


# instance fields
.field private final pendingBlocks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field private resolvingIndex:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Landroidx/compose/material3/StyleResolverImpl;->pendingBlocks:Ljava/util/List;

    const/4 v0, -0x1

    .line 134
    iput v0, p0, Landroidx/compose/material3/StyleResolverImpl;->resolvingIndex:I

    return-void
.end method


# virtual methods
.method public resolve(Lkotlin/jvm/functions/Function0;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Landroidx/compose/material3/StyleResolverImpl;->pendingBlocks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    iget p1, p0, Landroidx/compose/material3/StyleResolverImpl;->resolvingIndex:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 139
    iput p1, p0, Landroidx/compose/material3/StyleResolverImpl;->resolvingIndex:I

    .line 140
    :goto_0
    iget p1, p0, Landroidx/compose/material3/StyleResolverImpl;->resolvingIndex:I

    iget-object v1, p0, Landroidx/compose/material3/StyleResolverImpl;->pendingBlocks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 143
    iget-object v2, p0, Landroidx/compose/material3/StyleResolverImpl;->pendingBlocks:Ljava/util/List;

    if-ge p1, v1, :cond_0

    .line 141
    iget p1, p0, Landroidx/compose/material3/StyleResolverImpl;->resolvingIndex:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Landroidx/compose/material3/StyleResolverImpl;->resolvingIndex:I

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    goto :goto_0

    .line 143
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 144
    iput v0, p0, Landroidx/compose/material3/StyleResolverImpl;->resolvingIndex:I

    :cond_1
    return-void
.end method
