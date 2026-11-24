.class public final Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;
.super Ljava/lang/Object;
.source "DiagnosticExport.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/cold577/sleepydouyin/DiagnosticExport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Archive"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000c\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0014\u0010\u000f\u001a\u00020\u00052\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0011\u001a\u00020\u0012H\u00d6\u0081\u0004J\n\u0010\u0013\u001a\u00020\u0014H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00ca\u0001\u000c\u0008\u0016\u0012\u0008\u0008\u0017\u0012\u0004\u0008\u0003\u0010\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;",
        "",
        "file",
        "Ljava/io/File;",
        "hasRoot",
        "",
        "<init>",
        "(Ljava/io/File;Z)V",
        "getFile",
        "()Ljava/io/File;",
        "getHasRoot",
        "()Z",
        "component1",
        "component2",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "douyin-module",
        "Landroidx/compose/runtime/internal/StabilityInferred;",
        "parameters"
    }
    k = 0x1
    mv = {
        0x2,
        0x4,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final file:Ljava/io/File;

.field private final hasRoot:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Z)V
    .locals 1

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->file:Ljava/io/File;

    iput-boolean p2, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->hasRoot:Z

    return-void
.end method

.method public static synthetic copy$default(Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;Ljava/io/File;ZILjava/lang/Object;)Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->file:Ljava/io/File;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-boolean p2, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->hasRoot:Z

    :cond_1
    invoke-virtual {p0, p1, p2}, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->copy(Ljava/io/File;Z)Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->file:Ljava/io/File;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->hasRoot:Z

    return p0
.end method

.method public final copy(Ljava/io/File;Z)Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;
    .locals 0

    const-string p0, "file"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;

    invoke-direct {p0, p1, p2}, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;-><init>(Ljava/io/File;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->file:Ljava/io/File;

    iget-object v3, p1, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->file:Ljava/io/File;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->hasRoot:Z

    iget-boolean p1, p1, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->hasRoot:Z

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getFile()Ljava/io/File;
    .locals 0

    .line 34
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->file:Ljava/io/File;

    return-object p0
.end method

.method public final getHasRoot()Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->hasRoot:Z

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->hasRoot:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->file:Ljava/io/File;

    iget-boolean p0, p0, Lio/github/cold577/sleepydouyin/DiagnosticExport$Archive;->hasRoot:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Archive(file="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasRoot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
