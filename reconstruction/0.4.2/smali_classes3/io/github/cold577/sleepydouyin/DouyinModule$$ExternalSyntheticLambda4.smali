.class public final synthetic Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/DouyinModule;

.field public final synthetic f$1:Ljava/lang/reflect/Method;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;->f$0:Lio/github/cold577/sleepydouyin/DouyinModule;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;->f$1:Ljava/lang/reflect/Method;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;->f$0:Lio/github/cold577/sleepydouyin/DouyinModule;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;->f$1:Ljava/lang/reflect/Method;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->hookChatLifecycle$lambda$0(Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;Ljava/lang/String;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
