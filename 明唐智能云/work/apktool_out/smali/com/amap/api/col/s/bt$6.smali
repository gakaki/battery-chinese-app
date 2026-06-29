.class final Lcom/amap/api/col/s/bt$6;
.super Ljava/lang/Object;
.source "ShareSearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/bt;->searchLocationShareUrlAsyn(Lcom/amap/api/services/core/LatLonSharePoint;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/core/LatLonSharePoint;

.field final synthetic b:Lcom/amap/api/col/s/bt;


# direct methods
.method constructor <init>(Lcom/amap/api/col/s/bt;Lcom/amap/api/services/core/LatLonSharePoint;)V
    .locals 0

    .line 397
    iput-object p1, p0, Lcom/amap/api/col/s/bt$6;->b:Lcom/amap/api/col/s/bt;

    iput-object p2, p0, Lcom/amap/api/col/s/bt$6;->a:Lcom/amap/api/services/core/LatLonSharePoint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 399
    iget-object v0, p0, Lcom/amap/api/col/s/bt$6;->b:Lcom/amap/api/col/s/bt;

    invoke-static {v0}, Lcom/amap/api/col/s/bt;->a(Lcom/amap/api/col/s/bt;)Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 402
    :cond_0
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/s/y;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xb

    .line 403
    iput v1, v0, Landroid/os/Message;->arg1:I

    const/16 v1, 0x44d

    .line 404
    iput v1, v0, Landroid/os/Message;->what:I

    .line 405
    iget-object v1, p0, Lcom/amap/api/col/s/bt$6;->b:Lcom/amap/api/col/s/bt;

    invoke-static {v1}, Lcom/amap/api/col/s/bt;->a(Lcom/amap/api/col/s/bt;)Lcom/amap/api/services/share/ShareSearch$OnShareSearchListener;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 407
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/s/bt$6;->b:Lcom/amap/api/col/s/bt;

    iget-object v2, p0, Lcom/amap/api/col/s/bt$6;->a:Lcom/amap/api/services/core/LatLonSharePoint;

    invoke-virtual {v1, v2}, Lcom/amap/api/col/s/bt;->searchLocationShareUrl(Lcom/amap/api/services/core/LatLonSharePoint;)Ljava/lang/String;

    move-result-object v1

    .line 408
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "shareurlkey"

    .line 409
    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    invoke-virtual {v0, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    const/16 v1, 0x3e8

    .line 411
    iput v1, v0, Landroid/os/Message;->arg2:I
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 415
    :goto_0
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/amap/api/col/s/y;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 413
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg2:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 415
    :goto_1
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/amap/api/col/s/y;->sendMessage(Landroid/os/Message;)Z

    .line 416
    throw v1
.end method
