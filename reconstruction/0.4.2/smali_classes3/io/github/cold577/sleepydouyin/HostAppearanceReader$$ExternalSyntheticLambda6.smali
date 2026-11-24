.class public final synthetic Lio/github/cold577/sleepydouyin/HostAppearanceReader$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/cold577/sleepydouyin/HostAppearanceReader$$ExternalSyntheticLambda6;->f$0:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lio/github/cold577/sleepydouyin/HostAppearanceReader$$ExternalSyntheticLambda6;->f$0:Landroid/content/SharedPreferences;

    invoke-static {p0}, Lio/github/cold577/sleepydouyin/HostAppearanceReader;->connectFramework$lambda$0(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
