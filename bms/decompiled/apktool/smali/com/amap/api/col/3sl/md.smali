.class public final Lcom/amap/api/col/3sl/md;
.super Lcom/amap/api/col/3sl/mf;
.source "ThreadPool.java"


# static fields
.field private static c:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private static d:Lcom/amap/api/col/3sl/md;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 17
    new-instance v0, Lcom/amap/api/col/3sl/md$1;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/md$1;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/md;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 23
    new-instance v0, Lcom/amap/api/col/3sl/md;

    new-instance v1, Lcom/amap/api/col/3sl/mc$a;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/mc$a;-><init>()V

    sget-object v2, Lcom/amap/api/col/3sl/md;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/mc$a;->a(Ljava/lang/Thread$UncaughtExceptionHandler;)Lcom/amap/api/col/3sl/mc$a;

    move-result-object v1

    const-string v2, "amap-global-threadPool"

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/mc$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/mc$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/mc$a;->b()Lcom/amap/api/col/3sl/mc;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/md;-><init>(Lcom/amap/api/col/3sl/mc;)V

    sput-object v0, Lcom/amap/api/col/3sl/md;->d:Lcom/amap/api/col/3sl/md;

    return-void
.end method

.method private constructor <init>(Lcom/amap/api/col/3sl/mc;)V
    .locals 9

    .line 42
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mf;-><init>()V

    .line 44
    :try_start_0
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/mc;->a()I

    move-result v1

    .line 45
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/mc;->b()I

    move-result v2

    .line 46
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/mc;->d()I

    move-result v0

    int-to-long v3, v0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 47
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/mc;->c()Ljava/util/concurrent/BlockingQueue;

    move-result-object v6

    move-object v0, v8

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v8, p0, Lcom/amap/api/col/3sl/md;->a:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 48
    iget-object p1, p0, Lcom/amap/api/col/3sl/md;->a:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "TPool"

    const-string v1, "ThreadPool"

    .line 50
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/md;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/md;->d:Lcom/amap/api/col/3sl/md;

    return-object v0
.end method

.method public static a(Lcom/amap/api/col/3sl/mc;)Lcom/amap/api/col/3sl/md;
    .locals 1

    .line 39
    new-instance v0, Lcom/amap/api/col/3sl/md;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/md;-><init>(Lcom/amap/api/col/3sl/mc;)V

    return-object v0
.end method

.method public static declared-synchronized b()Lcom/amap/api/col/3sl/md;
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-class v0, Lcom/amap/api/col/3sl/md;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/md;->d:Lcom/amap/api/col/3sl/md;

    if-nez v1, :cond_0

    .line 80
    new-instance v1, Lcom/amap/api/col/3sl/md;

    new-instance v2, Lcom/amap/api/col/3sl/mc$a;

    invoke-direct {v2}, Lcom/amap/api/col/3sl/mc$a;-><init>()V

    sget-object v3, Lcom/amap/api/col/3sl/md;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/mc$a;->a(Ljava/lang/Thread$UncaughtExceptionHandler;)Lcom/amap/api/col/3sl/mc$a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/mc$a;->b()Lcom/amap/api/col/3sl/mc;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/amap/api/col/3sl/md;-><init>(Lcom/amap/api/col/3sl/mc;)V

    sput-object v1, Lcom/amap/api/col/3sl/md;->d:Lcom/amap/api/col/3sl/md;

    :cond_0
    sget-object v1, Lcom/amap/api/col/3sl/md;->d:Lcom/amap/api/col/3sl/md;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static c()Lcom/amap/api/col/3sl/md;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 87
    new-instance v0, Lcom/amap/api/col/3sl/md;

    new-instance v1, Lcom/amap/api/col/3sl/mc$a;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/mc$a;-><init>()V

    sget-object v2, Lcom/amap/api/col/3sl/md;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/mc$a;->a(Ljava/lang/Thread$UncaughtExceptionHandler;)Lcom/amap/api/col/3sl/mc$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/mc$a;->b()Lcom/amap/api/col/3sl/mc;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/md;-><init>(Lcom/amap/api/col/3sl/mc;)V

    return-object v0
.end method
