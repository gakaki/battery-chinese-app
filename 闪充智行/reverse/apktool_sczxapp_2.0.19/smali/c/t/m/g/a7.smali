.class public final Lc/t/m/g/a7;
.super Landroid/content/BroadcastReceiver;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/a7$b;
    }
.end annotation


# static fields
.field public static n:Z


# instance fields
.field public volatile a:Z

.field public final b:Lc/t/m/g/v5;

.field public final c:Landroid/net/wifi/WifiManager;

.field public d:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public volatile e:Landroid/os/Handler;

.field public volatile f:Landroid/os/Handler;

.field public volatile g:Lc/t/m/g/a7$b;

.field public volatile h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field public volatile i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field public j:Ljava/lang/Runnable;

.field public k:Ljava/lang/String;

.field public l:J

.field public final m:[B


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const-wide/16 v0, 0x7530

    .line 2
    iput-wide v0, p0, Lc/t/m/g/a7;->l:J

    const/4 v0, 0x0

    .line 3
    new-array v0, v0, [B

    iput-object v0, p0, Lc/t/m/g/a7;->m:[B

    .line 6
    iput-object p1, p0, Lc/t/m/g/a7;->b:Lc/t/m/g/v5;

    .line 7
    invoke-virtual {p1}, Lc/t/m/g/v5;->j()Landroid/net/wifi/WifiManager;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/a7;->c:Landroid/net/wifi/WifiManager;

    const-wide/16 v0, 0x0

    .line 8
    sput-wide v0, Lc/t/m/g/m8;->a:J

    .line 9
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lc/t/m/g/a7;->d:Ljava/util/HashSet;

    .line 10
    new-instance p1, Lc/t/m/g/a7$a;

    invoke-direct {p1, p0}, Lc/t/m/g/a7$a;-><init>(Lc/t/m/g/a7;)V

    iput-object p1, p0, Lc/t/m/g/a7;->j:Ljava/lang/Runnable;

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/a7;)Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/a7;->f:Landroid/os/Handler;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/a7;Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lc/t/m/g/a7;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/a7;->k:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/a7;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 4
    iput-object p1, p0, Lc/t/m/g/a7;->k:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/a7;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/a7;->i:Ljava/util/List;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/a7;Landroid/content/Intent;)V
    .locals 0

    .line 3
    invoke-virtual {p0, p1}, Lc/t/m/g/a7;->a(Landroid/content/Intent;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "connectivity"

    .line 63
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    const/4 v1, 0x1

    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    .line 64
    :cond_1
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 66
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_3

    .line 72
    invoke-static {}, Lc/t/m/g/y4;->a()Z

    move-result p0

    if-nez p0, :cond_3

    return v1

    :cond_3
    return v0

    :catchall_0
    move-exception p0

    .line 73
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "TxWifiProvider"

    const-string v2, "get wlan err"

    invoke-static {v1, v2, p0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    return v0
.end method

.method public static synthetic b(Lc/t/m/g/a7;)Lc/t/m/g/v5;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/a7;->b:Lc/t/m/g/v5;

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/a7;Ljava/util/List;)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/a7;->b(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic c(Lc/t/m/g/a7;)Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/a7;->i:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic d(Lc/t/m/g/a7;)[B
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/a7;->m:[B

    return-object p0
.end method

.method public static synthetic e(Lc/t/m/g/a7;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/a7;->c()Z

    move-result p0

    return p0
.end method

.method public static synthetic f(Lc/t/m/g/a7;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/a7;->l:J

    return-wide v0
.end method

.method public static synthetic g(Lc/t/m/g/a7;)Lc/t/m/g/a7$b;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    return-object p0
.end method

.method public static synthetic h(Lc/t/m/g/a7;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/a7;->a()V

    return-void
.end method

.method public static synthetic i(Lc/t/m/g/a7;)Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/a7;->h:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 6

    .line 92
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    const-string v1, "TxWifiProvider#notifyStatus"

    if-eqz v0, :cond_0

    const-string v0, "notifyStatus"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    :cond_0
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/a7;->c:Landroid/net/wifi/WifiManager;

    invoke-static {v0}, Lc/t/m/g/p8;->a(Landroid/net/wifi/WifiManager;)I

    move-result v0

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    const-wide/16 v4, 0x0

    .line 98
    invoke-virtual {p0, v4, v5}, Lc/t/m/g/a7;->a(J)V

    goto :goto_0

    :cond_1
    if-ne v0, v3, :cond_5

    .line 103
    iget-object v0, p0, Lc/t/m/g/a7;->b:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/p8;->c(Lc/t/m/g/v5;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 104
    iget-object v0, p0, Lc/t/m/g/a7;->i:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 105
    iget-object v0, p0, Lc/t/m/g/a7;->i:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 106
    :cond_2
    iget-object v0, p0, Lc/t/m/g/a7;->e:Landroid/os/Handler;

    if-eqz v0, :cond_4

    .line 107
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "wifi\u5f00\u5173\u5173\u95ed\uff0c\u4e14alwaysScan\u5173\u95ed\uff0c\u6e05\u7a7awifi\u5217\u8868\uff0c send msg MSG_ID_CLEAR_WIFI(555)"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    :cond_3
    iget-object v0, p0, Lc/t/m/g/a7;->e:Landroid/os/Handler;

    const/16 v2, 0x22b

    invoke-static {v0, v2}, Lc/t/m/g/n4;->b(Landroid/os/Handler;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_4
    const/4 v3, 0x0

    goto :goto_0

    :cond_5
    const/4 v3, -0x1

    .line 115
    :goto_0
    :try_start_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_6

    iget-object v0, p0, Lc/t/m/g/a7;->b:Lc/t/m/g/v5;

    iget-object v0, v0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "location_mode"

    invoke-static {v0, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_6

    const/4 v3, 0x5

    .line 120
    :catchall_0
    :cond_6
    :try_start_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "notifyStatus wifiProvider"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    :cond_7
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    new-instance v2, Lc/t/m/g/l2;

    const/16 v4, 0x2ee1

    invoke-direct {v2, v4, v3}, Lc/t/m/g/l2;-><init>(II)V

    invoke-virtual {v0, v2}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 123
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "notifyStatus error!"

    invoke-static {v1, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_8
    :goto_1
    return-void
.end method

.method public final a(I)V
    .locals 1

    .line 53
    iget-object v0, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    if-eqz v0, :cond_0

    .line 54
    iget-object v0, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    invoke-static {v0, p1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;I)Z

    :cond_0
    return-void
.end method

.method public final a(ILjava/lang/Object;)V
    .locals 2

    .line 55
    iget-object v0, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 58
    iput p1, v1, Landroid/os/Message;->what:I

    .line 59
    iput-object p2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 60
    invoke-static {v0, v1}, Lc/t/m/g/n4;->a(Landroid/os/Handler;Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public a(J)V
    .locals 2

    .line 61
    iget-object v0, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    const/16 v1, 0x4b4

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method public final a(Landroid/content/Intent;)V
    .locals 7

    const-string v0, ","

    const-string v1, "TxWifiProvider"

    const-string v2, "wr,"

    const-string v3, "onWifiBroadcastReceive, scanList: "

    const-string v4, "begin getScanResult, isAvailableAction="

    const-string v5, "onWifiBroadcastReceive: "

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 32
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 33
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v5, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 34
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "android.net.wifi.SCAN_RESULTS"

    .line 35
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz v5, :cond_2

    const/16 v6, 0x4b1

    .line 37
    invoke-virtual {p0, v6}, Lc/t/m/g/a7;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_2
    if-nez p1, :cond_3

    if-eqz v5, :cond_8

    .line 41
    :cond_3
    :try_start_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ",isStatusAction="

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    :cond_4
    iget-object v4, p0, Lc/t/m/g/a7;->c:Landroid/net/wifi/WifiManager;

    invoke-static {v4, p1}, Lc/t/m/g/p8;->a(Landroid/net/wifi/WifiManager;Z)Ljava/util/List;

    move-result-object v4

    iput-object v4, p0, Lc/t/m/g/a7;->h:Ljava/util/List;

    .line 43
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_5

    const-string v4, "wifis"

    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lc/t/m/g/a7;->h:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_5
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v3

    if-eqz v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lc/t/m/g/a7;->h:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 46
    :try_start_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "get wifi scans error."

    invoke-static {v1, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    const/4 p1, 0x0

    .line 47
    iput-object p1, p0, Lc/t/m/g/a7;->h:Ljava/util/List;

    :cond_7
    :goto_0
    const/16 p1, 0x4b2

    .line 49
    invoke-virtual {p0, p1}, Lc/t/m/g/a7;->a(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 52
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "onReceive() error!"

    invoke-static {v1, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_8
    :goto_1
    return-void
.end method

.method public a(Landroid/os/Handler;Landroid/os/Handler;Landroid/os/Handler;Z)V
    .locals 3

    .line 6
    iget-object v0, p0, Lc/t/m/g/a7;->m:[B

    monitor-enter v0

    .line 7
    :try_start_0
    iget-boolean v1, p0, Lc/t/m/g/a7;->a:Z

    if-eqz v1, :cond_0

    .line 8
    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 10
    iput-boolean v1, p0, Lc/t/m/g/a7;->a:Z

    const-wide/16 v1, 0x0

    .line 11
    sput-wide v1, Lc/t/m/g/m8;->a:J

    .line 12
    sput-boolean p4, Lc/t/m/g/a7;->n:Z

    .line 13
    iput-object p1, p0, Lc/t/m/g/a7;->e:Landroid/os/Handler;

    .line 14
    iput-object p3, p0, Lc/t/m/g/a7;->f:Landroid/os/Handler;

    .line 15
    iget-object p3, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    if-eqz p3, :cond_1

    iget-object p3, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    invoke-virtual {p3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p4

    if-eq p3, p4, :cond_3

    .line 16
    :cond_1
    iget-object p3, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    if-eqz p3, :cond_2

    .line 17
    iget-object p3, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    const/4 p4, 0x0

    invoke-virtual {p3, p4}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_2
    if-eqz p1, :cond_3

    .line 20
    new-instance p3, Lc/t/m/g/a7$b;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p3, p0, p1}, Lc/t/m/g/a7$b;-><init>(Lc/t/m/g/a7;Landroid/os/Looper;)V

    iput-object p3, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    .line 24
    :cond_3
    iget-object p1, p0, Lc/t/m/g/a7;->j:Ljava/lang/Runnable;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 27
    sget-boolean p1, Lc/t/m/g/a7;->n:Z

    if-nez p1, :cond_4

    .line 28
    invoke-virtual {p0, v1, v2}, Lc/t/m/g/a7;->a(J)V

    .line 30
    :cond_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "TxWifiProvider"

    const-string p2, "startup: state=[start]"

    invoke-static {p1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_5
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final a(Ljava/util/List;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)Z"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    const-string v1, "TxWifiProvider"

    const/4 v2, 0x0

    if-eqz v0, :cond_7

    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v0, 0x1

    .line 79
    :try_start_0
    iget-object v3, p0, Lc/t/m/g/a7;->b:Lc/t/m/g/v5;

    invoke-static {v3}, Lc/t/m/g/p8;->c(Lc/t/m/g/v5;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 81
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    .line 82
    iget-wide v5, v5, Landroid/net/wifi/ScanResult;->timestamp:J

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    goto :goto_0

    .line 84
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    .line 85
    div-long/2addr v3, v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sub-long/2addr v5, v3

    const-wide/32 v3, 0xea60

    cmp-long v1, v5, v3

    if-gtz v1, :cond_2

    const/4 v2, 0x1

    .line 87
    :cond_2
    :try_start_1
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, ",d_t="

    if-eqz v0, :cond_3

    const-string v0, "WIFI"

    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "wifi closed,list v="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    :cond_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_4

    const-string v0, "wifis"

    :try_start_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkScanListValid,wifi closed,list v="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "msscanreuslt size: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    :cond_4
    move v0, v2

    goto :goto_1

    .line 90
    :cond_5
    :try_start_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "checkScanListValid,wifi not scannable!"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_6
    :goto_1
    return v0

    .line 91
    :cond_7
    :goto_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "checkScanListValid,ScanResult invalid!"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return v2
.end method

.method public b()V
    .locals 3

    .line 3
    iget-object v0, p0, Lc/t/m/g/a7;->m:[B

    monitor-enter v0

    .line 4
    :try_start_0
    iget-boolean v1, p0, Lc/t/m/g/a7;->a:Z

    if-nez v1, :cond_0

    .line 5
    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 7
    iput-boolean v1, p0, Lc/t/m/g/a7;->a:Z

    const-wide/16 v1, 0x0

    .line 8
    sput-wide v1, Lc/t/m/g/m8;->a:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    :try_start_1
    iget-object v1, p0, Lc/t/m/g/a7;->b:Lc/t/m/g/v5;

    iget-object v1, v1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {v1, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 11
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "TxWifiProvider"

    const-string v2, "unregisterReceiver success"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 13
    :catch_0
    :try_start_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "TxWifiProvider"

    const-string v2, "unregisterReceiver failed"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v1, 0x0

    .line 17
    iput-object v1, p0, Lc/t/m/g/a7;->d:Ljava/util/HashSet;

    .line 18
    iget-object v2, p0, Lc/t/m/g/a7;->i:Ljava/util/List;

    if-eqz v2, :cond_2

    .line 19
    iget-object v2, p0, Lc/t/m/g/a7;->i:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 21
    :cond_2
    iget-object v2, p0, Lc/t/m/g/a7;->d:Ljava/util/HashSet;

    if-eqz v2, :cond_3

    .line 22
    invoke-virtual {v2}, Ljava/util/HashSet;->clear()V

    .line 24
    :cond_3
    iget-object v2, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    if-eqz v2, :cond_4

    .line 25
    iget-object v2, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 26
    iput-object v1, p0, Lc/t/m/g/a7;->g:Lc/t/m/g/a7$b;

    .line 29
    :cond_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "TxWifiProvider"

    const-string v2, "shutdown: state=[shutdown]"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    :cond_5
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public b(J)V
    .locals 0

    .line 31
    iput-wide p1, p0, Lc/t/m/g/a7;->l:J

    return-void
.end method

.method public final b(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)V"
        }
    .end annotation

    const-string v0, "TxWifiProvider"

    if-eqz p1, :cond_8

    .line 32
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_0

    goto/16 :goto_1

    .line 37
    :cond_0
    sget-boolean v1, Lc/t/m/g/p8;->a:Z

    if-eqz v1, :cond_2

    .line 38
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "handleWifiUpdate,Permission_Denied"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x0

    .line 39
    sput-boolean v1, Lc/t/m/g/p8;->a:Z

    .line 40
    invoke-virtual {p0}, Lc/t/m/g/a7;->a()V

    .line 42
    :cond_2
    invoke-virtual {p0, p1}, Lc/t/m/g/a7;->c(Ljava/util/List;)Z

    move-result v1

    .line 43
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handleWifiUpdate isSame: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "wifis"

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    if-nez v1, :cond_6

    .line 45
    invoke-virtual {p0, p1}, Lc/t/m/g/a7;->d(Ljava/util/List;)V

    .line 46
    iget-object v1, p0, Lc/t/m/g/a7;->d:Ljava/util/HashSet;

    if-eqz v1, :cond_5

    .line 47
    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 48
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    if-nez v1, :cond_4

    goto :goto_0

    .line 50
    :cond_4
    iget-object v2, p0, Lc/t/m/g/a7;->d:Ljava/util/HashSet;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Landroid/net/wifi/ScanResult;->level:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 53
    :cond_5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "wifi list not same. update"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 55
    :cond_6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "wifi list size, mac and rssi same. not update"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void

    .line 56
    :cond_8
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "handleWifiUpdate,scanList null or empty"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    :cond_9
    invoke-virtual {p0}, Lc/t/m/g/a7;->a()V

    return-void
.end method

.method public final c()Z
    .locals 3

    .line 2
    iget-object v0, p0, Lc/t/m/g/a7;->b:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/p8;->c(Lc/t/m/g/v5;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lc/t/m/g/a7;->n:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p0, Lc/t/m/g/a7;->c:Landroid/net/wifi/WifiManager;

    invoke-static {v0}, Lc/t/m/g/p8;->b(Landroid/net/wifi/WifiManager;)Z

    move-result v0

    .line 7
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fs:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lc/t/m/g/b5;->a(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WIFI"

    invoke-static {v2, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v0

    .line 8
    :cond_2
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "TxWifiProvider"

    const-string v1, "wifi is disable"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public final c(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)Z"
        }
    .end annotation

    .line 9
    iget-object v0, p0, Lc/t/m/g/a7;->d:Ljava/util/HashSet;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    .line 12
    :cond_0
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v0, v2, :cond_1

    return v1

    .line 15
    :cond_1
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 16
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    if-nez v1, :cond_2

    goto :goto_0

    .line 18
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Landroid/net/wifi/ScanResult;->level:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 20
    :cond_3
    iget-object p1, p0, Lc/t/m/g/a7;->d:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    return p1

    :cond_4
    :goto_1
    return v1
.end method

.method public final d(Ljava/util/List;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "TxWifiProvider"

    const-string v2, "{}"

    .line 2
    invoke-virtual/range {p0 .. p1}, Lc/t/m/g/a7;->a(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 5
    new-instance v3, Lc/t/m/g/k7;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v6, v0, Lc/t/m/g/a7;->c:Landroid/net/wifi/WifiManager;

    invoke-static {v6}, Lc/t/m/g/p8;->a(Landroid/net/wifi/WifiManager;)I

    move-result v6

    move-object/from16 v7, p1

    invoke-direct {v3, v7, v4, v5, v6}, Lc/t/m/g/k7;-><init>(Ljava/util/List;JI)V

    .line 6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "notifyListener, wifiInfo: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "wifis"

    invoke-static {v5, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v8, 0x3e8

    div-long/2addr v4, v8

    .line 8
    iget-object v6, v0, Lc/t/m/g/a7;->b:Lc/t/m/g/v5;

    invoke-static {v6}, Lc/t/m/g/p8;->a(Lc/t/m/g/v5;)Ljava/lang/String;

    move-result-object v6

    .line 9
    invoke-virtual {v3, v6}, Lc/t/m/g/k7;->a(Ljava/lang/String;)V

    const/4 v11, 0x0

    const-wide/16 v12, -0x1

    .line 14
    :try_start_0
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_3

    .line 15
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v15, "mac"

    .line 16
    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 17
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/net/wifi/ScanResult;

    if-nez v15, :cond_1

    goto :goto_0

    :cond_1
    move-wide/from16 v16, v8

    .line 20
    iget-object v8, v15, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    const-string v9, ":"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    .line 24
    :cond_2
    iget-wide v8, v15, Landroid/net/wifi/ScanResult;->timestamp:J

    div-long v8, v8, v16

    div-long v8, v8, v16

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide/from16 v8, v16

    goto :goto_0

    :catchall_0
    nop

    .line 28
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "notify wifiInfo error"

    invoke-static {v1, v7}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 v7, 0x0

    .line 30
    :goto_1
    invoke-virtual {v3, v7}, Lc/t/m/g/k7;->c(Z)V

    if-eqz v7, :cond_4

    move v10, v7

    goto :goto_2

    .line 32
    :cond_4
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    sub-long/2addr v4, v12

    long-to-int v2, v4

    const/16 v4, 0xa

    if-ge v2, v4, :cond_5

    const/4 v10, 0x1

    goto :goto_2

    :cond_5
    const/4 v10, 0x0

    .line 33
    :goto_2
    invoke-virtual {v3, v10}, Lc/t/m/g/k7;->b(Z)V

    .line 35
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v2

    invoke-virtual {v2, v3}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    .line 36
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "notifyListeners wifiInfo"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "TxWifiProvider"

    const-string v0, "wifi broadcast onReceive"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/16 p1, 0x4b3

    .line 2
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/a7;->a(ILjava/lang/Object;)V

    return-void
.end method
