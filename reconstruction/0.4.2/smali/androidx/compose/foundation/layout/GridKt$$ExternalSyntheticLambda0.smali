.class public final synthetic Landroidx/compose/foundation/layout/GridKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Landroidx/compose/foundation/layout/GridItem;

    check-cast p2, Landroidx/compose/foundation/layout/GridItem;

    invoke-static {p1, p2}, Landroidx/compose/foundation/layout/GridKt;->GridItemsComparator$lambda$0(Landroidx/compose/foundation/layout/GridItem;Landroidx/compose/foundation/layout/GridItem;)I

    move-result p0

    return p0
.end method
