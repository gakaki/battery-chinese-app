.class final Lcom/amap/api/col/3l/ay$b;
.super Landroid/os/Handler;
.source "OfflineDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/ay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ay;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/ay;Landroid/os/Looper;)V
    .locals 0

    .line 904
    iput-object p1, p0, Lcom/amap/api/col/3l/ay$b;->a:Lcom/amap/api/col/3l/ay;

    .line 905
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 914
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 915
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 916
    instance-of v0, p1, Lcom/amap/api/col/3l/ax;

    if-eqz v0, :cond_0

    .line 917
    check-cast p1, Lcom/amap/api/col/3l/ax;

    .line 918
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OfflineMapHandler handleMessage CitObj  name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/amap/api/col/3l/ax;->getCity()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " complete: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/ax;->getcompleteCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/ax;->getState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 920
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$b;->a:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->d(Lcom/amap/api/col/3l/ay;)Lcom/amap/api/col/3l/ay$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 921
    iget-object v0, p0, Lcom/amap/api/col/3l/ay$b;->a:Lcom/amap/api/col/3l/ay;

    invoke-static {v0}, Lcom/amap/api/col/3l/ay;->d(Lcom/amap/api/col/3l/ay;)Lcom/amap/api/col/3l/ay$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ay$a;->a(Lcom/amap/api/col/3l/ax;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 928
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
