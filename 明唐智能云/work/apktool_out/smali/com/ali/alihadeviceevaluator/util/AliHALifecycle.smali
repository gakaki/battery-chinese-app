.class public Lcom/ali/alihadeviceevaluator/util/AliHALifecycle;
.super Ljava/lang/Object;
.source "AliHALifecycle.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field private mActivityCount:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput v0, p0, Lcom/ali/alihadeviceevaluator/util/AliHALifecycle;->mActivityCount:I

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    .line 17
    iget p1, p0, Lcom/ali/alihadeviceevaluator/util/AliHALifecycle;->mActivityCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ali/alihadeviceevaluator/util/AliHALifecycle;->mActivityCount:I

    if-ne v0, p1, :cond_0

    .line 19
    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->onAppForeGround()V

    :cond_0
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    .line 34
    iget p1, p0, Lcom/ali/alihadeviceevaluator/util/AliHALifecycle;->mActivityCount:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/ali/alihadeviceevaluator/util/AliHALifecycle;->mActivityCount:I

    if-nez p1, :cond_0

    .line 36
    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->onAppBackGround()V

    :cond_0
    return-void
.end method
