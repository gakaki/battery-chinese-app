.class final Lcom/amap/api/col/3sl/hq$1;
.super Ljava/lang/Object;
.source "NearbySearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/hq;->clearUserInfoAsyn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/hq;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/hq;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    .line 143
    invoke-static {v0}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x8

    .line 144
    iput v1, v0, Landroid/os/Message;->arg1:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    .line 145
    invoke-static {v1}, Lcom/amap/api/col/3sl/hq;->b(Lcom/amap/api/col/3sl/hq;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    .line 148
    invoke-static {v1}, Lcom/amap/api/col/3sl/hq;->c(Lcom/amap/api/col/3sl/hq;)I

    const/16 v1, 0x3e8

    .line 149
    iput v1, v0, Landroid/os/Message;->what:I
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    .line 154
    invoke-static {v1}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v1

    if-eqz v1, :cond_0

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    .line 155
    invoke-static {v1}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/amap/api/col/3sl/gb;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 151
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v2

    iput v2, v0, Landroid/os/Message;->what:I

    const-string v2, "NearbySearch"

    const-string v3, "clearUserInfoAsyn"

    .line 152
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    .line 154
    invoke-static {v1}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :goto_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    invoke-static {v2}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hq$1;->a:Lcom/amap/api/col/3sl/hq;

    .line 155
    invoke-static {v2}, Lcom/amap/api/col/3sl/hq;->a(Lcom/amap/api/col/3sl/hq;)Lcom/amap/api/col/3sl/gb;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/amap/api/col/3sl/gb;->sendMessage(Landroid/os/Message;)Z

    .line 157
    :cond_1
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method
