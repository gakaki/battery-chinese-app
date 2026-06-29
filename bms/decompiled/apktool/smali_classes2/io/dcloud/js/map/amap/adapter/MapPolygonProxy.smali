.class public Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;
.super Ljava/lang/Object;
.source "MapPolygonProxy.java"


# instance fields
.field private mFillColor:I

.field private mFillOpacity:F

.field private mJsId:Ljava/lang/String;

.field private mLineWidth:F

.field private mMapPoints:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ">;"
        }
    .end annotation
.end field

.field mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

.field private mScale:F

.field private mStrokeColor:I

.field private mStrokeOpacity:F


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;F)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pMapPoints",
            "scale"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ">;F)V"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x1000000

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeColor:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeOpacity:F

    const/high16 v0, 0x40a00000    # 5.0f

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mLineWidth:F

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillColor:I

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillOpacity:F

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPoints:Ljava/util/ArrayList;

    iput p2, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mScale:F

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

    .line 166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPoints:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 167
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPoints:Ljava/util/ArrayList;

    .line 168
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 169
    invoke-virtual {v2}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getPolygonOptions()Lcom/amap/api/maps/model/PolygonOptions;
    .locals 4

    .line 157
    new-instance v0, Lcom/amap/api/maps/model/PolygonOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolygonOptions;-><init>()V

    .line 158
    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->createRectangle()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolygonOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolygonOptions;

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeColor:I

    iget v2, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeOpacity:F

    float-to-double v2, v2

    .line 159
    invoke-direct {p0, v1, v2, v3}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->combineOpacity(ID)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolygonOptions;->strokeColor(I)Lcom/amap/api/maps/model/PolygonOptions;

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillColor:I

    iget v2, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillOpacity:F

    float-to-double v2, v2

    .line 160
    invoke-direct {p0, v1, v2, v3}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->combineOpacity(ID)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolygonOptions;->fillColor(I)Lcom/amap/api/maps/model/PolygonOptions;

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mLineWidth:F

    iget v2, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mScale:F

    mul-float v1, v1, v2

    .line 161
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolygonOptions;->strokeWidth(F)Lcom/amap/api/maps/model/PolygonOptions;

    return-object v0
.end method


# virtual methods
.method public getFillColor()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillColor:I

    return v0
.end method

.method public getFillOpacity()F
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillOpacity:F

    return v0
.end method

.method public getLineWidth()F
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mLineWidth:F

    return v0
.end method

.method public getPolygon()Lcom/amap/api/maps/model/Polygon;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

    return-object v0
.end method

.method public getStrokeColor()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeColor:I

    return v0
.end method

.method public getStrokeOpacity()F
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeOpacity:F

    return v0
.end method

.method public initMapPolygon(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapview"
        }
    .end annotation

    .line 73
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->getPolygonOptions()Lcom/amap/api/maps/model/PolygonOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->addPolygon(Lcom/amap/api/maps/model/PolygonOptions;)Lcom/amap/api/maps/model/Polygon;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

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

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillColor:I

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillOpacity:F

    float-to-double v1, v1

    .line 140
    invoke-direct {p0, p1, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Polygon;->setFillColor(I)V

    :cond_0
    return-void
.end method

.method public setFillOpacity(F)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pFillOpacity"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillOpacity:F

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mFillColor:I

    float-to-double v2, p1

    .line 153
    invoke-direct {p0, v1, v2, v3}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Polygon;->setFillColor(I)V

    :cond_0
    return-void
.end method

.method public setLineWidth(F)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pLineWidth"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mLineWidth:F

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mScale:F

    mul-float p1, p1, v1

    .line 126
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Polygon;->setStrokeWidth(F)V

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
            "pAryPoint"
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

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPoints:Ljava/util/ArrayList;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

    if-eqz p1, :cond_0

    .line 90
    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->createRectangle()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Polygon;->setPoints(Ljava/util/List;)V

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

    add-int/2addr p1, v0

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeColor:I

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeOpacity:F

    float-to-double v1, v1

    .line 99
    invoke-direct {p0, p1, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Polygon;->setStrokeColor(I)V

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

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeOpacity:F

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mMapPolygonImpl:Lcom/amap/api/maps/model/Polygon;

    if-eqz v0, :cond_0

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->mStrokeColor:I

    float-to-double v2, p1

    .line 112
    invoke-direct {p0, v1, v2, v3}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->combineOpacity(ID)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Polygon;->setStrokeColor(I)V

    :cond_0
    return-void
.end method
