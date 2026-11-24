.class final Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1$2;
.super Ljava/lang/Object;
.source "ModuleScreens.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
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


# instance fields
.field final synthetic $sceneSignal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;


# direct methods
.method constructor <init>(Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;)V
    .locals 0

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1$2;->$sceneSignal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 117
    check-cast p1, Lkotlin/Triple;

    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1$2;->emit(Lkotlin/Triple;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(Lkotlin/Triple;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/Triple<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 117
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/ModuleScreensKt$SleepyModuleApp$1$4$1$2$2$1$1$2;->$sceneSignal:Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;

    invoke-virtual {p0}, Lcom/lingion/sleepy/ui/component/liquidglass/BackdropContentSignal;->notifyContentChanged()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
