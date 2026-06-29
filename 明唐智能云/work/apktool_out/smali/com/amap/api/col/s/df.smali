.class public final Lcom/amap/api/col/s/df;
.super Lcom/amap/api/col/s/dc;
.source "SDKLogHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static e:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static f:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static final g:Ljava/util/concurrent/ThreadFactory;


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

    sput-object v0, Lcom/amap/api/col/s/df;->e:Ljava/util/Set;

    .line 371
    new-instance v0, Lcom/amap/api/col/s/df$2;

    invoke-direct {v0}, Lcom/amap/api/col/s/df$2;-><init>()V

    sput-object v0, Lcom/amap/api/col/s/df;->g:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 256
    invoke-direct {p0}, Lcom/amap/api/col/s/dc;-><init>()V

    .line 257
    iput-object p1, p0, Lcom/amap/api/col/s/df;->d:Landroid/content/Context;

    .line 1264
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/df;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 1265
    iget-object p1, p0, Lcom/amap/api/col/s/df;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 1266
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 1267
    iput-boolean v0, p0, Lcom/amap/api/col/s/df;->c:Z

    return-void

    .line 1269
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/s/df;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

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
    iput-boolean p1, p0, Lcom/amap/api/col/s/df;->c:Z

    return-void

    .line 1278
    :cond_2
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 1279
    iput-boolean v0, p0, Lcom/amap/api/col/s/df;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1283
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/s/df;)Landroid/content/Context;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/s/df;->d:Landroid/content/Context;

    return-object p0
.end method

.method public static declared-synchronized a(Landroid/content/Context;Lcom/amap/api/col/s/ch;)Lcom/amap/api/col/s/df;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/s/bv;
        }
    .end annotation

    const-class v0, Lcom/amap/api/col/s/df;

    monitor-enter v0

    if-eqz p1, :cond_3

    .line 58
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/col/s/ch;->b()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v1, ""

    invoke-virtual {p1}, Lcom/amap/api/col/s/ch;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_2

    .line 62
    :try_start_1
    sget-object v1, Lcom/amap/api/col/s/df;->e:Ljava/util/Set;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object p0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    check-cast p0, Lcom/amap/api/col/s/df;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 63
    :cond_0
    :try_start_2
    sget-object v1, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    if-nez v1, :cond_1

    .line 64
    new-instance v1, Lcom/amap/api/col/s/df;

    invoke-direct {v1, p0}, Lcom/amap/api/col/s/df;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    goto :goto_0

    .line 67
    :cond_1
    sget-object p0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/s/dc;->c:Z

    .line 70
    :goto_0
    sget-object p0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    sget-object v1, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    iget-boolean v1, v1, Lcom/amap/api/col/s/dc;->c:Z

    invoke-virtual {p0, p1, v1}, Lcom/amap/api/col/s/dc;->a(Lcom/amap/api/col/s/ch;Z)V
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
    sget-object p0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    check-cast p0, Lcom/amap/api/col/s/df;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v0

    return-object p0

    .line 59
    :cond_2
    :try_start_4
    new-instance p0, Lcom/amap/api/col/s/bv;

    const-string p1, "sdk name is invalid"

    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_2

    .line 56
    :cond_3
    new-instance p0, Lcom/amap/api/col/s/bv;

    const-string p1, "sdk info is null"

    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_2
    monitor-exit v0

    throw p0
.end method

.method public static a(Lcom/amap/api/col/s/ch;Ljava/lang/String;Lcom/amap/api/col/s/bv;)V
    .locals 6

    .line 365
    invoke-virtual {p2}, Lcom/amap/api/col/s/bv;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/amap/api/col/s/bv;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Lcom/amap/api/col/s/bv;->e()Ljava/lang/String;

    move-result-object v4

    .line 366
    invoke-virtual {p2}, Lcom/amap/api/col/s/bv;->b()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    .line 365
    invoke-static/range {v0 .. v5}, Lcom/amap/api/col/s/df;->a(Lcom/amap/api/col/s/ch;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Lcom/amap/api/col/s/ch;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v4, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 324
    invoke-static/range {v0 .. v5}, Lcom/amap/api/col/s/df;->a(Lcom/amap/api/col/s/ch;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Lcom/amap/api/col/s/ch;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 330
    :try_start_0
    sget-object v0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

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
    sget-object p1, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "networkError"

    invoke-virtual {p1, p0, p2, p3}, Lcom/amap/api/col/s/dc;->a(Lcom/amap/api/col/s/ch;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static b()V
    .locals 1

    .line 291
    sget-object v0, Lcom/amap/api/col/s/df;->f:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 292
    sget-object v0, Lcom/amap/api/col/s/df;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/dd;->a(Landroid/content/Context;)V

    return-void

    .line 296
    :cond_0
    sget-object v0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    if-eqz v0, :cond_1

    .line 297
    sget-object v0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    invoke-virtual {v0}, Lcom/amap/api/col/s/dc;->a()V

    :cond_1
    return-void
.end method

.method public static b(Lcom/amap/api/col/s/ch;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 349
    :try_start_0
    sget-object v0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    if-eqz v0, :cond_0

    .line 350
    sget-object v0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    invoke-virtual {v0, p0, p1, p2}, Lcom/amap/api/col/s/dc;->a(Lcom/amap/api/col/s/ch;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static declared-synchronized c()Lcom/amap/api/col/s/df;
    .locals 2

    const-class v0, Lcom/amap/api/col/s/df;

    monitor-enter v0

    .line 407
    :try_start_0
    sget-object v1, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    check-cast v1, Lcom/amap/api/col/s/df;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 308
    :try_start_0
    sget-object v0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    if-eqz v0, :cond_0

    .line 309
    sget-object v0, Lcom/amap/api/col/s/dc;->a:Lcom/amap/api/col/s/dc;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1, p1, p2}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method protected final a()V
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/amap/api/col/s/df;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/dd;->a(Landroid/content/Context;)V

    return-void
.end method

.method protected final a(Lcom/amap/api/col/s/ch;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/amap/api/col/s/df;->d:Landroid/content/Context;

    invoke-static {p1, v0, p3, p2}, Lcom/amap/api/col/s/dg;->a(Lcom/amap/api/col/s/ch;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected final a(Lcom/amap/api/col/s/ch;Z)V
    .locals 2

    .line 212
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ex;->a()Lcom/amap/api/col/s/ex;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/df$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/amap/api/col/s/df$1;-><init>(Lcom/amap/api/col/s/df;Lcom/amap/api/col/s/ch;Z)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ex;->b(Lcom/amap/api/col/s/ey;)V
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

    .line 122
    iget-object v0, p0, Lcom/amap/api/col/s/df;->d:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/amap/api/col/s/dg;->a(Landroid/content/Context;Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V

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
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/amap/api/col/s/df;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V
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
    invoke-virtual {p0, p2, v0, v1, v1}, Lcom/amap/api/col/s/df;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V

    .line 195
    iget-object v0, p0, Lcom/amap/api/col/s/df;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    .line 198
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/df;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    :catchall_0
    iget-object v0, p0, Lcom/amap/api/col/s/df;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method
