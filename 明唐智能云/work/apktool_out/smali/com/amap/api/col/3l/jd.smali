.class public final Lcom/amap/api/col/3l/jd;
.super Lcom/amap/api/col/3l/jf;
.source "ThreadPool.java"


# static fields
.field private static c:Lcom/amap/api/col/3l/jd;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 14
    new-instance v0, Lcom/amap/api/col/3l/jd;

    new-instance v1, Lcom/amap/api/col/3l/jc$a;

    invoke-direct {v1}, Lcom/amap/api/col/3l/jc$a;-><init>()V

    const-string v2, "amap-global-threadPool"

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/jc$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/jc$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3l/jc$a;->b()Lcom/amap/api/col/3l/jc;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/jd;-><init>(Lcom/amap/api/col/3l/jc;)V

    sput-object v0, Lcom/amap/api/col/3l/jd;->c:Lcom/amap/api/col/3l/jd;

    return-void
.end method

.method private constructor <init>(Lcom/amap/api/col/3l/jc;)V
    .locals 9

    .line 33
    invoke-direct {p0}, Lcom/amap/api/col/3l/jf;-><init>()V

    .line 35
    :try_start_0
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/jc;->a()I

    move-result v1

    .line 36
    invoke-virtual {p1}, Lcom/amap/api/col/3l/jc;->b()I

    move-result v2

    .line 37
    invoke-virtual {p1}, Lcom/amap/api/col/3l/jc;->d()I

    move-result v0

    int-to-long v3, v0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 38
    invoke-virtual {p1}, Lcom/amap/api/col/3l/jc;->c()Ljava/util/concurrent/BlockingQueue;

    move-result-object v6

    move-object v0, v8

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v8, p0, Lcom/amap/api/col/3l/jd;->a:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 39
    iget-object p1, p0, Lcom/amap/api/col/3l/jd;->a:Ljava/util/concurrent/ThreadPoolExecutor;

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
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static a()Lcom/amap/api/col/3l/jd;
    .locals 1

    .line 21
    sget-object v0, Lcom/amap/api/col/3l/jd;->c:Lcom/amap/api/col/3l/jd;

    return-object v0
.end method

.method public static a(Lcom/amap/api/col/3l/jc;)Lcom/amap/api/col/3l/jd;
    .locals 1

    .line 30
    new-instance v0, Lcom/amap/api/col/3l/jd;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/jd;-><init>(Lcom/amap/api/col/3l/jc;)V

    return-object v0
.end method

.method public static declared-synchronized b()Lcom/amap/api/col/3l/jd;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-class v0, Lcom/amap/api/col/3l/jd;

    monitor-enter v0

    .line 70
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/jd;->c:Lcom/amap/api/col/3l/jd;

    if-nez v1, :cond_0

    .line 71
    new-instance v1, Lcom/amap/api/col/3l/jd;

    new-instance v2, Lcom/amap/api/col/3l/jc$a;

    invoke-direct {v2}, Lcom/amap/api/col/3l/jc$a;-><init>()V

    invoke-virtual {v2}, Lcom/amap/api/col/3l/jc$a;->b()Lcom/amap/api/col/3l/jc;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/amap/api/col/3l/jd;-><init>(Lcom/amap/api/col/3l/jc;)V

    sput-object v1, Lcom/amap/api/col/3l/jd;->c:Lcom/amap/api/col/3l/jd;

    .line 73
    :cond_0
    sget-object v1, Lcom/amap/api/col/3l/jd;->c:Lcom/amap/api/col/3l/jd;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static c()Lcom/amap/api/col/3l/jd;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 78
    new-instance v0, Lcom/amap/api/col/3l/jd;

    new-instance v1, Lcom/amap/api/col/3l/jc$a;

    invoke-direct {v1}, Lcom/amap/api/col/3l/jc$a;-><init>()V

    invoke-virtual {v1}, Lcom/amap/api/col/3l/jc$a;->b()Lcom/amap/api/col/3l/jc;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/jd;-><init>(Lcom/amap/api/col/3l/jc;)V

    return-object v0
.end method
