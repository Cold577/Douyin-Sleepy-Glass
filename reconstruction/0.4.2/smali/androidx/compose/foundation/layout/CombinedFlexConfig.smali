.class public final Landroidx/compose/foundation/layout/CombinedFlexConfig;
.super Ljava/lang/Object;
.source "FlexBox.kt"

# interfaces
.implements Landroidx/compose/foundation/layout/FlexConfig;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFlexBox.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FlexBox.kt\nandroidx/compose/foundation/layout/CombinedFlexConfig\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2719:1\n13472#2:2720\n13473#2:2722\n1#3:2721\n*S KotlinDebug\n*F\n+ 1 FlexBox.kt\nandroidx/compose/foundation/layout/CombinedFlexConfig\n*L\n2668#1:2720\n2668#1:2722\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u001b\u0012\u0012\u0010\u0002\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\u0003\"\u00020\u0001\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000c\u0010\t\u001a\u00020\n*\u00020\u000bH\u0016J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0096\u0002J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016R\u001b\u0010\u0002\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Landroidx/compose/foundation/layout/CombinedFlexConfig;",
        "Landroidx/compose/foundation/layout/FlexConfig;",
        "configs",
        "",
        "<init>",
        "([Landroidx/compose/foundation/layout/FlexConfig;)V",
        "getConfigs",
        "()[Landroidx/compose/foundation/layout/FlexConfig;",
        "[Landroidx/compose/foundation/layout/FlexConfig;",
        "configure",
        "",
        "Landroidx/compose/foundation/layout/FlexConfigScope;",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "foundation-layout"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final configs:[Landroidx/compose/foundation/layout/FlexConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public varargs constructor <init>([Landroidx/compose/foundation/layout/FlexConfig;)V
    .locals 0

    .line 2665
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2666
    iput-object p1, p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;->configs:[Landroidx/compose/foundation/layout/FlexConfig;

    return-void
.end method


# virtual methods
.method public configure(Landroidx/compose/foundation/layout/FlexConfigScope;)V
    .locals 3

    .line 2668
    iget-object p0, p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;->configs:[Landroidx/compose/foundation/layout/FlexConfig;

    .line 2720
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    .line 2668
    invoke-interface {v2, p1}, Landroidx/compose/foundation/layout/FlexConfig;->configure(Landroidx/compose/foundation/layout/FlexConfigScope;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 2673
    :cond_0
    instance-of v0, p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 2674
    :cond_1
    iget-object p0, p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;->configs:[Landroidx/compose/foundation/layout/FlexConfig;

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;

    iget-object p1, p1, Landroidx/compose/foundation/layout/CombinedFlexConfig;->configs:[Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getConfigs()[Landroidx/compose/foundation/layout/FlexConfig;
    .locals 0

    .line 2666
    iget-object p0, p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;->configs:[Landroidx/compose/foundation/layout/FlexConfig;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 2677
    iget-object p0, p0, Landroidx/compose/foundation/layout/CombinedFlexConfig;->configs:[Landroidx/compose/foundation/layout/FlexConfig;

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
