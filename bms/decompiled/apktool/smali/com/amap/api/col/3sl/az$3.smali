.class final Lcom/amap/api/col/3sl/az$3;
.super Lcom/amap/api/col/3sl/me;
.source "OfflineDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/az;->f(Lcom/amap/api/col/3sl/ay;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ay;

.field final synthetic b:Lcom/amap/api/col/3sl/az;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/az;Lcom/amap/api/col/3sl/ay;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/az$3;->b:Lcom/amap/api/col/3sl/az;

    iput-object p2, p0, Lcom/amap/api/col/3sl/az$3;->a:Lcom/amap/api/col/3sl/ay;

    .line 815
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/az$3;->b:Lcom/amap/api/col/3sl/az;

    .line 819
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->e(Lcom/amap/api/col/3sl/az;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$3;->b:Lcom/amap/api/col/3sl/az;

    .line 822
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->b(Lcom/amap/api/col/3sl/az;)V

    .line 823
    new-instance v0, Lcom/amap/api/col/3sl/bb;

    iget-object v1, p0, Lcom/amap/api/col/3sl/az$3;->b:Lcom/amap/api/col/3sl/az;

    .line 824
    invoke-static {v1}, Lcom/amap/api/col/3sl/az;->c(Lcom/amap/api/col/3sl/az;)Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/amap/api/col/3sl/az;->d:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3sl/bb;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 825
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/bb;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3sl/ba;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/az$3;->b:Lcom/amap/api/col/3sl/az;

    .line 827
    invoke-static {v1}, Lcom/amap/api/col/3sl/az;->f(Lcom/amap/api/col/3sl/az;)Z

    .line 828
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ba;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$3;->b:Lcom/amap/api/col/3sl/az;

    .line 829
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/az;->c()V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/az$3;->a:Lcom/amap/api/col/3sl/ay;

    .line 833
    sget-object v1, Lcom/amap/api/col/3sl/az;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ay;->setVersion(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$3;->a:Lcom/amap/api/col/3sl/ay;

    .line 834
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->f()V
    :try_end_0
    .catch Lcom/amap/api/maps/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "OfflineDownloadManager"

    const-string v2, "startDownloadRunnable"

    .line 838
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    .line 836
    invoke-virtual {v0}, Lcom/amap/api/maps/AMapException;->printStackTrace()V

    return-void
.end method
