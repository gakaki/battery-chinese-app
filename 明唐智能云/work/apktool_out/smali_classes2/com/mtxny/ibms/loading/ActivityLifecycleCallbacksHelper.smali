.class public abstract Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;
.super Ljava/lang/Object;
.source "ActivityLifecycleCallbacksHelper.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Landroid/content/ComponentCallbacks2;


# instance fields
.field private mApplication:Landroid/app/Application;

.field private mBackground:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/app/Application;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->attach(Landroid/app/Application;)V

    return-void
.end method


# virtual methods
.method public attach(Landroid/app/Application;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 25
    iput-object p1, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mApplication:Landroid/app/Application;

    .line 26
    invoke-virtual {p1, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 27
    iget-object p1, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mApplication:Landroid/app/Application;

    invoke-virtual {p1, p0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    :cond_0
    return-void
.end method

.method public detach()V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mApplication:Landroid/app/Application;

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {v0, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 34
    iget-object v0, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mApplication:Landroid/app/Application;

    invoke-virtual {v0, p0}, Landroid/app/Application;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mApplication:Landroid/app/Application;

    :cond_0
    return-void
.end method

.method public isAppFront()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mBackground:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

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

    .line 51
    iget-boolean p1, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mBackground:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 52
    iput-boolean p1, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mBackground:Z

    .line 53
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->onAppFront()V

    :cond_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onAppBackground()V
    .locals 0

    return-void
.end method

.method public onAppFront()V
    .locals 0

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 1

    const/16 v0, 0x14

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    .line 80
    iput-boolean p1, p0, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->mBackground:Z

    .line 81
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->onAppBackground()V

    :cond_0
    return-void
.end method
