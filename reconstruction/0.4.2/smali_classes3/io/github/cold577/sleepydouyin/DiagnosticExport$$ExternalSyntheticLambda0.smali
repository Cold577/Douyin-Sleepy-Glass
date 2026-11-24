.class public final synthetic Lio/github/cold577/sleepydouyin/DiagnosticExport$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Process;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Process;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Process;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Process;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/DiagnosticExport;->readRoot$lambda$1(Ljava/lang/Process;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
