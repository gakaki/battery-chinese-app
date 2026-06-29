.class public abstract Lcom/mtxny/ibms/base/BaseAct;
.super Landroid/app/Activity;
.source "BaseAct.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public addActivity(Landroid/app/Activity;)V
    .locals 1

    .line 29
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    if-eqz v0, :cond_0

    .line 30
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/BaseApplication;->addActivity(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 17
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 18
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 20
    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/StatusBarUtil;->darkMode(Landroid/app/Activity;Z)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 25
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
