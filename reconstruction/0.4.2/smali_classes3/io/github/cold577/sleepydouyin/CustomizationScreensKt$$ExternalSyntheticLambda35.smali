.class public final synthetic Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lio/github/cold577/sleepydouyin/ModuleAppState;Ljava/lang/String;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;->f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iput-object p2, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;->f$1:Ljava/lang/String;

    iput p3, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;->f$2:I

    iput p4, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;->f$0:Lio/github/cold577/sleepydouyin/ModuleAppState;

    iget-object v1, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;->f$1:Ljava/lang/String;

    iget v2, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;->f$2:I

    iget p0, p0, Lio/github/cold577/sleepydouyin/CustomizationScreensKt$$ExternalSyntheticLambda35;->f$3:I

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, v1, v2, p0, p1}, Lio/github/cold577/sleepydouyin/CustomizationScreensKt;->$r8$lambda$jSaZNVru_EiTWBbPWMXEClXwp9o(Lio/github/cold577/sleepydouyin/ModuleAppState;Ljava/lang/String;IIF)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
