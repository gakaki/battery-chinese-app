.class public Lcom/amap/api/col/3sl/ha;
.super Ljava/lang/Object;
.source "ThreadPoolExecutorUtil.java"


# static fields
.field private static volatile c:Lcom/amap/api/col/3sl/ha;


# instance fields
.field private a:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/concurrent/ExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 9

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ha;->a:Ljava/util/concurrent/BlockingQueue;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ha;->b:Ljava/util/concurrent/ExecutorService;

    .line 63
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v2

    .line 65
    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 68
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    mul-int/lit8 v3, v2, 0x2

    const-wide/16 v4, 0x1

    iget-object v7, p0, Lcom/amap/api/col/3sl/ha;->a:Ljava/util/concurrent/BlockingQueue;

    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v8}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ha;->b:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/ha;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/ha;

    .line 31
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    if-nez v1, :cond_0

    .line 33
    new-instance v1, Lcom/amap/api/col/3sl/ha;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/ha;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    .line 35
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    return-object v0
.end method

.method public static b()V
    .locals 3

    sget-object v0, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    if-eqz v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/ha;

    .line 46
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    .line 48
    iget-object v1, v1, Lcom/amap/api/col/3sl/ha;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    sget-object v1, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    const/4 v2, 0x0

    .line 49
    iput-object v2, v1, Lcom/amap/api/col/3sl/ha;->b:Ljava/util/concurrent/ExecutorService;

    sput-object v2, Lcom/amap/api/col/3sl/ha;->c:Lcom/amap/api/col/3sl/ha;

    .line 52
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ha;->b:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    .line 83
    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
