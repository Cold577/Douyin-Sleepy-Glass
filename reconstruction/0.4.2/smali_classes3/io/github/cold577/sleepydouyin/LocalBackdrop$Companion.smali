.class public final Lio/github/cold577/sleepydouyin/LocalBackdrop$Companion;
.super Ljava/lang/Object;
.source "LocalBackdrop.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/LocalBackdrop;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/LocalBackdrop$Companion;",
        "",
        "<init>",
        "()V",
        "isImageLayer",
        "",
        "view",
        "Landroid/view/View;",
        "douyin-module"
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

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lio/github/cold577/sleepydouyin/LocalBackdrop$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final isImageLayer(Landroid/view/View;)Z
    .locals 4

    const-string/jumbo p0, "view"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    instance-of p0, p1, Landroid/widget/ImageView;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 153
    :cond_0
    sget-object p0, Lio/github/cold577/sleepydouyin/HostResources;->INSTANCE:Lio/github/cold577/sleepydouyin/HostResources;

    move-object v1, p1

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "getResources(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lio/github/cold577/sleepydouyin/HostResources;->ids(Landroid/content/res/Resources;)Lio/github/cold577/sleepydouyin/HostResourceIds;

    move-result-object p0

    .line 155
    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v2

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getLetterboxImage()I

    move-result v3

    if-eq v2, v3, :cond_5

    .line 156
    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v2

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getFeedImage()I

    move-result v3

    if-ne v2, v3, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.ss.android.ugc.aweme.base.ui.RemoteImageView"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 157
    :cond_1
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getLiveImage2()I

    move-result v2

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getLiveImage1()I

    move-result v3

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v3

    invoke-static {v2, v3}, Lkotlin/collections/ArraysKt;->contains([II)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 158
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.bytedance.android.live.core.widget.HSImageView"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 159
    :cond_2
    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_4

    invoke-virtual {v1}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_3

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/HostResourceIds;->getLetterboxContainer()I

    move-result p0

    if-ne v1, p0, :cond_4

    .line 160
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "android.widget.ImageView"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    :cond_4
    return v0

    :cond_5
    const/4 p0, 0x1

    return p0
.end method
