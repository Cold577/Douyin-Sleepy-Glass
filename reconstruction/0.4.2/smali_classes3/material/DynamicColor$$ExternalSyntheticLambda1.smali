.class public final synthetic Lmaterial/DynamicColor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lmaterial/Hct;


# direct methods
.method public synthetic constructor <init>(Lmaterial/Hct;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmaterial/DynamicColor$$ExternalSyntheticLambda1;->f$0:Lmaterial/Hct;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lmaterial/DynamicColor$$ExternalSyntheticLambda1;->f$0:Lmaterial/Hct;

    check-cast p1, Lmaterial/DynamicScheme;

    invoke-static {p0, p1}, Lmaterial/DynamicColor;->lambda$fromArgb$1(Lmaterial/Hct;Lmaterial/DynamicScheme;)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method
