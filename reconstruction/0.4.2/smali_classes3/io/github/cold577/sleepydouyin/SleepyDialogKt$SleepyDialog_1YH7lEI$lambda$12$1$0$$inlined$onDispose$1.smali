.class public final Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$1$0$$inlined$onDispose$1;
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
    value = "SMAP\nEffects.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Effects.kt\nandroidx/compose/runtime/DisposableEffectScope$onDispose$1\n+ 2 SleepyDialog.kt\nio/github/cold577/sleepydouyin/SleepyDialogKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,776:1\n98#2:777\n99#2,2:779\n1#3:778\n*E\n"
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
.field final synthetic $focusListener$inlined:Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;

.field final synthetic $frameRate$inlined:Lio/github/cold577/sleepydouyin/GlassFrameRate;

.field final synthetic $observer$inlined:Landroid/view/ViewTreeObserver;


# direct methods
.method public constructor <init>(Landroid/view/ViewTreeObserver;Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;Lio/github/cold577/sleepydouyin/GlassFrameRate;)V
    .locals 0

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$1$0$$inlined$onDispose$1;->$observer$inlined:Landroid/view/ViewTreeObserver;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$1$0$$inlined$onDispose$1;->$focusListener$inlined:Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$1$0$$inlined$onDispose$1;->$frameRate$inlined:Lio/github/cold577/sleepydouyin/GlassFrameRate;

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 777
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$1$0$$inlined$onDispose$1;->$observer$inlined:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$1$0$$inlined$onDispose$1;->$focusListener$inlined:Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 779
    :cond_1
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/SleepyDialogKt$SleepyDialog_1YH7lEI$lambda$12$1$0$$inlined$onDispose$1;->$frameRate$inlined:Lio/github/cold577/sleepydouyin/GlassFrameRate;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lio/github/cold577/sleepydouyin/GlassFrameRate;->restore()V

    :cond_2
    return-void
.end method
