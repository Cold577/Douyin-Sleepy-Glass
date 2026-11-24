.class final Lio/github/cold577/sleepydouyin/DockInputState;
.super Ljava/lang/Object;
.source "ModuleSleepyDock.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\u0005\u00a8\u0006\t"
    }
    d2 = {
        "Lio/github/cold577/sleepydouyin/DockInputState;",
        "",
        "selected",
        "",
        "<init>",
        "(I)V",
        "getSelected",
        "()I",
        "setSelected",
        "douyin-module"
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
.field private selected:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lio/github/cold577/sleepydouyin/DockInputState;->selected:I

    return-void
.end method


# virtual methods
.method public final getSelected()I
    .locals 0

    .line 162
    iget p0, p0, Lio/github/cold577/sleepydouyin/DockInputState;->selected:I

    return p0
.end method

.method public final setSelected(I)V
    .locals 0

    .line 162
    iput p1, p0, Lio/github/cold577/sleepydouyin/DockInputState;->selected:I

    return-void
.end method
