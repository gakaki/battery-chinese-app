.class public Lc/t/m/g/j5;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static volatile a:Lc/t/m/g/g2;

.field public static b:J


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a()Lc/t/m/g/g2;
    .locals 2

    .line 1
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lc/t/m/g/j5;->a(Landroid/content/Context;Z)Lc/t/m/g/g2;

    move-result-object v0

    return-object v0
.end method

.method public static a(Landroid/content/Context;Z)Lc/t/m/g/g2;
    .locals 7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "WifiUtil"

    const/4 v1, 0x0

    .line 3
    :try_start_0
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "wifi"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    if-nez p0, :cond_0

    move-object p0, v1

    goto :goto_0

    :cond_0
    const-string v3, "connectivity"

    .line 4
    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    :goto_0
    if-eqz v2, :cond_7

    if-nez p0, :cond_1

    goto/16 :goto_3

    .line 9
    :cond_1
    invoke-static {}, Lc/t/m/g/y4;->e()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-static {}, Lc/t/m/g/y4;->d()Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_2

    .line 14
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lc/t/m/g/j5;->b:J

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    long-to-double v3, v3

    const-wide v5, 0x40c3880000000000L    # 10000.0

    cmpl-double p0, v3, v5

    if-gtz p0, :cond_4

    if-eqz p1, :cond_3

    const-wide p0, 0x407f400000000000L    # 500.0

    cmpl-double v5, v3, p0

    if-lez v5, :cond_3

    goto :goto_1

    .line 34
    :cond_3
    sget-object p0, Lc/t/m/g/j5;->a:Lc/t/m/g/g2;

    return-object p0

    .line 35
    :cond_4
    :goto_1
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    .line 37
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    const-string v2, "get connected Bssid"

    .line 38
    invoke-static {v0, v2}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lc/t/m/g/j5;->b:J

    .line 40
    invoke-static {p1}, Lc/t/m/g/j5;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 41
    sput-object v1, Lc/t/m/g/j5;->a:Lc/t/m/g/g2;

    return-object v1

    .line 44
    :cond_5
    new-instance v2, Lc/t/m/g/g2;

    invoke-direct {v2}, Lc/t/m/g/g2;-><init>()V

    .line 45
    invoke-virtual {v2, p1}, Lc/t/m/g/g2;->a(Ljava/lang/String;)V

    .line 46
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    invoke-virtual {v2, p1}, Lc/t/m/g/g2;->a(I)V

    .line 47
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lc/t/m/g/g2;->b(Ljava/lang/String;)V

    .line 48
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lc/t/m/g/g2;->a(J)V

    .line 49
    invoke-virtual {v2, p0}, Lc/t/m/g/g2;->a(Landroid/net/wifi/WifiInfo;)V

    .line 50
    sput-object v2, Lc/t/m/g/j5;->a:Lc/t/m/g/g2;

    return-object v2

    .line 51
    :cond_6
    :goto_2
    sput-object v1, Lc/t/m/g/j5;->a:Lc/t/m/g/g2;

    return-object v1

    .line 52
    :cond_7
    :goto_3
    sput-object v1, Lc/t/m/g/j5;->a:Lc/t/m/g/g2;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p0

    .line 82
    invoke-static {v0, v0, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method public static a(Z)Lc/t/m/g/g2;
    .locals 1

    .line 2
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0}, Lc/t/m/g/j5;->a(Landroid/content/Context;Z)Lc/t/m/g/g2;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;)Z
    .locals 6

    .line 83
    invoke-static {p0}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 85
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_2

    .line 86
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x30

    if-ne v4, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/16 p0, 0xa

    if-lt v3, p0, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public static b()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    sput-object v0, Lc/t/m/g/j5;->a:Lc/t/m/g/g2;

    return-void
.end method
