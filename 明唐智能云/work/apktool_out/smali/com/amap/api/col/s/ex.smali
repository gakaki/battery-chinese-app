.class public final Lcom/amap/api/col/s/ex;
.super Lcom/amap/api/col/s/ez;
.source "ThreadPool.java"


# static fields
.field private static c:Lcom/amap/api/col/s/ex;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 14
    new-instance v0, Lcom/amap/api/col/s/ex;

    new-instance v1, Lcom/amap/api/col/s/ew$a;

    invoke-direct {v1}, Lcom/amap/api/col/s/ew$a;-><init>()V

    const-string v2, "amap-global-threadPool"

    invoke-virtual {v1, v2}, Lcom/amap/api/col/s/ew$a;->a(Ljava/lang/String;)Lcom/amap/api/col/s/ew$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/s/ew$a;->a()Lcom/amap/api/col/s/ew;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/s/ex;-><init>(Lcom/amap/api/col/s/ew;)V

    sput-object v0, Lcom/amap/api/col/s/ex;->c:Lcom/amap/api/col/s/ex;

    return-void
.end method

.method private constructor <init>(Lcom/amap/api/col/s/ew;)V
    .locals 9

    .line 33
    invoke-direct {p0}, Lcom/amap/api/col/s/ez;-><init>()V

    .line 35
    :try_start_0
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p1}, Lcom/amap/api/col/s/ew;->a()I

    move-result v1

    .line 36
    invoke-virtual {p1}, Lcom/amap/api/col/s/ew;->b()I

    move-result v2

    .line 37
    invoke-virtual {p1}, Lcom/amap/api/col/s/ew;->d()I

    move-result v0

    int-to-long v3, v0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 38
    invoke-virtual {p1}, Lcom/amap/api/col/s/ew;->c()Ljava/util/concurrent/BlockingQueue;

    move-result-object v6

    move-object v0, v8

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v8, p0, Lcom/amap/api/col/s/ex;->a:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 39
    iget-object p1, p0, Lcom/amap/api/col/s/ex;->a:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "TPool"

    const-string v1, "ThreadPool"

    .line 41
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/s/df;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static a()Lcom/amap/api/col/s/ex;
    .locals 1

    .line 21
    sget-object v0, Lcom/amap/api/col/s/ex;->c:Lcom/amap/api/col/s/ex;

    return-object v0
.end method
