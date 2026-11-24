.class public final Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;
.super Ljava/lang/Object;
.source "FlexBox.kt"

# interfaces
.implements Landroidx/compose/foundation/layout/FlexBoxConfig;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFlexBox.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FlexBox.kt\nandroidx/compose/foundation/layout/CombinedFlexBoxConfig\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2719:1\n13472#2:2720\n13473#2:2722\n1#3:2721\n*S KotlinDebug\n*F\n+ 1 FlexBox.kt\nandroidx/compose/foundation/layout/CombinedFlexBoxConfig\n*L\n2590#1:2720\n2590#1:2722\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u001b\u0012\u0012\u0010\u0002\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\u0003\"\u00020\u0001\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000c\u0010\t\u001a\u00020\n*\u00020\u000bH\u0016J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0096\u0002J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016R\u001b\u0010\u0002\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;",
        "Landroidx/compose/foundation/layout/FlexBoxConfig;",
        "configs",
        "",
        "<init>",
        "([Landroidx/compose/foundation/layout/FlexBoxConfig;)V",
        "getConfigs",
        "()[Landroidx/compose/foundation/layout/FlexBoxConfig;",
        "[Landroidx/compose/foundation/layout/FlexBoxConfig;",
        "configure",
        "",
        "Landroidx/compose/foundation/layout/FlexBoxConfigScope;",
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
.field private final configs:[Landroidx/compose/foundation/layout/FlexBoxConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public varargs constructor <init>([Landroidx/compose/foundation/layout/FlexBoxConfig;)V
    .locals 0

    .line 2587
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2588
    iput-object p1, p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->configs:[Landroidx/compose/foundation/layout/FlexBoxConfig;

    return-void
.end method


# virtual methods
.method public configure(Landroidx/compose/foundation/layout/FlexBoxConfigScope;)V
    .locals 3

    .line 2590
    iget-object p0, p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->configs:[Landroidx/compose/foundation/layout/FlexBoxConfig;

    .line 2720
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    .line 2590
    invoke-interface {v2, p1}, Landroidx/compose/foundation/layout/FlexBoxConfig;->configure(Landroidx/compose/foundation/layout/FlexBoxConfigScope;)V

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

    .line 2595
    :cond_0
    instance-of v0, p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 2596
    :cond_1
    iget-object p0, p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->configs:[Landroidx/compose/foundation/layout/FlexBoxConfig;

    check-cast p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;

    iget-object p1, p1, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->configs:[Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getConfigs()[Landroidx/compose/foundation/layout/FlexBoxConfig;
    .locals 0

    .line 2588
    iget-object p0, p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->configs:[Landroidx/compose/foundation/layout/FlexBoxConfig;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 2599
    iget-object p0, p0, Landroidx/compose/foundation/layout/CombinedFlexBoxConfig;->configs:[Landroidx/compose/foundation/layout/FlexBoxConfig;

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
