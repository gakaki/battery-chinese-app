.class public final Lcom/amap/api/col/3sl/lb;
.super Lcom/amap/api/col/3sl/kv;
.source "NetManger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/lb$a;
    }
.end annotation


# static fields
.field private static f:Lcom/amap/api/col/3sl/lb;


# instance fields
.field private g:Lcom/amap/api/col/3sl/md;

.field private h:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Z)V
    .locals 2

    .line 117
    invoke-direct {p0}, Lcom/amap/api/col/3sl/kv;-><init>()V

    if-eqz p1, :cond_0

    .line 121
    :try_start_0
    new-instance p1, Lcom/amap/api/col/3sl/mc$a;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/mc$a;-><init>()V

    const-string v0, "amap-netmanger-threadpool-%d"

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/mc$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/mc$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/mc$a;->b()Lcom/amap/api/col/3sl/mc;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/mc;)Lcom/amap/api/col/3sl/md;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/lb;->g:Lcom/amap/api/col/3sl/md;

    .line 123
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_1

    .line 124
    new-instance p1, Lcom/amap/api/col/3sl/lb$a;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/amap/api/col/3sl/lb$a;-><init>(Landroid/os/Looper;B)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/lb;->h:Landroid/os/Handler;

    return-void

    .line 126
    :cond_1
    new-instance p1, Lcom/amap/api/col/3sl/lb$a;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/lb$a;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/lb;->h:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "NetManger"

    const-string v1, "NetManger1"

    .line 130
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private static declared-synchronized a(Z)Lcom/amap/api/col/3sl/lb;
    .locals 3

    const-class v0, Lcom/amap/api/col/3sl/lb;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/lb;->f:Lcom/amap/api/col/3sl/lb;

    if-nez v1, :cond_0

    .line 90
    new-instance v1, Lcom/amap/api/col/3sl/lb;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/lb;-><init>(Z)V

    sput-object v1, Lcom/amap/api/col/3sl/lb;->f:Lcom/amap/api/col/3sl/lb;

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    .line 92
    iget-object p0, v1, Lcom/amap/api/col/3sl/lb;->g:Lcom/amap/api/col/3sl/md;

    if-nez p0, :cond_1

    .line 93
    new-instance p0, Lcom/amap/api/col/3sl/mc$a;

    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc$a;-><init>()V

    const-string v2, "amap-netmanger-threadpool-%d"

    invoke-virtual {p0, v2}, Lcom/amap/api/col/3sl/mc$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/mc$a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/mc$a;->b()Lcom/amap/api/col/3sl/mc;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/mc;)Lcom/amap/api/col/3sl/md;

    move-result-object p0

    iput-object p0, v1, Lcom/amap/api/col/3sl/lb;->g:Lcom/amap/api/col/3sl/md;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 97
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    sget-object p0, Lcom/amap/api/col/3sl/lb;->f:Lcom/amap/api/col/3sl/lb;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 100
    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static a(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/lc$b;I)Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/lc;",
            "Lcom/amap/api/col/3sl/lc$b;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    .line 420
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3sl/lb;->d(Lcom/amap/api/col/3sl/lc;)V

    .line 421
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/lc;->setDegradeType(Lcom/amap/api/col/3sl/lc$b;)V

    .line 422
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/lc;->setReal_max_timeout(I)V

    .line 423
    new-instance p1, Lcom/amap/api/col/3sl/kz;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/kz;-><init>()V

    .line 424
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/lc;)Ljava/util/Map;

    move-result-object p0
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 428
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 429
    new-instance p0, Lcom/amap/api/col/3sl/ig;

    const-string p1, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 426
    throw p0
.end method

.method public static b()Lcom/amap/api/col/3sl/lb;
    .locals 1

    const/4 v0, 0x1

    .line 48
    invoke-static {v0}, Lcom/amap/api/col/3sl/lb;->a(Z)Lcom/amap/api/col/3sl/lb;

    move-result-object v0

    return-object v0
.end method

.method private static b(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/lc$b;I)Lcom/amap/api/col/3sl/ld;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    .line 558
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3sl/lb;->d(Lcom/amap/api/col/3sl/lc;)V

    .line 559
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/lc;->setDegradeType(Lcom/amap/api/col/3sl/lc$b;)V

    .line 560
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/lc;->setReal_max_timeout(I)V

    .line 561
    new-instance p1, Lcom/amap/api/col/3sl/kz;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/kz;-><init>()V

    .line 562
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3sl/kz;->b(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;

    move-result-object p0
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 566
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 567
    new-instance p0, Lcom/amap/api/col/3sl/ig;

    const-string p1, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 564
    throw p0
.end method

.method public static c()Lcom/amap/api/col/3sl/lb;
    .locals 1

    const/4 v0, 0x0

    .line 58
    invoke-static {v0}, Lcom/amap/api/col/3sl/lb;->a(Z)Lcom/amap/api/col/3sl/lb;

    move-result-object v0

    return-object v0
.end method

.method public static d(Lcom/amap/api/col/3sl/lc;Z)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/lc;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 341
    invoke-static {p0}, Lcom/amap/api/col/3sl/lb;->d(Lcom/amap/api/col/3sl/lc;)V

    if-eqz p1, :cond_0

    .line 342
    sget-object p1, Lcom/amap/api/col/3sl/lc$c;->b:Lcom/amap/api/col/3sl/lc$c;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/amap/api/col/3sl/lc$c;->a:Lcom/amap/api/col/3sl/lc$c;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/lc;->setHttpProtocol(Lcom/amap/api/col/3sl/lc$c;)V

    .line 346
    invoke-static {p0}, Lcom/amap/api/col/3sl/lb;->b(Lcom/amap/api/col/3sl/lc;)Z

    move-result p1

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    .line 347
    invoke-static {p0}, Lcom/amap/api/col/3sl/lb;->c(Lcom/amap/api/col/3sl/lc;)Z

    move-result p1

    .line 349
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 350
    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/lb;->a(Lcom/amap/api/col/3sl/lc;Z)Lcom/amap/api/col/3sl/lc$b;

    move-result-object v4

    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/lb;->c(Lcom/amap/api/col/3sl/lc;Z)I

    move-result v5

    invoke-static {p0, v4, v5}, Lcom/amap/api/col/3sl/lb;->a(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/lc$b;I)Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    if-eqz p1, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    .line 354
    :cond_1
    throw v3

    :cond_2
    :goto_1
    if-nez v0, :cond_3

    .line 361
    invoke-static {p0, v3}, Lcom/amap/api/col/3sl/lb;->b(Lcom/amap/api/col/3sl/lc;Z)Lcom/amap/api/col/3sl/lc$b;

    move-result-object p1

    invoke-static {p0, v1, v2}, Lcom/amap/api/col/3sl/lb;->a(Lcom/amap/api/col/3sl/lc;J)I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3sl/lb;->a(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/lc$b;I)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method

.method public static e(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    .line 550
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/lc;->isHttps()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/lb;->e(Lcom/amap/api/col/3sl/lc;Z)Lcom/amap/api/col/3sl/ld;

    move-result-object p0

    return-object p0
.end method

.method private static e(Lcom/amap/api/col/3sl/lc;Z)Lcom/amap/api/col/3sl/ld;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 437
    invoke-static {p0}, Lcom/amap/api/col/3sl/lb;->d(Lcom/amap/api/col/3sl/lc;)V

    if-eqz p1, :cond_0

    .line 438
    sget-object p1, Lcom/amap/api/col/3sl/lc$c;->b:Lcom/amap/api/col/3sl/lc$c;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/amap/api/col/3sl/lc$c;->a:Lcom/amap/api/col/3sl/lc$c;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/lc;->setHttpProtocol(Lcom/amap/api/col/3sl/lc$c;)V

    .line 442
    invoke-static {p0}, Lcom/amap/api/col/3sl/lb;->b(Lcom/amap/api/col/3sl/lc;)Z

    move-result p1

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz p1, :cond_4

    .line 443
    invoke-static {p0}, Lcom/amap/api/col/3sl/lb;->c(Lcom/amap/api/col/3sl/lc;)Z

    move-result p1

    .line 445
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 446
    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/lb;->a(Lcom/amap/api/col/3sl/lc;Z)Lcom/amap/api/col/3sl/lc$b;

    move-result-object v4

    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/lb;->c(Lcom/amap/api/col/3sl/lc;Z)I

    move-result v5

    invoke-static {p0, v4, v5}, Lcom/amap/api/col/3sl/lb;->b(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/lc$b;I)Lcom/amap/api/col/3sl/ld;

    move-result-object v0
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v3

    .line 450
    invoke-virtual {v3}, Lcom/amap/api/col/3sl/ig;->f()I

    move-result v4

    const/16 v5, 0x15

    if-ne v4, v5, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/lc;->getDegradeAbility()Lcom/amap/api/col/3sl/lc$a;

    move-result-object v4

    sget-object v5, Lcom/amap/api/col/3sl/lc$a;->b:Lcom/amap/api/col/3sl/lc$a;

    if-eq v4, v5, :cond_1

    goto :goto_1

    .line 452
    :cond_1
    throw v3

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    const/4 v3, 0x1

    goto :goto_2

    .line 456
    :cond_3
    throw v3

    :cond_4
    :goto_2
    if-eqz v0, :cond_6

    .line 461
    iget-object p1, v0, Lcom/amap/api/col/3sl/ld;->a:[B

    if-eqz p1, :cond_6

    iget-object p1, v0, Lcom/amap/api/col/3sl/ld;->a:[B

    array-length p1, p1

    if-gtz p1, :cond_5

    goto :goto_3

    :cond_5
    return-object v0

    .line 463
    :cond_6
    :goto_3
    invoke-static {p0, v3}, Lcom/amap/api/col/3sl/lb;->b(Lcom/amap/api/col/3sl/lc;Z)Lcom/amap/api/col/3sl/lc$b;

    move-result-object p1

    invoke-static {p0, v1, v2}, Lcom/amap/api/col/3sl/lb;->a(Lcom/amap/api/col/3sl/lc;J)I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3sl/lb;->b(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/lc$b;I)Lcom/amap/api/col/3sl/ld;

    move-result-object p0

    return-object p0
.end method
