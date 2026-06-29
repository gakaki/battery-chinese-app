.class final Lcom/amap/api/col/3sl/hk$1;
.super Ljava/lang/Object;
.source "BusStationSearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/hk;->searchBusStationAsyn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/hk;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/hk;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hk$1;->a:Lcom/amap/api/col/3sl/hk;

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 143
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x7

    .line 145
    :try_start_0
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 146
    new-instance v1, Lcom/amap/api/col/3sl/gb$c;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/gb$c;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/hk$1;->a:Lcom/amap/api/col/3sl/hk;

    .line 147
    invoke-static {v2}, Lcom/amap/api/col/3sl/hk;->a(Lcom/amap/api/col/3sl/hk;)Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;

    move-result-object v2

    iput-object v2, v1, Lcom/amap/api/col/3sl/gb$c;->b:Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;

    .line 148
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hk$1;->a:Lcom/amap/api/col/3sl/hk;

    .line 149
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/hk;->searchBusStation()Lcom/amap/api/services/busline/BusStationResult;

    move-result-object v2

    const/16 v3, 0x3e8

    .line 150
    iput v3, v0, Landroid/os/Message;->what:I

    .line 151
    iput-object v2, v1, Lcom/amap/api/col/3sl/gb$c;->a:Lcom/amap/api/services/busline/BusStationResult;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/hk$1;->a:Lcom/amap/api/col/3sl/hk;

    .line 155
    invoke-static {v1}, Lcom/amap/api/col/3sl/hk;->b(Lcom/amap/api/col/3sl/hk;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 153
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v1

    iput v1, v0, Landroid/os/Message;->what:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/hk$1;->a:Lcom/amap/api/col/3sl/hk;

    .line 155
    invoke-static {v2}, Lcom/amap/api/col/3sl/hk;->b(Lcom/amap/api/col/3sl/hk;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 156
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method
