.class public Lc/t/m/g/o6$a;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/o6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/o6;


# direct methods
.method public constructor <init>(Lc/t/m/g/o6;Landroid/os/Looper;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Message;)V
    .locals 38

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "restart gps, "

    const-string v3, "Visible num:"

    const-string v4, "startUp gpsExtraInfo, "

    .line 1
    iget-object v5, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v5}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v5

    iget v6, v0, Landroid/os/Message;->what:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 2
    iget v6, v0, Landroid/os/Message;->what:I

    const/16 v7, 0x44d

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eq v6, v7, :cond_0

    .line 3
    invoke-virtual {v1, v6}, Landroid/os/Handler;->removeMessages(I)V

    .line 4
    iget-object v5, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v5}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v5

    iget v6, v0, Landroid/os/Message;->what:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 6
    :cond_0
    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v6}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v6

    iget v7, v0, Landroid/os/Message;->what:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    if-nez v5, :cond_1

    const/4 v5, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sub-int/2addr v5, v8

    :goto_0
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v7, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    :goto_1
    iget v5, v0, Landroid/os/Message;->what:I

    const/16 v6, 0xa

    const-string v7, ""

    const/4 v10, 0x4

    const-string v13, ","

    const-wide/16 v14, 0x0

    const-wide/16 v16, -0x1

    const-string v11, "G"

    const-string v12, "TxGpsProvider"

    packed-switch v5, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_a

    .line 219
    :pswitch_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "shutdown gpsExtraInfoProvider"

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    :cond_2
    :try_start_0
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->x(Lc/t/m/g/o6;)Lc/t/m/g/v0;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/i3;->e()V

    .line 222
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;Lc/t/m/g/o6$b;)Lc/t/m/g/o6$b;

    .line 223
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v0

    invoke-virtual {v0, v2}, Lc/t/m/g/n5;->a(Landroid/location/Location;)V

    .line 224
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/k3;->c()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 226
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-static {v12, v7, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_a

    .line 227
    :pswitch_2
    :try_start_1
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    new-instance v2, Lc/t/m/g/o6$b;

    iget-object v3, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-direct {v2, v3}, Lc/t/m/g/o6$b;-><init>(Lc/t/m/g/o6;)V

    invoke-static {v0, v2}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;Lc/t/m/g/o6$b;)Lc/t/m/g/o6$b;

    const-string v0, "disableNmeaListener"

    .line 233
    invoke-static {v0}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->getExtraDataForKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 234
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "disable nmea listener"

    .line 237
    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string v0, "disableStatusListener"

    .line 240
    invoke-static {v0}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->getExtraDataForKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 241
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "disable status listener"

    .line 244
    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v6, 0x8

    .line 247
    :cond_4
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    :cond_5
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->x(Lc/t/m/g/o6;)Lc/t/m/g/v0;

    move-result-object v0

    iget-object v2, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v2}, Lc/t/m/g/o6;->v(Lc/t/m/g/o6;)Lc/t/m/g/o6$b;

    move-result-object v2

    iget-object v3, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v3}, Lc/t/m/g/o6;->w(Lc/t/m/g/o6;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v0, v6, v2, v3}, Lc/t/m/g/v0;->a(ILc/t/m/g/v0$g;Landroid/os/Looper;)V

    .line 250
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/y1;->e()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 252
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_a

    .line 253
    :pswitch_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "onProviderDisabled: gps is disabled"

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_6
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->g(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 255
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->h(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 256
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->e(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 257
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0, v9}, Lc/t/m/g/o6;->c(Lc/t/m/g/o6;Z)Z

    .line 258
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->u(Lc/t/m/g/o6;)V

    return-void

    .line 259
    :pswitch_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "onProviderEnabled: gps is enabled"

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    :cond_7
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->e(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 261
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->u(Lc/t/m/g/o6;)V

    return-void

    .line 262
    :pswitch_5
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->d(Lc/t/m/g/o6;)V

    .line 263
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "vf:"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v4}, Lc/t/m/g/o6;->g(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v4}, Lc/t/m/g/o6;->h(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->i(Lc/t/m/g/o6;)J

    move-result-wide v18

    sub-long v4, v4, v18

    const-wide/16 v18, 0x2710

    cmp-long v0, v4, v18

    if-lez v0, :cond_9

    .line 266
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v0, v4, v5}, Lc/t/m/g/o6;->b(Lc/t/m/g/o6;J)J

    .line 267
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v0

    if-eqz v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "gps,vf,"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v4}, Lc/t/m/g/o6;->g(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v4}, Lc/t/m/g/o6;->h(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 271
    :cond_9
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->j(Lc/t/m/g/o6;)Z

    .line 274
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->k(Lc/t/m/g/o6;)Landroid/location/GpsStatus;

    move-result-object v0

    if-nez v0, :cond_a

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->l(Lc/t/m/g/o6;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_b

    :cond_a
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->m(Lc/t/m/g/o6;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->m(Lc/t/m/g/o6;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_b

    .line 276
    :try_start_2
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->o(Lc/t/m/g/o6;)Lc/t/m/g/g6;

    move-result-object v4

    iget-object v5, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v5}, Lc/t/m/g/o6;->m(Lc/t/m/g/o6;)Ljava/util/ArrayList;

    move-result-object v5

    iget-object v10, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v10}, Lc/t/m/g/o6;->g(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v10

    invoke-virtual {v4, v5, v10}, Lc/t/m/g/g6;->a(Ljava/util/List;I)Z

    move-result v4

    invoke-static {v0, v4}, Lc/t/m/g/o6;->b(Lc/t/m/g/o6;Z)Z

    .line 277
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v0

    iget-object v4, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v4}, Lc/t/m/g/o6;->n(Lc/t/m/g/o6;)Z

    move-result v4

    invoke-virtual {v0, v4}, Lc/t/m/g/n5;->a(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    .line 279
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_b

    const-string v4, "judgeIO Error!"

    invoke-static {v12, v4, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 282
    :cond_b
    :goto_2
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->n(Lc/t/m/g/o6;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 283
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->f(Lc/t/m/g/o6;)J

    move-result-wide v4

    cmp-long v0, v4, v16

    if-eqz v0, :cond_c

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->f(Lc/t/m/g/o6;)J

    move-result-wide v4

    cmp-long v0, v4, v14

    if-nez v0, :cond_d

    .line 284
    :cond_c
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0, v8}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;Z)V

    .line 286
    :cond_d
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v0, v4, v5}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;J)J

    .line 287
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v0, Lc/t/m/g/o8;->e:J

    goto :goto_3

    .line 289
    :cond_e
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->f(Lc/t/m/g/o6;)J

    move-result-wide v4

    cmp-long v0, v4, v16

    if-eqz v0, :cond_f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->f(Lc/t/m/g/o6;)J

    move-result-wide v16

    sub-long v4, v4, v16

    const-wide/32 v16, 0x9c40

    cmp-long v0, v4, v16

    if-lez v0, :cond_10

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->f(Lc/t/m/g/o6;)J

    move-result-wide v4

    cmp-long v0, v4, v14

    if-eqz v0, :cond_10

    .line 290
    :cond_f
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0, v9}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;Z)V

    .line 291
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0, v14, v15}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;J)J

    .line 295
    :cond_10
    :goto_3
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 296
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->y(Lc/t/m/g/o6;)J

    move-result-wide v8

    cmp-long v0, v8, v14

    if-eqz v0, :cond_11

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->y(Lc/t/m/g/o6;)J

    move-result-wide v8

    goto :goto_4

    :cond_11
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->p(Lc/t/m/g/o6;)J

    move-result-wide v8

    :goto_4
    sub-long v8, v4, v8

    .line 297
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->q(Lc/t/m/g/o6;)J

    move-result-wide v14

    sub-long/2addr v4, v14

    .line 298
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->g(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-le v0, v6, :cond_29

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->g(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/16 v6, 0x64

    if-ge v0, v6, :cond_29

    const-wide/32 v14, 0xea60

    cmp-long v0, v8, v14

    if-lez v0, :cond_29

    const-wide/32 v14, 0x2bf20

    cmp-long v0, v4, v14

    if-lez v0, :cond_29

    sget-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->isForeground:Z

    if-eqz v0, :cond_29

    .line 301
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_12

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v3}, Lc/t/m/g/o6;->g(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",usedNum:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v3}, Lc/t/m/g/o6;->h(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    :cond_12
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_13

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    :cond_13
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->r(Lc/t/m/g/o6;)V

    .line 304
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->t(Lc/t/m/g/o6;)V

    .line 305
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lc/t/m/g/o6;->c(Lc/t/m/g/o6;J)J

    .line 307
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "gps is restart"

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto/16 :goto_a

    :catchall_2
    move-exception v0

    .line 310
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-static {v12, v7, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_a

    .line 311
    :pswitch_6
    iget-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/location/Location;

    .line 312
    iget v0, v0, Landroid/os/Message;->arg1:I

    if-nez v2, :cond_14

    .line 314
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "gl null"

    invoke-static {v11, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 318
    :cond_14
    iget-object v3, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v3}, Lc/t/m/g/o6;->b(Lc/t/m/g/o6;)Lc/t/m/g/v5;

    move-result-object v3

    invoke-static {v3, v2}, Lc/t/m/g/o6;->a(Lc/t/m/g/v5;Landroid/location/Location;)Z

    move-result v3

    const/16 v4, 0x10

    .line 319
    invoke-static {v4, v3}, Lc/t/m/g/e6;->a(IZ)V

    .line 320
    invoke-static {v2}, Lc/t/m/g/m8;->a(Landroid/location/Location;)Z

    move-result v4

    if-eqz v4, :cond_28

    if-eqz v3, :cond_15

    goto/16 :goto_9

    :cond_15
    const/4 v3, 0x2

    const/16 v4, 0x4b0

    if-ne v0, v4, :cond_17

    .line 327
    iget-object v5, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v5}, Lc/t/m/g/o6;->s(Lc/t/m/g/o6;)Landroid/location/Location;

    move-result-object v6

    invoke-static {v5, v2, v6}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;Landroid/location/Location;Landroid/location/Location;)Z

    move-result v5

    .line 328
    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v6, v2}, Lc/t/m/g/o6;->c(Lc/t/m/g/o6;Landroid/location/Location;)Landroid/location/Location;

    .line 329
    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    move-wide/from16 v18, v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {v6, v14, v15}, Lc/t/m/g/o6;->e(Lc/t/m/g/o6;J)J

    if-eqz v5, :cond_18

    .line 331
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, ",isFilter="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    :cond_16
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_29

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 333
    invoke-virtual {v2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v2}, Landroid/location/Location;->getAccuracy()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 334
    invoke-virtual {v2}, Landroid/location/Location;->getBearing()F

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-virtual {v2}, Landroid/location/Location;->getSpeed()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/4 v13, 0x7

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v4, v13, v9

    aput-object v5, v13, v8

    aput-object v6, v13, v3

    const/4 v3, 0x3

    aput-object v7, v13, v3

    aput-object v12, v13, v10

    const/4 v3, 0x5

    aput-object v2, v13, v3

    const-string v2, "f"

    const/4 v3, 0x6

    aput-object v2, v13, v3

    const-string v2, "l,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,%s"

    .line 335
    invoke-static {v0, v2, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    move-wide/from16 v18, v14

    .line 356
    :cond_18
    new-instance v5, Landroid/location/Location;

    invoke-direct {v5, v2}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 357
    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-virtual {v6}, Lc/t/m/g/o6;->h()Z

    move-result v6

    if-eqz v6, :cond_19

    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v6}, Lc/t/m/g/o6;->z(Lc/t/m/g/o6;)Lc/t/m/g/v6;

    move-result-object v6

    if-eqz v6, :cond_19

    if-ne v0, v4, :cond_19

    .line 358
    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v6}, Lc/t/m/g/o6;->z(Lc/t/m/g/o6;)Lc/t/m/g/v6;

    move-result-object v6

    const/16 v7, 0x1772

    invoke-virtual {v6, v7, v9, v9, v5}, Lc/t/m/g/v6;->a(IIILjava/lang/Object;)V

    :cond_19
    const/16 v5, 0x4b1

    if-ne v0, v5, :cond_1a

    .line 363
    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v6, v2}, Lc/t/m/g/o6;->d(Lc/t/m/g/o6;Landroid/location/Location;)Landroid/location/Location;

    .line 364
    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v6, v10, v11}, Lc/t/m/g/o6;->f(Lc/t/m/g/o6;J)J

    .line 365
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_1b

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mLastRtkTime: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v7}, Lc/t/m/g/o6;->A(Lc/t/m/g/o6;)J

    move-result-wide v10

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 367
    :cond_1a
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v6

    invoke-virtual {v6, v2}, Lc/t/m/g/n5;->a(Landroid/location/Location;)V

    .line 368
    iget-object v6, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v6, v10, v11}, Lc/t/m/g/o6;->g(Lc/t/m/g/o6;J)J

    .line 369
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_1b

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mLastGpsTime: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v7}, Lc/t/m/g/o6;->B(Lc/t/m/g/o6;)J

    move-result-wide v10

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    :cond_1b
    :goto_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-object v10, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v10}, Lc/t/m/g/o6;->A(Lc/t/m/g/o6;)J

    move-result-wide v10

    sub-long/2addr v6, v10

    .line 372
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-object v13, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v13}, Lc/t/m/g/o6;->B(Lc/t/m/g/o6;)J

    move-result-wide v13

    sub-long/2addr v10, v13

    .line 373
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v13

    if-eqz v13, :cond_1c

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "lastRtkElapse: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v14, ", lastGpsElapse: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v10}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    :cond_1c
    invoke-static {}, Lc/t/m/g/o6;->a()Z

    move-result v10

    if-eqz v10, :cond_1d

    invoke-virtual {v2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v10

    invoke-virtual {v2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v13

    invoke-static {v10, v11, v13, v14}, Lc/t/m/g/w3;->a(DD)Z

    move-result v10

    if-eqz v10, :cond_1d

    const/16 v23, 0x1

    goto :goto_6

    :cond_1d
    const/16 v23, 0x0

    .line 377
    :goto_6
    new-array v10, v3, [D

    const-wide/16 v13, 0x0

    .line 378
    invoke-static {v10, v13, v14}, Ljava/util/Arrays;->fill([DD)V

    if-eqz v23, :cond_1e

    .line 380
    invoke-static {v2, v10}, Lc/t/m/g/m8;->a(Landroid/location/Location;[D)Z

    goto :goto_7

    .line 382
    :cond_1e
    invoke-virtual {v2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v13

    aput-wide v13, v10, v9

    .line 383
    invoke-virtual {v2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v13

    aput-wide v13, v10, v8

    :goto_7
    if-ne v0, v5, :cond_1f

    .line 386
    iget-object v11, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v11, v2}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;Landroid/location/Location;)I

    move-result v22

    .line 387
    invoke-static {}, Lc/t/m/g/p5;->j()Lc/t/m/g/p5;

    move-result-object v20

    aget-wide v24, v10, v9

    aget-wide v26, v10, v8

    .line 388
    invoke-virtual {v2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v28

    invoke-virtual {v2}, Landroid/location/Location;->getAccuracy()F

    move-result v9

    float-to-double v9, v9

    invoke-virtual {v2}, Landroid/location/Location;->getBearing()F

    move-result v11

    float-to-double v13, v11

    invoke-virtual {v2}, Landroid/location/Location;->getSpeed()F

    move-result v11

    move-wide/from16 v30, v9

    const/4 v15, 0x1

    float-to-double v8, v11

    invoke-virtual {v2}, Landroid/location/Location;->getTime()J

    move-result-wide v36

    .line 389
    const-string v21, "rtk"

    move-wide/from16 v34, v8

    move-wide/from16 v32, v13

    invoke-virtual/range {v20 .. v37}, Lc/t/m/g/p5;->a(Ljava/lang/String;IIDDDDDDJ)V

    goto :goto_8

    :cond_1f
    const/4 v15, 0x1

    if-ne v0, v4, :cond_20

    const-wide/16 v13, 0x5dc

    cmp-long v8, v6, v13

    if-lez v8, :cond_20

    .line 392
    invoke-static {}, Lc/t/m/g/p5;->j()Lc/t/m/g/p5;

    move-result-object v20

    aget-wide v24, v10, v9

    aget-wide v26, v10, v15

    .line 393
    invoke-virtual {v2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v28

    invoke-virtual {v2}, Landroid/location/Location;->getAccuracy()F

    move-result v8

    float-to-double v8, v8

    invoke-virtual {v2}, Landroid/location/Location;->getBearing()F

    move-result v10

    float-to-double v10, v10

    invoke-virtual {v2}, Landroid/location/Location;->getSpeed()F

    move-result v13

    float-to-double v13, v13

    invoke-virtual {v2}, Landroid/location/Location;->getTime()J

    move-result-wide v36

    .line 394
    const-string v21, "gnss"

    const/16 v22, 0x0

    move-wide/from16 v30, v8

    move-wide/from16 v32, v10

    move-wide/from16 v34, v13

    invoke-virtual/range {v20 .. v37}, Lc/t/m/g/p5;->a(Ljava/lang/String;IIDDDDDDJ)V

    .line 400
    :cond_20
    :goto_8
    iget-object v8, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v8}, Lc/t/m/g/o6;->c(Lc/t/m/g/o6;)I

    move-result v8

    const/16 v9, 0x14

    if-ne v8, v9, :cond_21

    if-ne v0, v5, :cond_21

    .line 401
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "gps first rtk return"

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 405
    :cond_21
    iget-object v5, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v5}, Lc/t/m/g/o6;->c(Lc/t/m/g/o6;)I

    move-result v5

    const/16 v8, 0x15

    const/16 v9, 0x16

    if-eq v5, v8, :cond_22

    iget-object v5, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v5}, Lc/t/m/g/o6;->c(Lc/t/m/g/o6;)I

    move-result v5

    if-eq v5, v9, :cond_22

    iget-object v5, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    .line 406
    invoke-static {v5}, Lc/t/m/g/o6;->c(Lc/t/m/g/o6;)I

    move-result v5

    const/16 v8, 0x1f

    if-ne v5, v8, :cond_25

    :cond_22
    if-ne v0, v4, :cond_25

    .line 408
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->c(Lc/t/m/g/o6;)I

    move-result v0

    if-ne v0, v9, :cond_23

    .line 409
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_29

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "beidou only, Elapse:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_23
    const-wide/16 v4, 0x9c4

    cmp-long v0, v6, v4

    if-gez v0, :cond_24

    .line 412
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_29

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "rtk valid, Elapse:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 415
    :cond_24
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "rtk invalid, Elapse:"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    :cond_25
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    new-instance v4, Lc/t/m/g/m2;

    invoke-direct {v4, v2}, Lc/t/m/g/m2;-><init>(Landroid/location/Location;)V

    invoke-virtual {v0, v4}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    .line 422
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0, v2}, Lc/t/m/g/o6;->b(Lc/t/m/g/o6;Landroid/location/Location;)V

    .line 423
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_26

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "notifyListeners, location: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    :cond_26
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->d(Lc/t/m/g/o6;)V

    .line 425
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->e(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    iget-object v2, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v2}, Lc/t/m/g/o6;->e(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    or-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 426
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->f(Lc/t/m/g/o6;)J

    move-result-wide v2

    cmp-long v0, v2, v16

    if-eqz v0, :cond_27

    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->f(Lc/t/m/g/o6;)J

    move-result-wide v2

    cmp-long v0, v2, v18

    if-nez v0, :cond_29

    .line 427
    :cond_27
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {v0, v15}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;Z)V

    .line 428
    iget-object v0, v1, Lc/t/m/g/o6$a;->a:Lc/t/m/g/o6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;J)J

    return-void

    .line 429
    :cond_28
    :goto_9
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_29

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "gl re:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",mock:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_29
    :goto_a
    return-void

    :pswitch_data_0
    .packed-switch 0x44d
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/o6$a;->a(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "TxGpsProvider"

    const-string v1, "handleMessage error."

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method
