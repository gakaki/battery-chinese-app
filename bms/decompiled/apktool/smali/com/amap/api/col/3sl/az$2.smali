.class final Lcom/amap/api/col/3sl/az$2;
.super Lcom/amap/api/col/3sl/me;
.source "OfflineDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/az;->a(Lcom/amap/api/col/3sl/ay;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ay;

.field final synthetic b:Z

.field final synthetic c:Lcom/amap/api/col/3sl/az;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/az;Lcom/amap/api/col/3sl/ay;Z)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    iput-object p2, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    iput-boolean p3, p0, Lcom/amap/api/col/3sl/az$2;->b:Z

    .line 555
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    .line 560
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->c()Lcom/amap/api/col/3sl/cc;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ay;->a:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    .line 562
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->d(Lcom/amap/api/col/3sl/az;)Lcom/amap/api/col/3sl/az$a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    .line 563
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->d(Lcom/amap/api/col/3sl/az;)Lcom/amap/api/col/3sl/az$a;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/az$a;->c(Lcom/amap/api/col/3sl/ay;)V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    .line 567
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->getState()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    .line 568
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->getState()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    .line 579
    iget-object v0, v0, Lcom/amap/api/col/3sl/az;->g:Lcom/amap/api/col/3sl/bf;

    iget-object v1, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/bf;->a(Lcom/amap/api/col/3sl/ay;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    .line 581
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->d(Lcom/amap/api/col/3sl/az;)Lcom/amap/api/col/3sl/az$a;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    .line 582
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->d(Lcom/amap/api/col/3sl/az;)Lcom/amap/api/col/3sl/az$a;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/az$a;->c(Lcom/amap/api/col/3sl/ay;)V

    goto :goto_1

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    .line 570
    iget-object v0, v0, Lcom/amap/api/col/3sl/az;->g:Lcom/amap/api/col/3sl/bf;

    iget-object v1, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/bf;->a(Lcom/amap/api/col/3sl/ay;)V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/az$2;->b:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    .line 573
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->d(Lcom/amap/api/col/3sl/az;)Lcom/amap/api/col/3sl/az$a;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/az$2;->c:Lcom/amap/api/col/3sl/az;

    .line 574
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->d(Lcom/amap/api/col/3sl/az;)Lcom/amap/api/col/3sl/az$a;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/az$2;->a:Lcom/amap/api/col/3sl/ay;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/az$a;->c(Lcom/amap/api/col/3sl/ay;)V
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
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
