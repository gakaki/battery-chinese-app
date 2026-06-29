.class final Lcom/amap/api/col/3sl/hq$a;
.super Ljava/util/TimerTask;
.source "NearbySearchCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/hq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/hq;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3sl/hq;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hq$a;->a:Lcom/amap/api/col/3sl/hq;

    .line 406
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/3sl/hq;B)V
    .locals 0

    .line 406
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/hq$a;-><init>(Lcom/amap/api/col/3sl/hq;)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hq$a;->a:Lcom/amap/api/col/3sl/hq;

    .line 412
    invoke-static {v0}, Lcom/amap/api/col/3sl/hq;->d(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/services/nearby/UploadInfoCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/hq$a;->a:Lcom/amap/api/col/3sl/hq;

    .line 413
    invoke-static {v0}, Lcom/amap/api/col/3sl/hq;->d(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/services/nearby/UploadInfoCallback;

    move-result-object v0

    .line 414
    invoke-interface {v0}, Lcom/amap/api/services/nearby/UploadInfoCallback;->OnUploadInfoCallback()Lcom/amap/api/services/nearby/UploadInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$a;->a:Lcom/amap/api/col/3sl/hq;

    .line 415
    invoke-static {v1, v0}, Lcom/amap/api/col/3sl/hq;->b(Lcom/amap/api/col/3sl/hq;Lcom/amap/api/services/nearby/UploadInfo;)I

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$a;->a:Lcom/amap/api/col/3sl/hq;

    .line 416
    invoke-static {v1}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v1

    .line 417
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    const/16 v2, 0xa

    .line 418
    iput v2, v1, Landroid/os/Message;->arg1:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hq$a;->a:Lcom/amap/api/col/3sl/hq;

    .line 419
    invoke-static {v2}, Lcom/amap/api/col/3sl/hq;->b(Lcom/amap/api/col/3sl/hq;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 420
    iput v0, v1, Landroid/os/Message;->what:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/hq$a;->a:Lcom/amap/api/col/3sl/hq;

    .line 421
    invoke-static {v0}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/gb;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "NearbySearch"

    const-string v2, "UpdateDataTask"

    .line 425
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
