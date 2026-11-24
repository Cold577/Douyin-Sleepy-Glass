.class public final synthetic Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$3:Landroidx/compose/ui/Modifier;

.field public final synthetic f$4:Lcom/kyant/backdrop/Backdrop;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    iput p2, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$2:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/ui/Modifier;

    iput-object p5, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$4:Lcom/kyant/backdrop/Backdrop;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    iget v1, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$2:Lkotlin/jvm/functions/Function1;

    iget-object v3, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/ui/Modifier;

    iget-object v4, p0, Lio/github/cold577/sleepydouyin/GlassNavigationKt$$ExternalSyntheticLambda0;->f$4:Lcom/kyant/backdrop/Backdrop;

    move-object v5, p1

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lio/github/cold577/sleepydouyin/GlassNavigationKt;->GlassNavigation$lambda$1(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lcom/kyant/backdrop/Backdrop;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
