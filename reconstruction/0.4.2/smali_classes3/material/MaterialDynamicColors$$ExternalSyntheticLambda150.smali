.class public final synthetic Lmaterial/MaterialDynamicColors$$ExternalSyntheticLambda150;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lmaterial/MaterialDynamicColors;


# direct methods
.method public synthetic constructor <init>(Lmaterial/MaterialDynamicColors;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmaterial/MaterialDynamicColors$$ExternalSyntheticLambda150;->f$0:Lmaterial/MaterialDynamicColors;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lmaterial/MaterialDynamicColors$$ExternalSyntheticLambda150;->f$0:Lmaterial/MaterialDynamicColors;

    check-cast p1, Lmaterial/DynamicScheme;

    invoke-static {p0, p1}, Lmaterial/MaterialDynamicColors;->$r8$lambda$x6NZqXzIJyh8fd9q8Xv2nL9-lyU(Lmaterial/MaterialDynamicColors;Lmaterial/DynamicScheme;)Lmaterial/ToneDeltaPair;

    move-result-object p0

    return-object p0
.end method
