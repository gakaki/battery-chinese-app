.class final Lcom/amap/api/col/3sl/hv$2;
.super Ljava/lang/Object;
.source "RouteSearchCoreV2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/hv;->calculateWalkRouteAsyn(Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;

.field final synthetic b:Lcom/amap/api/col/3sl/hv;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/hv;Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hv$2;->b:Lcom/amap/api/col/3sl/hv;

    iput-object p2, p0, Lcom/amap/api/col/3sl/hv$2;->a:Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    const-string v0, "errorCode"

    const-string v1, "result"

    .line 166
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v2

    const/16 v3, 0x66

    .line 167
    iput v3, v2, Landroid/os/Message;->what:I

    const/16 v3, 0x65

    .line 168
    iput v3, v2, Landroid/os/Message;->arg1:I

    .line 169
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const/4 v4, 0x0

    :try_start_0
    iget-object v5, p0, Lcom/amap/api/col/3sl/hv$2;->b:Lcom/amap/api/col/3sl/hv;

    iget-object v6, p0, Lcom/amap/api/col/3sl/hv$2;->a:Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;

    .line 172
    invoke-virtual {v5, v6}, Lcom/amap/api/col/3sl/hv;->calculateWalkRoute(Lcom/amap/api/services/route/RouteSearchV2$WalkRouteQuery;)Lcom/amap/api/services/route/WalkRouteResultV2;

    move-result-object v4

    const/16 v5, 0x3e8

    .line 173
    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hv$2;->b:Lcom/amap/api/col/3sl/hv;

    .line 177
    invoke-static {v0}, Lcom/amap/api/col/3sl/hv;->a(Lcom/amap/api/col/3sl/hv;)Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;

    move-result-object v0

    iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 178
    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 179
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/hv$2;->b:Lcom/amap/api/col/3sl/hv;

    .line 180
    invoke-static {v0}, Lcom/amap/api/col/3sl/hv;->b(Lcom/amap/api/col/3sl/hv;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 175
    :try_start_1
    invoke-virtual {v5}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v5

    invoke-virtual {v3, v0, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    iget-object v5, p0, Lcom/amap/api/col/3sl/hv$2;->b:Lcom/amap/api/col/3sl/hv;

    .line 177
    invoke-static {v5}, Lcom/amap/api/col/3sl/hv;->a(Lcom/amap/api/col/3sl/hv;)Lcom/amap/api/services/route/RouteSearchV2$OnRouteSearchListener;

    move-result-object v5

    iput-object v5, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 178
    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 179
    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hv$2;->b:Lcom/amap/api/col/3sl/hv;

    .line 180
    invoke-static {v1}, Lcom/amap/api/col/3sl/hv;->b(Lcom/amap/api/col/3sl/hv;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 181
    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method
