.class final Lcom/amap/api/col/3sl/ks$2;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/ks;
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
.field final synthetic a:Lcom/amap/api/col/3sl/ks;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ks;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ks$2;->a:Lcom/amap/api/col/3sl/ks;

    .line 207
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

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks$2;->a:Lcom/amap/api/col/3sl/ks;

    .line 209
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/ks$2;->a:Lcom/amap/api/col/3sl/ks;

    .line 210
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks;->a(Lcom/amap/api/col/3sl/ks;)Ljava/io/Writer;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 211
    monitor-exit v0

    return-object v2

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/ks$2;->a:Lcom/amap/api/col/3sl/ks;

    .line 213
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks;->b(Lcom/amap/api/col/3sl/ks;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/ks$2;->a:Lcom/amap/api/col/3sl/ks;

    .line 214
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks;->c(Lcom/amap/api/col/3sl/ks;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/ks$2;->a:Lcom/amap/api/col/3sl/ks;

    .line 215
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks;->d(Lcom/amap/api/col/3sl/ks;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/ks$2;->a:Lcom/amap/api/col/3sl/ks;

    .line 216
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks;->e(Lcom/amap/api/col/3sl/ks;)I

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
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks$2;->a()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
