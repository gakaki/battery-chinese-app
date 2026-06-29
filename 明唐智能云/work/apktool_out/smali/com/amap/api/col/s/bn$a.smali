.class final Lcom/amap/api/col/s/bn$a;
.super Ljava/util/TimerTask;
.source "NearbySearchCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/s/bn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/s/bn;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/s/bn;)V
    .locals 0

    .line 406
    iput-object p1, p0, Lcom/amap/api/col/s/bn$a;->a:Lcom/amap/api/col/s/bn;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/s/bn;B)V
    .locals 0

    .line 406
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bn$a;-><init>(Lcom/amap/api/col/s/bn;)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 412
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bn$a;->a:Lcom/amap/api/col/s/bn;

    invoke-static {v0}, Lcom/amap/api/col/s/bn;->d(Lcom/amap/api/col/s/bn;)Lcom/amap/api/services/nearby/UploadInfoCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 413
    iget-object v0, p0, Lcom/amap/api/col/s/bn$a;->a:Lcom/amap/api/col/s/bn;

    invoke-static {v0}, Lcom/amap/api/col/s/bn;->d(Lcom/amap/api/col/s/bn;)Lcom/amap/api/services/nearby/UploadInfoCallback;

    move-result-object v0

    .line 414
    invoke-interface {v0}, Lcom/amap/api/services/nearby/UploadInfoCallback;->OnUploadInfoCallback()Lcom/amap/api/services/nearby/UploadInfo;

    move-result-object v0

    .line 415
    iget-object v1, p0, Lcom/amap/api/col/s/bn$a;->a:Lcom/amap/api/col/s/bn;

    invoke-static {v1, v0}, Lcom/amap/api/col/s/bn;->b(Lcom/amap/api/col/s/bn;Lcom/amap/api/services/nearby/UploadInfo;)I

    move-result v0

    .line 416
    iget-object v1, p0, Lcom/amap/api/col/s/bn$a;->a:Lcom/amap/api/col/s/bn;

    invoke-static {v1}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;

    move-result-object v1

    .line 417
    invoke-virtual {v1}, Lcom/amap/api/col/s/y;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    const/16 v2, 0xa

    .line 418
    iput v2, v1, Landroid/os/Message;->arg1:I

    .line 419
    iget-object v2, p0, Lcom/amap/api/col/s/bn$a;->a:Lcom/amap/api/col/s/bn;

    invoke-static {v2}, Lcom/amap/api/col/s/bn;->b(Lcom/amap/api/col/s/bn;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 420
    iput v0, v1, Landroid/os/Message;->what:I

    .line 421
    iget-object v0, p0, Lcom/amap/api/col/s/bn$a;->a:Lcom/amap/api/col/s/bn;

    invoke-static {v0}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/y;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "NearbySearch"

    const-string v2, "UpdateDataTask"

    .line 425
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
