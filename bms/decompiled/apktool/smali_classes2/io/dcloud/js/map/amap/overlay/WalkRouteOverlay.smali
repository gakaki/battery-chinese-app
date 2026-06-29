.class public Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;
.super Lio/dcloud/js/map/amap/overlay/RouteOverlay;
.source "WalkRouteOverlay.java"


# instance fields
.field private mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

.field private walkPath:Lcom/amap/api/services/route/WalkPath;

.field private walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/route/WalkPath;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "amap",
            "path",
            "start",
            "end"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 39
    iput-object p2, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    iput-object p3, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->walkPath:Lcom/amap/api/services/route/WalkPath;

    .line 41
    invoke-static {p4}, Lio/dcloud/js/map/amap/overlay/AMapServicesUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    .line 42
    invoke-static {p5}, Lio/dcloud/js/map/amap/overlay/AMapServicesUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    return-void
.end method

.method private addWalkPolyLine(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "latLngFrom",
            "latLngTo"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/amap/api/maps/model/LatLng;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 106
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method

.method private addWalkPolyLine(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pointFrom",
            "pointTo"
        }
    .end annotation

    .line 102
    invoke-static {p1}, Lio/dcloud/js/map/amap/overlay/AMapServicesUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    invoke-static {p2}, Lio/dcloud/js/map/amap/overlay/AMapServicesUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->addWalkPolyLine(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    return-void
.end method

.method private addWalkPolyLines(Lcom/amap/api/services/route/WalkStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "walkStep"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 113
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/js/map/amap/overlay/AMapServicesUtil;->convertArrList(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method

.method private addWalkStationMarkers(Lcom/amap/api/services/route/WalkStep;Lcom/amap/api/maps/model/LatLng;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "walkStep",
            "position"
        }
    .end annotation

    .line 121
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 122
    invoke-virtual {v0, p2}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u65b9\u5411:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 123
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u9053\u8def:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getRoad()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 123
    invoke-virtual {p2, v0}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p2

    .line 125
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getInstruction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-boolean p2, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->nodeIconVisible:Z

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    const/high16 p2, 0x3f000000    # 0.5f

    .line 126
    invoke-virtual {p1, p2, p2}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 121
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V

    return-void
.end method

.method private checkDistanceToNextStep(Lcom/amap/api/services/route/WalkStep;Lcom/amap/api/services/route/WalkStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "walkStep",
            "walkStep1"
        }
    .end annotation

    .line 77
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->getLastWalkPoint(Lcom/amap/api/services/route/WalkStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 78
    invoke-direct {p0, p2}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->getFirstWalkPoint(Lcom/amap/api/services/route/WalkStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    .line 79
    invoke-virtual {p1, p2}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->addWalkPolyLine(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    :cond_0
    return-void
.end method

.method private getFirstWalkPoint(Lcom/amap/api/services/route/WalkStep;)Lcom/amap/api/services/core/LatLonPoint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "walkStep"
        }
    .end annotation

    .line 97
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/core/LatLonPoint;

    return-object p1
.end method

.method private getLastWalkPoint(Lcom/amap/api/services/route/WalkStep;)Lcom/amap/api/services/core/LatLonPoint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "walkStep"
        }
    .end annotation

    .line 89
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/core/LatLonPoint;

    return-object p1
.end method

.method private initPolylineOptions()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-nez v0, :cond_0

    .line 135
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->getWalkBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 140
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 141
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->getWalkColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->getRouteWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method

.method private showPolyline()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 146
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method


# virtual methods
.method public addToMap()V
    .locals 5

    .line 50
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->initPolylineOptions()V

    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->walkPath:Lcom/amap/api/services/route/WalkPath;

    .line 52
    invoke-virtual {v0}, Lcom/amap/api/services/route/WalkPath;->getSteps()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 53
    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 54
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 55
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/route/WalkStep;

    .line 57
    invoke-virtual {v3}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/amap/api/services/core/LatLonPoint;

    .line 56
    invoke-static {v4}, Lio/dcloud/js/map/amap/overlay/AMapServicesUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v4

    .line 59
    invoke-direct {p0, v3, v4}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->addWalkStationMarkers(Lcom/amap/api/services/route/WalkStep;Lcom/amap/api/maps/model/LatLng;)V

    .line 60
    invoke-direct {p0, v3}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->addWalkPolyLines(Lcom/amap/api/services/route/WalkStep;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 63
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    .line 64
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->addStartAndEndMarker()V

    .line 66
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/WalkRouteOverlay;->showPolyline()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 68
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method
