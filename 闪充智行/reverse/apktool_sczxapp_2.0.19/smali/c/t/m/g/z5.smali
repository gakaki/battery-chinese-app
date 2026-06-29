.class public Lc/t/m/g/z5;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public final a:Lcom/tencent/map/geolocation/TencentGeofence;

.field public final b:Landroid/location/Location;

.field public final c:J

.field public final d:Landroid/app/PendingIntent;

.field public final e:I

.field public f:I

.field public g:D

.field public h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/tencent/map/geolocation/TencentGeofence;JLjava/lang/String;Landroid/app/PendingIntent;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p4, 0x0

    .line 2
    iput p4, p0, Lc/t/m/g/z5;->f:I

    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 3
    iput-wide v0, p0, Lc/t/m/g/z5;->g:D

    .line 5
    iput-object p1, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    .line 6
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getType()I

    move-result p4

    iput p4, p0, Lc/t/m/g/z5;->e:I

    .line 7
    iput-wide p2, p0, Lc/t/m/g/z5;->c:J

    .line 9
    iput-object p5, p0, Lc/t/m/g/z5;->d:Landroid/app/PendingIntent;

    .line 11
    new-instance p2, Landroid/location/Location;

    const-string p3, ""

    invoke-direct {p2, p3}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lc/t/m/g/z5;->b:Landroid/location/Location;

    if-nez p4, :cond_0

    .line 15
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getCircleFence()Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    move-result-object p2

    invoke-virtual {p2}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->getLatitude()D

    move-result-wide p2

    .line 16
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getCircleFence()Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->getLongitude()D

    move-result-wide p4

    goto :goto_1

    .line 19
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getPolygonFence()Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;->getPointList()Ljava/util/List;

    move-result-object p1

    .line 20
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    .line 21
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 p3, 0x0

    move-wide v0, p3

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    .line 22
    invoke-virtual {p5}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLatitude()D

    move-result-wide v2

    add-double/2addr v0, v2

    .line 23
    invoke-virtual {p5}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;->getLongitude()D

    move-result-wide v2

    add-double/2addr p3, v2

    goto :goto_0

    :cond_1
    int-to-double p1, p2

    div-double/2addr v0, p1

    div-double p4, p3, p1

    move-wide p2, v0

    .line 29
    :goto_1
    iget-object p1, p0, Lc/t/m/g/z5;->b:Landroid/location/Location;

    invoke-virtual {p1, p2, p3}, Landroid/location/Location;->setLatitude(D)V

    .line 30
    iget-object p1, p0, Lc/t/m/g/z5;->b:Landroid/location/Location;

    invoke-virtual {p1, p4, p5}, Landroid/location/Location;->setLongitude(D)V

    .line 31
    iget-object p1, p0, Lc/t/m/g/z5;->b:Landroid/location/Location;

    const-wide/16 p2, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/location/Location;->setTime(J)V

    .line 32
    iget-object p1, p0, Lc/t/m/g/z5;->b:Landroid/location/Location;

    const p2, -0x457ced91    # -0.001f

    invoke-virtual {p1, p2}, Landroid/location/Location;->setSpeed(F)V

    return-void
.end method


# virtual methods
.method public a()F
    .locals 3

    .line 31
    iget-object v0, p0, Lc/t/m/g/z5;->b:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getSpeed()F

    move-result v0

    const v1, -0x457ced91    # -0.001f

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_0

    return v1

    :cond_0
    const/high16 v1, 0x41c80000    # 25.0f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_1

    return v1

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public a(Landroid/location/Location;)I
    .locals 10

    .line 1
    iget-object v0, p0, Lc/t/m/g/z5;->h:Ljava/lang/Object;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return v1

    .line 4
    :cond_0
    iput-object p1, p0, Lc/t/m/g/z5;->h:Ljava/lang/Object;

    .line 6
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    iget-object v0, p0, Lc/t/m/g/z5;->b:Landroid/location/Location;

    .line 7
    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v6

    iget-object v0, p0, Lc/t/m/g/z5;->b:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v8

    .line 8
    invoke-static/range {v2 .. v9}, Lc/t/m/g/m8;->a(DDDD)D

    move-result-wide v2

    iput-wide v2, p0, Lc/t/m/g/z5;->g:D

    .line 12
    iget v0, p0, Lc/t/m/g/z5;->e:I

    const-string v4, "GeofenceState"

    const/4 v5, 0x1

    if-nez v0, :cond_2

    .line 13
    iget-object p1, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getCircleFence()Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence$CircleFence;->getRadius()F

    move-result p1

    float-to-double v6, p1

    cmpg-double p1, v2, v6

    if-gtz p1, :cond_1

    const/4 p1, 0x1

    goto/16 :goto_0

    :cond_1
    const/4 p1, 0x0

    goto/16 :goto_0

    .line 15
    :cond_2
    new-instance v0, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    invoke-direct {v0, v2, v3, v6, v7}, Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;-><init>(DD)V

    iget-object v2, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence;->getPolygonFence()Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    move-result-object v2

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;->getPointList()Ljava/util/List;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/b6;->a(Lcom/tencent/map/geolocation/TencentGeofence$FencePoint;Ljava/util/List;)Z

    move-result v0

    .line 16
    invoke-virtual {p0}, Lc/t/m/g/z5;->b()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 17
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v3}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", self:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, ", edge:"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence;->getPolygonFence()Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentGeofence$PolygonFence;->getPointList()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is polygon? "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    move p1, v0

    .line 21
    :goto_0
    invoke-virtual {p0}, Lc/t/m/g/z5;->b()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentGeofence;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is in? "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    :cond_5
    iget v0, p0, Lc/t/m/g/z5;->f:I

    if-eqz p1, :cond_6

    .line 25
    iput v5, p0, Lc/t/m/g/z5;->f:I

    if-eq v0, v5, :cond_7

    return v5

    :cond_6
    const/4 p1, 0x2

    .line 30
    iput p1, p0, Lc/t/m/g/z5;->f:I

    if-ne v0, v5, :cond_7

    return p1

    :cond_7
    return v1
.end method

.method public final b()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    .line 1
    iget v0, p0, Lc/t/m/g/z5;->f:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_0

    const-string v0, "?"

    goto :goto_0

    :cond_0
    const-string v0, "OUT"

    goto :goto_0

    :cond_1
    const-string v0, "IN"

    .line 11
    :goto_0
    iget v3, p0, Lc/t/m/g/z5;->e:I

    const/4 v4, 0x0

    if-nez v3, :cond_2

    .line 12
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v5, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    .line 13
    invoke-virtual {v5}, Lcom/tencent/map/geolocation/TencentGeofence;->toString()Ljava/lang/String;

    move-result-object v5

    iget-wide v6, p0, Lc/t/m/g/z5;->g:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {p0}, Lc/t/m/g/z5;->a()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v5, v8, v4

    aput-object v6, v8, v2

    aput-object v7, v8, v1

    const/4 v1, 0x3

    aput-object v0, v8, v1

    const-string v0, "%s dist=%5gm speed=%.2fm/s state=%s"

    .line 14
    invoke-static {v3, v0, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 17
    :cond_2
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v5, p0, Lc/t/m/g/z5;->a:Lcom/tencent/map/geolocation/TencentGeofence;

    .line 18
    invoke-virtual {v5}, Lcom/tencent/map/geolocation/TencentGeofence;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v5, v1, v4

    aput-object v0, v1, v2

    const-string v0, "%s state=%s"

    .line 19
    invoke-static {v3, v0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
