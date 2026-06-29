.class public Lc/t/m/g/s8;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static volatile g:Lc/t/m/g/s8;


# instance fields
.field public a:Lc/t/m/g/d6;

.field public b:Lcom/tencent/map/geolocation/TencentLocationManager;

.field public c:Lc/t/m/g/v5;

.field public d:Lc/t/m/g/t8;

.field public e:Lc/t/m/g/t8;

.field public final f:Lcom/tencent/map/geolocation/TencentLocationListener;


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget-object v0, Lc/t/m/g/t8;->l:Lc/t/m/g/t8;

    iput-object v0, p0, Lc/t/m/g/s8;->d:Lc/t/m/g/t8;

    .line 3
    iput-object v0, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    .line 113
    new-instance v0, Lc/t/m/g/s8$a;

    invoke-direct {v0, p0}, Lc/t/m/g/s8$a;-><init>(Lc/t/m/g/s8;)V

    iput-object v0, p0, Lc/t/m/g/s8;->f:Lcom/tencent/map/geolocation/TencentLocationListener;

    .line 114
    iput-object p1, p0, Lc/t/m/g/s8;->c:Lc/t/m/g/v5;

    .line 115
    invoke-virtual {p1}, Lc/t/m/g/v5;->f()Lc/t/m/g/y7;

    move-result-object v0

    invoke-interface {v0}, Lc/t/m/g/y7;->a()Lc/t/m/g/d6;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/s8;->a:Lc/t/m/g/d6;

    .line 117
    iget-object p1, p1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/tencent/map/geolocation/TencentLocationManager;->getInstance(Landroid/content/Context;)Lcom/tencent/map/geolocation/TencentLocationManager;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/s8;->b:Lcom/tencent/map/geolocation/TencentLocationManager;

    return-void
.end method

.method public static a(Lc/t/m/g/v5;)Lc/t/m/g/s8;
    .locals 2

    .line 3
    sget-object v0, Lc/t/m/g/s8;->g:Lc/t/m/g/s8;

    if-nez v0, :cond_1

    .line 4
    const-class v0, Lc/t/m/g/s8;

    monitor-enter v0

    .line 5
    :try_start_0
    sget-object v1, Lc/t/m/g/s8;->g:Lc/t/m/g/s8;

    if-nez v1, :cond_0

    .line 6
    new-instance v1, Lc/t/m/g/s8;

    invoke-direct {v1, p0}, Lc/t/m/g/s8;-><init>(Lc/t/m/g/v5;)V

    sput-object v1, Lc/t/m/g/s8;->g:Lc/t/m/g/s8;

    .line 8
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 10
    :cond_1
    :goto_0
    sget-object p0, Lc/t/m/g/s8;->g:Lc/t/m/g/s8;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/s8;)Lc/t/m/g/t8;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/s8;->d:Lc/t/m/g/t8;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/s8;Lc/t/m/g/t8;)Lc/t/m/g/t8;
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/s8;->d:Lc/t/m/g/t8;

    return-object p1
.end method


# virtual methods
.method public a(I)I
    .locals 1

    .line 11
    iget-object v0, p0, Lc/t/m/g/s8;->c:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->l()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 14
    :cond_0
    iget-object v0, p0, Lc/t/m/g/s8;->a:Lc/t/m/g/d6;

    invoke-interface {v0, p1}, Lc/t/m/g/d6;->startDrEngine(I)I

    move-result p1

    .line 15
    iget-object v0, p0, Lc/t/m/g/s8;->a:Lc/t/m/g/d6;

    invoke-interface {v0}, Lc/t/m/g/d6;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 17
    invoke-virtual {p0}, Lc/t/m/g/s8;->c()V

    :cond_1
    return p1
.end method

.method public a()Lcom/tencent/map/geolocation/TencentLocation;
    .locals 14

    .line 18
    iget-object v0, p0, Lc/t/m/g/s8;->a:Lc/t/m/g/d6;

    invoke-interface {v0}, Lc/t/m/g/d6;->getPosition()[D

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    .line 19
    aget-wide v4, v0, v3

    aget-wide v6, v0, v2

    invoke-static {v4, v5, v6, v7}, Lc/t/m/g/w3;->a(DD)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 20
    new-instance v4, Landroid/location/Location;

    const-string v5, "gps"

    invoke-direct {v4, v5}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 21
    aget-wide v5, v0, v3

    invoke-virtual {v4, v5, v6}, Landroid/location/Location;->setLatitude(D)V

    .line 22
    aget-wide v5, v0, v2

    invoke-virtual {v4, v5, v6}, Landroid/location/Location;->setLongitude(D)V

    .line 23
    new-array v5, v2, [D

    .line 24
    invoke-static {v4, v5}, Lc/t/m/g/m8;->a(Landroid/location/Location;[D)Z

    .line 25
    aget-wide v6, v5, v1

    aput-wide v6, v0, v3

    .line 26
    aget-wide v4, v5, v3

    aput-wide v4, v0, v2

    .line 28
    :cond_0
    new-instance v4, Lc/t/m/g/q8;

    invoke-direct {v4, v0}, Lc/t/m/g/q8;-><init>([D)V

    .line 29
    iget-object v0, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    sget-object v5, Lc/t/m/g/t8;->l:Lc/t/m/g/t8;

    if-ne v0, v5, :cond_1

    .line 30
    new-instance v0, Lc/t/m/g/t8;

    invoke-direct {v0, v4}, Lc/t/m/g/t8;-><init>(Lc/t/m/g/q8;)V

    iput-object v0, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    goto :goto_0

    .line 32
    :cond_1
    invoke-virtual {v0, v4}, Lc/t/m/g/t8;->a(Lc/t/m/g/q8;)V

    .line 33
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget-object v5, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    .line 34
    invoke-virtual {v5}, Lc/t/m/g/t8;->a()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    invoke-virtual {v6}, Lc/t/m/g/t8;->getProvider()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    invoke-virtual {v7}, Lc/t/m/g/t8;->getLatitude()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    iget-object v8, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    .line 35
    invoke-virtual {v8}, Lc/t/m/g/t8;->getLongitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    iget-object v9, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    invoke-virtual {v9}, Lc/t/m/g/t8;->getAltitude()D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    iget-object v10, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    invoke-virtual {v10}, Lc/t/m/g/t8;->getAccuracy()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    iget-object v11, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    .line 36
    invoke-virtual {v11}, Lc/t/m/g/t8;->getBearing()F

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    iget-object v12, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    invoke-virtual {v12}, Lc/t/m/g/t8;->getSpeed()F

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    const/16 v13, 0x8

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v5, v13, v1

    aput-object v6, v13, v3

    aput-object v7, v13, v2

    const/4 v1, 0x3

    aput-object v8, v13, v1

    const/4 v1, 0x4

    aput-object v9, v13, v1

    const/4 v1, 0x5

    aput-object v10, v13, v1

    const/4 v1, 0x6

    aput-object v11, v13, v1

    const/4 v1, 0x7

    aput-object v12, v13, v1

    const-string v1, "update,%d,%s,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f"

    .line 37
    invoke-static {v0, v1, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DR"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    :cond_2
    iget-object v0, p0, Lc/t/m/g/s8;->e:Lc/t/m/g/t8;

    invoke-virtual {v0}, Lc/t/m/g/t8;->a()I

    move-result v0

    const-string v1, "TxDR"

    if-nez v0, :cond_4

    .line 44
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "callback,DR"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :cond_3
    new-instance v0, Lc/t/m/g/t8;

    iget-object v1, p0, Lc/t/m/g/s8;->d:Lc/t/m/g/t8;

    invoke-direct {v0, v1}, Lc/t/m/g/t8;-><init>(Lcom/tencent/map/geolocation/TencentLocation;)V

    .line 46
    invoke-virtual {v0, v4}, Lc/t/m/g/t8;->a(Lc/t/m/g/q8;)V

    return-object v0

    .line 48
    :cond_4
    iget-object v0, p0, Lc/t/m/g/s8;->d:Lc/t/m/g/t8;

    invoke-virtual {v0}, Lc/t/m/g/t8;->a()I

    move-result v0

    if-nez v0, :cond_6

    .line 49
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "callback,SDK"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    :cond_5
    new-instance v0, Lc/t/m/g/t8;

    iget-object v1, p0, Lc/t/m/g/s8;->d:Lc/t/m/g/t8;

    invoke-direct {v0, v1}, Lc/t/m/g/t8;-><init>(Lcom/tencent/map/geolocation/TencentLocation;)V

    return-object v0

    .line 52
    :cond_6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "callback,ERR"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    :cond_7
    sget-object v0, Lc/t/m/g/t8;->l:Lc/t/m/g/t8;

    return-object v0
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/s8;->c:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->l()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 4
    :cond_0
    iget-object v0, p0, Lc/t/m/g/s8;->a:Lc/t/m/g/d6;

    invoke-interface {v0}, Lc/t/m/g/d6;->isSupport()Z

    move-result v0

    return v0
.end method

.method public final c()V
    .locals 3

    .line 1
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationRequest;->create()Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setInterval(J)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    const/4 v1, 0x1

    .line 2
    invoke-virtual {v0, v1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setAllowGPS(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 3
    iget-object v1, p0, Lc/t/m/g/s8;->b:Lcom/tencent/map/geolocation/TencentLocationManager;

    iget-object v2, p0, Lc/t/m/g/s8;->f:Lcom/tencent/map/geolocation/TencentLocationListener;

    invoke-virtual {v1, v0, v2}, Lcom/tencent/map/geolocation/TencentLocationManager;->requestLocationUpdates(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationListener;)I

    move-result v0

    .line 4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "register "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDK"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public d()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/s8;->b:Lcom/tencent/map/geolocation/TencentLocationManager;

    iget-object v1, p0, Lc/t/m/g/s8;->f:Lcom/tencent/map/geolocation/TencentLocationListener;

    invoke-virtual {v0, v1}, Lcom/tencent/map/geolocation/TencentLocationManager;->removeUpdates(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/s8;->a:Lc/t/m/g/d6;

    invoke-interface {v0}, Lc/t/m/g/d6;->terminateDrEngine()V

    return-void
.end method
