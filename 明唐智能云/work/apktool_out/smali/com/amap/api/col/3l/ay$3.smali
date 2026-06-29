.class final Lcom/amap/api/col/3l/ay$3;
.super Lcom/amap/api/col/3l/je;
.source "OfflineDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/ay;->f(Lcom/amap/api/col/3l/ax;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ax;

.field final synthetic b:Lcom/amap/api/col/3l/ay;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/ay;Lcom/amap/api/col/3l/ax;)V
    .locals 0

    .line 815
    iput-object p1, p0, Lcom/amap/api/col/3l/ay$3;->b:Lcom/amap/api/col/3l/ay;

    iput-object p2, p0, Lcom/amap/api/col/3l/ay$3;->a:Lcom/amap/api/col/3l/ax;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 3

    .line 819
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$3;->b:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->e(Lcom/amap/api/col/3l/ay;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 822
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$3;->b:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->b(Lcom/amap/api/col/3l/ay;)V

    .line 823
    new-instance v0, Lcom/amap/api/col/3l/ba;

    iget-object v1, p0, Lcom/amap/api/col/3l/ay$3;->b:Lcom/amap/api/col/3l/ay;

    .line 824
    invoke-static {v1}, Lcom/amap/api/col/3l/ay;->c(Lcom/amap/api/col/3l/ay;)Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/amap/api/col/3l/ay;->d:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3l/ba;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 825
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ba;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3l/az;

    if-eqz v0, :cond_0

    .line 827
    iget-object v1, p0, Lcom/amap/api/col/3l/ay$3;->b:Lcom/amap/api/col/3l/ay;

    invoke-static {v1}, Lcom/amap/api/col/3l/ay;->f(Lcom/amap/api/col/3l/ay;)Z

    .line 828
    invoke-virtual {v0}, Lcom/amap/api/col/3l/az;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 829
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$3;->b:Lcom/amap/api/col/3l/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ay;->c()V

    .line 833
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$3;->a:Lcom/amap/api/col/3l/ax;

    sget-object v1, Lcom/amap/api/col/3l/ay;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ax;->setVersion(Ljava/lang/String;)V

    .line 834
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$3;->a:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->f()V
    :try_end_0
    .catch Lcom/amap/api/maps/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "OfflineDownloadManager"

    const-string v2, "startDownloadRunnable"

    .line 838
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    .line 836
    invoke-virtual {v0}, Lcom/amap/api/maps/AMapException;->printStackTrace()V

    return-void
.end method
