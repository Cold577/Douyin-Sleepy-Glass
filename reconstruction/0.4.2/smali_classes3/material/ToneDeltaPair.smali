.class public final Lmaterial/ToneDeltaPair;
.super Ljava/lang/Object;
.source "ToneDeltaPair.java"


# instance fields
.field private final delta:D

.field private final polarity:Lmaterial/TonePolarity;

.field private final roleA:Lmaterial/DynamicColor;

.field private final roleB:Lmaterial/DynamicColor;

.field private final stayTogether:Z


# direct methods
.method public constructor <init>(Lmaterial/DynamicColor;Lmaterial/DynamicColor;DLmaterial/TonePolarity;Z)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lmaterial/ToneDeltaPair;->roleA:Lmaterial/DynamicColor;

    .line 81
    iput-object p2, p0, Lmaterial/ToneDeltaPair;->roleB:Lmaterial/DynamicColor;

    .line 82
    iput-wide p3, p0, Lmaterial/ToneDeltaPair;->delta:D

    .line 83
    iput-object p5, p0, Lmaterial/ToneDeltaPair;->polarity:Lmaterial/TonePolarity;

    .line 84
    iput-boolean p6, p0, Lmaterial/ToneDeltaPair;->stayTogether:Z

    return-void
.end method


# virtual methods
.method public getDelta()D
    .locals 2

    .line 96
    iget-wide v0, p0, Lmaterial/ToneDeltaPair;->delta:D

    return-wide v0
.end method

.method public getPolarity()Lmaterial/TonePolarity;
    .locals 0

    .line 100
    iget-object p0, p0, Lmaterial/ToneDeltaPair;->polarity:Lmaterial/TonePolarity;

    return-object p0
.end method

.method public getRoleA()Lmaterial/DynamicColor;
    .locals 0

    .line 88
    iget-object p0, p0, Lmaterial/ToneDeltaPair;->roleA:Lmaterial/DynamicColor;

    return-object p0
.end method

.method public getRoleB()Lmaterial/DynamicColor;
    .locals 0

    .line 92
    iget-object p0, p0, Lmaterial/ToneDeltaPair;->roleB:Lmaterial/DynamicColor;

    return-object p0
.end method

.method public getStayTogether()Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lmaterial/ToneDeltaPair;->stayTogether:Z

    return p0
.end method
