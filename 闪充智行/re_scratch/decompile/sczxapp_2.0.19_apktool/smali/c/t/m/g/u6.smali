.class public Lc/t/m/g/u6;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/u6$b;
    }
.end annotation


# instance fields
.field public final a:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lc/t/m/g/u6$b;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lc/t/m/g/v5;

.field public c:J

.field public d:J

.field public e:J

.field public f:J

.field public volatile g:Z

.field public h:Z

.field public volatile i:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/u6;->b:Lc/t/m/g/v5;

    .line 4
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object p1, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/u6;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/u6;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/u6;->b()V

    return-void
.end method


# virtual methods
.method public final a([BI)Ljava/lang/String;
    .locals 3

    .line 84
    invoke-static {}, Lc/t/m/g/o7;->f()Z

    move-result v0

    .line 87
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "hh"

    const-string v2, "obfuscate fun_o"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v1, 0x1

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    .line 88
    invoke-static {p1, v1}, Lcom/tencent/map/geolocation/util/SoUtils;->fun_o([BI)I

    move-result p1

    if-gez p1, :cond_1

    goto :goto_0

    .line 91
    :cond_1
    invoke-static {v1, p2, v1}, Lc/t/m/g/m6;->a(III)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    .line 92
    invoke-static {v1, p2, p1}, Lc/t/m/g/m6;->a(III)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 70
    iput-wide v0, p0, Lc/t/m/g/u6;->c:J

    .line 71
    iput-wide v0, p0, Lc/t/m/g/u6;->d:J

    .line 72
    iput-wide v0, p0, Lc/t/m/g/u6;->e:J

    .line 73
    iput-wide v0, p0, Lc/t/m/g/u6;->f:J

    return-void
.end method

.method public a(Landroid/os/Handler;Z)V
    .locals 1

    .line 54
    iget-boolean v0, p0, Lc/t/m/g/u6;->g:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Lc/t/m/g/u6;->g:Z

    .line 58
    iput-object p1, p0, Lc/t/m/g/u6;->i:Landroid/os/Handler;

    .line 59
    iput-boolean p2, p0, Lc/t/m/g/u6;->h:Z

    .line 60
    iget-object p1, p0, Lc/t/m/g/u6;->b:Lc/t/m/g/v5;

    invoke-virtual {p1}, Lc/t/m/g/v5;->i()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p2, Lc/t/m/g/u6$a;

    invoke-direct {p2, p0}, Lc/t/m/g/u6$a;-><init>(Lc/t/m/g/u6;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 68
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lc/t/m/g/u6;->f:J

    .line 69
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "TxRequestSender"

    const-string p2, "start up"

    invoke-static {p1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final a(Lc/t/m/g/u6$b;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    iget-wide v0, p0, Lc/t/m/g/u6;->c:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lc/t/m/g/u6;->c:J

    .line 75
    iget-wide v0, p0, Lc/t/m/g/u6;->d:J

    invoke-static {p1}, Lc/t/m/g/u6$b;->a(Lc/t/m/g/u6$b;)[B

    move-result-object p1

    array-length p1, p1

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lc/t/m/g/u6;->d:J

    const-string p1, "UTF-8"

    .line 76
    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/n8;->a([B)[B

    move-result-object p1

    .line 77
    iget-wide v0, p0, Lc/t/m/g/u6;->e:J

    if-eqz p1, :cond_0

    array-length p1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    int-to-long p1, p1

    add-long/2addr v0, p1

    iput-wide v0, p0, Lc/t/m/g/u6;->e:J

    return-void
.end method

.method public a(Ljava/lang/String;Lc/t/m/g/g7;I)V
    .locals 9

    .line 2
    const-string v1, "TxRequestSender"

    .line 0
    const-string v0, "rsa postLocationRequest url = "

    const-string v2, "postLocationRequest url = "

    .line 2
    :try_start_0
    sget-boolean v3, Lc/t/m/g/m6;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "GBK"

    if-eqz v3, :cond_2

    .line 3
    :try_start_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "currnt reqeust is iot"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/n8;->a([B)[B

    move-result-object v5

    .line 5
    invoke-virtual {p0, v5, p3}, Lc/t/m/g/u6;->a([BI)Ljava/lang/String;

    move-result-object v6

    .line 6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p3

    if-eqz p3, :cond_1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_1
    new-instance v3, Lc/t/m/g/u6$b;

    const/4 v4, 0x1

    const/4 v8, 0x1

    move-object v7, p2

    invoke-direct/range {v3 .. v8}, Lc/t/m/g/u6$b;-><init>(I[BLjava/lang/String;Ljava/lang/Object;Z)V

    .line 10
    iput-object p1, v3, Lc/t/m/g/u6$b;->g:Ljava/lang/String;

    .line 12
    invoke-virtual {p0, v3}, Lc/t/m/g/u6;->a(Lc/t/m/g/u6$b;)Z

    return-void

    :cond_2
    move-object v6, p2

    .line 14
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "currnt reqeust is not iot"

    invoke-static {v1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_3
    invoke-static {}, Lc/t/m/g/v5;->c()Lc/t/m/g/v5;

    move-result-object p2

    invoke-virtual {p2}, Lc/t/m/g/v5;->g()Lc/t/m/g/h3;

    move-result-object p2

    .line 16
    invoke-static {}, Lc/t/m/g/v5;->c()Lc/t/m/g/v5;

    move-result-object v2

    invoke-virtual {v2}, Lc/t/m/g/v5;->d()[B

    move-result-object v2

    .line 19
    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {v3}, Lc/t/m/g/n8;->a([B)[B

    move-result-object v3

    const/4 v4, 0x0

    .line 23
    invoke-interface {p2, v3, v2, v4}, Lc/t/m/g/h3;->a([B[BZ)[B

    move-result-object v4

    .line 26
    invoke-static {p3}, Lc/t/m/g/m6;->a(I)Ljava/lang/String;

    move-result-object v5

    .line 28
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    :cond_4
    new-instance v2, Lc/t/m/g/u6$b;

    const/4 v3, 0x1

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lc/t/m/g/u6$b;-><init>(I[BLjava/lang/String;Ljava/lang/Object;Z)V

    .line 32
    iput-object p1, v2, Lc/t/m/g/u6$b;->g:Ljava/lang/String;

    .line 34
    invoke-virtual {p0, v2}, Lc/t/m/g/u6;->a(Lc/t/m/g/u6$b;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 37
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, ""

    invoke-static {v1, p2, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    return-void
.end method

.method public final a(Ljava/lang/String;Lc/t/m/g/u6$b;Landroid/os/Message;)V
    .locals 2

    .line 78
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxRequestSender"

    const-string v1, "handleResponse"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    :cond_0
    invoke-static {p2}, Lc/t/m/g/u6$b;->b(Lc/t/m/g/u6$b;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_1

    .line 81
    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    iput-object p1, p3, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 p1, 0x1387

    .line 82
    iput p1, p3, Landroid/os/Message;->what:I

    .line 83
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    :cond_1
    return-void
.end method

.method public final a(Lc/t/m/g/u6$b;)Z
    .locals 3

    .line 38
    invoke-static {p1}, Lc/t/m/g/u6$b;->a(Lc/t/m/g/u6$b;)[B

    move-result-object v0

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_2

    .line 44
    :cond_1
    iget-object v1, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 45
    iget-object v1, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 48
    invoke-static {p1}, Lc/t/m/g/u6$b;->b(Lc/t/m/g/u6$b;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    const-string p1, "List"

    goto :goto_1

    .line 50
    :cond_2
    invoke-static {p1}, Lc/t/m/g/u6$b;->b(Lc/t/m/g/u6$b;)I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    const-string p1, "Wifis"

    goto :goto_1

    :cond_3
    const-string p1, "Location"

    .line 53
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "post"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Request: failed to add request,because the queue has full,so we delete the first"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "TxRequestSender"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return v0
.end method

.method public final b()V
    .locals 15

    const-string v0, "TxRequestSender"

    .line 2
    iget-object v1, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v2, 0x0

    move-object v3, v2

    .line 4
    :goto_0
    iget-boolean v4, p0, Lc/t/m/g/u6;->g:Z

    if-eqz v4, :cond_7

    const-wide/16 v4, 0x0

    .line 7
    :try_start_0
    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/t/m/g/u6$b;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 8
    :try_start_1
    sget-object v3, Lc/t/m/g/u6$b;->i:Lc/t/m/g/u6$b;

    if-ne v3, v6, :cond_0

    .line 9
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v3, "run: state=[shutdown]"

    invoke-static {v0, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 13
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    :try_start_2
    iget-object v3, p0, Lc/t/m/g/u6;->b:Lc/t/m/g/v5;

    invoke-static {v6}, Lc/t/m/g/u6$b;->c(Lc/t/m/g/u6$b;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v6}, Lc/t/m/g/u6$b;->a(Lc/t/m/g/u6$b;)[B

    move-result-object v10

    invoke-static {v6}, Lc/t/m/g/u6$b;->d(Lc/t/m/g/u6$b;)Z

    move-result v11

    const/4 v12, 0x1

    invoke-virtual {v3, v9, v10, v12, v11}, Lc/t/m/g/v5;->a(Ljava/lang/String;[BZZ)Landroid/os/Bundle;

    move-result-object v3

    const-string v9, "result"

    .line 16
    invoke-virtual {v3, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sub-long/2addr v10, v7

    if-nez v9, :cond_1

    const-string v9, ""

    .line 23
    :cond_1
    :try_start_3
    invoke-virtual {p0, v6, v9}, Lc/t/m/g/u6;->a(Lc/t/m/g/u6$b;Ljava/lang/String;)V

    .line 24
    iget-object v13, p0, Lc/t/m/g/u6;->i:Landroid/os/Handler;

    .line 25
    iput-wide v7, v6, Lc/t/m/g/u6$b;->h:J

    .line 27
    iget-boolean v14, p0, Lc/t/m/g/u6;->h:Z

    if-nez v14, :cond_2

    iget-boolean v14, p0, Lc/t/m/g/u6;->g:Z

    if-eqz v14, :cond_2

    if-eqz v13, :cond_2

    invoke-virtual {v13}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v14

    invoke-virtual {v14}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Thread;->isAlive()Z

    move-result v14

    if-eqz v14, :cond_2

    .line 28
    invoke-virtual {v13}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v13

    long-to-int v14, v10

    .line 29
    iput v14, v13, Landroid/os/Message;->arg1:I

    .line 30
    invoke-virtual {p0, v9, v6, v13}, Lc/t/m/g/u6;->a(Ljava/lang/String;Lc/t/m/g/u6$b;Landroid/os/Message;)V

    .line 33
    :cond_2
    invoke-static {v6}, Lc/t/m/g/u6$b;->b(Lc/t/m/g/u6$b;)I

    move-result v9

    if-ne v9, v12, :cond_6

    .line 34
    iget-object v9, p0, Lc/t/m/g/u6;->b:Lc/t/m/g/v5;

    invoke-virtual {v9}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v9

    invoke-virtual {v9}, Lc/t/m/g/w5;->h()J

    move-result-wide v12

    cmp-long v9, v12, v4

    if-nez v9, :cond_6

    .line 35
    iget-object v9, p0, Lc/t/m/g/u6;->b:Lc/t/m/g/v5;

    invoke-virtual {v9}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v9

    invoke-virtual {v9, v10, v11}, Lc/t/m/g/w5;->a(J)V

    .line 36
    iget-object v9, p0, Lc/t/m/g/u6;->b:Lc/t/m/g/v5;

    invoke-virtual {v9}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v9

    const-string v10, "req_key"

    invoke-virtual {v3, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Lc/t/m/g/w5;->c(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_6

    :catch_0
    move-exception v3

    goto :goto_3

    :catchall_0
    move-exception v3

    goto :goto_1

    :catch_1
    move-exception v3

    goto :goto_2

    :catch_2
    move-exception v3

    goto/16 :goto_5

    :catchall_1
    move-exception v4

    move-object v6, v3

    move-object v3, v4

    .line 54
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v4, "run: other exception."

    invoke-static {v0, v4, v3}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    :catch_3
    move-exception v6

    move-object v7, v6

    move-object v6, v3

    move-object v3, v7

    :goto_2
    move-wide v7, v4

    .line 55
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v7

    .line 56
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v7

    if-eqz v7, :cond_3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "cost:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ",run: io error"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7, v3}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 57
    :cond_3
    invoke-virtual {p0, v6}, Lc/t/m/g/u6;->b(Lc/t/m/g/u6$b;)V

    .line 58
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "Send timeout"

    invoke-static {v0, v3}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    :cond_4
    iget-object v3, p0, Lc/t/m/g/u6;->i:Landroid/os/Handler;

    if-nez v3, :cond_5

    move-object v7, v2

    goto :goto_4

    .line 60
    :cond_5
    invoke-virtual {v3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v7

    :goto_4
    if-eqz v7, :cond_6

    .line 61
    invoke-virtual {v7}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->isAlive()Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v7, 0x1386

    .line 62
    invoke-virtual {v3, v7, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_6

    :catch_4
    move-exception v4

    move-object v6, v3

    move-object v3, v4

    .line 63
    :goto_5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v4, "run: thread is interrupted"

    invoke-static {v0, v4, v3}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    :goto_6
    move-object v3, v6

    goto/16 :goto_0

    :cond_7
    :goto_7
    return-void
.end method

.method public final b(Lc/t/m/g/u6$b;)V
    .locals 3

    .line 64
    invoke-static {p1}, Lc/t/m/g/u6$b;->f(Lc/t/m/g/u6$b;)I

    .line 67
    iget-object v0, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/u6$b;

    .line 68
    invoke-static {v1}, Lc/t/m/g/u6$b;->b(Lc/t/m/g/u6$b;)I

    move-result v1

    invoke-static {p1}, Lc/t/m/g/u6$b;->b(Lc/t/m/g/u6$b;)I

    move-result v2

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 74
    :goto_0
    invoke-static {p1}, Lc/t/m/g/u6$b;->e(Lc/t/m/g/u6$b;)I

    move-result v1

    if-lez v1, :cond_3

    if-nez v0, :cond_3

    .line 75
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "retryIfNeed: times="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lc/t/m/g/u6$b;->e(Lc/t/m/g/u6$b;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TxRequestSender"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    :cond_2
    iget-object v0, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method

.method public c()V
    .locals 8

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/u6;->g:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lc/t/m/g/u6;->g:Z

    .line 5
    iget-object v1, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 6
    iget-object v1, p0, Lc/t/m/g/u6;->a:Ljava/util/concurrent/LinkedBlockingQueue;

    sget-object v2, Lc/t/m/g/u6$b;->i:Lc/t/m/g/u6$b;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 8
    iput-object v1, p0, Lc/t/m/g/u6;->i:Landroid/os/Handler;

    .line 10
    iget-wide v1, p0, Lc/t/m/g/u6;->f:J

    const-wide/16 v3, 0x0

    const-string v5, "TxRequestSender"

    cmp-long v6, v1, v3

    if-eqz v6, :cond_1

    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lc/t/m/g/u6;->f:J

    sub-long/2addr v1, v3

    .line 12
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-wide/16 v6, 0x3e8

    div-long/2addr v1, v6

    .line 14
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-wide v6, p0, Lc/t/m/g/u6;->d:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-wide v6, p0, Lc/t/m/g/u6;->e:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget-wide v6, p0, Lc/t/m/g/u6;->c:J

    .line 15
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v1, v7, v0

    const/4 v0, 0x1

    aput-object v2, v7, v0

    const/4 v0, 0x2

    aput-object v4, v7, v0

    const/4 v0, 0x3

    aput-object v6, v7, v0

    const-string v0, "shutdown: duration=%ds, sent=%dB, recv=%dB, reqCount=%d"

    .line 16
    invoke-static {v3, v0, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 20
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v5, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/u6;->a()V

    .line 23
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "shut down"

    invoke-static {v5, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
