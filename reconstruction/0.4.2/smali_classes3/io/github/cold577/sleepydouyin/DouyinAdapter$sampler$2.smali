.class final synthetic Lio/github/cold577/sleepydouyin/DouyinAdapter$sampler$2;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "DouyinAdapter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/DouyinAdapter;-><init>(Landroid/app/Activity;Ljava/lang/String;Lio/github/cold577/sleepydouyin/VideoSurfaceResolver;Lkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1018
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x530
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 7

    const-class v3, Lio/github/cold577/sleepydouyin/DouyinAdapter;

    const-string/jumbo v5, "watchSources()V"

    const/4 v6, 0x0

    const/4 v1, 0x0

    const-string/jumbo v4, "watchSources"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 29
    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/DouyinAdapter$sampler$2;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DouyinAdapter$sampler$2;->receiver:Ljava/lang/Object;

    check-cast p0, Lio/github/cold577/sleepydouyin/DouyinAdapter;

    .line 29
    invoke-static {p0}, Lio/github/cold577/sleepydouyin/DouyinAdapter;->access$watchSources(Lio/github/cold577/sleepydouyin/DouyinAdapter;)V

    return-void
.end method
