.class public Lc/t/m/g/p8;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static a:Z = false

.field public static b:J = 0x0L

.field public static c:Z = false

.field public static volatile d:Z = false

.field public static e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field public static f:J

.field public static final g:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/p8$a;

    invoke-direct {v0}, Lc/t/m/g/p8$a;-><init>()V

    sput-object v0, Lc/t/m/g/p8;->g:Ljava/util/Comparator;

    return-void
.end method

.method public static a(Landroid/net/wifi/WifiManager;)I
    .locals 1

    const/4 v0, 0x4

    if-eqz p0, :cond_0

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_0
    return v0
.end method

.method public static a(Lc/t/m/g/v5;)Ljava/lang/String;
    .locals 7

    const-string v0, ""

    const-string v1, "{\"mac\":\""

    .line 37
    iget-object p0, p0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    const-string v2, "{}"

    if-nez p0, :cond_0

    return-object v2

    :cond_0
    :try_start_0
    const-string v3, "wifi"

    .line 43
    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiManager;

    const-string v4, "connectivity"

    .line 45
    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-eqz v3, :cond_5

    if-nez p0, :cond_1

    goto :goto_1

    .line 49
    :cond_1
    invoke-static {}, Lc/t/m/g/j5;->a()Lc/t/m/g/g2;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 52
    invoke-virtual {p0}, Lc/t/m/g/g2;->a()Ljava/lang/String;

    move-result-object v3

    .line 53
    invoke-static {v3}, Lc/t/m/g/j5;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 54
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Wifis"

    invoke-static {p0, v3}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-object v2

    .line 57
    :cond_3
    invoke-virtual {p0}, Lc/t/m/g/g2;->b()I

    move-result v4

    .line 62
    invoke-virtual {p0}, Lc/t/m/g/g2;->d()Landroid/net/wifi/WifiInfo;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {p0}, Lc/t/m/g/g2;->d()Landroid/net/wifi/WifiInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v5

    goto :goto_0

    :cond_4
    const/4 v5, -0x1

    .line 63
    :goto_0
    invoke-virtual {p0}, Lc/t/m/g/g2;->c()Ljava/lang/String;

    move-result-object p0

    const-string v6, "\""

    invoke-virtual {p0, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v6, "|"

    invoke-virtual {p0, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v6, ":"

    .line 64
    invoke-virtual {v3, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 65
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"rssi\":"

    .line 69
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",\"ssid\":\""

    .line 71
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\",\"freq\":"

    .line 73
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 75
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_5
    :goto_1
    return-object v2
.end method

.method public static declared-synchronized a(Landroid/net/wifi/WifiManager;Z)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/WifiManager;",
            "Z)",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation

    const-string v0, "getScanResults systemapi wifi size:"

    const-string v1, "getScanResultsQuietly, cached wifi size: "

    const-string v2, "getScanResultsQuietly, cached wifi time: "

    const-string v3, "getScanResultsQuietly, due to isWifichanged: "

    const-class v4, Lc/t/m/g/p8;

    monitor-enter v4

    .line 2
    :try_start_0
    sget-boolean v5, Lc/t/m/g/m6;->c:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    const/4 p1, 0x1

    .line 6
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5

    if-eqz v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", isImproveNetLoc: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Lc/t/m/g/m6;->c:Z

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "wifis"

    invoke-static {v5, v3}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v3, 0x0

    if-nez p1, :cond_5

    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lc/t/m/g/p8;->f:J

    sub-long/2addr v7, v9

    .line 10
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "wifis"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-wide/16 v9, 0x4e20

    cmp-long p1, v7, v9

    if-gez p1, :cond_3

    .line 13
    sget-object p1, Lc/t/m/g/p8;->e:Ljava/util/List;

    goto :goto_0

    :cond_3
    move-object p1, v3

    :goto_0
    if-eqz p1, :cond_6

    .line 16
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "wifis"

    invoke-static {v0, p0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    monitor-exit v4

    return-object p1

    :cond_5
    move-object p1, v3

    .line 20
    :cond_6
    :try_start_1
    sput-object v3, Lc/t/m/g/p8;->e:Ljava/util/List;

    const-wide/16 v1, 0x0

    .line 21
    sput-wide v1, Lc/t/m/g/p8;->f:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_8

    .line 24
    :try_start_2
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object p1

    .line 25
    sput-object p1, Lc/t/m/g/p8;->e:Ljava/util/List;

    .line 26
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lc/t/m/g/p8;->f:J

    .line 27
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_7

    :try_start_3
    const-string p0, "wifis"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    const/4 p0, 0x0

    .line 28
    sput-boolean p0, Lc/t/m/g/p8;->a:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 31
    :catch_0
    :try_start_5
    sput-boolean v6, Lc/t/m/g/p8;->a:Z

    .line 32
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p0

    if-eqz p0, :cond_8

    const-string p0, "WIFI"

    const-string v0, "denied"

    invoke-static {p0, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_1
    if-nez p1, :cond_9

    .line 36
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_9
    monitor-exit v4

    return-object p1

    :catchall_0
    move-exception p0

    :try_start_6
    monitor-exit v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p0
.end method

.method public static declared-synchronized b(Landroid/net/wifi/WifiManager;)Z
    .locals 9

    const-string v0, "startScan systemapi "

    const-string v1, "wifi scan,"

    const-string v2, "is Single request: "

    const-class v3, Lc/t/m/g/p8;

    monitor-enter v3

    const/4 v4, 0x0

    if-eqz p0, :cond_5

    .line 3
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_0

    :try_start_1
    const-string v5, "wifis"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v2, Lc/t/m/g/p8;->d:Z

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lc/t/m/g/p8;->b:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0xbb8

    cmp-long v2, v5, v7

    if-lez v2, :cond_3

    .line 6
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->startScan()Z

    move-result v4

    .line 7
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 8
    :cond_1
    sput-boolean v4, Lc/t/m/g/p8;->c:Z

    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lc/t/m/g/p8;->b:J

    .line 10
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_5

    :try_start_3
    const-string p0, "wifis"

    if-eqz v4, :cond_2

    const-string v1, "success"

    goto :goto_0

    :cond_2
    const-string v1, "failed"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 12
    :cond_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "wifis"

    const-string v0, "force scan reject"

    invoke-static {p0, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    :cond_4
    sget-boolean v4, Lc/t/m/g/p8;->c:Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    const/4 p0, 0x1

    .line 16
    :try_start_5
    sput-boolean p0, Lc/t/m/g/p8;->a:Z

    goto :goto_2

    :goto_1
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0

    :cond_5
    :goto_2
    monitor-exit v3

    return v4
.end method

.method public static b(Lc/t/m/g/v5;)Z
    .locals 1

    const/4 v0, 0x0

    .line 1
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/v5;->j()Landroid/net/wifi/WifiManager;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_0
    return v0
.end method

.method public static c(Lc/t/m/g/v5;)Z
    .locals 7

    const-string v0, "wifis"

    const-string v1, "isScanAlwaysAvailable = "

    const-string v2, "isWifiEnabled = "

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/v5;->j()Landroid/net/wifi/WifiManager;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_5

    .line 5
    :try_start_0
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v5, v6, :cond_1

    iget-object p0, p0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v5, "location_mode"

    invoke-static {p0, v5}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_1

    .line 6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "wifi not scannable due to location mode off"

    invoke-static {v0, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return v4

    .line 9
    :cond_1
    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v4

    .line 10
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-nez v4, :cond_3

    .line 13
    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->isScanAlwaysAvailable()Z

    move-result v4

    .line 14
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return v4

    :catchall_0
    move-exception p0

    .line 19
    instance-of v1, p0, Ljava/lang/SecurityException;

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    .line 20
    sput-boolean v1, Lc/t/m/g/p8;->a:Z

    .line 22
    :cond_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, ""

    invoke-static {v0, v1, p0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    return v4
.end method
