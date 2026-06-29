.class final Lcom/amap/api/col/3sl/ho$2;
.super Ljava/lang/Object;
.source "GeocodeSearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/ho;->getFromLocationNameAsyn(Lcom/amap/api/services/geocoder/GeocodeQuery;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/geocoder/GeocodeQuery;

.field final synthetic b:Lcom/amap/api/col/3sl/ho;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ho;Lcom/amap/api/services/geocoder/GeocodeQuery;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ho$2;->b:Lcom/amap/api/col/3sl/ho;

    iput-object p2, p0, Lcom/amap/api/col/3sl/ho$2;->a:Lcom/amap/api/services/geocoder/GeocodeQuery;

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 183
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xc8

    .line 185
    :try_start_0
    iput v1, v0, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    .line 186
    iput v1, v0, Landroid/os/Message;->arg1:I

    const/16 v1, 0x3e8

    .line 188
    iput v1, v0, Landroid/os/Message;->arg2:I

    .line 189
    new-instance v1, Lcom/amap/api/col/3sl/gb$f;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/gb$f;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/ho$2;->b:Lcom/amap/api/col/3sl/ho;

    .line 190
    invoke-static {v2}, Lcom/amap/api/col/3sl/ho;->a(Lcom/amap/api/col/3sl/ho;)Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;

    move-result-object v2

    iput-object v2, v1, Lcom/amap/api/col/3sl/gb$f;->b:Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;

    .line 191
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v2, p0, Lcom/amap/api/col/3sl/ho$2;->b:Lcom/amap/api/col/3sl/ho;

    iget-object v3, p0, Lcom/amap/api/col/3sl/ho$2;->a:Lcom/amap/api/services/geocoder/GeocodeQuery;

    .line 192
    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/ho;->getFromLocationName(Lcom/amap/api/services/geocoder/GeocodeQuery;)Ljava/util/List;

    move-result-object v2

    .line 193
    new-instance v3, Lcom/amap/api/services/geocoder/GeocodeResult;

    iget-object v4, p0, Lcom/amap/api/col/3sl/ho$2;->a:Lcom/amap/api/services/geocoder/GeocodeQuery;

    invoke-direct {v3, v4, v2}, Lcom/amap/api/services/geocoder/GeocodeResult;-><init>(Lcom/amap/api/services/geocoder/GeocodeQuery;Ljava/util/List;)V

    iput-object v3, v1, Lcom/amap/api/col/3sl/gb$f;->a:Lcom/amap/api/services/geocoder/GeocodeResult;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/ho$2;->b:Lcom/amap/api/col/3sl/ho;

    .line 198
    invoke-static {v1}, Lcom/amap/api/col/3sl/ho;->b(Lcom/amap/api/col/3sl/ho;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 196
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg2:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/ho$2;->b:Lcom/amap/api/col/3sl/ho;

    .line 198
    invoke-static {v2}, Lcom/amap/api/col/3sl/ho;->b(Lcom/amap/api/col/3sl/ho;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 199
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method
