.class public Lc/t/m/g/q6;
.super Landroid/content/BroadcastReceiver;
.source "TML"


# instance fields
.field public final a:Lc/t/m/g/v5;

.field public b:Z


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/q6;->a:Lc/t/m/g/v5;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/q6;->b:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lc/t/m/g/q6;->b:Z

    .line 6
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/q6;->a:Lc/t/m/g/v5;

    iget-object v0, v0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method public final a(Landroid/os/Handler;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 7
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 8
    iget-object v1, p0, Lc/t/m/g/q6;->a:Lc/t/m/g/v5;

    iget-object v1, v1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v0, v2, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 11
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxNetworkStateMonitor"

    const-string v1, "listenNetworkState: failed"

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public b(Landroid/os/Handler;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/q6;->b:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lc/t/m/g/q6;->b:Z

    .line 6
    invoke-virtual {p0, p1}, Lc/t/m/g/q6;->a(Landroid/os/Handler;)V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v0, "noConnectivity"

    const/4 v1, 0x0

    .line 1
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 3
    invoke-static {}, Lc/t/m/g/j5;->b()V

    .line 4
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object p1

    new-instance p2, Lc/t/m/g/o2;

    const/4 v0, -0x1

    invoke-direct {p2, v0}, Lc/t/m/g/o2;-><init>(I)V

    invoke-virtual {p1, p2}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    return-void

    .line 6
    :cond_1
    invoke-static {p1}, Lc/t/m/g/g8;->c(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 8
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object p1

    new-instance p2, Lc/t/m/g/o2;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Lc/t/m/g/o2;-><init>(I)V

    invoke-virtual {p1, p2}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    .line 10
    invoke-static {v0}, Lc/t/m/g/j5;->a(Z)Lc/t/m/g/g2;

    return-void

    .line 12
    :cond_2
    invoke-static {}, Lc/t/m/g/j5;->b()V

    .line 13
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object p1

    new-instance p2, Lc/t/m/g/o2;

    invoke-direct {p2, v1}, Lc/t/m/g/o2;-><init>(I)V

    invoke-virtual {p1, p2}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 17
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "TxNetworkStateMonitor"

    const-string v0, "listenNetworkState: Exception"

    invoke-static {p2, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    return-void
.end method
