.class public Lio/dcloud/js/map/amap/adapter/MapPoint;
.super Ljava/lang/Object;
.source "MapPoint.java"


# instance fields
.field private mLatitude:F

.field private mLongitude:F


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pLatitude",
            "pLongitude"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    iput p2, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLongitude:F

    .line 41
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLatitude:F

    return-void
.end method


# virtual methods
.method public getLatLng()Lcom/amap/api/maps/model/LatLng;
    .locals 5

    .line 73
    :try_start_0
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLatitude:F

    float-to-double v1, v1

    iget v3, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLongitude:F

    float-to-double v3, v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 75
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 77
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    const-wide v1, 0x4043f3b7414a4d2bL    # 39.90403

    const-wide v3, 0x405d1a14e3bcd35bL    # 116.407525

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    return-object v0
.end method

.method public getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;
    .locals 5

    .line 82
    :try_start_0
    new-instance v0, Lcom/amap/api/services/core/LatLonPoint;

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLatitude:F

    float-to-double v1, v1

    iget v3, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLongitude:F

    float-to-double v3, v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 84
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 86
    new-instance v0, Lcom/amap/api/services/core/LatLonPoint;

    const-wide v1, 0x4043f3b7414a4d2bL    # 39.90403

    const-wide v3, 0x405d1a14e3bcd35bL    # 116.407525

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    return-object v0
.end method

.method public getLatitude()D
    .locals 2

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLatitude:F

    float-to-double v0, v0

    return-wide v0
.end method

.method public getLongitude()D
    .locals 2

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLongitude:F

    float-to-double v0, v0

    return-wide v0
.end method

.method public setLatitude(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pLatitude"
        }
    .end annotation

    .line 67
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLatitude:F

    return-void
.end method

.method public setLongitude(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pLongitude"
        }
    .end annotation

    .line 55
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPoint;->mLongitude:F

    return-void
.end method
