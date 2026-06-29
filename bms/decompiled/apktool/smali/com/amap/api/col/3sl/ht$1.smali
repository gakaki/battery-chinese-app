.class final Lcom/amap/api/col/3sl/ht$1;
.super Ljava/lang/Object;
.source "RoutePOISearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/ht;->searchRoutePOIAsyn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ht;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ht;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ht$1;->a:Lcom/amap/api/col/3sl/ht;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    const-string v0, "errorCode"

    iget-object v1, p0, Lcom/amap/api/col/3sl/ht$1;->a:Lcom/amap/api/col/3sl/ht;

    .line 54
    invoke-static {v1}, Lcom/amap/api/col/3sl/ht;->a(Lcom/amap/api/col/3sl/ht;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    const/16 v2, 0xe

    .line 55
    iput v2, v1, Landroid/os/Message;->arg1:I

    .line 56
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const/4 v3, 0x0

    :try_start_0
    iget-object v4, p0, Lcom/amap/api/col/3sl/ht$1;->a:Lcom/amap/api/col/3sl/ht;

    .line 59
    invoke-virtual {v4}, Lcom/amap/api/col/3sl/ht;->searchRoutePOI()Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;

    move-result-object v3

    const/16 v4, 0x3e8

    .line 60
    invoke-virtual {v2, v0, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    new-instance v0, Lcom/amap/api/col/3sl/gb$m;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/gb$m;-><init>()V

    :goto_0
    iget-object v4, p0, Lcom/amap/api/col/3sl/ht$1;->a:Lcom/amap/api/col/3sl/ht;

    .line 65
    invoke-static {v4}, Lcom/amap/api/col/3sl/ht;->b(Lcom/amap/api/col/3sl/ht;)Lcom/amap/api/services/routepoisearch/RoutePOISearch$OnRoutePOISearchListener;

    move-result-object v4

    iput-object v4, v0, Lcom/amap/api/col/3sl/gb$m;->b:Lcom/amap/api/services/routepoisearch/RoutePOISearch$OnRoutePOISearchListener;

    .line 66
    iput-object v3, v0, Lcom/amap/api/col/3sl/gb$m;->a:Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;

    .line 67
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 68
    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ht$1;->a:Lcom/amap/api/col/3sl/ht;

    .line 69
    invoke-static {v0}, Lcom/amap/api/col/3sl/ht;->a(Lcom/amap/api/col/3sl/ht;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 62
    :try_start_1
    invoke-virtual {v4}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v4

    invoke-virtual {v2, v0, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    new-instance v0, Lcom/amap/api/col/3sl/gb$m;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/gb$m;-><init>()V

    goto :goto_0

    :goto_1
    new-instance v4, Lcom/amap/api/col/3sl/gb$m;

    invoke-direct {v4}, Lcom/amap/api/col/3sl/gb$m;-><init>()V

    iget-object v5, p0, Lcom/amap/api/col/3sl/ht$1;->a:Lcom/amap/api/col/3sl/ht;

    .line 65
    invoke-static {v5}, Lcom/amap/api/col/3sl/ht;->b(Lcom/amap/api/col/3sl/ht;)Lcom/amap/api/services/routepoisearch/RoutePOISearch$OnRoutePOISearchListener;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/col/3sl/gb$m;->b:Lcom/amap/api/services/routepoisearch/RoutePOISearch$OnRoutePOISearchListener;

    .line 66
    iput-object v3, v4, Lcom/amap/api/col/3sl/gb$m;->a:Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;

    .line 67
    iput-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 68
    invoke-virtual {v1, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/ht$1;->a:Lcom/amap/api/col/3sl/ht;

    .line 69
    invoke-static {v2}, Lcom/amap/api/col/3sl/ht;->a(Lcom/amap/api/col/3sl/ht;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 70
    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method
