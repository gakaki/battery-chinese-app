.class final Lcom/amap/api/col/s/br$2;
.super Ljava/lang/Object;
.source "RouteSearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/br;->calculateBusRouteAsyn(Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;

.field final synthetic b:Lcom/amap/api/col/s/br;


# direct methods
.method constructor <init>(Lcom/amap/api/col/s/br;Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/amap/api/col/s/br$2;->b:Lcom/amap/api/col/s/br;

    iput-object p2, p0, Lcom/amap/api/col/s/br$2;->a:Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    const-string v0, "errorCode"

    const-string v1, "result"

    .line 199
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/col/s/y;->obtainMessage()Landroid/os/Message;

    move-result-object v2

    const/16 v3, 0x64

    .line 200
    iput v3, v2, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    .line 201
    iput v3, v2, Landroid/os/Message;->arg1:I

    .line 202
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const/4 v4, 0x0

    .line 205
    :try_start_0
    iget-object v5, p0, Lcom/amap/api/col/s/br$2;->b:Lcom/amap/api/col/s/br;

    iget-object v6, p0, Lcom/amap/api/col/s/br$2;->a:Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;

    invoke-virtual {v5, v6}, Lcom/amap/api/col/s/br;->calculateBusRoute(Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)Lcom/amap/api/services/route/BusRouteResult;

    move-result-object v4

    const/16 v5, 0x3e8

    .line 206
    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 210
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/s/br$2;->b:Lcom/amap/api/col/s/br;

    invoke-static {v0}, Lcom/amap/api/col/s/br;->a(Lcom/amap/api/col/s/br;)Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

    move-result-object v0

    iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 211
    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 212
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 213
    iget-object v0, p0, Lcom/amap/api/col/s/br$2;->b:Lcom/amap/api/col/s/br;

    invoke-static {v0}, Lcom/amap/api/col/s/br;->b(Lcom/amap/api/col/s/br;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 208
    :try_start_1
    invoke-virtual {v5}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v5

    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 210
    :goto_1
    iget-object v5, p0, Lcom/amap/api/col/s/br$2;->b:Lcom/amap/api/col/s/br;

    invoke-static {v5}, Lcom/amap/api/col/s/br;->a(Lcom/amap/api/col/s/br;)Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

    move-result-object v5

    iput-object v5, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 211
    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 212
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 213
    iget-object v1, p0, Lcom/amap/api/col/s/br$2;->b:Lcom/amap/api/col/s/br;

    invoke-static {v1}, Lcom/amap/api/col/s/br;->b(Lcom/amap/api/col/s/br;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 214
    throw v0
.end method
