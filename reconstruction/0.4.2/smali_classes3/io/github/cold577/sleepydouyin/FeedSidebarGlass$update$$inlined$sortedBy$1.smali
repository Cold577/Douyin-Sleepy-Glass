.class public final Lio/github/cold577/sleepydouyin/FeedSidebarGlass$update$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/FeedSidebarGlass;->update(Landroid/view/View;Ljava/util/List;Lio/github/cold577/sleepydouyin/ModuleSettings$Appearance;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 FeedSidebarGlass.kt\nio/github/cold577/sleepydouyin/FeedSidebarGlass\n*L\n1#1,325:1\n52#2:326\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x330
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/cold577/sleepydouyin/FeedSidebarGlass;


# direct methods
.method public constructor <init>(Lio/github/cold577/sleepydouyin/FeedSidebarGlass;)V
    .locals 0

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$update$$inlined$sortedBy$1;->this$0:Lio/github/cold577/sleepydouyin/FeedSidebarGlass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 101
    check-cast p1, Landroid/view/View;

    .line 326
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$update$$inlined$sortedBy$1;->this$0:Lio/github/cold577/sleepydouyin/FeedSidebarGlass;

    invoke-static {v0}, Lio/github/cold577/sleepydouyin/FeedSidebarGlass;->access$getRoles$p(Lio/github/cold577/sleepydouyin/FeedSidebarGlass;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/github/cold577/sleepydouyin/SidebarIcon;

    invoke-virtual {p1}, Lio/github/cold577/sleepydouyin/SidebarIcon;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 101
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Landroid/view/View;

    .line 326
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/FeedSidebarGlass$update$$inlined$sortedBy$1;->this$0:Lio/github/cold577/sleepydouyin/FeedSidebarGlass;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/FeedSidebarGlass;->access$getRoles$p(Lio/github/cold577/sleepydouyin/FeedSidebarGlass;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p0, p2}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/github/cold577/sleepydouyin/SidebarIcon;

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/SidebarIcon;->ordinal()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 101
    check-cast p0, Ljava/lang/Comparable;

    invoke-static {p1, p0}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method
