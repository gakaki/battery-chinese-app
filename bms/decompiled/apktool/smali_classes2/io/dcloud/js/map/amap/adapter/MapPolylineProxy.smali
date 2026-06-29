.class public Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;
.super Ljava/lang/Object;
.source "MapPolylineProxy.java"


# instance fields
.field private mJsId:Ljava/lang/String;

.field private mLineWidth:I

.field private mMapPoints:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ">;"
        }
    .end annotation
.end field

.field mMapPolylineImpl:Lcom/amap/api/maps/model/Polyline;

.field private mStrokeColor:I

.field private mStrokeOpacity:F


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapPoints"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ">;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x1000000

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeColor:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeOpacity:F

    const/4 v0, 0x5

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mLineWidth:I

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPolylineImpl:Lcom/amap/api/maps/model/Polyline;

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPoints:Ljava/util/ArrayList;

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

.method private createRectangle()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPoints:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 70
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPoints:Ljava/util/ArrayList;

    .line 71
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 72
    invoke-virtual {v2}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getNewGraphic()Lcom/amap/api/maps/model/PolylineOptions;
    .locals 5

    .line 129
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mLineWidth:I

    int-to-float v1, v1

    .line 130
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeOpacity:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_0

    iget v2, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeColor:I

    float-to-double v3, v1

    .line 132
    invoke-direct {p0, v2, v3, v4}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->combineOpacity(ID)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    goto :goto_0

    :cond_0
    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeColor:I

    .line 134
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    .line 136
    :goto_0
    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->createRectangle()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    return-object v0
.end method


# virtual methods
.method public getLineWidth()F
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mLineWidth:I

    int-to-float v0, v0

    return v0
.end method

.method public getPolyline()Lcom/amap/api/maps/model/Polyline;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPolylineImpl:Lcom/amap/api/maps/model/Polyline;

    return-object v0
.end method

.method public getStrokeColor()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeColor:I

    return v0
.end method

.method public getStrokeOpacity()F
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeOpacity:F

    return v0
.end method

.method public initMapPolyline(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    .line 65
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->getNewGraphic()Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->addPolyline(Lcom/amap/api/maps/model/PolylineOptions;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPolylineImpl:Lcom/amap/api/maps/model/Polyline;

    return-void
.end method

.method public setLineWidth(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pLineWidth"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mLineWidth:I

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPolylineImpl:Lcom/amap/api/maps/model/Polyline;

    if-eqz v0, :cond_0

    int-to-float p1, p1

    .line 125
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Polyline;->setWidth(F)V

    :cond_0
    return-void
.end method

.method public setPath(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapPoints"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPoints:Ljava/util/ArrayList;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPolylineImpl:Lcom/amap/api/maps/model/Polyline;

    if-eqz p1, :cond_0

    .line 88
    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->createRectangle()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Polyline;->setPoints(Ljava/util/List;)V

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

    const/high16 v0, -0x78000000

    or-int/2addr p1, v0

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeColor:I

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPolylineImpl:Lcom/amap/api/maps/model/Polyline;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeOpacity:F

    float-to-double v1, v1

    .line 99
    invoke-direct {p0, p1, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Polyline;->setColor(I)V

    :cond_0
    return-void
.end method

.method public setStrokeOpacity(F)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pStrokeOpacity"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeOpacity:F

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mMapPolylineImpl:Lcom/amap/api/maps/model/Polyline;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->mStrokeColor:I

    float-to-double v2, p1

    .line 112
    invoke-direct {p0, v1, v2, v3}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Polyline;->setColor(I)V

    :cond_0
    return-void
.end method
