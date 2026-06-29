.class public Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;
.super Lio/dcloud/js/map/amap/overlay/RouteOverlay;
.source "RideRouteOverlay.java"


# instance fields
.field private mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

.field private ridePath:Lcom/amap/api/services/route/RidePath;

.field private walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/route/RidePath;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V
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

    .line 42
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 43
    iput-object p2, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    iput-object p3, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->ridePath:Lcom/amap/api/services/route/RidePath;

    .line 45
    invoke-static {p4}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    .line 46
    invoke-static {p5}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    return-void
.end method

.method private addRidePolyLines(Lcom/amap/api/services/route/RideStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rideStep"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 80
    invoke-virtual {p1}, Lcom/amap/api/services/route/RideStep;->getPolyline()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertArrList(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method

.method private addRideStationMarkers(Lcom/amap/api/services/route/RideStep;Lcom/amap/api/maps/model/LatLng;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rideStep",
            "position"
        }
    .end annotation

    .line 87
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 88
    invoke-virtual {v0, p2}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u65b9\u5411:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p1}, Lcom/amap/api/services/route/RideStep;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u9053\u8def:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-virtual {p1}, Lcom/amap/api/services/route/RideStep;->getRoad()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 89
    invoke-virtual {p2, v0}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p2

    .line 91
    invoke-virtual {p1}, Lcom/amap/api/services/route/RideStep;->getInstruction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-boolean p2, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->nodeIconVisible:Z

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    const/high16 p2, 0x3f000000    # 0.5f

    .line 92
    invoke-virtual {p1, p2, p2}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 87
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V

    return-void
.end method

.method private initPolylineOptions()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-nez v0, :cond_0

    .line 101
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_RIDE:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->walkStationDescriptor:Lcom/amap/api/maps/model/BitmapDescriptor;

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 104
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 105
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->getDriveColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->getRouteWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method

.method private showPolyline()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 108
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method


# virtual methods
.method public addToMap()V
    .locals 5

    .line 54
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->initPolylineOptions()V

    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->ridePath:Lcom/amap/api/services/route/RidePath;

    .line 56
    invoke-virtual {v0}, Lcom/amap/api/services/route/RidePath;->getSteps()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 57
    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 58
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 59
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/route/RideStep;

    .line 61
    invoke-virtual {v3}, Lcom/amap/api/services/route/RideStep;->getPolyline()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/amap/api/services/core/LatLonPoint;

    .line 60
    invoke-static {v4}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v4

    .line 63
    invoke-direct {p0, v3, v4}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->addRideStationMarkers(Lcom/amap/api/services/route/RideStep;Lcom/amap/api/maps/model/LatLng;)V

    .line 64
    invoke-direct {p0, v3}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->addRidePolyLines(Lcom/amap/api/services/route/RideStep;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 66
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    .line 67
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->addStartAndEndMarker()V

    .line 69
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/RideRouteOverlay;->showPolyline()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 71
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method
