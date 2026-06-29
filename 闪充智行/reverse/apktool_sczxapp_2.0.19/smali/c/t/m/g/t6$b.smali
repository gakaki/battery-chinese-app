.class public Lc/t/m/g/t6$b;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/t6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/t6;


# direct methods
.method public constructor <init>(Lc/t/m/g/t6;Landroid/os/Looper;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Message;)V
    .locals 13

    const-string v0, "getLastKownLocation, "

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    const-string v1, ""

    const-string v2, "network"

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v5, "TxNetworkProvider"

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_3

    .line 46
    :pswitch_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v4, "MSG_ID_DELAY_GET_LASTLOC msg come, and isNLPcallback: "

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {v4}, Lc/t/m/g/t6;->b(Lc/t/m/g/t6;)Z

    move-result v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    :cond_0
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1}, Lc/t/m/g/t6;->b(Lc/t/m/g/t6;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto/16 :goto_3

    .line 53
    :cond_1
    :try_start_0
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1}, Lc/t/m/g/t6;->c(Lc/t/m/g/t6;)Landroid/location/LocationManager;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1

    if-eqz p1, :cond_2

    const v2, 0x459c4000    # 5000.0f

    .line 55
    invoke-virtual {p1, v2}, Landroid/location/Location;->setAccuracy(F)V

    .line 57
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    :cond_3
    iget-object v0, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-virtual {v0, p1}, Lc/t/m/g/t6;->a(Landroid/location/Location;)Landroid/location/Location;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 61
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {v5, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 62
    :cond_4
    sget-object p1, Lc/t/m/g/m6;->a:Landroid/location/Location;

    .line 64
    :goto_0
    iget-object v0, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {v0, p1}, Lc/t/m/g/t6;->a(Lc/t/m/g/t6;Landroid/location/Location;)V

    .line 65
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1, v3}, Lc/t/m/g/t6;->a(Lc/t/m/g/t6;Z)Z

    goto/16 :goto_3

    .line 66
    :pswitch_1
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1, v4}, Lc/t/m/g/t6;->a(Lc/t/m/g/t6;Z)Z

    .line 67
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1, v4}, Lc/t/m/g/t6;->b(Lc/t/m/g/t6;Z)Z

    .line 68
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "LocationManager MSG_ID_STOP 1 "

    invoke-static {v5, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const/4 p1, 0x0

    .line 69
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 70
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1}, Lc/t/m/g/t6;->c(Lc/t/m/g/t6;)Landroid/location/LocationManager;

    move-result-object p1

    iget-object v0, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {v0}, Lc/t/m/g/t6;->d(Lc/t/m/g/t6;)Lc/t/m/g/t6$a;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 71
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1, v4}, Lc/t/m/g/t6;->a(Lc/t/m/g/t6;I)I

    .line 72
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, "LocationManager MSG_ID_STOP 2 "

    invoke-static {v5, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 73
    :pswitch_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "LocationManager MSG_ID_START 1"

    invoke-static {v5, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    :cond_6
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1, v4}, Lc/t/m/g/t6;->a(Lc/t/m/g/t6;Z)Z

    .line 75
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1, v4}, Lc/t/m/g/t6;->b(Lc/t/m/g/t6;Z)Z

    .line 78
    :try_start_1
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1}, Lc/t/m/g/t6;->c(Lc/t/m/g/t6;)Landroid/location/LocationManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 81
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 82
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_8

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "LocationManager provider:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    :cond_8
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v4, 0x1

    goto :goto_1

    .line 88
    :cond_9
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_a

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "LocationManager isSupportNetwork:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    if-eqz v4, :cond_b

    .line 91
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1}, Lc/t/m/g/t6;->c(Lc/t/m/g/t6;)Landroid/location/LocationManager;

    move-result-object v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v7, "network"

    :try_start_2
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1}, Lc/t/m/g/t6;->d(Lc/t/m/g/t6;)Lc/t/m/g/t6$a;

    move-result-object v11

    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1}, Lc/t/m/g/t6;->e(Lc/t/m/g/t6;)Landroid/os/Looper;

    move-result-object v12

    const-wide/16 v8, 0x3e8

    const/4 v10, 0x0

    invoke-virtual/range {v6 .. v12}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    .line 92
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "permission ok"

    invoke-static {v5, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 95
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {v5, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    :cond_b
    :goto_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_c

    const-string p1, "LocationManager MSG_ID_START 2"

    invoke-static {v5, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    :cond_c
    iget-object p1, p0, Lc/t/m/g/t6$b;->a:Lc/t/m/g/t6;

    invoke-static {p1, v3}, Lc/t/m/g/t6;->a(Lc/t/m/g/t6;I)I

    :cond_d
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3e9
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 3
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/t6$b;->a(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxNetworkProvider"

    const-string v1, ""

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
