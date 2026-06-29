.class public Lc/t/m/g/a7$b;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/a7;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/a7;


# direct methods
.method public constructor <init>(Lc/t/m/g/a7;Landroid/os/Looper;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    .line 1
    iget-object v0, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    const-string v1, ""

    invoke-static {v0, v1}, Lc/t/m/g/a7;->a(Lc/t/m/g/a7;Ljava/lang/String;)Ljava/lang/String;

    .line 2
    iget-object v0, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v0}, Lc/t/m/g/a7;->i(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v0

    const-string v1, "TxWifiProvider"

    if-eqz v0, :cond_6

    .line 3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_0

    goto/16 :goto_3

    .line 7
    :cond_0
    iget-object v2, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v2}, Lc/t/m/g/a7;->c(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_1

    .line 8
    iget-object v2, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2, v3}, Lc/t/m/g/a7;->a(Lc/t/m/g/a7;Ljava/util/List;)Ljava/util/List;

    .line 11
    :cond_1
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x14

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    .line 13
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 14
    :cond_2
    iget-object v4, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/ScanResult;

    iget-object v6, v6, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/ScanResult;

    iget-object v6, v6, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "|"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lc/t/m/g/a7;->a(Lc/t/m/g/a7;Ljava/lang/Object;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 17
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    :cond_3
    iget-object v2, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v2}, Lc/t/m/g/a7;->c(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 20
    iget-object v2, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v2}, Lc/t/m/g/a7;->c(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 21
    iget-object v0, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v0}, Lc/t/m/g/a7;->c(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/b7;->a(Ljava/util/List;)V

    .line 22
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "processScanResultsAvailable,mNewScanList size: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v2}, Lc/t/m/g/a7;->c(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    :cond_4
    iget-object v0, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v0}, Lc/t/m/g/a7;->c(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v0}, Lc/t/m/g/a7;->c(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_5

    .line 24
    iget-object v0, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v0}, Lc/t/m/g/a7;->c(Lc/t/m/g/a7;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/a7;->b(Lc/t/m/g/a7;Ljava/util/List;)V

    goto :goto_2

    .line 26
    :cond_5
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    sget-object v1, Lc/t/m/g/k7;->i:Lc/t/m/g/k7;

    invoke-virtual {v0, v1}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    :goto_2
    return-void

    .line 27
    :cond_6
    :goto_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "wifis, notify wifiList is null"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    :cond_7
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    sget-object v1, Lc/t/m/g/k7;->i:Lc/t/m/g/k7;

    invoke-virtual {v0, v1}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6

    const-string v0, "wifi scan. interval:"

    .line 1
    iget-object v1, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v1}, Lc/t/m/g/a7;->d(Lc/t/m/g/a7;)[B

    move-result-object v1

    monitor-enter v1

    .line 2
    :try_start_0
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_0

    .line 4
    :pswitch_0
    iget-object p1, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {p1}, Lc/t/m/g/a7;->e(Lc/t/m/g/a7;)Z

    move-result p1

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const-string v2, "TxWifiProvider"

    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v0}, Lc/t/m/g/a7;->f(Lc/t/m/g/a7;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", success:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object p1, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {p1}, Lc/t/m/g/a7;->g(Lc/t/m/g/a7;)Lc/t/m/g/a7$b;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {p1}, Lc/t/m/g/a7;->f(Lc/t/m/g/a7;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_3

    .line 7
    iget-object p1, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {p1}, Lc/t/m/g/a7;->g(Lc/t/m/g/a7;)Lc/t/m/g/a7$b;

    move-result-object p1

    const/16 v0, 0x4b4

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 8
    iget-object p1, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {p1}, Lc/t/m/g/a7;->g(Lc/t/m/g/a7;)Lc/t/m/g/a7$b;

    move-result-object p1

    iget-object v2, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v2}, Lc/t/m/g/a7;->f(Lc/t/m/g/a7;)J

    move-result-wide v2

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 19
    :pswitch_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "TxWifiProvider"

    const-string v2, "MSG_WIFI_BROADCAST_ONRECEIVE"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    .line 21
    iget-object v0, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {v0, p1}, Lc/t/m/g/a7;->a(Lc/t/m/g/a7;Landroid/content/Intent;)V

    goto :goto_0

    .line 22
    :pswitch_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "TxWifiProvider"

    const-string v0, "MSG_SCAN_RESULTS_AVAILABLE"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    :cond_2
    invoke-virtual {p0}, Lc/t/m/g/a7$b;->a()V

    goto :goto_0

    .line 24
    :pswitch_3
    iget-object p1, p0, Lc/t/m/g/a7$b;->a:Lc/t/m/g/a7;

    invoke-static {p1}, Lc/t/m/g/a7;->h(Lc/t/m/g/a7;)V

    .line 36
    :cond_3
    :goto_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :pswitch_data_0
    .packed-switch 0x4b1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
