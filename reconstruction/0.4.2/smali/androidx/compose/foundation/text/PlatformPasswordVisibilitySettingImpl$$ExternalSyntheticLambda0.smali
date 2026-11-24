.class public final synthetic Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;

.field public final synthetic f$1:Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$registerObserver$observer$1;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$registerObserver$observer$1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;

    iput-object p2, p0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$registerObserver$observer$1;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;

    iget-object p0, p0, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$registerObserver$observer$1;

    invoke-static {v0, p0}, Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;->registerObserver$lambda$0(Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl;Landroidx/compose/foundation/text/PlatformPasswordVisibilitySettingImpl$registerObserver$observer$1;)V

    return-void
.end method
