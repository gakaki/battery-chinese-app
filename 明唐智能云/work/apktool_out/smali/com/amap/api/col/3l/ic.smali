.class public final Lcom/amap/api/col/3l/ic;
.super Lcom/amap/api/col/3l/hw;
.source "NetManger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/ic$a;
    }
.end annotation


# static fields
.field private static f:Lcom/amap/api/col/3l/ic;


# instance fields
.field private g:Lcom/amap/api/col/3l/jd;

.field private h:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Z)V
    .locals 2

    .line 110
    invoke-direct {p0}, Lcom/amap/api/col/3l/hw;-><init>()V

    if-eqz p1, :cond_0

    .line 114
    :try_start_0
    new-instance p1, Lcom/amap/api/col/3l/jc$a;

    invoke-direct {p1}, Lcom/amap/api/col/3l/jc$a;-><init>()V

    const-string v0, "amap-netmanger-threadpool-%d"

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/jc$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/jc$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3l/jc$a;->b()Lcom/amap/api/col/3l/jc;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/jc;)Lcom/amap/api/col/3l/jd;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/ic;->g:Lcom/amap/api/col/3l/jd;

    .line 116
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_1

    .line 117
    new-instance p1, Lcom/amap/api/col/3l/ic$a;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/amap/api/col/3l/ic$a;-><init>(Landroid/os/Looper;B)V

    iput-object p1, p0, Lcom/amap/api/col/3l/ic;->h:Landroid/os/Handler;

    return-void

    .line 119
    :cond_1
    new-instance p1, Lcom/amap/api/col/3l/ic$a;

    invoke-direct {p1}, Lcom/amap/api/col/3l/ic$a;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/ic;->h:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "NetManger"

    const-string v1, "NetManger1"

    .line 123
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private static declared-synchronized a(Z)Lcom/amap/api/col/3l/ic;
    .locals 3

    const-class v0, Lcom/amap/api/col/3l/ic;

    monitor-enter v0

    .line 82
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/ic;->f:Lcom/amap/api/col/3l/ic;

    if-nez v1, :cond_0

    .line 83
    new-instance v1, Lcom/amap/api/col/3l/ic;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/ic;-><init>(Z)V

    sput-object v1, Lcom/amap/api/col/3l/ic;->f:Lcom/amap/api/col/3l/ic;

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    .line 85
    sget-object p0, Lcom/amap/api/col/3l/ic;->f:Lcom/amap/api/col/3l/ic;

    iget-object p0, p0, Lcom/amap/api/col/3l/ic;->g:Lcom/amap/api/col/3l/jd;

    if-nez p0, :cond_1

    .line 86
    sget-object p0, Lcom/amap/api/col/3l/ic;->f:Lcom/amap/api/col/3l/ic;

    new-instance v1, Lcom/amap/api/col/3l/jc$a;

    invoke-direct {v1}, Lcom/amap/api/col/3l/jc$a;-><init>()V

    const-string v2, "amap-netmanger-threadpool-%d"

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/jc$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/jc$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3l/jc$a;->b()Lcom/amap/api/col/3l/jc;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/jc;)Lcom/amap/api/col/3l/jd;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/ic;->g:Lcom/amap/api/col/3l/jd;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 90
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 93
    :cond_1
    :goto_0
    sget-object p0, Lcom/amap/api/col/3l/ic;->f:Lcom/amap/api/col/3l/ic;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static a(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3l/id;",
            "Lcom/amap/api/col/3l/id$b;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 413
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->d(Lcom/amap/api/col/3l/id;)V

    .line 414
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/id;->setDegradeType(Lcom/amap/api/col/3l/id$b;)V

    .line 415
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3l/id;->setReal_max_timeout(I)V

    .line 416
    new-instance p1, Lcom/amap/api/col/3l/ia;

    invoke-direct {p1}, Lcom/amap/api/col/3l/ia;-><init>()V

    .line 417
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3l/ia;->a(Lcom/amap/api/col/3l/id;)Ljava/util/Map;

    move-result-object p0
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 421
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 422
    new-instance p0, Lcom/amap/api/col/3l/fi;

    const-string p1, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/fi;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 419
    throw p0
.end method

.method public static b()Lcom/amap/api/col/3l/ic;
    .locals 1

    const/4 v0, 0x1

    .line 48
    invoke-static {v0}, Lcom/amap/api/col/3l/ic;->a(Z)Lcom/amap/api/col/3l/ic;

    move-result-object v0

    return-object v0
.end method

.method private static b(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Lcom/amap/api/col/3l/ie;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 551
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->d(Lcom/amap/api/col/3l/id;)V

    .line 552
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/id;->setDegradeType(Lcom/amap/api/col/3l/id$b;)V

    .line 553
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3l/id;->setReal_max_timeout(I)V

    .line 554
    new-instance p1, Lcom/amap/api/col/3l/ia;

    invoke-direct {p1}, Lcom/amap/api/col/3l/ia;-><init>()V

    .line 555
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3l/ia;->b(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object p0
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 559
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 560
    new-instance p0, Lcom/amap/api/col/3l/fi;

    const-string p1, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/fi;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 557
    throw p0
.end method

.method public static c()Lcom/amap/api/col/3l/ic;
    .locals 1

    const/4 v0, 0x0

    .line 58
    invoke-static {v0}, Lcom/amap/api/col/3l/ic;->a(Z)Lcom/amap/api/col/3l/ic;

    move-result-object v0

    return-object v0
.end method

.method public static d(Lcom/amap/api/col/3l/id;Z)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3l/id;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 334
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->d(Lcom/amap/api/col/3l/id;)V

    if-eqz p1, :cond_0

    .line 335
    sget-object p1, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/amap/api/col/3l/id$c;->a:Lcom/amap/api/col/3l/id$c;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/id;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V

    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 339
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->b(Lcom/amap/api/col/3l/id;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 340
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->c(Lcom/amap/api/col/3l/id;)Z

    move-result v3

    .line 342
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 343
    invoke-static {p0, v3}, Lcom/amap/api/col/3l/ic;->a(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/id$b;

    move-result-object v4

    invoke-static {p0, v3}, Lcom/amap/api/col/3l/ic;->c(Lcom/amap/api/col/3l/id;Z)I

    move-result v5

    invoke-static {p0, v4, v5}, Lcom/amap/api/col/3l/ic;->a(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Ljava/util/Map;

    move-result-object p1
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    .line 347
    :cond_1
    throw v2

    :cond_2
    :goto_1
    if-nez p1, :cond_3

    .line 354
    :try_start_1
    invoke-static {p0, v2}, Lcom/amap/api/col/3l/ic;->b(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/id$b;

    move-result-object p1

    invoke-static {p0, v0, v1}, Lcom/amap/api/col/3l/ic;->a(Lcom/amap/api/col/3l/id;J)I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3l/ic;->a(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Ljava/util/Map;

    move-result-object p0
    :try_end_1
    .catch Lcom/amap/api/col/3l/fi; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    move-exception p0

    .line 356
    throw p0

    :cond_3
    return-object p1
.end method

.method public static e(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 543
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->isHttps()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/amap/api/col/3l/ic;->e(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/ie;

    move-result-object p0

    return-object p0
.end method

.method private static e(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/ie;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 430
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->d(Lcom/amap/api/col/3l/id;)V

    if-eqz p1, :cond_0

    .line 431
    sget-object p1, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/amap/api/col/3l/id$c;->a:Lcom/amap/api/col/3l/id$c;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/id;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V

    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 435
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->b(Lcom/amap/api/col/3l/id;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 436
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->c(Lcom/amap/api/col/3l/id;)Z

    move-result v3

    .line 438
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 439
    invoke-static {p0, v3}, Lcom/amap/api/col/3l/ic;->a(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/id$b;

    move-result-object v4

    invoke-static {p0, v3}, Lcom/amap/api/col/3l/ic;->c(Lcom/amap/api/col/3l/id;Z)I

    move-result v5

    invoke-static {p0, v4, v5}, Lcom/amap/api/col/3l/ic;->b(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Lcom/amap/api/col/3l/ie;

    move-result-object p1
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v2

    const/4 v4, 0x1

    .line 443
    invoke-virtual {v2}, Lcom/amap/api/col/3l/fi;->f()I

    move-result v5

    const/16 v6, 0x15

    if-ne v5, v6, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object v5

    sget-object v6, Lcom/amap/api/col/3l/id$a;->b:Lcom/amap/api/col/3l/id$a;

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 445
    :cond_1
    throw v2

    :cond_2
    :goto_1
    if-eqz v3, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    .line 449
    :cond_3
    throw v2

    :cond_4
    :goto_2
    if-eqz p1, :cond_6

    .line 454
    iget-object v3, p1, Lcom/amap/api/col/3l/ie;->a:[B

    if-eqz v3, :cond_6

    iget-object v3, p1, Lcom/amap/api/col/3l/ie;->a:[B

    array-length v3, v3

    if-gtz v3, :cond_5

    goto :goto_3

    :cond_5
    return-object p1

    .line 456
    :cond_6
    :goto_3
    :try_start_1
    invoke-static {p0, v2}, Lcom/amap/api/col/3l/ic;->b(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/id$b;

    move-result-object p1

    invoke-static {p0, v0, v1}, Lcom/amap/api/col/3l/ic;->a(Lcom/amap/api/col/3l/id;J)I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3l/ic;->b(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Lcom/amap/api/col/3l/ie;

    move-result-object p0
    :try_end_1
    .catch Lcom/amap/api/col/3l/fi; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    move-exception p0

    .line 458
    throw p0
.end method
