.class public final Lio/github/cold577/sleepydouyin/GlassFrameRate;
.super Ljava/lang/Object;
.source "GlassFrameRate.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGlassFrameRate.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GlassFrameRate.kt\nio/github/cold577/sleepydouyin/GlassFrameRate\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,83:1\n1#2:84\n3938#3:85\n4474#3,2:86\n2329#4,14:88\n*S KotlinDebug\n*F\n+ 1 GlassFrameRate.kt\nio/github/cold577/sleepydouyin/GlassFrameRate\n*L\n20#1:85\n20#1:86,2\n23#1:88,14\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0012\u001a\u00020\u0013J\u0006\u0010\u0014\u001a\u00020\u0013R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u000b\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000cR\u0012\u0010\r\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000cR\u001c\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\t\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00ca\u0001\u000c\u0008\u0017\u0012\u0008\u0008\u0018\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/GlassFrameRate;",
        "",
        "window",
        "Landroid/view/Window;",
        "<init>",
        "(Landroid/view/Window;)V",
        "originalMode",
        "",
        "originalRate",
        "",
        "originalViewRate",
        "originalMin",
        "Ljava/lang/Float;",
        "originalMax",
        "applied",
        "Lkotlin/Pair;",
        "appliedRange",
        "",
        "apply",
        "",
        "restore",
        "Companion",
        "douyin-module",
        "Landroidx/compose/runtime/internal/StabilityInferred;",
        "parameters"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;

.field public static final MAX_HZ:F = 120.0f

.field public static final MIN_HZ:F = 60.0f

.field private static final maxField:Ljava/lang/reflect/Field;

.field private static final minField:Ljava/lang/reflect/Field;


# instance fields
.field private applied:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private appliedRange:Z

.field private final originalMax:Ljava/lang/Float;

.field private final originalMin:Ljava/lang/Float;

.field private final originalMode:I

.field private final originalRate:F

.field private final originalViewRate:F

.field private final window:Landroid/view/Window;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->Companion:Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;

    const/16 v0, 0x8

    sput v0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->$stable:I

    .line 72
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const-class v0, Landroid/view/WindowManager$LayoutParams;

    const-string v2, "preferredMinDisplayRefreshRate"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/reflect/Field;

    sput-object v0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->minField:Ljava/lang/reflect/Field;

    .line 73
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const-class v0, Landroid/view/WindowManager$LayoutParams;

    const-string v2, "preferredMaxDisplayRefreshRate"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    move-object v1, v0

    :cond_1
    check-cast v1, Ljava/lang/reflect/Field;

    sput-object v1, Lio/github/cold577/sleepydouyin/GlassFrameRate;->maxField:Ljava/lang/reflect/Field;

    return-void
.end method

.method public constructor <init>(Landroid/view/Window;)V
    .locals 2

    const-string/jumbo v0, "window"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    .line 9
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    iput v0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMode:I

    .line 10
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    iput v0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalRate:F

    .line 11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRequestedFrameRate()F

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalViewRate:F

    .line 12
    sget-object p1, Lio/github/cold577/sleepydouyin/GlassFrameRate;->minField:Ljava/lang/reflect/Field;

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object p1, v0

    :cond_1
    check-cast p1, Ljava/lang/Float;

    goto :goto_2

    :cond_2
    move-object p1, v0

    :goto_2
    iput-object p1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMin:Ljava/lang/Float;

    .line 13
    sget-object p1, Lio/github/cold577/sleepydouyin/GlassFrameRate;->maxField:Ljava/lang/reflect/Field;

    if-eqz p1, :cond_4

    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_3
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    move-object v0, p1

    :cond_3
    check-cast v0, Ljava/lang/Float;

    :cond_4
    iput-object v0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMax:Ljava/lang/Float;

    return-void
.end method


# virtual methods
.method public final apply()V
    .locals 10

    .line 18
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 19
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 20
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    const-string v2, "getSupportedModes(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Ljava/lang/Object;

    .line 85
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 86
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_1

    aget-object v6, v0, v5

    move-object v7, v6

    check-cast v7, Landroid/view/Display$Mode;

    .line 21
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v8, v9, :cond_0

    invoke-virtual {v7}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v9

    if-ne v8, v9, :cond_0

    .line 22
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    const v9, 0x426ff5c3    # 59.99f

    cmpl-float v8, v8, v9

    if-ltz v8, :cond_0

    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v7

    const v8, 0x42f0051f    # 120.01f

    cmpg-float v7, v7, v8

    if-gtz v7, :cond_0

    .line 86
    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 87
    :cond_1
    check-cast v2, Ljava/util/List;

    .line 20
    check-cast v2, Ljava/lang/Iterable;

    .line 88
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 89
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    move-object v1, v2

    goto :goto_1

    .line 90
    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 91
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 92
    move-object v3, v1

    check-cast v3, Landroid/view/Display$Mode;

    .line 23
    invoke-virtual {v3}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    .line 94
    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 95
    move-object v6, v5

    check-cast v6, Landroid/view/Display$Mode;

    .line 23
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v6

    .line 96
    invoke-static {v3, v6}, Ljava/lang/Float;->compare(FF)I

    move-result v7

    if-gez v7, :cond_4

    move-object v1, v5

    move v3, v6

    .line 100
    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_3

    .line 23
    :cond_5
    :goto_1
    check-cast v1, Landroid/view/Display$Mode;

    if-nez v1, :cond_7

    :cond_6
    return-void

    .line 24
    :cond_7
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 28
    iget-boolean v3, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->appliedRange:Z

    const/high16 v5, 0x42700000    # 60.0f

    const/4 v6, 0x1

    if-eqz v3, :cond_d

    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    sget-object v3, Lio/github/cold577/sleepydouyin/GlassFrameRate;->minField:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_8

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    goto :goto_2

    :cond_8
    move-object v3, v2

    :goto_2
    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Float;F)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 29
    sget-object v3, Lio/github/cold577/sleepydouyin/GlassFrameRate;->maxField:Ljava/lang/reflect/Field;

    if-eqz v3, :cond_9

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    goto :goto_3

    :cond_9
    move-object v3, v2

    :goto_3
    iget-object v7, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->applied:Lkotlin/Pair;

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    :cond_a
    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Float;Ljava/lang/Float;)Z

    move-result v2

    if-eqz v2, :cond_b

    move v2, v6

    goto :goto_4

    :cond_b
    move v2, v4

    :goto_4
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 28
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 29
    :goto_5
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    move-object v2, v3

    :cond_c
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_d

    move v2, v4

    goto :goto_6

    :cond_d
    move v2, v6

    .line 30
    :goto_6
    iget-object v3, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMin:Ljava/lang/Float;

    const/high16 v7, 0x42f00000    # 120.0f

    if-eqz v3, :cond_f

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMax:Ljava/lang/Float;

    if-eqz v3, :cond_f

    :try_start_1
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    .line 31
    sget-object v3, Lio/github/cold577/sleepydouyin/GlassFrameRate;->minField:Ljava/lang/reflect/Field;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v0, v5}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 32
    sget-object v3, Lio/github/cold577/sleepydouyin/GlassFrameRate;->maxField:Ljava/lang/reflect/Field;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    invoke-static {v5, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v5

    invoke-virtual {v3, v0, v5}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 33
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 30
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v3

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 34
    :goto_7
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v3}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    move-object v3, v5

    :cond_e
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_8

    :cond_f
    move v3, v4

    :goto_8
    if-nez v3, :cond_10

    .line 35
    iget-object v5, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMin:Ljava/lang/Float;

    if-eqz v5, :cond_10

    iget-object v5, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMax:Ljava/lang/Float;

    if-eqz v5, :cond_10

    :try_start_2
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v5, p0

    check-cast v5, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    .line 36
    sget-object v5, Lio/github/cold577/sleepydouyin/GlassFrameRate;->minField:Ljava/lang/reflect/Field;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMin:Ljava/lang/Float;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-virtual {v5, v0, v6}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    sget-object v5, Lio/github/cold577/sleepydouyin/GlassFrameRate;->maxField:Ljava/lang/reflect/Field;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMax:Ljava/lang/Float;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-virtual {v5, v0, v6}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 37
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 35
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_9

    :catchall_2
    move-exception v5

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v5}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    :goto_9
    if-nez v3, :cond_11

    .line 38
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    move-result v4

    :cond_11
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    invoke-static {v1, v7}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 39
    iget-object v4, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->applied:Lkotlin/Pair;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "getDecorView(...)"

    if-eqz v4, :cond_12

    iget v4, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-ne v4, v6, :cond_12

    .line 40
    iget v4, v0, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    cmpg-float v4, v4, v6

    if-nez v4, :cond_12

    iget-boolean v4, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->appliedRange:Z

    if-ne v4, v3, :cond_12

    if-eqz v2, :cond_12

    .line 41
    sget-object v0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->Companion:Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {v0, p0, v1}, Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;->requestView(Landroid/view/View;F)V

    return-void

    .line 44
    :cond_12
    iput-object v1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->applied:Lkotlin/Pair;

    iput-boolean v3, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->appliedRange:Z

    .line 45
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 46
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    .line 47
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v2, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 48
    sget-object v0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->Companion:Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {v0, p0, v1}, Lio/github/cold577/sleepydouyin/GlassFrameRate$Companion;->requestView(Landroid/view/View;F)V

    return-void
.end method

.method public final restore()V
    .locals 6

    .line 52
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->applied:Lkotlin/Pair;

    if-nez v0, :cond_0

    return-void

    .line 53
    :cond_0
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 54
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ne v2, v3, :cond_1

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    cmpg-float v2, v2, v3

    if-nez v2, :cond_1

    .line 55
    iget v2, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMode:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 56
    iget v2, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalRate:F

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    .line 57
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v2, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 59
    :cond_1
    iget-boolean v2, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->appliedRange:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_6

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lio/github/cold577/sleepydouyin/GlassFrameRate;

    .line 60
    sget-object v2, Lio/github/cold577/sleepydouyin/GlassFrameRate;->minField:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    goto :goto_0

    :cond_2
    move-object v4, v3

    :goto_0
    const/high16 v5, 0x42700000    # 60.0f

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Float;F)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMin:Ljava/lang/Float;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 61
    :cond_3
    sget-object v2, Lio/github/cold577/sleepydouyin/GlassFrameRate;->maxField:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_4

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    goto :goto_1

    :cond_4
    move-object v4, v3

    :goto_1
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Float;F)Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalMax:Ljava/lang/Float;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 62
    :cond_5
    iget-object v2, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v2, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 63
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 59
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    :cond_6
    :goto_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x23

    if-lt v1, v2, :cond_7

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRequestedFrameRate()F

    move-result v1

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    cmpg-float v0, v1, v0

    if-nez v0, :cond_7

    .line 65
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->originalViewRate:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setRequestedFrameRate(F)V

    .line 66
    :cond_7
    iput-object v3, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->applied:Lkotlin/Pair;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/GlassFrameRate;->appliedRange:Z

    return-void
.end method
