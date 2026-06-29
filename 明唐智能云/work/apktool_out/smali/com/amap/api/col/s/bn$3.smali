.class final Lcom/amap/api/col/s/bn$3;
.super Ljava/lang/Object;
.source "NearbySearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/bn;->searchNearbyInfoAsyn(Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;

.field final synthetic b:Lcom/amap/api/col/s/bn;


# direct methods
.method constructor <init>(Lcom/amap/api/col/s/bn;Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    iput-object p2, p0, Lcom/amap/api/col/s/bn$3;->a:Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 336
    iget-object v0, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    invoke-static {v0}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/s/y;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x9

    .line 337
    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 338
    new-instance v1, Lcom/amap/api/col/s/y$g;

    invoke-direct {v1}, Lcom/amap/api/col/s/y$g;-><init>()V

    .line 339
    iget-object v2, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    invoke-static {v2}, Lcom/amap/api/col/s/bn;->b(Lcom/amap/api/col/s/bn;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lcom/amap/api/col/s/y$g;->a:Ljava/util/List;

    .line 340
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 342
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    iget-object v3, p0, Lcom/amap/api/col/s/bn$3;->a:Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;

    invoke-virtual {v2, v3}, Lcom/amap/api/col/s/bn;->searchNearbyInfo(Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)Lcom/amap/api/services/nearby/NearbySearchResult;

    move-result-object v2

    .line 343
    iput-object v2, v1, Lcom/amap/api/col/s/y$g;->b:Lcom/amap/api/services/nearby/NearbySearchResult;

    const/16 v1, 0x3e8

    .line 344
    iput v1, v0, Landroid/os/Message;->what:I
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 349
    iget-object v1, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    invoke-static {v1}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 350
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    invoke-static {v1}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/amap/api/col/s/y;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 346
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v2

    iput v2, v0, Landroid/os/Message;->what:I

    const-string v2, "NearbySearch"

    const-string v3, "searchNearbyInfoAsyn"

    .line 347
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 349
    iget-object v1, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    invoke-static {v1}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :goto_1
    iget-object v2, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    invoke-static {v2}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 350
    iget-object v2, p0, Lcom/amap/api/col/s/bn$3;->b:Lcom/amap/api/col/s/bn;

    invoke-static {v2}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/amap/api/col/s/y;->sendMessage(Landroid/os/Message;)Z

    .line 352
    :cond_1
    throw v1
.end method
