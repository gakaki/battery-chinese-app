.class public Lio/dcloud/js/map/amap/adapter/MapRoute;
.super Ljava/lang/Object;
.source "MapRoute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/js/map/amap/adapter/MapRoute$MapLine;
    }
.end annotation


# instance fields
.field mEnd:Lio/dcloud/js/map/amap/adapter/MapPoint;

.field mMapview:Lio/dcloud/js/map/amap/adapter/DHMapView;

.field private mPaint:Landroid/graphics/Paint;

.field private mRoute:Ljava/lang/Object;

.field mStart:Lio/dcloud/js/map/amap/adapter/MapPoint;

.field mWebview:Lio/dcloud/common/DHInterface/IWebview;

.field private overlay:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapRoute;->initPaint()V

    return-void
.end method

.method private initPaint()V
    .locals 4

    .line 177
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mPaint:Landroid/graphics/Paint;

    .line 178
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mPaint:Landroid/graphics/Paint;

    const/16 v1, 0x72

    const/16 v2, 0xe3

    const/16 v3, 0x36

    .line 179
    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mPaint:Landroid/graphics/Paint;

    const/16 v1, 0xb4

    .line 180
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40b00000    # 5.5f

    .line 181
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mPaint:Landroid/graphics/Paint;

    .line 182
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mPaint:Landroid/graphics/Paint;

    .line 183
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 184
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method


# virtual methods
.method public getRoute()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mRoute:Ljava/lang/Object;

    return-object v0
.end method

.method public initMapRoute(Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pWebview",
            "mapview"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mMapview:Lio/dcloud/js/map/amap/adapter/DHMapView;

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mRoute:Ljava/lang/Object;

    .line 78
    instance-of v0, p2, Lcom/amap/api/services/route/WalkPath;

    if-eqz v0, :cond_0

    .line 79
    move-object v4, p2

    check-cast v4, Lcom/amap/api/services/route/WalkPath;

    .line 80
    new-instance p2, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;

    .line 81
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mMapview:Lio/dcloud/js/map/amap/adapter/DHMapView;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v3

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mStart:Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 82
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v5

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mEnd:Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v6

    move-object v1, p2

    invoke-direct/range {v1 .. v6}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;-><init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/route/WalkPath;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->overlay:Ljava/lang/Object;

    .line 84
    invoke-virtual {p2}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->zoomToSpan()V

    .line 85
    invoke-virtual {p2}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->addToMap()V

    goto :goto_0

    .line 86
    :cond_0
    instance-of v0, p2, Lcom/amap/api/services/route/DrivePath;

    if-eqz v0, :cond_1

    .line 87
    move-object v4, p2

    check-cast v4, Lcom/amap/api/services/route/DrivePath;

    .line 88
    new-instance p2, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;

    .line 89
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mMapview:Lio/dcloud/js/map/amap/adapter/DHMapView;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v3

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mStart:Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 90
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v5

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mEnd:Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v6

    const/4 v7, 0x0

    move-object v1, p2

    invoke-direct/range {v1 .. v7}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;-><init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/route/DrivePath;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;Ljava/util/List;)V

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->overlay:Ljava/lang/Object;

    .line 92
    invoke-virtual {p2}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->zoomToSpan()V

    .line 93
    invoke-virtual {p2}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->addToMap()V

    goto :goto_0

    .line 94
    :cond_1
    instance-of v0, p2, Lcom/amap/api/services/route/BusPath;

    if-eqz v0, :cond_2

    .line 95
    move-object v4, p2

    check-cast v4, Lcom/amap/api/services/route/BusPath;

    .line 96
    new-instance p2, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;

    .line 97
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mMapview:Lio/dcloud/js/map/amap/adapter/DHMapView;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v3

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mStart:Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 98
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v5

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mEnd:Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v6

    move-object v1, p2

    invoke-direct/range {v1 .. v6}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;-><init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/route/BusPath;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->overlay:Ljava/lang/Object;

    .line 100
    invoke-virtual {p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->zoomToSpan()V

    .line 101
    invoke-virtual {p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addToMap()V

    :cond_2
    :goto_0
    return-void
.end method

.method public removeFromMap()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mRoute:Ljava/lang/Object;

    .line 110
    instance-of v1, v0, Lcom/amap/api/services/route/WalkPath;

    if-eqz v1, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->overlay:Ljava/lang/Object;

    .line 111
    check-cast v0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;

    .line 112
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->removeFromMap()V

    goto :goto_0

    .line 113
    :cond_0
    instance-of v1, v0, Lcom/amap/api/services/route/DrivePath;

    if-eqz v1, :cond_1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->overlay:Ljava/lang/Object;

    .line 114
    check-cast v0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;

    .line 115
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->removeFromMap()V

    goto :goto_0

    .line 116
    :cond_1
    instance-of v0, v0, Lcom/amap/api/services/route/BusPath;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->overlay:Ljava/lang/Object;

    .line 117
    check-cast v0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;

    .line 118
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->removeFromMap()V

    :cond_2
    :goto_0
    return-void
.end method

.method public setRoute(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pStart",
            "pEnd"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mStart:Lio/dcloud/js/map/amap/adapter/MapPoint;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mEnd:Lio/dcloud/js/map/amap/adapter/MapPoint;

    return-void
.end method

.method public setRoute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pRoute"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute;->mRoute:Ljava/lang/Object;

    return-void
.end method
