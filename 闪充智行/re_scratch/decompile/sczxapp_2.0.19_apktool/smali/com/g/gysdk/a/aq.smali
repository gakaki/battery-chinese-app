.class public Lcom/g/gysdk/a/aq;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/aq$b;,
        Lcom/g/gysdk/a/aq$a;
    }
.end annotation


# static fields
.field private static final d:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final a:Landroid/os/Handler;

.field private final b:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final c:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/g/gysdk/a/aq;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>()V
    .locals 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/g/gysdk/a/aq;->a:Landroid/os/Handler;

    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v9, Lcom/g/gysdk/a/aq$1;

    invoke-direct {v9, p0}, Lcom/g/gysdk/a/aq$1;-><init>(Lcom/g/gysdk/a/aq;)V

    const/4 v3, 0x4

    const/4 v4, 0x4

    const-wide/16 v5, 0x3

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v2, p0, Lcom/g/gysdk/a/aq;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v10, Lcom/g/gysdk/a/aq$2;

    invoke-direct {v10, p0}, Lcom/g/gysdk/a/aq$2;-><init>(Lcom/g/gysdk/a/aq;)V

    const/4 v4, 0x1

    const/4 v5, 0x1

    const-wide/16 v6, 0x3

    invoke-direct/range {v3 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v3, p0, Lcom/g/gysdk/a/aq;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method synthetic constructor <init>(Lcom/g/gysdk/a/aq$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/a/aq;-><init>()V

    return-void
.end method

.method static synthetic a()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/aq;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method public static a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public static a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gtz v2, :cond_0

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;Z)V

    return-void

    :cond_0
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    new-instance v1, Lcom/g/gysdk/a/aq$3;

    invoke-direct {v1, v0, p0, p1}, Lcom/g/gysdk/a/aq$3;-><init>(Ljava/util/Timer;Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1, p2, p3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method public static a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;Z)V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/aq$a;->a()Lcom/g/gysdk/a/aq;

    move-result-object v0

    invoke-direct {v0, p0, p1, p2}, Lcom/g/gysdk/a/aq;->b(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private b()Lcom/g/gysdk/a/aq$b;
    .locals 2

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/g/gysdk/a/aq$b;->b:Lcom/g/gysdk/a/aq$b;

    return-object v0

    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Gy-Queue-Thread"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/g/gysdk/a/aq$b;->c:Lcom/g/gysdk/a/aq$b;

    return-object v0

    :cond_1
    const-string v1, "Gy-Work-Thread-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/g/gysdk/a/aq$b;->d:Lcom/g/gysdk/a/aq$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    sget-object v0, Lcom/g/gysdk/a/aq$b;->a:Lcom/g/gysdk/a/aq$b;

    return-object v0
.end method

.method private b(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;Z)V
    .locals 1

    :try_start_0
    invoke-direct {p0}, Lcom/g/gysdk/a/aq;->b()Lcom/g/gysdk/a/aq$b;

    move-result-object v0

    if-nez p3, :cond_1

    sget-object p3, Lcom/g/gysdk/a/aq$b;->e:Lcom/g/gysdk/a/aq$b;

    if-eq p1, p3, :cond_0

    if-ne p1, v0, :cond_1

    :cond_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_1
    sget-object p3, Lcom/g/gysdk/a/aq$b;->b:Lcom/g/gysdk/a/aq$b;

    if-ne p1, p3, :cond_2

    goto :goto_2

    :cond_2
    sget-object p3, Lcom/g/gysdk/a/aq$b;->c:Lcom/g/gysdk/a/aq$b;

    if-ne p1, p3, :cond_3

    :goto_0
    iget-object p1, p0, Lcom/g/gysdk/a/aq;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    :goto_1
    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_3
    sget-object p3, Lcom/g/gysdk/a/aq$b;->d:Lcom/g/gysdk/a/aq$b;

    if-ne p1, p3, :cond_5

    :cond_4
    iget-object p1, p0, Lcom/g/gysdk/a/aq;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    goto :goto_1

    :cond_5
    sget-object p1, Lcom/g/gysdk/a/aq$b;->b:Lcom/g/gysdk/a/aq$b;

    if-ne v0, p1, :cond_6

    :goto_2
    iget-object p1, p0, Lcom/g/gysdk/a/aq;->a:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_6
    sget-object p1, Lcom/g/gysdk/a/aq$b;->c:Lcom/g/gysdk/a/aq$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_4

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "runOnThreadInner exception:"

    invoke-static {p2, p1}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
