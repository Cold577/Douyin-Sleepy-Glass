.class public final Lio/github/cold577/sleepydouyin/SystemNavigationLayout;
.super Ljava/lang/Object;
.source "SystemNavigationLayout.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSystemNavigationLayout.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SystemNavigationLayout.kt\nio/github/cold577/sleepydouyin/SystemNavigationLayout\n+ 2 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,87:1\n460#2,7:88\n*S KotlinDebug\n*F\n+ 1 SystemNavigationLayout.kt\nio/github/cold577/sleepydouyin/SystemNavigationLayout\n*L\n53#1:88,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0019\u001a\u00020\nJ\u0006\u0010\u001a\u001a\u00020\u001bJ\u0006\u0010\u001c\u001a\u00020\u0017R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00070\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u0007@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00ca\u0001\u000c\u0008\u001e\u0012\u0008\u0008\u001f\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/SystemNavigationLayout;",
        "",
        "window",
        "Landroid/view/Window;",
        "<init>",
        "(Landroid/view/Window;)V",
        "originalColor",
        "",
        "originalDivider",
        "originalContrast",
        "",
        "originalUi",
        "originalFlags",
        "originalAppearance",
        "margins",
        "Ljava/util/WeakHashMap;",
        "Landroid/view/View;",
        "applied",
        "value",
        "bottomInset",
        "getBottomInset",
        "()I",
        "apply",
        "",
        "bottomBar",
        "dark",
        "describe",
        "Lorg/json/JSONObject;",
        "restore",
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
.field public static final $stable:I = 0x8


# instance fields
.field private applied:Z

.field private bottomInset:I

.field private final margins:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final originalAppearance:I

.field private final originalColor:I

.field private final originalContrast:Z

.field private final originalDivider:I

.field private final originalFlags:I

.field private final originalUi:I

.field private final window:Landroid/view/Window;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/view/Window;)V
    .locals 1

    const-string/jumbo v0, "window"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    .line 18
    invoke-virtual {p1}, Landroid/view/Window;->getNavigationBarColor()I

    move-result v0

    iput v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalColor:I

    .line 19
    invoke-virtual {p1}, Landroid/view/Window;->getNavigationBarDividerColor()I

    move-result v0

    iput v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalDivider:I

    .line 20
    invoke-virtual {p1}, Landroid/view/Window;->isNavigationBarContrastEnforced()Z

    move-result v0

    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalContrast:Z

    .line 21
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    iput v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalUi:I

    .line 22
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    iput v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalFlags:I

    .line 23
    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/view/WindowInsetsController;->getSystemBarsAppearance()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalAppearance:I

    .line 24
    new-instance p1, Ljava/util/WeakHashMap;

    invoke-direct {p1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->margins:Ljava/util/WeakHashMap;

    return-void
.end method


# virtual methods
.method public final apply(Landroid/view/View;Z)V
    .locals 5

    .line 30
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->applied:Z

    const/4 v1, 0x1

    .line 31
    iput-boolean v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->applied:Z

    .line 32
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const-string v2, "getDecorView(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-virtual {v1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 34
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v2

    if-eqz v2, :cond_0

    iget v2, v2, Landroid/graphics/Insets;->bottom:I

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    iput v2, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->bottomInset:I

    if-nez v0, :cond_1

    .line 36
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0, v3}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 38
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    const/16 v2, 0x300

    and-int/2addr v0, v2

    if-eq v0, v2, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    or-int/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 39
    :cond_2
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v1, 0x8000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_3

    .line 40
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 41
    :cond_3
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    if-nez v0, :cond_4

    .line 42
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 43
    :cond_4
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getNavigationBarColor()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 44
    :cond_5
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getNavigationBarDividerColor()I

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarDividerColor(I)V

    .line 45
    :cond_6
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->isNavigationBarContrastEnforced()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0, v3}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    :cond_7
    const/16 v0, 0x10

    if-nez p2, :cond_8

    move v3, v0

    .line 48
    :cond_8
    iget-object p2, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {p2}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p2

    if-eqz p2, :cond_9

    .line 49
    invoke-interface {p2}, Landroid/view/WindowInsetsController;->getSystemBarsAppearance()I

    move-result v1

    and-int/2addr v1, v0

    if-eq v1, v3, :cond_9

    invoke-interface {p2, v3, v0}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_9
    if-eqz p1, :cond_c

    .line 52
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    instance-of v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_a

    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_1

    :cond_a
    const/4 p2, 0x0

    :goto_1
    if-eqz p2, :cond_c

    .line 53
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->margins:Ljava/util/WeakHashMap;

    check-cast v0, Ljava/util/Map;

    .line 88
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_b

    .line 53
    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 91
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    :cond_b
    check-cast v1, Ljava/lang/Integer;

    .line 54
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget p0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->bottomInset:I

    add-int/2addr v0, p0

    .line 55
    iget p0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eq p0, v0, :cond_c

    .line 56
    iput v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 57
    check-cast p2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c
    return-void
.end method

.method public final describe()Lorg/json/JSONObject;
    .locals 3

    .line 62
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "bottomInset"

    iget v2, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->bottomInset:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 63
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getNavigationBarColor()I

    move-result v1

    const-string v2, "navigationBarColor"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->isNavigationBarContrastEnforced()Z

    move-result v1

    const-string v2, "contrastEnforced"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    .line 65
    sget-object v1, Lio/github/cold577/sleepydouyin/ScreenGeometry;->INSTANCE:Lio/github/cold577/sleepydouyin/ScreenGeometry;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const-string v2, "getDecorView(...)"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Lio/github/cold577/sleepydouyin/ScreenGeometry;->bounds(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string v1, "decorBounds"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "put(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getBottomInset()I
    .locals 0

    .line 26
    iget p0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->bottomInset:I

    return p0
.end method

.method public final restore()V
    .locals 5

    .line 68
    iget-boolean v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->applied:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 69
    iput-boolean v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->applied:Z

    .line 70
    iput v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->bottomInset:I

    .line 71
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->margins:Ljava/util/WeakHashMap;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 72
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_2

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_1

    .line 73
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 75
    :cond_3
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->margins:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 76
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    iget v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalColor:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 77
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    iget v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalDivider:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarDividerColor(I)V

    .line 78
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    iget-boolean v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalContrast:Z

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 80
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_4

    iget v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalAppearance:I

    const/16 v2, 0x10

    and-int/2addr v1, v2

    invoke-interface {v0, v1, v2}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 81
    :cond_4
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalUi:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 83
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    iget v1, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->originalFlags:I

    const/high16 v2, -0x78000000

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setFlags(II)V

    .line 84
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SystemNavigationLayout;->window:Landroid/view/Window;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    return-void
.end method
