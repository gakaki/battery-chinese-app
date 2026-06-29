.class public final Lcom/amap/api/col/3sl/dt;
.super Ljava/lang/Object;
.source "SegmentsIntersect.java"


# direct methods
.method private static a(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)D
    .locals 8

    .line 44
    iget-wide v0, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v2, p2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    sub-double/2addr v0, v2

    .line 45
    iget-wide v2, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v4, p2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    sub-double/2addr v2, v4

    .line 47
    iget-wide v4, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v6, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    sub-double/2addr v4, v6

    .line 48
    iget-wide v6, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide p0, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    sub-double/2addr v6, p0

    mul-double v2, v2, v4

    mul-double v6, v6, v0

    sub-double/2addr v2, v6

    return-wide v2
.end method

.method public static a(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Z
    .locals 12

    .line 84
    invoke-static {p2, p3, p0}, Lcom/amap/api/col/3sl/dt;->a(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)D

    move-result-wide v0

    .line 85
    invoke-static {p2, p3, p1}, Lcom/amap/api/col/3sl/dt;->a(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)D

    move-result-wide v2

    .line 86
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/dt;->a(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)D

    move-result-wide v4

    .line 87
    invoke-static {p0, p1, p3}, Lcom/amap/api/col/3sl/dt;->a(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)D

    move-result-wide v6

    const/4 v8, 0x1

    const-wide/16 v9, 0x0

    cmpl-double v11, v0, v9

    if-lez v11, :cond_0

    cmpg-double v11, v2, v9

    if-ltz v11, :cond_1

    :cond_0
    cmpg-double v11, v0, v9

    if-gez v11, :cond_4

    cmpl-double v11, v2, v9

    if-lez v11, :cond_4

    :cond_1
    cmpl-double v11, v4, v9

    if-lez v11, :cond_2

    cmpg-double v11, v6, v9

    if-ltz v11, :cond_3

    :cond_2
    cmpg-double v11, v4, v9

    if-gez v11, :cond_4

    cmpl-double v11, v6, v9

    if-lez v11, :cond_4

    :cond_3
    return v8

    :cond_4
    cmpl-double v11, v0, v9

    if-nez v11, :cond_5

    .line 92
    invoke-static {p2, p3, p0}, Lcom/amap/api/col/3sl/dt;->b(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Z

    move-result v0

    if-eqz v0, :cond_5

    return v8

    :cond_5
    cmpl-double v0, v2, v9

    if-nez v0, :cond_6

    .line 94
    invoke-static {p2, p3, p1}, Lcom/amap/api/col/3sl/dt;->b(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Z

    move-result v0

    if-eqz v0, :cond_6

    return v8

    :cond_6
    cmpl-double v0, v4, v9

    if-nez v0, :cond_7

    .line 96
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/dt;->b(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Z

    move-result p2

    if-eqz p2, :cond_7

    return v8

    :cond_7
    cmpl-double p2, v6, v9

    if-nez p2, :cond_8

    .line 98
    invoke-static {p0, p1, p3}, Lcom/amap/api/col/3sl/dt;->b(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Z

    move-result p0

    if-eqz p0, :cond_8

    return v8

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private static b(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Z
    .locals 12

    .line 63
    iget-wide v0, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    sub-double/2addr v0, v2

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v0, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    goto :goto_0

    :cond_0
    iget-wide v0, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 64
    :goto_0
    iget-wide v4, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v6, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    sub-double/2addr v4, v6

    cmpg-double v6, v4, v2

    if-gez v6, :cond_1

    iget-wide v4, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    goto :goto_1

    :cond_1
    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 65
    :goto_1
    iget-wide v6, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v8, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    sub-double/2addr v6, v8

    cmpl-double v8, v6, v2

    if-lez v8, :cond_2

    iget-wide v6, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    goto :goto_2

    :cond_2
    iget-wide v6, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 66
    :goto_2
    iget-wide v8, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v10, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    sub-double/2addr v8, v10

    cmpg-double v10, v8, v2

    if-gez v10, :cond_3

    iget-wide p0, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    goto :goto_3

    :cond_3
    iget-wide p0, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 67
    :goto_3
    iget-wide v2, p2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    cmpg-double v8, v4, v2

    if-gtz v8, :cond_4

    iget-wide v2, p2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    cmpg-double v4, v2, v0

    if-gtz v4, :cond_4

    iget-wide v0, p2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    cmpg-double v2, p0, v0

    if-gtz v2, :cond_4

    iget-wide p0, p2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    cmpg-double p2, p0, v6

    if-gtz p2, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method
