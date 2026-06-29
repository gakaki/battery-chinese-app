.class public Lc/t/m/g/v5;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static p:Landroid/os/HandlerThread;

.field public static volatile q:Lc/t/m/g/v5;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lc/t/m/g/w5;

.field public final c:Ljava/util/concurrent/ExecutorService;

.field public final d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lc/t/m/g/x5;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Landroid/content/pm/PackageManager;

.field public final f:Landroid/telephony/TelephonyManager;

.field public final g:Landroid/net/wifi/WifiManager;

.field public final h:Landroid/location/LocationManager;

.field public final i:Lc/t/m/g/n7;

.field public j:Ljava/util/concurrent/CountDownLatch;

.field public k:Ljava/lang/String;

.field public l:Lc/t/m/g/y7;

.field public m:Lc/t/m/g/h3;

.field public n:Lc/t/m/g/h3;

.field public o:[B


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 12

    const-string v0, "AppContext"

    const-string v1, "key = "

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    .line 3
    new-instance v2, Lc/t/m/g/v5$a;

    invoke-direct {v2, p0}, Lc/t/m/g/v5$a;-><init>(Lc/t/m/g/v5;)V

    invoke-static {v2}, Lc/t/m/g/x2;->a(Lc/t/m/g/y2;)V

    const/16 v2, 0x10

    .line 9
    invoke-static {v2}, Lc/t/m/g/i4;->a(I)[B

    move-result-object v2

    iput-object v2, p0, Lc/t/m/g/v5;->o:[B

    .line 10
    invoke-static {}, Lc/t/m/g/p2;->a()Lc/t/m/g/p2;

    move-result-object v2

    sget-object v3, Lc/t/m/g/g3$a;->a:Lc/t/m/g/g3$a;

    invoke-virtual {v2, v3}, Lc/t/m/g/p2;->a(Lc/t/m/g/g3$a;)Lc/t/m/g/h3;

    move-result-object v2

    iput-object v2, p0, Lc/t/m/g/v5;->m:Lc/t/m/g/h3;

    .line 11
    invoke-static {}, Lc/t/m/g/p2;->a()Lc/t/m/g/p2;

    move-result-object v2

    sget-object v3, Lc/t/m/g/g3$a;->c:Lc/t/m/g/g3$a;

    invoke-virtual {v2, v3}, Lc/t/m/g/p2;->a(Lc/t/m/g/g3$a;)Lc/t/m/g/h3;

    move-result-object v2

    iput-object v2, p0, Lc/t/m/g/v5;->n:Lc/t/m/g/h3;

    .line 12
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iput-object v2, p0, Lc/t/m/g/v5;->e:Landroid/content/pm/PackageManager;

    const-string v2, "phone"

    .line 13
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    iput-object v2, p0, Lc/t/m/g/v5;->f:Landroid/telephony/TelephonyManager;

    const-string v2, "wifi"

    .line 14
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    iput-object v2, p0, Lc/t/m/g/v5;->g:Landroid/net/wifi/WifiManager;

    const-string v2, "location"

    .line 15
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/LocationManager;

    iput-object v2, p0, Lc/t/m/g/v5;->h:Landroid/location/LocationManager;

    .line 16
    new-instance v2, Lc/t/m/g/z7;

    invoke-direct {v2, p1}, Lc/t/m/g/z7;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lc/t/m/g/v5;->l:Lc/t/m/g/y7;

    .line 19
    new-instance v2, Lc/t/m/g/s6;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lc/t/m/g/n8;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Lc/t/m/g/s6;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v2, p0, Lc/t/m/g/v5;->i:Lc/t/m/g/n7;

    .line 21
    new-instance v11, Lc/t/m/g/v5$b;

    invoke-direct {v11, p0}, Lc/t/m/g/v5$b;-><init>(Lc/t/m/g/v5;)V

    .line 27
    new-instance v4, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v10, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v10}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v6, 0x5

    const-wide/32 v7, 0xea60

    const/4 v5, 0x1

    invoke-direct/range {v4 .. v11}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    const/4 v2, 0x1

    .line 30
    invoke-virtual {v4, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 31
    iput-object v4, p0, Lc/t/m/g/v5;->c:Ljava/util/concurrent/ExecutorService;

    .line 32
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "GeoLocationService"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v2, Lc/t/m/g/v5;->p:Landroid/os/HandlerThread;

    .line 33
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 34
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lc/t/m/g/v5;->d:Ljava/util/HashMap;

    .line 39
    new-instance v3, Lc/t/m/g/y5;

    const-string v4, "cell"

    invoke-direct {v3, v4}, Lc/t/m/g/y5;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    new-instance v2, Lc/t/m/g/w5;

    invoke-direct {v2}, Lc/t/m/g/w5;-><init>()V

    iput-object v2, p0, Lc/t/m/g/v5;->b:Lc/t/m/g/w5;

    .line 47
    :try_start_0
    invoke-static {p1}, Lc/t/m/g/v5;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 48
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    :cond_0
    invoke-virtual {v2, v3}, Lc/t/m/g/w5;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 51
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "transactionTooLarge"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/k8;->a(Landroid/content/Context;)V

    .line 68
    invoke-virtual {p0}, Lc/t/m/g/v5;->p()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lc/t/m/g/v5;
    .locals 2

    .line 2
    sget-object v0, Lc/t/m/g/v5;->q:Lc/t/m/g/v5;

    if-nez v0, :cond_1

    .line 3
    const-class v0, Lc/t/m/g/v5;

    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lc/t/m/g/v5;->q:Lc/t/m/g/v5;

    if-nez v1, :cond_0

    .line 5
    new-instance v1, Lc/t/m/g/v5;

    invoke-direct {v1, p0}, Lc/t/m/g/v5;-><init>(Landroid/content/Context;)V

    sput-object v1, Lc/t/m/g/v5;->q:Lc/t/m/g/v5;

    .line 7
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 9
    :cond_1
    :goto_0
    sget-object p0, Lc/t/m/g/v5;->q:Lc/t/m/g/v5;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/v5;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/v5;->j:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-string v0, "TencentMapSDK"

    const-string v1, "TencentGeoLocationSDK"

    const-string v2, ""

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v4, 0x80

    invoke-virtual {v3, p0, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 6
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_1

    .line 8
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 9
    :cond_0
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 10
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    return-object v2
.end method

.method public static c()Lc/t/m/g/v5;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/v5;->q:Lc/t/m/g/v5;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;[BZZ)Landroid/os/Bundle;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 17
    iget-object v2, p0, Lc/t/m/g/v5;->i:Lc/t/m/g/n7;

    invoke-interface {v2, p1, p2}, Lc/t/m/g/n7;->a(Ljava/lang/String;[B)Landroid/os/Bundle;

    move-result-object p1

    .line 19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 20
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "HalleyTimeCost: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", reqKey: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "req_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lc/t/m/g/f8;->a(Ljava/lang/String;)V

    const-string p2, "AppContext"

    const-string v0, "data_bytes"

    if-eqz p4, :cond_2

    .line 23
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p4

    if-eqz p4, :cond_0

    const-string p4, "currnt reqeust is iot"

    invoke-static {p2, p4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p3, :cond_1

    .line 25
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p3

    invoke-static {p3}, Lc/t/m/g/n8;->b([B)[B

    move-result-object p3

    goto :goto_0

    .line 27
    :cond_1
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p3

    goto :goto_0

    .line 30
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p4

    if-eqz p4, :cond_3

    const-string p4, "currnt reqeust is not iot"

    invoke-static {p2, p4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_3
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p4

    .line 32
    invoke-static {}, Lc/t/m/g/v5;->c()Lc/t/m/g/v5;

    move-result-object v1

    invoke-virtual {v1}, Lc/t/m/g/v5;->d()[B

    move-result-object v1

    .line 34
    invoke-static {p4, v1, v1}, Lc/t/m/g/e4;->a([B[B[B)[B

    move-result-object p4

    if-eqz p3, :cond_4

    .line 36
    invoke-static {p4}, Lc/t/m/g/n8;->b([B)[B

    move-result-object p3

    goto :goto_0

    :cond_4
    move-object p3, p4

    :goto_0
    const-string p4, "data_charset"

    if-eqz p3, :cond_5

    .line 44
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p1, p4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, p3, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_1

    .line 46
    :cond_5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p3

    if-eqz p3, :cond_6

    const-string p3, "postSync: inflate failed"

    invoke-static {p2, p3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const-string p2, "{}"

    .line 48
    :goto_1
    invoke-virtual {p1, p4}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    const-string p3, "result"

    .line 50
    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public a()Lc/t/m/g/w5;
    .locals 1

    .line 10
    iget-object v0, p0, Lc/t/m/g/v5;->b:Lc/t/m/g/w5;

    return-object v0
.end method

.method public a(Ljava/lang/String;)Lc/t/m/g/x5;
    .locals 1

    .line 11
    iget-object v0, p0, Lc/t/m/g/v5;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc/t/m/g/x5;

    return-object p1
.end method

.method public b()Lc/t/m/g/h3;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->m:Lc/t/m/g/h3;

    return-object v0
.end method

.method public b(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2
    iget-object v0, p0, Lc/t/m/g/v5;->i:Lc/t/m/g/n7;

    invoke-interface {v0, p1}, Lc/t/m/g/n7;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public d()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->o:[B

    return-object v0
.end method

.method public e()Landroid/location/LocationManager;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->h:Landroid/location/LocationManager;

    return-object v0
.end method

.method public f()Lc/t/m/g/y7;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->l:Lc/t/m/g/y7;

    return-object v0
.end method

.method public g()Lc/t/m/g/h3;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->n:Lc/t/m/g/h3;

    return-object v0
.end method

.method public h()Landroid/telephony/TelephonyManager;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->f:Landroid/telephony/TelephonyManager;

    return-object v0
.end method

.method public i()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->c:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public j()Landroid/net/wifi/WifiManager;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->g:Landroid/net/wifi/WifiManager;

    return-object v0
.end method

.method public k()Landroid/os/HandlerThread;
    .locals 3

    .line 1
    const-class v0, Lc/t/m/g/v5;

    monitor-enter v0

    .line 2
    :try_start_0
    sget-object v1, Lc/t/m/g/v5;->p:Landroid/os/HandlerThread;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v1, Lc/t/m/g/v5;->p:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_1

    .line 3
    :cond_0
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "GeoLocationService"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v1, Lc/t/m/g/v5;->p:Landroid/os/HandlerThread;

    .line 4
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 6
    :cond_1
    sget-object v1, Lc/t/m/g/v5;->p:Landroid/os/HandlerThread;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 7
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public l()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->h:Landroid/location/LocationManager;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public m()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->f:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public n()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v5;->g:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final o()V
    .locals 7

    const-string v0, "AppContext"

    const-string v1, ""

    const-string v2, "mDeviceId: "

    .line 1
    iget-object v3, p0, Lc/t/m/g/v5;->b:Lc/t/m/g/w5;

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/v5;->r()Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 3
    iget v5, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v3, v5}, Lc/t/m/g/w5;->b(I)V

    .line 4
    iget-object v4, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lc/t/m/g/w5;->l(Ljava/lang/String;)V

    .line 5
    iget-object v4, p0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget-object v5, p0, Lc/t/m/g/v5;->e:Landroid/content/pm/PackageManager;

    invoke-virtual {v4, v5}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 6
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    const-string v4, "unknown"

    .line 7
    :goto_0
    invoke-virtual {v3, v4}, Lc/t/m/g/w5;->a(Ljava/lang/String;)V

    .line 10
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 12
    invoke-static {}, Lc/t/m/g/g5;->i()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lc/t/m/g/j8;->a:Ljava/util/regex/Pattern;

    invoke-static {v5, v6}, Lc/t/m/g/j8;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lc/t/m/g/v5;->k:Ljava/lang/String;

    .line 13
    invoke-static {}, Lc/t/m/g/g5;->j()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lc/t/m/g/j8;->b:Ljava/util/regex/Pattern;

    invoke-static {v5, v6}, Lc/t/m/g/j8;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v5

    .line 14
    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result v6

    invoke-virtual {v3, v6}, Lc/t/m/g/w5;->a(I)V

    .line 15
    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v6

    .line 16
    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v4

    if-nez v6, :cond_1

    move-object v6, v1

    .line 17
    :cond_1
    invoke-virtual {v3, v6}, Lc/t/m/g/w5;->g(Ljava/lang/String;)V

    if-nez v4, :cond_2

    move-object v4, v1

    .line 18
    :cond_2
    invoke-virtual {v3, v4}, Lc/t/m/g/w5;->i(Ljava/lang/String;)V

    .line 19
    iget-object v4, p0, Lc/t/m/g/v5;->k:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lc/t/m/g/w5;->b(Ljava/lang/String;)V

    .line 20
    invoke-virtual {v3, v5}, Lc/t/m/g/w5;->k(Ljava/lang/String;)V

    .line 21
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lc/t/m/g/v5;->k:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; subscriberId: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ";"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    .line 24
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-static {v0, v1, v2}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 27
    :cond_3
    :goto_1
    invoke-static {}, Lc/t/m/g/g5;->l()Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 28
    sget-object v1, Lc/t/m/g/j8;->c:Ljava/util/regex/Pattern;

    invoke-static {v0, v1}, Lc/t/m/g/j8;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v0

    .line 29
    invoke-virtual {v3, v0}, Lc/t/m/g/w5;->f(Ljava/lang/String;)V

    .line 32
    iget-object v0, p0, Lc/t/m/g/v5;->e:Landroid/content/pm/PackageManager;

    const-string v1, "android.hardware.location.gps"

    .line 33
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "android.hardware.wifi"

    .line 34
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    const-string v4, "android.hardware.telephony"

    .line 35
    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    .line 36
    invoke-virtual {v3, v1}, Lc/t/m/g/w5;->b(Z)V

    .line 37
    invoke-virtual {v3, v2}, Lc/t/m/g/w5;->c(Z)V

    .line 38
    invoke-virtual {v3, v0}, Lc/t/m/g/w5;->a(Z)V

    return-void
.end method

.method public p()V
    .locals 2

    .line 1
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/v5;->j:Ljava/util/concurrent/CountDownLatch;

    .line 2
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lc/t/m/g/v5$c;

    invoke-direct {v1, p0}, Lc/t/m/g/v5$c;-><init>(Lc/t/m/g/v5;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 8
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public q()V
    .locals 3

    .line 1
    const-string v0, "AppContext"

    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "doInBg: app status init start"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/v5;->o()V

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "doInBg: app status init done"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "doInBg: app status init error"

    invoke-static {v0, v2, v1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method public final r()Landroid/content/pm/PackageInfo;
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/v5;->e:Landroid/content/pm/PackageManager;

    iget-object v1, p0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 3
    :catch_0
    new-instance v0, Landroid/content/pm/PackageInfo;

    invoke-direct {v0}, Landroid/content/pm/PackageInfo;-><init>()V

    return-object v0
.end method
