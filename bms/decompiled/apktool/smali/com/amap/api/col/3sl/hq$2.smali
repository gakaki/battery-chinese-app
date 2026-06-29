.class final Lcom/amap/api/col/3sl/hq$2;
.super Ljava/lang/Object;
.source "NearbySearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/hq;->uploadNearbyInfoAsyn(Lcom/amap/api/services/nearby/UploadInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/nearby/UploadInfo;

.field final synthetic b:Lcom/amap/api/col/3sl/hq;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/hq;Lcom/amap/api/services/nearby/UploadInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hq$2;->b:Lcom/amap/api/col/3sl/hq;

    iput-object p2, p0, Lcom/amap/api/col/3sl/hq$2;->a:Lcom/amap/api/services/nearby/UploadInfo;

    .line 310
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hq$2;->b:Lcom/amap/api/col/3sl/hq;

    .line 314
    invoke-static {v0}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xa

    .line 315
    iput v1, v0, Landroid/os/Message;->arg1:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$2;->b:Lcom/amap/api/col/3sl/hq;

    .line 316
    invoke-static {v1}, Lcom/amap/api/col/3sl/hq;->b(Lcom/amap/api/col/3sl/hq;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$2;->b:Lcom/amap/api/col/3sl/hq;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hq$2;->a:Lcom/amap/api/services/nearby/UploadInfo;

    .line 317
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;Lcom/amap/api/services/nearby/UploadInfo;)I

    move-result v1

    .line 318
    iput v1, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$2;->b:Lcom/amap/api/col/3sl/hq;

    .line 319
    invoke-static {v1}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/amap/api/col/3sl/gb;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "NearbySearch"

    const-string v2, "uploadNearbyInfoAsyn"

    .line 321
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
