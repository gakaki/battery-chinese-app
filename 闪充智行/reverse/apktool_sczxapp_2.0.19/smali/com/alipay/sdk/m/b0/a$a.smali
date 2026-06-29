.class public Lcom/alipay/sdk/m/b0/a$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alipay/sdk/m/b0/a;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/alipay/sdk/m/b0/a;


# direct methods
.method public constructor <init>(Lcom/alipay/sdk/m/b0/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    invoke-static {v0}, Lcom/alipay/sdk/m/b0/a;->c(Lcom/alipay/sdk/m/b0/a;)Lcom/alipay/sdk/m/b0/a$d;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    new-instance v1, Lcom/alipay/sdk/m/b0/a$d;

    iget-object v2, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    invoke-static {v2}, Lcom/alipay/sdk/m/b0/a;->a(Lcom/alipay/sdk/m/b0/a;)Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/alipay/sdk/m/b0/a$d;-><init>(Lcom/alipay/sdk/m/b0/a;Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/alipay/sdk/m/b0/a;->a(Lcom/alipay/sdk/m/b0/a;Lcom/alipay/sdk/m/b0/a$d;)Lcom/alipay/sdk/m/b0/a$d;

    .line 3
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    invoke-static {v0}, Lcom/alipay/sdk/m/b0/a;->c(Lcom/alipay/sdk/m/b0/a;)Lcom/alipay/sdk/m/b0/a$d;

    move-result-object v0

    iget-object v1, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    invoke-static {v1}, Lcom/alipay/sdk/m/b0/a;->d(Lcom/alipay/sdk/m/b0/a;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 6
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    invoke-static {v0}, Lcom/alipay/sdk/m/b0/a;->c(Lcom/alipay/sdk/m/b0/a;)Lcom/alipay/sdk/m/b0/a$d;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 7
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    invoke-static {v0}, Lcom/alipay/sdk/m/b0/a;->c(Lcom/alipay/sdk/m/b0/a;)Lcom/alipay/sdk/m/b0/a$d;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 8
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/a$a;->a:Lcom/alipay/sdk/m/b0/a;

    invoke-static {v0}, Lcom/alipay/sdk/m/b0/a;->e(Lcom/alipay/sdk/m/b0/a;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    .line 11
    invoke-static {v0}, Lcom/alipay/sdk/m/y/f;->a(Ljava/lang/Throwable;)V

    return-void
.end method
