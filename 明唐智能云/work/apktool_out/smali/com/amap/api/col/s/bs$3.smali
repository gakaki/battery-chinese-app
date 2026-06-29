.class final Lcom/amap/api/col/s/bs$3;
.super Ljava/lang/Object;
.source "RouteSearchCoreV2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/bs;->calculateRideRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;

.field final synthetic b:Lcom/amap/api/col/s/bs;


# direct methods
.method constructor <init>(Lcom/amap/api/col/s/bs;Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lcom/amap/api/col/s/bs$3;->b:Lcom/amap/api/col/s/bs;

    iput-object p2, p0, Lcom/amap/api/col/s/bs$3;->a:Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    const-string v0, "errorCode"

    const-string v1, "result"

    .line 234
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/col/s/y;->obtainMessage()Landroid/os/Message;

    move-result-object v2

    const/16 v3, 0x67

    .line 235
    iput v3, v2, Landroid/os/Message;->what:I

    const/16 v3, 0x65

    .line 236
    iput v3, v2, Landroid/os/Message;->arg1:I

    .line 237
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const/4 v4, 0x0

    .line 240
    :try_start_0
    iget-object v5, p0, Lcom/amap/api/col/s/bs$3;->b:Lcom/amap/api/col/s/bs;

    iget-object v6, p0, Lcom/amap/api/col/s/bs$3;->a:Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;

    invoke-virtual {v5, v6}, Lcom/amap/api/col/s/bs;->calculateRideRoute(Lcom/amap/api/services/route/RouteSearchV2$RideRouteQuery;)Lcom/amap/api/services/route/RideRouteResultV2;

    move-result-object v4

    const/16 v5, 0x3e8

    .line 241
    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/s/bs$3;->b:Lcom/amap/api/col/s/bs;

    invoke-static {v0}, Lcom/amap/api/col/s/bs;->a(Lcom/amap/api/col/s/bs;)Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;

    move-result-object v0

    iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 246
    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 247
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 248
    iget-object v0, p0, Lcom/amap/api/col/s/bs$3;->b:Lcom/amap/api/col/s/bs;

    invoke-static {v0}, Lcom/amap/api/col/s/bs;->b(Lcom/amap/api/col/s/bs;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 243
    :try_start_1
    invoke-virtual {v5}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v5

    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 245
    :goto_1
    iget-object v5, p0, Lcom/amap/api/col/s/bs$3;->b:Lcom/amap/api/col/s/bs;

    invoke-static {v5}, Lcom/amap/api/col/s/bs;->a(Lcom/amap/api/col/s/bs;)Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;

    move-result-object v5

    iput-object v5, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 246
    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 247
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 248
    iget-object v1, p0, Lcom/amap/api/col/s/bs$3;->b:Lcom/amap/api/col/s/bs;

    invoke-static {v1}, Lcom/amap/api/col/s/bs;->b(Lcom/amap/api/col/s/bs;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 249
    throw v0
.end method
