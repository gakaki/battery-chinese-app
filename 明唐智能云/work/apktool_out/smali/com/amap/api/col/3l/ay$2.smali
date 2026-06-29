.class final Lcom/amap/api/col/3l/ay$2;
.super Lcom/amap/api/col/3l/je;
.source "OfflineDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/ay;->a(Lcom/amap/api/col/3l/ax;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ax;

.field final synthetic b:Z

.field final synthetic c:Lcom/amap/api/col/3l/ay;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/ay;Lcom/amap/api/col/3l/ax;Z)V
    .locals 0

    .line 555
    iput-object p1, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    iput-object p2, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    iput-boolean p3, p0, Lcom/amap/api/col/3l/ay$2;->b:Z

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 3

    .line 560
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->c()Lcom/amap/api/col/3l/cb;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    iget-object v1, v1, Lcom/amap/api/col/3l/ax;->a:Lcom/amap/api/col/3l/cb;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 562
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->d(Lcom/amap/api/col/3l/ay;)Lcom/amap/api/col/3l/ay$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 563
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->d(Lcom/amap/api/col/3l/ay;)Lcom/amap/api/col/3l/ay$a;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/ay$a;->c(Lcom/amap/api/col/3l/ax;)V

    :cond_0
    return-void

    .line 567
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->getState()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    .line 568
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->getState()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 579
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    iget-object v0, v0, Lcom/amap/api/col/3l/ay;->g:Lcom/amap/api/col/3l/be;

    iget-object v1, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/be;->a(Lcom/amap/api/col/3l/ax;)V

    .line 581
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->d(Lcom/amap/api/col/3l/ay;)Lcom/amap/api/col/3l/ay$a;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 582
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->d(Lcom/amap/api/col/3l/ay;)Lcom/amap/api/col/3l/ay$a;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/ay$a;->c(Lcom/amap/api/col/3l/ax;)V

    goto :goto_1

    .line 570
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    iget-object v0, v0, Lcom/amap/api/col/3l/ay;->g:Lcom/amap/api/col/3l/be;

    iget-object v1, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/be;->a(Lcom/amap/api/col/3l/ax;)V

    .line 572
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ay$2;->b:Z

    if-eqz v0, :cond_4

    .line 573
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->d(Lcom/amap/api/col/3l/ay;)Lcom/amap/api/col/3l/ay$a;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 574
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$2;->c:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->d(Lcom/amap/api/col/3l/ay;)Lcom/amap/api/col/3l/ay$a;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/ay$2;->a:Lcom/amap/api/col/3l/ax;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/ay$a;->c(Lcom/amap/api/col/3l/ax;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_1
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "requestDelete"

    const-string v2, "removeExcecRunnable"

    .line 586
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
