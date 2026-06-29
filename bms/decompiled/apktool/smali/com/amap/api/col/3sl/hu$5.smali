.class final Lcom/amap/api/col/3sl/hu$5;
.super Ljava/lang/Object;
.source "RouteSearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/hu;->calculateTruckRouteAsyn(Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

.field final synthetic b:Lcom/amap/api/col/3sl/hu;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/hu;Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hu$5;->b:Lcom/amap/api/col/3sl/hu;

    iput-object p2, p0, Lcom/amap/api/col/3sl/hu$5;->a:Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    const-string v0, "errorCode"

    const-string v1, "result"

    .line 404
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v2

    const/16 v3, 0x68

    .line 405
    iput v3, v2, Landroid/os/Message;->what:I

    const/16 v3, 0x11

    .line 406
    iput v3, v2, Landroid/os/Message;->arg1:I

    .line 407
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const/4 v4, 0x0

    :try_start_0
    iget-object v5, p0, Lcom/amap/api/col/3sl/hu$5;->b:Lcom/amap/api/col/3sl/hu;

    iget-object v6, p0, Lcom/amap/api/col/3sl/hu$5;->a:Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    .line 410
    invoke-virtual {v5, v6}, Lcom/amap/api/col/3sl/hu;->calculateTruckRoute(Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)Lcom/amap/api/services/route/TruckRouteRestult;

    move-result-object v4

    const/16 v5, 0x3e8

    .line 411
    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hu$5;->b:Lcom/amap/api/col/3sl/hu;

    .line 415
    invoke-static {v0}, Lcom/amap/api/col/3sl/hu;->c(Lcom/amap/api/col/3sl/hu;)Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;

    move-result-object v0

    iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 416
    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 417
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/hu$5;->b:Lcom/amap/api/col/3sl/hu;

    .line 418
    invoke-static {v0}, Lcom/amap/api/col/3sl/hu;->b(Lcom/amap/api/col/3sl/hu;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 413
    :try_start_1
    invoke-virtual {v5}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v5

    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    iget-object v5, p0, Lcom/amap/api/col/3sl/hu$5;->b:Lcom/amap/api/col/3sl/hu;

    .line 415
    invoke-static {v5}, Lcom/amap/api/col/3sl/hu;->c(Lcom/amap/api/col/3sl/hu;)Lcom/amap/api/services/route/RouteSearch$OnTruckRouteSearchListener;

    move-result-object v5

    iput-object v5, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 416
    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 417
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hu$5;->b:Lcom/amap/api/col/3sl/hu;

    .line 418
    invoke-static {v1}, Lcom/amap/api/col/3sl/hu;->b(Lcom/amap/api/col/3sl/hu;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 419
    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method
