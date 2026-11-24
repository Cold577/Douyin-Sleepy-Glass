.class public final synthetic Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroidx/compose/ui/text/TextStyle;

.field public final synthetic f$2:J

.field public final synthetic f$3:Z

.field public final synthetic f$4:Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>(ZLandroidx/compose/ui/text/TextStyle;JZLkotlin/jvm/functions/Function2;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$0:Z

    iput-object p2, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$1:Landroidx/compose/ui/text/TextStyle;

    iput-wide p3, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$2:J

    iput-boolean p5, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$3:Z

    iput-object p6, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$4:Lkotlin/jvm/functions/Function2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget-boolean v0, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$0:Z

    iget-object v1, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$1:Landroidx/compose/ui/text/TextStyle;

    iget-wide v2, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$2:J

    iget-boolean v4, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$3:Z

    iget-object v5, p0, Landroidx/compose/material3/NavigationItemKt$$ExternalSyntheticLambda24;->f$4:Lkotlin/jvm/functions/Function2;

    move-object v6, p1

    check-cast v6, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static/range {v0 .. v7}, Landroidx/compose/material3/NavigationItemKt;->NavigationItem_6ELLPOA$lambda$1(ZLandroidx/compose/ui/text/TextStyle;JZLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
