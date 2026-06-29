.class public Lc/t/m/g/a7$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/a7;-><init>(Lc/t/m/g/v5;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/a7;


# direct methods
.method public constructor <init>(Lc/t/m/g/a7;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/a7$a;->a:Lc/t/m/g/a7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 5
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/a7$a;->a:Lc/t/m/g/a7;

    invoke-static {v1}, Lc/t/m/g/a7;->a(Lc/t/m/g/a7;)Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 6
    iget-object v1, p0, Lc/t/m/g/a7$a;->a:Lc/t/m/g/a7;

    invoke-static {v1}, Lc/t/m/g/a7;->b(Lc/t/m/g/a7;)Lc/t/m/g/v5;

    move-result-object v1

    iget-object v1, v1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    iget-object v2, p0, Lc/t/m/g/a7$a;->a:Lc/t/m/g/a7;

    invoke-static {v2}, Lc/t/m/g/a7;->a(Lc/t/m/g/a7;)Landroid/os/Handler;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void

    .line 8
    :cond_0
    iget-object v1, p0, Lc/t/m/g/a7$a;->a:Lc/t/m/g/a7;

    invoke-static {v1}, Lc/t/m/g/a7;->b(Lc/t/m/g/a7;)Lc/t/m/g/v5;

    move-result-object v1

    iget-object v1, v1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    iget-object v2, p0, Lc/t/m/g/a7$a;->a:Lc/t/m/g/a7;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 11
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "TxWifiProvider"

    const-string v2, "listenWifiState: failed"

    invoke-static {v1, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method
