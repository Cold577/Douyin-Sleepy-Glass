.class public final Lmaterial/Hct;
.super Ljava/lang/Object;
.source "Hct.java"


# instance fields
.field private argb:I

.field private chroma:D

.field private hue:D

.field private tone:D


# direct methods
.method private constructor <init>(I)V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    invoke-direct {p0, p1}, Lmaterial/Hct;->setInternalState(I)V

    return-void
.end method

.method public static from(DDD)Lmaterial/Hct;
    .locals 0

    .line 51
    invoke-static/range {p0 .. p5}, Lmaterial/HctSolver;->solveToInt(DDD)I

    move-result p0

    .line 52
    new-instance p1, Lmaterial/Hct;

    invoke-direct {p1, p0}, Lmaterial/Hct;-><init>(I)V

    return-object p1
.end method

.method public static fromInt(I)Lmaterial/Hct;
    .locals 1

    .line 62
    new-instance v0, Lmaterial/Hct;

    invoke-direct {v0, p0}, Lmaterial/Hct;-><init>(I)V

    return-object v0
.end method

.method private setInternalState(I)V
    .locals 3

    .line 146
    iput p1, p0, Lmaterial/Hct;->argb:I

    .line 147
    invoke-static {p1}, Lmaterial/Cam16;->fromInt(I)Lmaterial/Cam16;

    move-result-object v0

    .line 148
    invoke-virtual {v0}, Lmaterial/Cam16;->getHue()D

    move-result-wide v1

    iput-wide v1, p0, Lmaterial/Hct;->hue:D

    .line 149
    invoke-virtual {v0}, Lmaterial/Cam16;->getChroma()D

    move-result-wide v0

    iput-wide v0, p0, Lmaterial/Hct;->chroma:D

    .line 150
    invoke-static {p1}, Lmaterial/ColorUtils;->lstarFromArgb(I)D

    move-result-wide v0

    iput-wide v0, p0, Lmaterial/Hct;->tone:D

    return-void
.end method


# virtual methods
.method public getChroma()D
    .locals 2

    .line 74
    iget-wide v0, p0, Lmaterial/Hct;->chroma:D

    return-wide v0
.end method

.method public getHue()D
    .locals 2

    .line 70
    iget-wide v0, p0, Lmaterial/Hct;->hue:D

    return-wide v0
.end method

.method public getTone()D
    .locals 2

    .line 78
    iget-wide v0, p0, Lmaterial/Hct;->tone:D

    return-wide v0
.end method

.method public inViewingConditions(Lmaterial/ViewingConditions;)Lmaterial/Hct;
    .locals 7

    .line 130
    invoke-virtual {p0}, Lmaterial/Hct;->toInt()I

    move-result p0

    invoke-static {p0}, Lmaterial/Cam16;->fromInt(I)Lmaterial/Cam16;

    move-result-object p0

    const/4 v0, 0x0

    .line 131
    invoke-virtual {p0, p1, v0}, Lmaterial/Cam16;->xyzInViewingConditions(Lmaterial/ViewingConditions;[D)[D

    move-result-object p0

    const/4 p1, 0x0

    .line 134
    aget-wide v0, p0, p1

    const/4 p1, 0x1

    aget-wide v2, p0, p1

    const/4 v4, 0x2

    aget-wide v4, p0, v4

    sget-object v6, Lmaterial/ViewingConditions;->DEFAULT:Lmaterial/ViewingConditions;

    .line 135
    invoke-static/range {v0 .. v6}, Lmaterial/Cam16;->fromXyzInViewingConditions(DDDLmaterial/ViewingConditions;)Lmaterial/Cam16;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Lmaterial/Cam16;->getHue()D

    move-result-wide v1

    invoke-virtual {v0}, Lmaterial/Cam16;->getChroma()D

    move-result-wide v3

    aget-wide p0, p0, p1

    invoke-static {p0, p1}, Lmaterial/ColorUtils;->lstarFromY(D)D

    move-result-wide v5

    .line 141
    invoke-static/range {v1 .. v6}, Lmaterial/Hct;->from(DDD)Lmaterial/Hct;

    move-result-object p0

    return-object p0
.end method

.method public setChroma(D)V
    .locals 6

    .line 102
    iget-wide v0, p0, Lmaterial/Hct;->hue:D

    iget-wide v4, p0, Lmaterial/Hct;->tone:D

    move-wide v2, p1

    invoke-static/range {v0 .. v5}, Lmaterial/HctSolver;->solveToInt(DDD)I

    move-result p1

    invoke-direct {p0, p1}, Lmaterial/Hct;->setInternalState(I)V

    return-void
.end method

.method public setHue(D)V
    .locals 6

    .line 92
    iget-wide v2, p0, Lmaterial/Hct;->chroma:D

    iget-wide v4, p0, Lmaterial/Hct;->tone:D

    move-wide v0, p1

    invoke-static/range {v0 .. v5}, Lmaterial/HctSolver;->solveToInt(DDD)I

    move-result p1

    invoke-direct {p0, p1}, Lmaterial/Hct;->setInternalState(I)V

    return-void
.end method

.method public setTone(D)V
    .locals 6

    .line 112
    iget-wide v0, p0, Lmaterial/Hct;->hue:D

    iget-wide v2, p0, Lmaterial/Hct;->chroma:D

    move-wide v4, p1

    invoke-static/range {v0 .. v5}, Lmaterial/HctSolver;->solveToInt(DDD)I

    move-result p1

    invoke-direct {p0, p1}, Lmaterial/Hct;->setInternalState(I)V

    return-void
.end method

.method public toInt()I
    .locals 0

    .line 82
    iget p0, p0, Lmaterial/Hct;->argb:I

    return p0
.end method
