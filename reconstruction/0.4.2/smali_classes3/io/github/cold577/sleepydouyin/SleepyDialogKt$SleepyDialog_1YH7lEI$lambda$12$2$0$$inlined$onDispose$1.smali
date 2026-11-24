.class public final Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$2$0$$inlined$onDispose$1;
.super Ljava/lang/Object;
.source "Effects.kt"

# interfaces
.implements Landroidx/compose/runtime/DisposableEffectResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/cold577/sleepydouyin/SleepyDialogKt;->SleepyDialog-1YH7lEI(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Ljava/lang/String;JLjava/lang/String;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEffects.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Effects.kt\nandroidx/compose/runtime/DisposableEffectScope$onDispose$1\n+ 2 SleepyDialog.kt\nio/github/cold577/sleepydouyin/SleepyDialogKt\n*L\n1#1,776:1\n105#2:777\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004\u00b8\u0006\u0000"
    }
    d2 = {
        "androidx/compose/runtime/DisposableEffectScope$onDispose$1",
        "Landroidx/compose/runtime/DisposableEffectResult;",
        "dispose",
        "",
        "runtime"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $previous$inlined:Ljava/lang/Float;

.field final synthetic $window$inlined:Landroid/view/Window;


# direct methods
.method public constructor <init>(Ljava/lang/Float;Landroid/view/Window;)V
    .locals 0

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$2$0$$inlined$onDispose$1;->$previous$inlined:Ljava/lang/Float;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$2$0$$inlined$onDispose$1;->$window$inlined:Landroid/view/Window;

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 1

    .line 777
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$2$0$$inlined$onDispose$1;->$previous$inlined:Ljava/lang/Float;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$2$0$$inlined$onDispose$1;->$window$inlined:Landroid/view/Window;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setDimAmount(F)V

    :cond_0
    return-void
.end method
