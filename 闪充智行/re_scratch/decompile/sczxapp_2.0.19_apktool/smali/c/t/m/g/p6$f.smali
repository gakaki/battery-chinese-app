.class public Lc/t/m/g/p6$f;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/p6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field public a:D

.field public b:D

.field public c:Lc/t/m/g/v7;

.field public d:J

.field public final synthetic e:Lc/t/m/g/p6;


# direct methods
.method public constructor <init>(Lc/t/m/g/p6;Landroid/os/Looper;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 p1, 0x0

    .line 3
    iput-wide p1, p0, Lc/t/m/g/p6$f;->a:D

    .line 4
    iput-wide p1, p0, Lc/t/m/g/p6$f;->b:D

    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, Lc/t/m/g/p6$f;->c:Lc/t/m/g/v7;

    const-wide/16 p1, 0x0

    .line 6
    iput-wide p1, p0, Lc/t/m/g/p6$f;->d:J

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/p6$f;J)J
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/p6$f;->d:J

    return-wide p1
.end method

.method public static synthetic a(Lc/t/m/g/p6$f;Lc/t/m/g/v7;)Lc/t/m/g/v7;
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/p6$f;->c:Lc/t/m/g/v7;

    return-object p1
.end method


# virtual methods
.method public a()V
    .locals 1

    const/4 v0, 0x0

    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 35

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "last loc,dis_diff:"

    .line 1
    iget v3, v0, Landroid/os/Message;->what:I

    const-string v4, "TxLocationManagerImpl"

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_f

    .line 165
    :pswitch_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "MSG_ID_USER_STATUS_UPDATE"

    invoke-static {v4, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    :cond_0
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 167
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MSG_ID_USER_STATUS_UPDATE, "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-nez v0, :cond_2

    goto/16 :goto_f

    :cond_2
    const-string v2, "name"

    .line 171
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "status"

    .line 172
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v5, "desc"

    .line 173
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 174
    iget-object v5, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->E(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_31

    .line 175
    iget-object v5, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v5}, Lc/t/m/g/p6;->E(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_31

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/tencent/map/geolocation/TencentLocationListener;

    .line 176
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v7

    if-eqz v7, :cond_4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "MSG_ID_USER_STATUS_UPDATE, TencentLocationListener, "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    if-eqz v6, :cond_3

    .line 178
    invoke-interface {v6, v2, v3, v0}, Lcom/tencent/map/geolocation/TencentLocationListener;->onStatusUpdate(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 179
    :pswitch_1
    iget v10, v0, Landroid/os/Message;->arg1:I

    .line 180
    sget-object v3, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    const-string v5, "LOC"

    if-nez v10, :cond_5

    .line 182
    iget-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lc/t/m/g/v7;

    goto :goto_1

    .line 184
    :cond_5
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v6

    if-eqz v6, :cond_6

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "err callback:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_1
    move-object v9, v3

    if-nez v9, :cond_7

    .line 187
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_31

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "cbCode:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 191
    :cond_7
    invoke-static {v9}, Lc/t/m/g/v6;->b(Lc/t/m/g/v7;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 192
    invoke-static {v9}, Lc/t/m/g/v6;->a(Lc/t/m/g/v7;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Lc/t/m/g/v7;->a(Ljava/lang/String;)Lc/t/m/g/v7;

    .line 193
    invoke-virtual {v9}, Lc/t/m/g/v7;->c()V

    .line 194
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_8

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "provider: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", sourceProvider: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Lc/t/m/g/v7;->getSourceProvider()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    :cond_8
    invoke-static {}, Lc/t/m/g/e6;->a()I

    move-result v3

    invoke-virtual {v9, v3}, Lc/t/m/g/v7;->c(I)V

    .line 198
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_9

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "user location:"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    :cond_9
    iget v0, v0, Landroid/os/Message;->what:I

    const/16 v3, 0xc1d

    const-string v8, ", timeout: "

    const/4 v15, 0x4

    const/16 v16, 0x3

    const/16 v17, 0x2

    const/16 p1, 0xa

    const-string v7, "Statistics"

    const-string v6, "timeFromStart:"

    const-wide/16 v19, 0x0

    const/16 v21, 0x8

    const/4 v11, 0x1

    if-ne v0, v3, :cond_1b

    .line 201
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "msg.what == MSG_ID_USER_LOCATION_CHANGED"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    :cond_a
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v3

    invoke-static {v0, v9, v3}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;Lcom/tencent/map/geolocation/TencentLocationRequest;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v23

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->u()J

    move-result-wide v25

    sub-long v23, v23, v25

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getGpsFirstTimeOut()I

    move-result v0

    const/4 v3, 0x7

    const/16 v25, 0x6

    int-to-long v12, v0

    cmp-long v0, v23, v12

    if-gez v0, :cond_c

    .line 204
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_31

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "continue is gps first but provider is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v2

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getGpsFirstTimeOut()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_b
    const/4 v3, 0x7

    const/16 v25, 0x6

    .line 209
    :cond_c
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->u()J

    move-result-wide v12

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->l()J

    move-result-wide v23

    cmp-long v0, v12, v23

    if-ltz v0, :cond_d

    .line 210
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->u()J

    move-result-wide v23

    goto :goto_2

    .line 212
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->l()J

    move-result-wide v23

    :goto_2
    sub-long v12, v12, v23

    .line 214
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "TimeFromLastLoc: "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    :cond_e
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getLocMode()I

    move-result v0

    const/16 v8, 0xc

    if-ne v0, v8, :cond_f

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v0

    const-string v8, "gps"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-wide/16 v23, 0x1f40

    cmp-long v0, v12, v23

    if-gez v0, :cond_f

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    .line 218
    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->k()Ljava/lang/String;

    move-result-object v0

    const-string v8, "network"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 219
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_31

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "location mode is ONLY_GPS_MODE but location provider is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 223
    :cond_f
    iget-wide v12, v1, Lc/t/m/g/p6$f;->a:D

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v23

    cmpl-double v0, v12, v23

    if-nez v0, :cond_11

    iget-wide v12, v1, Lc/t/m/g/p6$f;->b:D

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v23

    cmpl-double v0, v12, v23

    if-eqz v0, :cond_10

    goto :goto_3

    :cond_10
    const/16 v23, 0x7

    const/16 v31, 0x1

    const/16 v32, 0x5

    goto/16 :goto_7

    .line 225
    :cond_11
    :goto_3
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const-string v8, "callback:%d,%s,%.6f,%.6f,%.1f,%.2f,%.1f,%.1f,%s"

    .line 227
    :try_start_1
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    const/4 v3, 0x0

    const/16 v23, 0x7

    :try_start_2
    invoke-virtual {v13, v3, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v24

    invoke-virtual {v9}, Lc/t/m/g/v7;->getAltitude()D

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v26

    invoke-virtual {v9}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v27

    invoke-static/range {v27 .. v27}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v27

    invoke-virtual {v9}, Lc/t/m/g/v7;->getBearing()F

    move-result v28

    invoke-static/range {v28 .. v28}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v28

    invoke-virtual {v9}, Lc/t/m/g/v7;->getSpeed()F

    move-result v29

    invoke-static/range {v29 .. v29}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v29

    .line 228
    invoke-virtual {v9}, Lc/t/m/g/v7;->getIndoorBuildingFloor()Ljava/lang/String;

    move-result-object v30
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const/16 v11, 0x9

    const/16 v31, 0x1

    const/16 v32, 0x5

    :try_start_3
    new-array v14, v11, [Ljava/lang/Object;

    const/16 v22, 0x0

    aput-object v12, v14, v22

    aput-object v13, v14, v31

    aput-object v3, v14, v17

    aput-object v24, v14, v16

    aput-object v26, v14, v15

    aput-object v27, v14, v32

    aput-object v28, v14, v25

    aput-object v29, v14, v23

    aput-object v30, v14, v21

    .line 229
    invoke-static {v0, v8, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 230
    invoke-static {v5, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    goto :goto_4

    :cond_12
    const/16 v23, 0x7

    const/16 v31, 0x1

    const/16 v32, 0x5

    goto :goto_6

    :catch_2
    move-exception v0

    const/16 v23, 0x7

    :goto_4
    const/16 v31, 0x1

    const/16 v32, 0x5

    .line 236
    :goto_5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_13

    const-string v3, "maploc log"

    invoke-static {v4, v3, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 238
    :cond_13
    :goto_6
    invoke-virtual {v9}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v11

    iput-wide v11, v1, Lc/t/m/g/p6$f;->a:D

    .line 239
    invoke-virtual {v9}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v11

    iput-wide v11, v1, Lc/t/m/g/p6$f;->b:D

    .line 242
    :goto_7
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->y(Lc/t/m/g/p6;)Lc/t/m/g/j6;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 244
    invoke-virtual {v9}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v11

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v13

    invoke-virtual {v0, v11, v12, v13, v14}, Lc/t/m/g/j6;->a(DD)V

    .line 246
    :cond_14
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->E(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_31

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->E(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    .line 248
    :try_start_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_15

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    const-string v3, "continue callback:%d,%s,%.6f,%.6f,%.1f,%.2f,%.1f,%.1f,%s,%s,%d"

    .line 249
    :try_start_5
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    invoke-virtual {v9}, Lc/t/m/g/v7;->getAltitude()D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    invoke-virtual {v9}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v9}, Lc/t/m/g/v7;->getBearing()F

    move-result v24

    invoke-static/range {v24 .. v24}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v24

    .line 250
    invoke-virtual {v9}, Lc/t/m/g/v7;->getSpeed()F

    move-result v26

    invoke-static/range {v26 .. v26}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v26

    invoke-virtual {v9}, Lc/t/m/g/v7;->getIndoorBuildingFloor()Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v9}, Lc/t/m/g/v7;->getSourceProvider()Ljava/lang/String;

    move-result-object v28

    invoke-virtual {v9}, Lc/t/m/g/v7;->getFakeReason()I

    move-result v29

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    const/16 v15, 0xb

    const/16 v30, 0x4

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v22, 0x0

    aput-object v5, v15, v22

    aput-object v8, v15, v31

    aput-object v11, v15, v17

    aput-object v12, v15, v16

    aput-object v13, v15, v30

    aput-object v14, v15, v32

    aput-object v24, v15, v25

    aput-object v26, v15, v23

    aput-object v27, v15, v21

    const/16 v18, 0x9

    aput-object v28, v15, v18

    aput-object v29, v15, p1

    .line 251
    invoke-static {v0, v3, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_15
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 255
    iget-object v0, v1, Lc/t/m/g/p6$f;->c:Lc/t/m/g/v7;

    if-eqz v0, :cond_16

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/w5;->l()J

    move-result-wide v3

    cmp-long v0, v3, v19

    if-eqz v0, :cond_16

    .line 256
    iget-object v0, v1, Lc/t/m/g/p6$f;->c:Lc/t/m/g/v7;

    invoke-static {v9, v0}, Lcom/tencent/map/geolocation/TencentLocationUtils;->distanceBetween(Lcom/tencent/map/geolocation/TencentLocation;Lcom/tencent/map/geolocation/TencentLocation;)D

    move-result-wide v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    const-string v0, "continue"

    .line 257
    :try_start_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, ",time_diff:"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v2

    iget-object v4, v1, Lc/t/m/g/p6$f;->c:Lc/t/m/g/v7;

    invoke-virtual {v4}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v11

    sub-long/2addr v2, v11

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",real_time_diff:"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v11, v1, Lc/t/m/g/p6$f;->d:J

    sub-long/2addr v2, v11

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    :cond_16
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v8
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    const-string v11, "continue"

    :try_start_7
    iget-wide v12, v1, Lc/t/m/g/p6$f;->d:J

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->c(Lc/t/m/g/p6;)J

    move-result-wide v14

    invoke-virtual/range {v8 .. v15}, Lc/t/m/g/o8;->a(Lc/t/m/g/v7;ILjava/lang/String;JJ)V

    .line 261
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    iget-wide v4, v0, Lc/t/m/g/o8;->e:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    cmp-long v0, v2, v4

    if-gez v0, :cond_17

    .line 262
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    iget v2, v0, Lc/t/m/g/o8;->U:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lc/t/m/g/o8;->U:I

    .line 264
    :cond_17
    iput-object v9, v1, Lc/t/m/g/p6$f;->c:Lc/t/m/g/v7;

    .line 265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lc/t/m/g/p6$f;->d:J
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    .line 268
    :catch_3
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->E(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/map/geolocation/TencentLocationListener;

    if-eqz v2, :cond_18

    .line 270
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_19

    iget-object v3, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v3

    invoke-virtual {v3}, Lc/t/m/g/w5;->l()J

    move-result-wide v3

    cmp-long v5, v3, v19

    if-nez v5, :cond_19

    .line 271
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v8, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v8}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v8

    invoke-virtual {v8}, Lc/t/m/g/w5;->u()J

    move-result-wide v11

    sub-long/2addr v4, v11

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "continueCallBack"

    invoke-static {v4, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    :cond_19
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v3

    if-eqz v3, :cond_1a

    iget-object v3, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v3

    invoke-virtual {v3}, Lc/t/m/g/w5;->l()J

    move-result-wide v3

    cmp-long v5, v3, v19

    if-nez v5, :cond_1a

    .line 274
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "firstConCallTime:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v8, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v8}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v8

    invoke-virtual {v8}, Lc/t/m/g/w5;->u()J

    move-result-wide v11

    sub-long/2addr v4, v11

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :cond_1a
    iget-object v3, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v3

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lc/t/m/g/w5;->e(Ljava/lang/String;)V

    .line 277
    iget-object v3, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v3}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lc/t/m/g/w5;->c(J)V

    .line 278
    invoke-static {}, Lc/t/m/g/p6;->a()Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2, v9, v10, v3}, Lcom/tencent/map/geolocation/TencentLocationListener;->onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V

    .line 279
    iget-object v2, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->z(Lc/t/m/g/p6;)Lc/t/m/g/p6$c;

    move-result-object v2

    if-eqz v2, :cond_18

    const/16 v3, 0x2edd

    .line 281
    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    goto/16 :goto_8

    :cond_1b
    const/16 v23, 0x7

    const/16 v25, 0x6

    const/16 v30, 0x4

    const/16 v31, 0x1

    const/16 v32, 0x5

    const/16 v2, 0xc1f

    if-ne v0, v2, :cond_31

    .line 287
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v0, "msg.what == MSG_ID_USER_SINGLE_LOCATION_CHANGED(3103)"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    :cond_1c
    :try_start_8
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1d

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    const-string v2, "single callback:%d,%s,%.6f,%.6f,%.1f,%.2f,%.1f,%.1f,%s,%s,%d"

    .line 290
    :try_start_9
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v9}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    invoke-virtual {v9}, Lc/t/m/g/v7;->getAltitude()D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    invoke-virtual {v9}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v9}, Lc/t/m/g/v7;->getBearing()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    .line 291
    invoke-virtual {v9}, Lc/t/m/g/v7;->getSpeed()F

    move-result v24

    invoke-static/range {v24 .. v24}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v24

    invoke-virtual {v9}, Lc/t/m/g/v7;->getIndoorBuildingFloor()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v9}, Lc/t/m/g/v7;->getSourceProvider()Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v9}, Lc/t/m/g/v7;->getFakeReason()I

    move-result v28

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    move-object/from16 v29, v3

    const/16 v3, 0xb

    new-array v3, v3, [Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    const/16 v22, 0x0

    :try_start_a
    aput-object v29, v3, v22

    aput-object v5, v3, v31

    aput-object v11, v3, v17

    aput-object v12, v3, v16

    aput-object v13, v3, v30

    aput-object v14, v3, v32

    aput-object v15, v3, v25

    aput-object v24, v3, v23

    aput-object v26, v3, v21

    const/16 v18, 0x9

    aput-object v27, v3, v18

    aput-object v28, v3, p1

    .line 292
    invoke-static {v0, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    goto :goto_a

    :catch_4
    :goto_9
    nop

    goto :goto_a

    :catch_5
    const/16 v22, 0x0

    goto :goto_9

    :cond_1d
    const/16 v22, 0x0

    .line 297
    :goto_a
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    const-string v2, "singleListener.isEmpty()"

    if-eqz v0, :cond_1e

    invoke-static {v4, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    :cond_1e
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->A(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v3

    invoke-static {v0, v9, v3}, Lc/t/m/g/p6;->a(Lc/t/m/g/p6;Lc/t/m/g/v7;Lcom/tencent/map/geolocation/TencentLocationRequest;)Z

    move-result v0

    const-string v3, "firstSigCallTime:"

    const-string v5, ", mSingleListenerList size: "

    const-string v11, "singleCallBack"

    if-nez v0, :cond_28

    .line 301
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v12, "single is gps first but provider is "

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v8}, Lc/t/m/g/p6;->A(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v8

    invoke-virtual {v8}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getGpsFirstTimeOut()I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    :cond_1f
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->B(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_31

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->B(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    .line 303
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->B(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lc/t/m/g/p6$e;

    .line 304
    invoke-static {v8}, Lc/t/m/g/p6$e;->a(Lc/t/m/g/p6$e;)Lcom/tencent/map/geolocation/TencentLocationListener;

    move-result-object v12

    if-eqz v12, :cond_24

    .line 306
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-static {v8}, Lc/t/m/g/p6$e;->b(Lc/t/m/g/p6$e;)J

    move-result-wide v15

    sub-long/2addr v13, v15

    iget-object v8, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v8}, Lc/t/m/g/p6;->A(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v8

    invoke-virtual {v8}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getGpsFirstTimeOut()I

    move-result v8

    move-object v15, v9

    int-to-long v8, v8

    cmp-long v16, v13, v8

    if-lez v16, :cond_23

    .line 307
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v8

    if-eqz v8, :cond_20

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "SingleListener callback 1, "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v9}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    :cond_20
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v8

    if-eqz v8, :cond_21

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    iget-object v9, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v9}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v9

    invoke-virtual {v9}, Lc/t/m/g/w5;->u()J

    move-result-wide v16

    sub-long v13, v13, v16

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v11, v8}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    :cond_21
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v8

    if-eqz v8, :cond_22

    iget-object v8, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v8}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v8

    invoke-virtual {v8}, Lc/t/m/g/w5;->l()J

    move-result-wide v8

    cmp-long v13, v8, v19

    if-nez v13, :cond_22

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    iget-object v9, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v9}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v9

    invoke-virtual {v9}, Lc/t/m/g/w5;->u()J

    move-result-wide v16

    sub-long v13, v13, v16

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    :cond_22
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v8

    iget-object v9, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v9}, Lc/t/m/g/p6;->c(Lc/t/m/g/p6;)J

    move-result-wide v13

    move-object v9, v11

    const-string v11, "single"

    move-wide/from16 v16, v13

    move-object v14, v12

    const-wide/16 v12, 0x0

    move-object/from16 p1, v0

    move-object v0, v14

    move-wide/from16 v33, v16

    move-object/from16 v16, v5

    move-object v5, v9

    move-object v9, v15

    move-wide/from16 v14, v33

    invoke-virtual/range {v8 .. v15}, Lc/t/m/g/o8;->a(Lc/t/m/g/v7;ILjava/lang/String;JJ)V

    .line 313
    invoke-static {}, Lc/t/m/g/p6;->a()Landroid/util/SparseArray;

    move-result-object v8

    invoke-virtual {v8, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v0, v9, v10, v8}, Lcom/tencent/map/geolocation/TencentLocationListener;->onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V

    .line 314
    iget-object v8, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-virtual {v8, v0}, Lc/t/m/g/p6;->c(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    goto :goto_c

    :cond_23
    move-object v9, v15

    :cond_24
    move-object/from16 p1, v0

    move-object/from16 v16, v5

    move-object v5, v11

    .line 318
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {v4, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    :goto_c
    move-object/from16 v0, p1

    move-object v11, v5

    move-object/from16 v5, v16

    goto/16 :goto_b

    .line 321
    :cond_26
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->B(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 322
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "mSingleListenerStartTimeList.isEmpty()"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    :cond_27
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->C(Lc/t/m/g/p6;)V

    goto/16 :goto_f

    :cond_28
    move-object/from16 v16, v5

    move-object v5, v11

    .line 329
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "MSG_ID_USER_SINGLE_LOCATION_CHANGED, mSingleListenerList, "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_29

    iget-object v2, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_29

    const/4 v11, 0x1

    goto :goto_d

    :cond_29
    const/4 v11, 0x0

    :goto_d
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    :cond_2a
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_31

    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    .line 331
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "single Loc call back, provider is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    :cond_2b
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/map/geolocation/TencentLocationListener;

    if-eqz v2, :cond_2c

    .line 335
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v8

    if-eqz v8, :cond_2d

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    iget-object v13, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v13}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v13

    invoke-virtual {v13}, Lc/t/m/g/w5;->u()J

    move-result-wide v13

    sub-long/2addr v11, v13

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    :cond_2d
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v8

    if-eqz v8, :cond_2e

    iget-object v8, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v8}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v8

    invoke-virtual {v8}, Lc/t/m/g/w5;->l()J

    move-result-wide v11

    cmp-long v8, v11, v19

    if-nez v8, :cond_2e

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    iget-object v13, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v13}, Lc/t/m/g/p6;->t(Lc/t/m/g/p6;)Lc/t/m/g/w5;

    move-result-object v13

    invoke-virtual {v13}, Lc/t/m/g/w5;->u()J

    move-result-wide v13

    sub-long/2addr v11, v13

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    :cond_2e
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v8

    iget-object v11, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v11}, Lc/t/m/g/p6;->c(Lc/t/m/g/p6;)J

    move-result-wide v14

    const-string v11, "single"

    const-wide/16 v12, 0x0

    invoke-virtual/range {v8 .. v15}, Lc/t/m/g/o8;->a(Lc/t/m/g/v7;ILjava/lang/String;JJ)V

    .line 338
    invoke-static {}, Lc/t/m/g/p6;->a()Landroid/util/SparseArray;

    move-result-object v8

    invoke-virtual {v8, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v2, v9, v10, v8}, Lcom/tencent/map/geolocation/TencentLocationListener;->onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V

    .line 339
    iget-object v8, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-virtual {v8, v2}, Lc/t/m/g/p6;->c(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    .line 340
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v8

    if-eqz v8, :cond_2c

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "SingleListener callback 2, "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v2, v16

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v11}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_e

    .line 343
    :cond_2f
    iget-object v0, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v0}, Lc/t/m/g/p6;->C(Lc/t/m/g/p6;)V

    .line 344
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_30

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "clear mSingleListenerList after size: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->v(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    :cond_30
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_31

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "clear mSingleListenerStartTimeList after size: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lc/t/m/g/p6$f;->e:Lc/t/m/g/p6;

    invoke-static {v2}, Lc/t/m/g/p6;->B(Lc/t/m/g/p6;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    :goto_f
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xc1d
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
