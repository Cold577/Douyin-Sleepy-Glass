.class public final synthetic Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


# instance fields
.field public final synthetic f$0:Ljava/lang/reflect/Method;

.field public final synthetic f$1:Lio/github/cold577/sleepydouyin/DouyinModule;

.field public final synthetic f$2:Ljava/lang/reflect/Method;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/reflect/Method;Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;->f$0:Ljava/lang/reflect/Method;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;->f$1:Lio/github/cold577/sleepydouyin/DouyinModule;

    iput-object p3, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;->f$2:Ljava/lang/reflect/Method;

    return-void
.end method


# virtual methods
.method public final intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;->f$0:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;->f$1:Lio/github/cold577/sleepydouyin/DouyinModule;

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DouyinModule$$ExternalSyntheticLambda12;->f$2:Ljava/lang/reflect/Method;

    invoke-static {v0, v1, p0, p1}, Lio/github/cold577/sleepydouyin/DouyinModule;->$r8$lambda$XFTJpWk9zNByhfGn31lPWJR1MR8(Ljava/lang/reflect/Method;Lio/github/cold577/sleepydouyin/DouyinModule;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
