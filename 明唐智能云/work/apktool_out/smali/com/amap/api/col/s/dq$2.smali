.class final Lcom/amap/api/col/s/dq$2;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/s/dq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/s/dq;


# direct methods
.method constructor <init>(Lcom/amap/api/col/s/dq;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/amap/api/col/s/dq$2;->a:Lcom/amap/api/col/s/dq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()Ljava/lang/Void;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lcom/amap/api/col/s/dq$2;->a:Lcom/amap/api/col/s/dq;

    monitor-enter v0

    .line 210
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/s/dq$2;->a:Lcom/amap/api/col/s/dq;

    invoke-static {v1}, Lcom/amap/api/col/s/dq;->a(Lcom/amap/api/col/s/dq;)Ljava/io/Writer;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 211
    monitor-exit v0

    return-object v2

    .line 213
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/s/dq$2;->a:Lcom/amap/api/col/s/dq;

    invoke-static {v1}, Lcom/amap/api/col/s/dq;->b(Lcom/amap/api/col/s/dq;)V

    .line 214
    iget-object v1, p0, Lcom/amap/api/col/s/dq$2;->a:Lcom/amap/api/col/s/dq;

    invoke-static {v1}, Lcom/amap/api/col/s/dq;->c(Lcom/amap/api/col/s/dq;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 215
    iget-object v1, p0, Lcom/amap/api/col/s/dq$2;->a:Lcom/amap/api/col/s/dq;

    invoke-static {v1}, Lcom/amap/api/col/s/dq;->d(Lcom/amap/api/col/s/dq;)V

    .line 216
    iget-object v1, p0, Lcom/amap/api/col/s/dq$2;->a:Lcom/amap/api/col/s/dq;

    invoke-static {v1}, Lcom/amap/api/col/s/dq;->e(Lcom/amap/api/col/s/dq;)I

    .line 218
    :cond_1
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public final synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 207
    invoke-direct {p0}, Lcom/amap/api/col/s/dq$2;->a()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
