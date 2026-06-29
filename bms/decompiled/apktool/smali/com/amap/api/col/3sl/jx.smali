.class public final Lcom/amap/api/col/3sl/jx;
.super Lcom/amap/api/col/3sl/ju;
.source "SDKLogHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static e:Ljava/util/concurrent/ExecutorService;

.field private static f:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static g:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static final h:Ljava/util/concurrent/ThreadFactory;


# instance fields
.field private d:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/jx;->f:Ljava/util/Set;

    .line 371
    new-instance v0, Lcom/amap/api/col/3sl/jx$2;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/jx$2;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/jx;->h:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 256
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ju;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/jx;->d:Landroid/content/Context;

    .line 1264
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/jx;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 1265
    iget-object p1, p0, Lcom/amap/api/col/3sl/jx;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 1266
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 1267
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/jx;->c:Z

    return-void

    .line 1269
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/jx;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.amap.apis.utils.core.dynamiccore"

    .line 1271
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "com.amap.api"

    .line 1275
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    const-string v1, "com.loc"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-eq p1, v2, :cond_2

    :cond_1
    const/4 p1, 0x0

    .line 1276
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/jx;->c:Z

    return-void

    .line 1278
    :cond_2
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 1279
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/jx;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1283
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/jx;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/3sl/jx;->d:Landroid/content/Context;

    return-object p0
.end method

.method public static declared-synchronized a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/jx;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    const-class v0, Lcom/amap/api/col/3sl/jx;

    monitor-enter v0

    if-eqz p1, :cond_3

    .line 58
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v1, ""

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_2

    :try_start_1
    sget-object v1, Lcom/amap/api/col/3sl/jx;->f:Ljava/util/Set;

    .line 62
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object p0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    check-cast p0, Lcom/amap/api/col/3sl/jx;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 63
    :cond_0
    :try_start_2
    sget-object v1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    if-nez v1, :cond_1

    .line 64
    new-instance v1, Lcom/amap/api/col/3sl/jx;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/jx;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    goto :goto_0

    .line 67
    :cond_1
    sget-object p0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/ju;->c:Z

    .line 70
    :goto_0
    sget-object p0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    sget-object v1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    iget-boolean v1, v1, Lcom/amap/api/col/3sl/ju;->c:Z

    invoke-virtual {p0, p1, v1}, Lcom/amap/api/col/3sl/ju;->a(Lcom/amap/api/col/3sl/it;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 73
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 76
    :goto_1
    sget-object p0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    check-cast p0, Lcom/amap/api/col/3sl/jx;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v0

    return-object p0

    .line 59
    :cond_2
    :try_start_4
    new-instance p0, Lcom/amap/api/col/3sl/ig;

    const-string p1, "sdk name is invalid"

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_2

    .line 56
    :cond_3
    new-instance p0, Lcom/amap/api/col/3sl/ig;

    const-string p1, "sdk info is null"

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_2
    monitor-exit v0

    throw p0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 40
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/amap/api/col/3sl/jx;->g:Ljava/lang/ref/WeakReference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    .line 145
    invoke-static/range {v0 .. v5}, Lcom/amap/api/col/3sl/jy;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Lcom/amap/api/col/3sl/ig;)V
    .locals 6

    if-eqz p2, :cond_0

    .line 365
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/ig;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/amap/api/col/3sl/ig;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Lcom/amap/api/col/3sl/ig;->e()Ljava/lang/String;

    move-result-object v4

    .line 366
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/ig;->b()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    .line 365
    invoke-static/range {v0 .. v5}, Lcom/amap/api/col/3sl/jx;->a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v4, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 324
    invoke-static/range {v0 .. v5}, Lcom/amap/api/col/3sl/jx;->a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 330
    :try_start_0
    sget-object v0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    if-eqz v0, :cond_0

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "path:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 332
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",type:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",gsid:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",csid:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",code:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    sget-object p1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "networkError"

    invoke-virtual {p1, p0, p2, p3}, Lcom/amap/api/col/3sl/ju;->a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static declared-synchronized b()V
    .locals 3

    const-class v0, Lcom/amap/api/col/3sl/jx;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/jx;->e:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    .line 85
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 87
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3sl/ks;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 89
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 94
    :goto_0
    :try_start_2
    sget-object v1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    if-eqz v1, :cond_1

    .line 95
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    sget-object v2, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    if-ne v1, v2, :cond_1

    sget-object v1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ju;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v1, :cond_1

    .line 97
    sget-object v1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ju;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    :cond_1
    const/4 v1, 0x0

    .line 99
    sput-object v1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 102
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    .line 101
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 103
    monitor-exit v0

    return-void

    :catchall_2
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static b(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    .line 157
    invoke-static/range {v0 .. v5}, Lcom/amap/api/col/3sl/jy;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static b(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 349
    :try_start_0
    sget-object v0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    if-eqz v0, :cond_0

    .line 350
    sget-object v0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    invoke-virtual {v0, p0, p1, p2}, Lcom/amap/api/col/3sl/ju;->a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static c()V
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/jx;->g:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 291
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/amap/api/col/3sl/jx;->g:Ljava/lang/ref/WeakReference;

    .line 292
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3sl/jv;->a(Landroid/content/Context;)V

    return-void

    .line 296
    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    if-eqz v0, :cond_1

    .line 297
    sget-object v0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ju;->a()V

    :cond_1
    return-void
.end method

.method public static c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 308
    :try_start_0
    sget-object v0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    if-eqz v0, :cond_0

    .line 309
    sget-object v0, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1, p1, p2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static declared-synchronized d()Ljava/util/concurrent/ExecutorService;
    .locals 10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-class v0, Lcom/amap/api/col/3sl/jx;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/jx;->e:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    .line 391
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 392
    :cond_0
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v3, 0x1

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v2, 0x100

    invoke-direct {v8, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sget-object v9, Lcom/amap/api/col/3sl/jx;->h:Ljava/util/concurrent/ThreadFactory;

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v1, Lcom/amap/api/col/3sl/jx;->e:Ljava/util/concurrent/ExecutorService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :try_start_1
    sget-object v1, Lcom/amap/api/col/3sl/jx;->e:Ljava/util/concurrent/ExecutorService;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 400
    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized e()Lcom/amap/api/col/3sl/jx;
    .locals 2

    const-class v0, Lcom/amap/api/col/3sl/jx;

    monitor-enter v0

    .line 407
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ju;->a:Lcom/amap/api/col/3sl/ju;

    check-cast v1, Lcom/amap/api/col/3sl/jx;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method protected final a()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/jx;->d:Landroid/content/Context;

    .line 182
    invoke-static {v0}, Lcom/amap/api/col/3sl/jv;->a(Landroid/content/Context;)V

    return-void
.end method

.method protected final a(Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/jx;->d:Landroid/content/Context;

    .line 110
    invoke-static {p1, v0, p3, p2}, Lcom/amap/api/col/3sl/jy;->a(Lcom/amap/api/col/3sl/it;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected final a(Lcom/amap/api/col/3sl/it;Z)V
    .locals 2

    .line 212
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/md;->a()Lcom/amap/api/col/3sl/md;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/jx$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/amap/api/col/3sl/jx$1;-><init>(Lcom/amap/api/col/3sl/jx;Lcom/amap/api/col/3sl/it;Z)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 233
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :catch_0
    return-void
.end method

.method protected final a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/jx;->d:Landroid/content/Context;

    .line 122
    invoke-static {v0, p1, p2, p3, p4}, Lcom/amap/api/col/3sl/jy;->a(Landroid/content/Context;Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 249
    :try_start_0
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3sl/jx;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 252
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 193
    invoke-virtual {p0, p2, v0, v1, v1}, Lcom/amap/api/col/3sl/jx;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V

    .line 195
    iget-object v0, p0, Lcom/amap/api/col/3sl/jx;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    .line 198
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/jx;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    :catchall_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/jx;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method
