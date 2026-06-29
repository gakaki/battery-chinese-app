.class public final Lcom/amap/api/col/s/dy;
.super Lcom/amap/api/col/s/dt;
.source "NetManger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/s/dy$a;
    }
.end annotation


# static fields
.field private static f:Lcom/amap/api/col/s/dy;


# instance fields
.field private g:Landroid/os/Handler;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 110
    invoke-direct {p0}, Lcom/amap/api/col/s/dt;-><init>()V

    .line 116
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    .line 117
    new-instance v0, Lcom/amap/api/col/s/dy$a;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/s/dy$a;-><init>(Landroid/os/Looper;B)V

    iput-object v0, p0, Lcom/amap/api/col/s/dy;->g:Landroid/os/Handler;

    return-void

    .line 119
    :cond_0
    new-instance v0, Lcom/amap/api/col/s/dy$a;

    invoke-direct {v0}, Lcom/amap/api/col/s/dy$a;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/s/dy;->g:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "NetManger"

    const-string v2, "NetManger1"

    .line 123
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/df;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private static a(Lcom/amap/api/col/s/dz;Lcom/amap/api/col/s/dz$b;I)Lcom/amap/api/col/s/ea;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/s/bv;
        }
    .end annotation

    .line 551
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/s/dy;->d(Lcom/amap/api/col/s/dz;)V

    .line 552
    invoke-virtual {p0, p1}, Lcom/amap/api/col/s/dz;->a(Lcom/amap/api/col/s/dz$b;)V

    .line 553
    invoke-virtual {p0, p2}, Lcom/amap/api/col/s/dz;->c(I)V

    .line 554
    new-instance p1, Lcom/amap/api/col/s/dw;

    invoke-direct {p1}, Lcom/amap/api/col/s/dw;-><init>()V

    .line 555
    invoke-virtual {p1, p0}, Lcom/amap/api/col/s/dw;->a(Lcom/amap/api/col/s/dz;)Lcom/amap/api/col/s/ea;

    move-result-object p0
    :try_end_0
    .catch Lcom/amap/api/col/s/bv; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 559
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 560
    new-instance p0, Lcom/amap/api/col/s/bv;

    const-string p1, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 557
    throw p0
.end method

.method public static b()Lcom/amap/api/col/s/dy;
    .locals 1

    .line 58
    invoke-static {}, Lcom/amap/api/col/s/dy;->c()Lcom/amap/api/col/s/dy;

    move-result-object v0

    return-object v0
.end method

.method private static declared-synchronized c()Lcom/amap/api/col/s/dy;
    .locals 2

    const-class v0, Lcom/amap/api/col/s/dy;

    monitor-enter v0

    .line 82
    :try_start_0
    sget-object v1, Lcom/amap/api/col/s/dy;->f:Lcom/amap/api/col/s/dy;

    if-nez v1, :cond_0

    .line 83
    new-instance v1, Lcom/amap/api/col/s/dy;

    invoke-direct {v1}, Lcom/amap/api/col/s/dy;-><init>()V

    sput-object v1, Lcom/amap/api/col/s/dy;->f:Lcom/amap/api/col/s/dy;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 90
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 93
    :cond_0
    :goto_0
    sget-object v1, Lcom/amap/api/col/s/dy;->f:Lcom/amap/api/col/s/dy;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static d(Lcom/amap/api/col/s/dz;Z)Lcom/amap/api/col/s/ea;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/s/bv;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 430
    invoke-static {p0}, Lcom/amap/api/col/s/dy;->d(Lcom/amap/api/col/s/dz;)V

    if-eqz p1, :cond_0

    .line 431
    sget-object p1, Lcom/amap/api/col/s/dz$c;->b:Lcom/amap/api/col/s/dz$c;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/amap/api/col/s/dz$c;->a:Lcom/amap/api/col/s/dz$c;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/s/dz;->a(Lcom/amap/api/col/s/dz$c;)V

    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 435
    invoke-static {p0}, Lcom/amap/api/col/s/dy;->b(Lcom/amap/api/col/s/dz;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 436
    invoke-static {p0}, Lcom/amap/api/col/s/dy;->c(Lcom/amap/api/col/s/dz;)Z

    move-result v3

    .line 438
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 439
    invoke-static {p0, v3}, Lcom/amap/api/col/s/dy;->a(Lcom/amap/api/col/s/dz;Z)Lcom/amap/api/col/s/dz$b;

    move-result-object v4

    invoke-static {p0, v3}, Lcom/amap/api/col/s/dy;->c(Lcom/amap/api/col/s/dz;Z)I

    move-result v5

    invoke-static {p0, v4, v5}, Lcom/amap/api/col/s/dy;->a(Lcom/amap/api/col/s/dz;Lcom/amap/api/col/s/dz$b;I)Lcom/amap/api/col/s/ea;

    move-result-object p1
    :try_end_0
    .catch Lcom/amap/api/col/s/bv; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v2

    const/4 v4, 0x1

    .line 443
    invoke-virtual {v2}, Lcom/amap/api/col/s/bv;->f()I

    move-result v5

    const/16 v6, 0x15

    if-ne v5, v6, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->o()Lcom/amap/api/col/s/dz$a;

    move-result-object v5

    sget-object v6, Lcom/amap/api/col/s/dz$a;->b:Lcom/amap/api/col/s/dz$a;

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
    iget-object v3, p1, Lcom/amap/api/col/s/ea;->a:[B

    if-eqz v3, :cond_6

    iget-object v3, p1, Lcom/amap/api/col/s/ea;->a:[B

    array-length v3, v3

    if-gtz v3, :cond_5

    goto :goto_3

    :cond_5
    return-object p1

    .line 456
    :cond_6
    :goto_3
    :try_start_1
    invoke-static {p0, v2}, Lcom/amap/api/col/s/dy;->b(Lcom/amap/api/col/s/dz;Z)Lcom/amap/api/col/s/dz$b;

    move-result-object p1

    invoke-static {p0, v0, v1}, Lcom/amap/api/col/s/dy;->a(Lcom/amap/api/col/s/dz;J)I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/amap/api/col/s/dy;->a(Lcom/amap/api/col/s/dz;Lcom/amap/api/col/s/dz$b;I)Lcom/amap/api/col/s/ea;

    move-result-object p0
    :try_end_1
    .catch Lcom/amap/api/col/s/bv; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    move-exception p0

    .line 458
    throw p0
.end method

.method public static e(Lcom/amap/api/col/s/dz;)Lcom/amap/api/col/s/ea;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/s/bv;
        }
    .end annotation

    .line 543
    invoke-virtual {p0}, Lcom/amap/api/col/s/dz;->r()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/amap/api/col/s/dy;->d(Lcom/amap/api/col/s/dz;Z)Lcom/amap/api/col/s/ea;

    move-result-object p0

    return-object p0
.end method
