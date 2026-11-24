.class public final Landroidx/compose/material3/NavigationBarStyleScope;
.super Ljava/lang/Object;
.source "ComponentStyles.kt"

# interfaces
.implements Landroidx/compose/material3/MaterialThemeAccessorScope;
.implements Landroidx/compose/material3/StyleResolver;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u00002\u00020\u00012\u00020\u0002B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0015\u0010\u000b\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\n\u00a2\u0006\u0004\u0008\u0018\u0010\u0019J\u0015\u0010\u000f\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\n\u00a2\u0006\u0004\u0008\u001a\u0010\u0019J\u0015\u0010\u0012\u001a\u00020\u00162\u0006\u0010\u001b\u001a\u00020\u0011\u00a2\u0006\u0004\u0008\u001c\u0010\u001dJ\u0017\u0010\u001e\u001a\u00020\u00162\u000c\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u00160 H\u0096\u0001R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R \u0010\u000b\u001a\u00020\n2\u0006\u0010\t\u001a\u00020\n@BX\u0086\u000e\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR \u0010\u000f\u001a\u00020\n2\u0006\u0010\t\u001a\u00020\n@BX\u0086\u000e\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u0010\u0010\rR \u0010\u0012\u001a\u00020\u00112\u0006\u0010\t\u001a\u00020\u0011@BX\u0086\u000e\u00a2\u0006\n\n\u0002\u0010\u0015\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006!"
    }
    d2 = {
        "Landroidx/compose/material3/NavigationBarStyleScope;",
        "Landroidx/compose/material3/MaterialThemeAccessorScope;",
        "Landroidx/compose/material3/StyleResolver;",
        "theme",
        "Landroidx/compose/material3/MaterialTheme$Values;",
        "<init>",
        "(Landroidx/compose/material3/MaterialTheme$Values;)V",
        "getTheme",
        "()Landroidx/compose/material3/MaterialTheme$Values;",
        "value",
        "Landroidx/compose/ui/graphics/Color;",
        "containerColor",
        "getContainerColor-0d7_KjU",
        "()J",
        "J",
        "contentColor",
        "getContentColor-0d7_KjU",
        "Landroidx/compose/ui/unit/Dp;",
        "containerHeight",
        "getContainerHeight-D9Ej5fM",
        "()F",
        "F",
        "",
        "color",
        "containerColor-8_81llA",
        "(J)V",
        "contentColor-8_81llA",
        "height",
        "containerHeight-0680j_4",
        "(F)V",
        "resolve",
        "block",
        "Lkotlin/Function0;",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final synthetic $$delegate_0:Landroidx/compose/material3/StyleResolverImpl;

.field private containerColor:J

.field private containerHeight:F

.field private contentColor:J

.field private final theme:Landroidx/compose/material3/MaterialTheme$Values;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroidx/compose/material3/MaterialTheme$Values;)V
    .locals 2

    .line 779
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 780
    new-instance v0, Landroidx/compose/material3/StyleResolverImpl;

    invoke-direct {v0}, Landroidx/compose/material3/StyleResolverImpl;-><init>()V

    iput-object v0, p0, Landroidx/compose/material3/NavigationBarStyleScope;->$$delegate_0:Landroidx/compose/material3/StyleResolverImpl;

    .line 779
    iput-object p1, p0, Landroidx/compose/material3/NavigationBarStyleScope;->theme:Landroidx/compose/material3/MaterialTheme$Values;

    .line 781
    sget-object p1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/material3/NavigationBarStyleScope;->containerColor:J

    .line 784
    sget-object p1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/graphics/Color$Companion;->getUnspecified-0d7_KjU()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/compose/material3/NavigationBarStyleScope;->contentColor:J

    .line 787
    sget-object p1, Landroidx/compose/ui/unit/Dp;->Companion:Landroidx/compose/ui/unit/Dp$Companion;

    invoke-virtual {p1}, Landroidx/compose/ui/unit/Dp$Companion;->getUnspecified-D9Ej5fM()F

    move-result p1

    iput p1, p0, Landroidx/compose/material3/NavigationBarStyleScope;->containerHeight:F

    return-void
.end method


# virtual methods
.method public final containerColor-8_81llA(J)V
    .locals 0

    .line 791
    iput-wide p1, p0, Landroidx/compose/material3/NavigationBarStyleScope;->containerColor:J

    return-void
.end method

.method public final containerHeight-0680j_4(F)V
    .locals 0

    .line 799
    iput p1, p0, Landroidx/compose/material3/NavigationBarStyleScope;->containerHeight:F

    return-void
.end method

.method public final contentColor-8_81llA(J)V
    .locals 0

    .line 795
    iput-wide p1, p0, Landroidx/compose/material3/NavigationBarStyleScope;->contentColor:J

    return-void
.end method

.method public final getContainerColor-0d7_KjU()J
    .locals 2

    .line 781
    iget-wide v0, p0, Landroidx/compose/material3/NavigationBarStyleScope;->containerColor:J

    return-wide v0
.end method

.method public final getContainerHeight-D9Ej5fM()F
    .locals 0

    .line 787
    iget p0, p0, Landroidx/compose/material3/NavigationBarStyleScope;->containerHeight:F

    return p0
.end method

.method public final getContentColor-0d7_KjU()J
    .locals 2

    .line 784
    iget-wide v0, p0, Landroidx/compose/material3/NavigationBarStyleScope;->contentColor:J

    return-wide v0
.end method

.method public getTheme()Landroidx/compose/material3/MaterialTheme$Values;
    .locals 0

    .line 779
    iget-object p0, p0, Landroidx/compose/material3/NavigationBarStyleScope;->theme:Landroidx/compose/material3/MaterialTheme$Values;

    return-object p0
.end method

.method public resolve(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iget-object p0, p0, Landroidx/compose/material3/NavigationBarStyleScope;->$$delegate_0:Landroidx/compose/material3/StyleResolverImpl;

    invoke-virtual {p0, p1}, Landroidx/compose/material3/StyleResolverImpl;->resolve(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method
