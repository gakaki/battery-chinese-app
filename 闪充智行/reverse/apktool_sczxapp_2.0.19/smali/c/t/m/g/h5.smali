.class public Lc/t/m/g/h5;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/h5$a;
    }
.end annotation


# static fields
.field public static final a:Ljava/util/concurrent/atomic/AtomicLong;

.field public static final b:Lc/t/m/g/h5$a;

.field public static volatile c:Lc/t/m/g/b4;

.field public static final d:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/Integer;",
            "Lc/t/m/g/b4;",
            ">;"
        }
    .end annotation
.end field

.field public static final e:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;",
            "Lc/t/m/g/r4;",
            ">;"
        }
    .end annotation
.end field

.field public static volatile f:J


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lc/t/m/g/h5;->a:Ljava/util/concurrent/atomic/AtomicLong;

    .line 2
    new-instance v0, Lc/t/m/g/h5$a;

    const-string v1, "TxLocThPool"

    invoke-direct {v0, v1}, Lc/t/m/g/h5$a;-><init>(Ljava/lang/String;)V

    sput-object v0, Lc/t/m/g/h5;->b:Lc/t/m/g/h5$a;

    const/4 v0, 0x0

    .line 18
    sput-object v0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    .line 23
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    .line 26
    invoke-static {}, Lc/t/m/g/h5;->c()V

    .line 566
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lc/t/m/g/h5;->e:Ljava/util/Hashtable;

    const-wide/16 v0, 0x0

    .line 573
    sput-wide v0, Lc/t/m/g/h5;->f:J

    return-void
.end method

.method public static a(I)I
    .locals 2

    .line 18
    sget-object v0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->getActiveCount()I

    move-result v0

    const/16 v1, 0x66

    if-ne p0, v1, :cond_0

    .line 21
    sget-object p0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-virtual {p0}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/b4;

    .line 22
    invoke-virtual {v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->getActiveCount()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static a(Lc/t/m/g/b4;)J
    .locals 4

    .line 23
    invoke-static {p0}, Lc/t/m/g/h5;->b(Lc/t/m/g/b4;)J

    .line 24
    invoke-virtual {p0}, Lc/t/m/g/b4;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/BlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Runnable;

    .line 25
    check-cast v2, Ljava/util/concurrent/ScheduledFuture;

    .line 26
    sget-object v3, Lc/t/m/g/h5;->e:Ljava/util/Hashtable;

    invoke-virtual {v3, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/t/m/g/r4;

    .line 27
    invoke-interface {v2}, Ljava/util/concurrent/ScheduledFuture;->isDone()Z

    move-result v2

    if-nez v2, :cond_0

    if-nez v3, :cond_1

    goto :goto_0

    .line 30
    :cond_1
    invoke-virtual {v3}, Lc/t/m/g/r4;->b()J

    move-result-wide v2

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_2
    return-wide v0
.end method

.method public static a(ILc/t/m/g/r4;J)Ljava/util/concurrent/ScheduledFuture;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lc/t/m/g/r4;",
            "J)",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 10
    :cond_0
    invoke-static {p1}, Lc/t/m/g/h5;->b(Lc/t/m/g/r4;)V

    .line 11
    invoke-static {p0}, Lc/t/m/g/h5;->h(I)Lc/t/m/g/b4;

    move-result-object p0

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-gtz v3, :cond_1

    .line 13
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-object v0

    .line 16
    :cond_1
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, p1, p2, p3, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p0

    .line 17
    invoke-static {p0, p1}, Lc/t/m/g/h5;->a(Ljava/util/concurrent/ScheduledFuture;Lc/t/m/g/r4;)V

    return-object p0
.end method

.method public static a(Lc/t/m/g/r4;J)Ljava/util/concurrent/ScheduledFuture;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/t/m/g/r4;",
            "J)",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 2
    :cond_0
    invoke-static {p0}, Lc/t/m/g/h5;->b(Lc/t/m/g/r4;)V

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gtz v3, :cond_1

    .line 4
    sget-object p1, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-object v0

    .line 7
    :cond_1
    sget-object v0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p0, p1, p2, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    .line 8
    invoke-static {p1, p0}, Lc/t/m/g/h5;->a(Ljava/util/concurrent/ScheduledFuture;Lc/t/m/g/r4;)V

    return-object p1
.end method

.method public static a()V
    .locals 8

    .line 33
    :try_start_0
    sget-object v0, Lc/t/m/g/h5;->e:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 35
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 36
    sget-wide v3, Lc/t/m/g/h5;->f:J

    sub-long v3, v1, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide/16 v5, 0x1f4

    cmp-long v7, v3, v5

    if-gez v7, :cond_1

    goto :goto_1

    .line 39
    :cond_1
    sput-wide v1, Lc/t/m/g/h5;->f:J

    .line 41
    invoke-virtual {v0}, Ljava/util/Hashtable;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 42
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 43
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 44
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ScheduledFuture;

    .line 45
    invoke-interface {v1}, Ljava/util/concurrent/ScheduledFuture;->isDone()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 46
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 50
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "ThreadPoolUtil"

    const-string v2, "clearTaskMapDoneTask() error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static a(ILc/t/m/g/r4;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 9
    invoke-static {p0, p1, v0, v1}, Lc/t/m/g/h5;->a(ILc/t/m/g/r4;J)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public static a(Lc/t/m/g/r4;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 1
    invoke-static {p0, v0, v1}, Lc/t/m/g/h5;->a(Lc/t/m/g/r4;J)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public static a(Ljava/util/concurrent/ScheduledFuture;Lc/t/m/g/r4;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;",
            "Lc/t/m/g/r4;",
            ")V"
        }
    .end annotation

    .line 31
    sget-object v0, Lc/t/m/g/h5;->e:Ljava/util/Hashtable;

    invoke-virtual {v0, p0, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    invoke-static {}, Lc/t/m/g/h5;->a()V

    return-void
.end method

.method public static b()I
    .locals 3

    .line 4
    invoke-static {}, Lc/t/m/g/h5$a;->a()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Thread;

    .line 5
    invoke-virtual {v2}, Ljava/lang/Thread;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static b(I)J
    .locals 4

    const/16 v0, 0x66

    if-ne p0, v0, :cond_1

    .line 6
    sget-object p0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-virtual {p0}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/b4;

    .line 7
    invoke-virtual {v2}, Lc/t/m/g/b4;->a()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    return-wide v0

    .line 11
    :cond_1
    sget-object p0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-virtual {p0}, Lc/t/m/g/b4;->a()J

    move-result-wide v0

    return-wide v0
.end method

.method public static b(Lc/t/m/g/b4;)J
    .locals 8

    .line 12
    invoke-static {}, Lc/t/m/g/h5;->a()V

    .line 15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 17
    invoke-virtual {p0}, Lc/t/m/g/b4;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/BlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Runnable;

    .line 18
    check-cast v4, Ljava/util/concurrent/ScheduledFuture;

    .line 19
    sget-object v5, Lc/t/m/g/h5;->e:Ljava/util/Hashtable;

    invoke-virtual {v5, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc/t/m/g/r4;

    .line 20
    invoke-interface {v4}, Ljava/util/concurrent/ScheduledFuture;->isDone()Z

    move-result v4

    if-nez v4, :cond_0

    if-nez v5, :cond_1

    goto :goto_0

    .line 23
    :cond_1
    invoke-virtual {v5}, Lc/t/m/g/r4;->a()J

    move-result-wide v6

    sub-long v6, v0, v6

    .line 24
    invoke-virtual {v5, v6, v7}, Lc/t/m/g/r4;->c(J)V

    add-long/2addr v2, v6

    goto :goto_0

    :cond_2
    return-wide v2
.end method

.method public static b(Lc/t/m/g/r4;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 1
    :cond_0
    sget-object v0, Lc/t/m/g/h5;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    .line 2
    invoke-virtual {p0, v0, v1}, Lc/t/m/g/r4;->a(J)V

    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lc/t/m/g/r4;->b(J)V

    return-void
.end method

.method public static c(I)J
    .locals 9

    const/16 v0, 0x66

    const-wide/16 v1, 0x0

    if-ne p0, v0, :cond_0

    .line 7
    sget-object p0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-virtual {p0}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-wide v3, v1

    move-wide v5, v3

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/t/m/g/b4;

    .line 8
    invoke-virtual {v0}, Lc/t/m/g/b4;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/concurrent/BlockingQueue;->size()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v3, v7

    .line 9
    invoke-static {v0}, Lc/t/m/g/h5;->b(Lc/t/m/g/b4;)J

    move-result-wide v7

    add-long/2addr v5, v7

    goto :goto_0

    .line 12
    :cond_0
    sget-object p0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-virtual {p0}, Lc/t/m/g/b4;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/BlockingQueue;->size()I

    move-result p0

    int-to-long v3, p0

    .line 13
    sget-object p0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-static {p0}, Lc/t/m/g/h5;->b(Lc/t/m/g/b4;)J

    move-result-wide v5

    :cond_1
    cmp-long p0, v3, v1

    if-gtz p0, :cond_2

    goto :goto_1

    .line 15
    :cond_2
    div-long v1, v5, v3

    .line 16
    :goto_1
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p0

    if-eqz p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "sumTime:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", size: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", avgWaitTime: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ThreadPoolUtil"

    invoke-static {v0, p0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-wide v1
.end method

.method public static declared-synchronized c()V
    .locals 9

    const-class v1, Lc/t/m/g/h5;

    monitor-enter v1

    .line 1
    :try_start_0
    sget-object v0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    if-nez v0, :cond_0

    .line 2
    new-instance v2, Lc/t/m/g/b4;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v8, Lc/t/m/g/h5;->b:Lc/t/m/g/h5$a;

    const/16 v4, 0xa

    const-wide/16 v5, 0x1e

    const/16 v3, 0xa

    invoke-direct/range {v2 .. v8}, Lc/t/m/g/b4;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v2, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    .line 6
    sget-object v0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public static d(I)J
    .locals 4

    const/16 v0, 0x66

    if-ne p0, v0, :cond_1

    .line 1
    sget-object p0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-virtual {p0}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/b4;

    int-to-long v2, v0

    .line 2
    invoke-virtual {v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->getCompletedTaskCount()J

    move-result-wide v0

    add-long/2addr v2, v0

    long-to-int v0, v2

    goto :goto_0

    :cond_0
    int-to-long v0, v0

    return-wide v0

    .line 6
    :cond_1
    sget-object p0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-virtual {p0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->getCompletedTaskCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public static e(I)J
    .locals 4

    const/16 v0, 0x66

    if-ne p0, v0, :cond_1

    .line 1
    sget-object p0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-virtual {p0}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/b4;

    .line 2
    invoke-virtual {v2}, Lc/t/m/g/b4;->b()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    return-wide v0

    .line 6
    :cond_1
    sget-object p0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-virtual {p0}, Lc/t/m/g/b4;->b()J

    move-result-wide v0

    return-wide v0
.end method

.method public static f(I)J
    .locals 4

    const/16 v0, 0x66

    if-ne p0, v0, :cond_1

    .line 1
    sget-object p0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-virtual {p0}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/b4;

    .line 2
    invoke-static {v2}, Lc/t/m/g/h5;->a(Lc/t/m/g/b4;)J

    move-result-wide v2

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    return-wide v0

    .line 5
    :cond_1
    sget-object p0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-static {p0}, Lc/t/m/g/h5;->a(Lc/t/m/g/b4;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static g(I)I
    .locals 2

    const/16 v0, 0x66

    if-ne p0, v0, :cond_1

    .line 1
    sget-object p0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-virtual {p0}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/b4;

    .line 2
    invoke-virtual {v1}, Lc/t/m/g/b4;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->size()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0

    .line 6
    :cond_1
    sget-object p0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-virtual {p0}, Lc/t/m/g/b4;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/BlockingQueue;->size()I

    move-result p0

    return p0
.end method

.method public static declared-synchronized h(I)Lc/t/m/g/b4;
    .locals 10

    const-class v1, Lc/t/m/g/h5;

    monitor-enter v1

    .line 1
    :try_start_0
    sget-object v0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/b4;

    if-nez v2, :cond_0

    .line 3
    new-instance v3, Lc/t/m/g/b4;

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    sget-object v9, Lc/t/m/g/h5;->b:Lc/t/m/g/h5$a;

    const/4 v5, 0x1

    const-wide/16 v6, 0x3

    const/4 v4, 0x1

    invoke-direct/range {v3 .. v9}, Lc/t/m/g/b4;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/ThreadFactory;)V

    const/4 v2, 0x1

    .line 7
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 8
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, v3

    :cond_0
    monitor-exit v1

    return-object v2

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static i(I)J
    .locals 4

    const/16 v0, 0x66

    if-ne p0, v0, :cond_1

    .line 1
    sget-object p0, Lc/t/m/g/h5;->d:Ljava/util/Hashtable;

    invoke-virtual {p0}, Ljava/util/Hashtable;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/b4;

    .line 2
    invoke-virtual {v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->getTaskCount()J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0

    .line 6
    :cond_1
    sget-object p0, Lc/t/m/g/h5;->c:Lc/t/m/g/b4;

    invoke-virtual {p0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->getTaskCount()J

    move-result-wide v0

    return-wide v0
.end method
