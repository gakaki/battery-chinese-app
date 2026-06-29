.class public Lio/dcloud/js/map/amap/adapter/MapCircleProxy;
.super Ljava/lang/Object;
.source "MapCircleProxy.java"


# instance fields
.field private mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

.field private mFillColor:I

.field private mFillOpacity:D

.field private mJsId:Ljava/lang/String;

.field private mLineWidth:D

.field mMapCircle:Lcom/amap/api/maps/model/Circle;

.field private mRadius:D

.field private mStrokeColor:I

.field private mStrokeOpacity:D


# direct methods
.method public constructor <init>(Lio/dcloud/js/map/amap/adapter/MapPoint;D)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pCen",
            "pRad"
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x1000000

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeColor:I

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    iput-wide v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeOpacity:D

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillColor:I

    const-wide/high16 v0, 0x4014000000000000L    # 5.0

    iput-wide v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mLineWidth:D

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    iput-wide p2, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mRadius:D

    return-void
.end method

.method private combineOpacity(ID)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "color",
            "opacity"
        }
    .end annotation

    const-wide v0, 0x406fe00000000000L    # 255.0

    mul-double p2, p2, v0

    double-to-int p2, p2

    shl-int/lit8 p2, p2, 0x18

    add-int/2addr p2, p1

    return p2
.end method

.method private getCircleOptions()Lcom/amap/api/maps/model/CircleOptions;
    .locals 4

    .line 182
    new-instance v0, Lcom/amap/api/maps/model/CircleOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/CircleOptions;-><init>()V

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {v1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CircleOptions;->center(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v0

    iget-wide v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mRadius:D

    .line 183
    invoke-virtual {v0, v1, v2}, Lcom/amap/api/maps/model/CircleOptions;->radius(D)Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeColor:I

    iget-wide v2, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeOpacity:D

    invoke-direct {p0, v1, v2, v3}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->combineOpacity(ID)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CircleOptions;->strokeColor(I)Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillColor:I

    iget-wide v2, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillOpacity:D

    .line 184
    invoke-direct {p0, v1, v2, v3}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->combineOpacity(ID)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CircleOptions;->fillColor(I)Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v0

    iget-wide v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mLineWidth:D

    double-to-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CircleOptions;->strokeWidth(F)Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getCenter()Lio/dcloud/js/map/amap/adapter/MapPoint;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    return-object v0
.end method

.method public getCircle()Lcom/amap/api/maps/model/Circle;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    return-object v0
.end method

.method public getFillColor()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillColor:I

    return v0
.end method

.method public getFillOpacity()D
    .locals 2

    iget-wide v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillOpacity:D

    return-wide v0
.end method

.method public getLineWidth()D
    .locals 2

    iget-wide v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mLineWidth:D

    return-wide v0
.end method

.method public getRadius()D
    .locals 2

    iget-wide v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mRadius:D

    return-wide v0
.end method

.method public getStrokeColor()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeColor:I

    return v0
.end method

.method public getStrokeOpacity()D
    .locals 2

    iget-wide v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeOpacity:D

    return-wide v0
.end method

.method public initMapCircle(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapview"
        }
    .end annotation

    .line 178
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->getCircleOptions()Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->addCircle(Lcom/amap/api/maps/model/CircleOptions;)Lcom/amap/api/maps/model/Circle;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    return-void
.end method

.method public setCenter(Lio/dcloud/js/map/amap/adapter/MapPoint;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pCenter"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Circle;->setCenter(Lcom/amap/api/maps/model/LatLng;)V

    :cond_0
    return-void
.end method

.method public setFillColor(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pFillColor"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillColor:I

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    iget-wide v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillOpacity:D

    .line 140
    invoke-direct {p0, p1, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Circle;->setFillColor(I)V

    :cond_0
    return-void
.end method

.method public setFillOpacity(D)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pFillOpacity"
        }
    .end annotation

    iput-wide p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillOpacity:D

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mFillColor:I

    .line 155
    invoke-direct {p0, v1, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Circle;->setFillColor(I)V

    :cond_0
    return-void
.end method

.method public setLineWidth(D)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pLineWidth"
        }
    .end annotation

    iput-wide p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mLineWidth:D

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    double-to-int p1, p1

    int-to-float p1, p1

    .line 174
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Circle;->setStrokeWidth(F)V

    :cond_0
    return-void
.end method

.method public setRadius(D)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pRadius"
        }
    .end annotation

    iput-wide p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mRadius:D

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/Circle;->setRadius(D)V

    :cond_0
    return-void
.end method

.method public setStrokeColor(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pStrokeColor"
        }
    .end annotation

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeColor:I

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    iget-wide v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeOpacity:D

    .line 95
    invoke-direct {p0, p1, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Circle;->setStrokeColor(I)V

    :cond_0
    return-void
.end method

.method public setStrokeOpacity(D)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pStrokeOpacity"
        }
    .end annotation

    iput-wide p1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeOpacity:D

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mMapCircle:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->mStrokeColor:I

    .line 125
    invoke-direct {p0, v1, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Circle;->setStrokeColor(I)V

    :cond_0
    return-void
.end method
