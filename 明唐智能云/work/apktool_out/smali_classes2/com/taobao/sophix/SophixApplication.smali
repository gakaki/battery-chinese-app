.class public Lcom/taobao/sophix/SophixApplication;
.super Landroid/app/Application;
.source "Sophix"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    .line 15
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 16
    invoke-static {}, Lcom/taobao/sophix/SophixManager;->getInstance()Lcom/taobao/sophix/SophixManager;

    move-result-object v0

    check-cast v0, Lcom/taobao/sophix/a/e;

    invoke-virtual {v0}, Lcom/taobao/sophix/a/e;->b()V

    return-void
.end method
