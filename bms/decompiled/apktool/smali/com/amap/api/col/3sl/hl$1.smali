.class final Lcom/amap/api/col/3sl/hl$1;
.super Ljava/lang/Object;
.source "CloudSearchCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/hl;->searchCloudAsyn(Lcom/amap/api/services/cloud/CloudSearch$Query;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/services/cloud/CloudSearch$Query;

.field final synthetic b:Lcom/amap/api/col/3sl/hl;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/hl;Lcom/amap/api/services/cloud/CloudSearch$Query;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hl$1;->b:Lcom/amap/api/col/3sl/hl;

    iput-object p2, p0, Lcom/amap/api/col/3sl/hl$1;->a:Lcom/amap/api/services/cloud/CloudSearch$Query;

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 125
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/gb;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xc

    .line 127
    :try_start_0
    iput v1, v0, Landroid/os/Message;->arg1:I

    const/16 v1, 0x2bc

    .line 128
    iput v1, v0, Landroid/os/Message;->what:I

    .line 129
    new-instance v1, Lcom/amap/api/col/3sl/gb$e;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/gb$e;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/hl$1;->b:Lcom/amap/api/col/3sl/hl;

    .line 130
    invoke-static {v2}, Lcom/amap/api/col/3sl/hl;->a(Lcom/amap/api/col/3sl/hl;)Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;

    move-result-object v2

    iput-object v2, v1, Lcom/amap/api/col/3sl/gb$e;->b:Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;

    .line 131
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hl$1;->b:Lcom/amap/api/col/3sl/hl;

    iget-object v3, p0, Lcom/amap/api/col/3sl/hl$1;->a:Lcom/amap/api/services/cloud/CloudSearch$Query;

    .line 132
    invoke-static {v2, v3}, Lcom/amap/api/col/3sl/hl;->a(Lcom/amap/api/col/3sl/hl;Lcom/amap/api/services/cloud/CloudSearch$Query;)Lcom/amap/api/services/cloud/CloudResult;

    move-result-object v2

    .line 133
    iput-object v2, v1, Lcom/amap/api/col/3sl/gb$e;->a:Lcom/amap/api/services/cloud/CloudResult;

    const/16 v1, 0x3e8

    .line 134
    iput v1, v0, Landroid/os/Message;->arg2:I
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/hl$1;->b:Lcom/amap/api/col/3sl/hl;

    .line 138
    invoke-static {v1}, Lcom/amap/api/col/3sl/hl;->b(Lcom/amap/api/col/3sl/hl;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 136
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg2:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/hl$1;->b:Lcom/amap/api/col/3sl/hl;

    .line 138
    invoke-static {v2}, Lcom/amap/api/col/3sl/hl;->b(Lcom/amap/api/col/3sl/hl;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 139
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method
