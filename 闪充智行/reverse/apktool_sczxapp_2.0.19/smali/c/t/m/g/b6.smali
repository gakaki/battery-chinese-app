.class public Lc/t/m/g/b6;
.super Landroid/content/BroadcastReceiver;
.source "TML"

# interfaces
.implements Lcom/tencent/map/geolocation/TencentLocationListener;
.implements Landroid/app/PendingIntent$OnFinished;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/b6$a;,
        Lc/t/m/g/b6$b;
    }
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lcom/tencent/map/geolocation/TencentLocationManager;

.field public final c:Lc/t/m/g/b6$a;

.field public final d:Lc/t/m/g/b6$b;

.field public e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 74
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lc/t/m/g/b6;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 2
    new-instance v0, Lc/t/m/g/b6$b;

    invoke-direct {v0}, Lc/t/m/g/b6$b;-><init>()V

    iput-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lc/t/m/g/b6;->e:Z

    .line 66
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationRequest;->create()Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, v1, v2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setInterval(J)Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 67
    iput-object p1, p0, Lc/t/m/g/b6;->a:Landroid/content/Context;

    .line 68
    invoke-static {p1}, Lc/t/m/g/f8;->a(Landroid/content/Context;)V

    .line 69
    invoke-static {p1}, Lc/t/m/g/x3;->a(Landroid/content/Context;)V

    .line 70
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "NewTxLocationManagerImpl"

    const-string v1, "TxtGeofenceManagerImpl new TxLocationManagerImpl"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    :cond_0
    invoke-static {p1}, Lcom/tencent/map/geolocation/TencentLocationManager;->getInstance(Landroid/content/Context;)Lcom/tencent/map/geolocation/TencentLocationManager;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/b6;->b:Lcom/tencent/map/geolocation/TencentLocationManager;

    .line 72
    new-instance p1, Lc/t/m/g/b6$a;

    invoke-direct {p1, p0, p2}, Lc/t/m/g/b6$a;-><init>(Lc/t/m/g/b6;Landroid/os/Looper;)V

    iput-object p1, p0, Lc/t/m/g/b6;->c:Lc/t/m/g/b6$a;

    .line 73
    invoke-virtual {p0}, Lc/t/m/g/b6;->e()V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/b6;Z)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lc/t/m/g/b6;->a(Z)V

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 1

    .line 172
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "GeofenceManager"

    invoke-static {v0, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;Ljava/util/List;)Z
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;",
            "Ljava/util/List<",
            "Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;",
            ">;)Z"
        }
    .end annotation

    .line 2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    .line 8
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    :goto_0
    if-gt v4, v0, :cond_9

    .line 10
    invoke-virtual {p0, v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_1

    .line 13
    :cond_0
    rem-int v6, v4, v0

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    .line 14
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v9

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    cmpg-double v11, v7, v9

    if-ltz v11, :cond_8

    .line 15
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v9

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    cmpl-double v11, v7, v9

    if-lez v11, :cond_1

    goto/16 :goto_3

    .line 19
    :cond_1
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v9

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    cmpl-double v11, v7, v9

    if-lez v11, :cond_5

    .line 20
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v9

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    cmpg-double v11, v7, v9

    if-gez v11, :cond_5

    .line 21
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v7

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    cmpg-double v11, v7, v9

    if-gtz v11, :cond_8

    .line 22
    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v9

    cmpl-double v11, v7, v9

    if-nez v11, :cond_2

    .line 23
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v7

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    cmpl-double v11, v7, v9

    if-ltz v11, :cond_2

    goto :goto_1

    .line 26
    :cond_2
    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v7

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    cmpl-double v11, v7, v9

    if-nez v11, :cond_3

    .line 27
    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v7

    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    cmpl-double v2, v7, v9

    if-nez v2, :cond_6

    goto :goto_1

    .line 33
    :cond_3
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v9

    sub-double/2addr v7, v9

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v11

    sub-double/2addr v9, v11

    mul-double v7, v7, v9

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v9

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v11

    sub-double/2addr v9, v11

    div-double/2addr v7, v9

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    add-double/2addr v7, v9

    .line 34
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    sub-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide v11, 0x3deb7cdfd9d7bdbbL    # 2.0E-10

    cmpg-double v2, v9, v11

    if-gez v2, :cond_4

    :goto_1
    return v3

    .line 38
    :cond_4
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    cmpg-double v2, v9, v7

    if-gez v2, :cond_8

    goto :goto_2

    .line 44
    :cond_5
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v9

    cmpl-double v11, v7, v9

    if-nez v11, :cond_8

    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v7

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v9

    cmpg-double v11, v7, v9

    if-gtz v11, :cond_8

    add-int/lit8 v7, v4, 0x1

    .line 45
    rem-int/2addr v7, v0

    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    .line 46
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v8

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v10

    invoke-virtual {v7}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v12

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10

    cmpl-double v12, v8, v10

    if-ltz v12, :cond_7

    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v8

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v10

    invoke-virtual {v7}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v12

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    cmpg-double v2, v8, v10

    if-gtz v2, :cond_7

    :cond_6
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_7
    add-int/lit8 v5, v5, 0x2

    :cond_8
    :goto_3
    add-int/lit8 v4, v4, 0x1

    move-object v2, v6

    goto/16 :goto_0

    .line 56
    :cond_9
    rem-int/lit8 v5, v5, 0x2

    if-nez v5, :cond_a

    return v1

    :cond_a
    return v3
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 57
    iget-boolean v0, p0, Lc/t/m/g/b6;->e:Z

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "this object has been destroyed!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final a(Landroid/app/PendingIntent;)V
    .locals 3

    .line 163
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendIntentEnter: pendingIntent="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeofenceManager"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "entering"

    const/4 v2, 0x1

    .line 166
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 167
    invoke-virtual {p0, p1, v0}, Lc/t/m/g/b6;->a(Landroid/app/PendingIntent;Landroid/content/Intent;)V

    return-void
.end method

.method public final a(Landroid/app/PendingIntent;Landroid/content/Intent;)V
    .locals 6

    .line 168
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/b6;->a:Landroid/content/Context;
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v4, p0

    move-object v0, p1

    move-object v3, p2

    :try_start_1
    invoke-virtual/range {v0 .. v5}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V
    :try_end_1
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_0
    move-object v4, p0

    move-object v0, p1

    :catch_1
    const/4 p1, 0x0

    .line 171
    invoke-virtual {p0, p1, v0}, Lc/t/m/g/b6;->b(Lcom/tencent/map/geolocation/TencentGeofence;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public a(Lcom/tencent/map/geolocation/TencentGeofence;)V
    .locals 3

    .line 89
    invoke-virtual {p0}, Lc/t/m/g/b6;->a()V

    if-nez p1, :cond_0

    return-void

    .line 93
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeFence: fence="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeofenceManager"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    :cond_1
    iget-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    monitor-enter v0

    .line 96
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object v1, v1, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    .line 97
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 98
    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 99
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/z5;

    .line 101
    iget-object v2, v2, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {p1, v2}, Lcom/tencent/map/geolocation/TencentGeofence;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 102
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    const-string p1, "removeFence: --> schedule update fence"

    .line 105
    invoke-virtual {p0, p1}, Lc/t/m/g/b6;->d(Ljava/lang/String;)V

    .line 106
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Lcom/tencent/map/geolocation/TencentGeofence;Landroid/app/PendingIntent;)V
    .locals 9

    .line 59
    invoke-virtual {p0}, Lc/t/m/g/b6;->a()V

    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    .line 63
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 64
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getPolygonFence()Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getPolygonFence()Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;->getPointList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x3

    if-lt v0, v2, :cond_0

    goto :goto_0

    .line 65
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "polygon edge points < 3"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 68
    :cond_1
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "addFence: geofence="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", intent="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "GeofenceManager"

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    :cond_2
    new-instance v3, Lc/t/m/g/z5;

    .line 71
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getExpireAt()J

    move-result-wide v5

    const-string v7, "packageName"

    move-object v4, p1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lc/t/m/g/z5;-><init>(Lcom/tencent/map/geolocation/TencentGeofence;JLjava/lang/String;Landroid/app/PendingIntent;)V

    .line 72
    iget-object p1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object p2, p1, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    .line 74
    monitor-enter p1

    .line 76
    :try_start_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_1
    if-ltz v0, :cond_5

    .line 77
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/z5;

    .line 78
    iget-object v2, v1, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v4, v2}, Lcom/tencent/map/geolocation/TencentGeofence;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v1, Lc/t/m/g/z5;->d:Landroid/app/PendingIntent;

    invoke-virtual {v8, v2}, Landroid/app/PendingIntent;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 80
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_3

    const-string v2, "GeofenceManager"

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fence "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v1}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is exits, remove old one."

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_3
    invoke-interface {p2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 85
    :cond_5
    :goto_2
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p2, "addFence: --> schedule update fence"

    .line 86
    invoke-virtual {p0, p2}, Lc/t/m/g/b6;->d(Ljava/lang/String;)V

    .line 87
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    move-object p2, v0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2

    :cond_6
    const/4 p1, 0x0

    .line 88
    throw p1
.end method

.method public final a(Z)V
    .locals 11

    const-string p1, "updateFences: fresh_location="

    .line 107
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 108
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 110
    iget-object v2, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    monitor-enter v2

    .line 111
    :try_start_0
    iget-object v3, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lc/t/m/g/b6$b;->d:Z

    .line 114
    invoke-virtual {p0}, Lc/t/m/g/b6;->g()V

    .line 119
    invoke-virtual {p0}, Lc/t/m/g/b6;->c()Landroid/location/Location;

    move-result-object v3

    .line 120
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/b6;->a(Ljava/lang/String;)V

    .line 124
    iget-object p1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object p1, p1, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    if-eqz v3, :cond_4

    .line 127
    invoke-static {v3}, Lc/t/m/g/a6;->a(Landroid/location/Location;)V

    .line 128
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lc/t/m/g/z5;

    .line 129
    invoke-virtual {v6, v3}, Lc/t/m/g/z5;->a(Landroid/location/Location;)I

    move-result v7

    and-int/lit8 v8, v7, 0x1

    if-eqz v8, :cond_2

    .line 131
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v8, :cond_1

    const-string v8, "GeofenceManager"

    :try_start_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "fence enter, "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v6, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v10}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    :cond_1
    iget-object v8, v6, Lc/t/m/g/z5;->d:Landroid/app/PendingIntent;

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    and-int/lit8 v7, v7, 0x2

    if-eqz v7, :cond_0

    .line 135
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v7, :cond_3

    const-string v7, "GeofenceManager"

    :try_start_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "fence exit, "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v6, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v9}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    :cond_3
    iget-object v6, v6, Lc/t/m/g/z5;->d:Landroid/app/PendingIntent;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 143
    :cond_4
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-boolean v3, v3, Lc/t/m/g/b6$b;->b:Z

    if-nez v3, :cond_5

    .line 144
    iget-object p1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    const/4 v3, 0x1

    iput-boolean v3, p1, Lc/t/m/g/b6$b;->b:Z

    .line 145
    iget-object p1, p0, Lc/t/m/g/b6;->b:Lcom/tencent/map/geolocation/TencentLocationManager;

    invoke-virtual {p1, p0}, Lcom/tencent/map/geolocation/TencentLocationManager;->addLocationListener(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    .line 146
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "GeofenceManager"

    const-string v3, "updateFences, addLocationListener"

    invoke-static {p1, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 147
    :cond_5
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-boolean p1, p1, Lc/t/m/g/b6$b;->b:Z

    if-eqz p1, :cond_6

    .line 149
    iget-object p1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iput-boolean v4, p1, Lc/t/m/g/b6$b;->b:Z

    .line 150
    iget-object p1, p0, Lc/t/m/g/b6;->b:Lcom/tencent/map/geolocation/TencentLocationManager;

    invoke-virtual {p1, p0}, Lcom/tencent/map/geolocation/TencentLocationManager;->removeLocationListener(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    .line 151
    invoke-virtual {p0}, Lc/t/m/g/b6;->h()V

    .line 152
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "GeofenceManager"

    const-string v3, "updateFences, removeLocationListener"

    invoke-static {p1, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    :cond_6
    :goto_1
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 157
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    .line 158
    invoke-virtual {p0, v1}, Lc/t/m/g/b6;->b(Landroid/app/PendingIntent;)V

    goto :goto_2

    .line 160
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    .line 161
    invoke-virtual {p0, v0}, Lc/t/m/g/b6;->a(Landroid/app/PendingIntent;)V

    goto :goto_3

    :cond_8
    return-void

    :catchall_0
    move-exception p1

    .line 162
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public b()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/b6;->e:Z

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/b6;->f()V

    .line 3
    iget-object v0, p0, Lc/t/m/g/b6;->a:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x1

    .line 4
    iput-boolean v0, p0, Lc/t/m/g/b6;->e:Z

    :cond_0
    return-void
.end method

.method public final b(Landroid/app/PendingIntent;)V
    .locals 3

    .line 44
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendIntentExit: pendingIntent="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeofenceManager"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "entering"

    const/4 v2, 0x0

    .line 47
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 48
    invoke-virtual {p0, p1, v0}, Lc/t/m/g/b6;->a(Landroid/app/PendingIntent;Landroid/content/Intent;)V

    return-void
.end method

.method public final b(Lcom/tencent/map/geolocation/TencentGeofence;Landroid/app/PendingIntent;)V
    .locals 6

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeFence: fence="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", intent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeofenceManager"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_0
    iget-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    monitor-enter v0

    .line 8
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object v1, v1, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    .line 9
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 10
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 11
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/z5;

    .line 12
    iget-object v3, v2, Lc/t/m/g/z5;->d:Landroid/app/PendingIntent;

    invoke-virtual {v3, p2}, Landroid/app/PendingIntent;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-nez p1, :cond_2

    .line 16
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 19
    :cond_2
    iget-object v3, v2, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {p1, v3}, Lcom/tencent/map/geolocation/TencentGeofence;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 20
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 21
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    const-string v3, "GeofenceManager"

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "remove fence: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const-string p1, "removeFence: --> schedule update fence"

    .line 26
    invoke-virtual {p0, p1}, Lc/t/m/g/b6;->d(Ljava/lang/String;)V

    .line 27
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public b(Ljava/lang/String;)V
    .locals 3

    .line 28
    invoke-virtual {p0}, Lc/t/m/g/b6;->a()V

    .line 29
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeFence: tag="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeofenceManager"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_0
    iget-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    monitor-enter v0

    .line 32
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object v1, v1, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    .line 33
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 34
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 35
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/z5;

    .line 36
    iget-object v2, v2, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    if-eqz v2, :cond_2

    .line 37
    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 38
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 41
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeFence: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " removed --> schedule update fence"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/t/m/g/b6;->d(Ljava/lang/String;)V

    .line 43
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final c()Landroid/location/Location;
    .locals 10

    .line 5
    iget-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object v1, v0, Lc/t/m/g/b6$b;->c:Landroid/location/Location;

    .line 6
    iget-object v0, v0, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    if-nez v1, :cond_0

    .line 7
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 8
    iget-object v0, p0, Lc/t/m/g/b6;->b:Lcom/tencent/map/geolocation/TencentLocationManager;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationManager;->getLastKnownLocation()Lcom/tencent/map/geolocation/TencentLocation;

    move-result-object v0

    const/4 v1, 0x0

    .line 9
    invoke-static {v0, v1}, Lc/t/m/g/a6;->a(Lcom/tencent/map/geolocation/TencentLocation;Z)Landroid/location/Location;

    move-result-object v1

    :cond_0
    const-string v0, "GeofenceManager"

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 14
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "location is null"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object v2

    .line 19
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 20
    invoke-virtual {v1}, Landroid/location/Location;->getTime()J

    move-result-wide v5

    sub-long v5, v3, v5

    const-wide/32 v7, 0xea60

    cmp-long v9, v5, v7

    if-ltz v9, :cond_4

    .line 21
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "location timeout, "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/location/Location;->getTime()J

    move-result-wide v6

    sub-long/2addr v3, v6

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-object v2

    :cond_4
    return-object v1
.end method

.method public final c(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-boolean v0, v0, Lc/t/m/g/b6$b;->d:Z

    if-nez v0, :cond_0

    .line 2
    invoke-static {p1}, Lc/t/m/g/b6;->a(Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lc/t/m/g/b6$b;->d:Z

    .line 4
    iget-object p1, p0, Lc/t/m/g/b6;->c:Lc/t/m/g/b6$a;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public d()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tencent/map/geolocation/TencentGeofence;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2
    iget-object v1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    monitor-enter v1

    .line 3
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object v2, v2, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    .line 4
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/t/m/g/z5;

    .line 5
    iget-object v3, v3, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    .line 6
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 8
    :cond_0
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final d(Ljava/lang/String;)V
    .locals 1

    .line 9
    iget-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-boolean v0, v0, Lc/t/m/g/b6$b;->d:Z

    if-nez v0, :cond_0

    .line 10
    invoke-static {p1}, Lc/t/m/g/b6;->a(Ljava/lang/String;)V

    .line 11
    iget-object p1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lc/t/m/g/b6$b;->d:Z

    .line 12
    iget-object p1, p0, Lc/t/m/g/b6;->c:Lc/t/m/g/b6$a;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 4

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.tencent.map.geolocation.wakeup"

    .line 5
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.ACTION_POWER_DISCONNECTED"

    .line 7
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 9
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 11
    iget-object v1, p0, Lc/t/m/g/b6;->a:Landroid/content/Context;

    iget-object v2, p0, Lc/t/m/g/b6;->c:Lc/t/m/g/b6$a;

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v0, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method public f()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/b6;->a()V

    .line 2
    iget-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    monitor-enter v0

    .line 3
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object v1, v1, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const-string v1, "removeAllFence: --> schedule update fence"

    .line 4
    invoke-virtual {p0, v1}, Lc/t/m/g/b6;->d(Ljava/lang/String;)V

    .line 5
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final g()V
    .locals 7

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 2
    iget-object v2, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-object v2, v2, Lc/t/m/g/b6$b;->a:Ljava/util/List;

    .line 3
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 4
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 5
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/t/m/g/z5;

    .line 6
    iget-wide v4, v3, Lc/t/m/g/z5;->c:J

    cmp-long v6, v4, v0

    if-gez v6, :cond_0

    .line 7
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 8
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "remove expired fence, "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v3, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v3}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "GeofenceManager"

    invoke-static {v4, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final h()V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    invoke-virtual {v0}, Lc/t/m/g/b6$b;->a()V

    return-void
.end method

.method public onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 1
    invoke-static {p1, v0}, Lc/t/m/g/a6;->a(Lcom/tencent/map/geolocation/TencentLocation;Z)Landroid/location/Location;

    move-result-object v1

    .line 2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "GeofenceManager"

    const-string v3, "onLocationChanged geofence"

    invoke-static {v2, v3}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_3

    if-eqz p2, :cond_1

    goto :goto_0

    .line 9
    :cond_1
    iget-object p1, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    monitor-enter p1

    .line 10
    :try_start_0
    iget-object p2, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iget-boolean p2, p2, Lc/t/m/g/b6$b;->b:Z

    if-eqz p2, :cond_2

    .line 11
    iget-object p2, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    iput-object v1, p2, Lc/t/m/g/b6$b;->c:Landroid/location/Location;

    :cond_2
    const-string p2, "onLocationChanged: fresh location got --> update fences"

    .line 14
    invoke-static {p2}, Lc/t/m/g/b6;->a(Ljava/lang/String;)V

    .line 15
    iget-object p2, p0, Lc/t/m/g/b6;->c:Lc/t/m/g/b6$a;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeMessages(I)V

    .line 16
    invoke-virtual {p0, v0}, Lc/t/m/g/b6;->a(Z)V

    .line 17
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    .line 18
    :cond_3
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "location error, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "GeofenceManager"

    invoke-static {p2, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object p2, p0, Lc/t/m/g/b6;->d:Lc/t/m/g/b6$b;

    monitor-enter p2

    .line 4
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/b6;->c()Landroid/location/Location;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "android.intent.action.SCREEN_ON"

    .line 5
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    const-string p1, "onReceive: screen_on and no_fresh_location --> schedule update fence"

    .line 7
    invoke-virtual {p0, p1}, Lc/t/m/g/b6;->c(Ljava/lang/String;)V

    .line 35
    :cond_1
    monitor-exit p2

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onSendFinished(Landroid/app/PendingIntent;Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onStatusUpdate(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    return-void
.end method
