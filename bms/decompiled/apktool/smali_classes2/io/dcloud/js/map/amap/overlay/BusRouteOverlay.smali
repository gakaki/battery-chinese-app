.class public Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;
.super Lio/dcloud/js/map/amap/overlay/RouteOverlay;
.source "BusRouteOverlay.java"


# instance fields
.field private busPath:Lcom/amap/api/services/route/BusPath;

.field private latLng:Lcom/amap/api/maps/model/LatLng;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/route/BusPath;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V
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

    .line 46
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->busPath:Lcom/amap/api/services/route/BusPath;

    .line 48
    invoke-static {p4}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    .line 49
    invoke-static {p5}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    .line 50
    iput-object p2, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    return-void
.end method

.method private addBusLineSteps(Lcom/amap/api/services/route/RouteBusLineItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "routeBusLineItem"
        }
    .end annotation

    .line 256
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusLineItem;->getPolyline()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addBusLineSteps(Ljava/util/List;)V

    return-void
.end method

.method private addBusLineSteps(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listPoints"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;)V"
        }
    .end annotation

    .line 260
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    return-void

    .line 263
    :cond_0
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getRouteWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    .line 264
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getBusColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    .line 265
    invoke-static {p1}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertArrList(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 263
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method

.method private addBusStationMarkers(Lcom/amap/api/services/route/RouteBusLineItem;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "routeBusLineItem"
        }
    .end annotation

    .line 286
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusLineItem;->getDepartureBusStation()Lcom/amap/api/services/busline/BusStationItem;

    move-result-object v0

    .line 288
    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusStationItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    .line 287
    invoke-static {v0}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    .line 289
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusLineItem;->getBusLineName()Ljava/lang/String;

    move-result-object v1

    .line 290
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getBusSnippet(Lcom/amap/api/services/route/RouteBusLineItem;)Ljava/lang/String;

    move-result-object p1

    .line 292
    new-instance v2, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v2}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    invoke-virtual {v2, v0}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 293
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0, v0}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->nodeIconVisible:Z

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 294
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getBusBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 292
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V

    return-void
.end method

.method private addRailwayMarkers(Lcom/amap/api/services/route/RouteRailwayItem;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "railway"
        }
    .end annotation

    .line 311
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getDeparturestop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    .line 310
    invoke-static {v0}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    .line 312
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getDeparturestop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RailwayStationItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u4e0a\u8f66"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 313
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getName()Ljava/lang/String;

    move-result-object v2

    .line 315
    new-instance v3, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v3}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    invoke-virtual {v3, v0}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 316
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1, v1}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    iget-boolean v2, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->nodeIconVisible:Z

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 317
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getBusBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 315
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 321
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getArrivalstop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    .line 320
    invoke-static {v0}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    .line 322
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getArrivalstop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/services/route/RailwayStationItem;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u4e0b\u8f66"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 323
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getName()Ljava/lang/String;

    move-result-object p1

    .line 325
    new-instance v3, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v3}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    invoke-virtual {v3, v0}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 326
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    invoke-virtual {p1, v1, v1}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->nodeIconVisible:Z

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 327
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getBusBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 325
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V

    return-void
.end method

.method private addRailwayPolyline(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listPolyline"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    .line 431
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 432
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getDriveColor()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getRouteWidth()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 431
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method

.method private addRailwayStep(Lcom/amap/api/services/route/RouteRailwayItem;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "railway"
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 196
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 197
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getDeparturestop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getViastops()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 199
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getArrivalstop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 200
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_0

    .line 201
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/route/RailwayStationItem;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 203
    :cond_0
    invoke-direct {p0, v0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addRailwayPolyline(Ljava/util/List;)V

    return-void
.end method

.method private addTaxiMarkers(Lcom/amap/api/services/route/TaxiItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "taxiItem"
        }
    .end annotation

    .line 300
    invoke-virtual {p1}, Lcom/amap/api/services/route/TaxiItem;->getOrigin()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    .line 299
    invoke-static {v0}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/amap/api/services/route/TaxiItem;->getmSname()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "\u6253\u8f66"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 304
    new-instance v1, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v1}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    const-string/jumbo v0, "\u5230\u7ec8\u70b9"

    .line 305
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0, v0}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->nodeIconVisible:Z

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 306
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getDriveBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 304
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V

    return-void
.end method

.method private addTaxiStep(Lcom/amap/api/services/route/TaxiItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "taxi"
        }
    .end annotation

    .line 207
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getRouteWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    .line 208
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getBusColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    .line 209
    invoke-virtual {p1}, Lcom/amap/api/services/route/TaxiItem;->getOrigin()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    .line 210
    invoke-virtual {p1}, Lcom/amap/api/services/route/TaxiItem;->getDestination()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 207
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method

.method private addWalkPolyLineByLatLonPoints(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V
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

    .line 404
    invoke-static {p1}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    .line 405
    invoke-static {p2}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p2

    .line 407
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyline(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    return-void
.end method

.method private addWalkPolyline(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V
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

    .line 416
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/amap/api/maps/model/LatLng;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p2

    .line 417
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getRouteWidth()F

    move-result v0

    invoke-virtual {p2, v0}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p2

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getWalkColor()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/PolylineOptions;->setDottedLine(Z)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 416
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method

.method private addWalkPolyline(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listWalkPolyline"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    .line 425
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 426
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getWalkColor()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getRouteWidth()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/PolylineOptions;->setDottedLine(Z)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 425
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method

.method private addWalkStationMarkers(Lcom/amap/api/maps/model/LatLng;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "latLng",
            "title",
            "snippet"
        }
    .end annotation

    .line 276
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 277
    invoke-virtual {p1, p3}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    const/high16 p2, 0x3f000000    # 0.5f

    invoke-virtual {p1, p2, p2}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-boolean p2, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->nodeIconVisible:Z

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 278
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getWalkBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 276
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V

    return-void
.end method

.method private addWalkSteps(Lcom/amap/api/services/route/BusStep;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "busStep"
        }
    .end annotation

    .line 217
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object p1

    .line 218
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusWalkItem;->getSteps()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 219
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 220
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/route/WalkStep;

    if-nez v1, :cond_0

    .line 223
    invoke-virtual {v2}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    .line 222
    invoke-static {v3}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    .line 224
    invoke-virtual {v2}, Lcom/amap/api/services/route/WalkStep;->getRoad()Ljava/lang/String;

    move-result-object v4

    .line 225
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getWalkSnippet(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    .line 226
    invoke-direct {p0, v3, v4, v5}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkStationMarkers(Lcom/amap/api/maps/model/LatLng;Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    :cond_0
    invoke-virtual {v2}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertArrList(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    .line 231
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/model/LatLng;

    iput-object v3, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->latLng:Lcom/amap/api/maps/model/LatLng;

    .line 233
    invoke-direct {p0, v2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyline(Ljava/util/List;)V

    .line 236
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_1

    .line 238
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 237
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/LatLng;

    add-int/lit8 v3, v1, 0x1

    .line 240
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/route/WalkStep;

    invoke-virtual {v3}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object v3

    .line 241
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    .line 240
    invoke-static {v3}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    .line 242
    invoke-virtual {v2, v3}, Lcom/amap/api/maps/model/LatLng;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 243
    invoke-direct {p0, v2, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyline(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private checkBusEndToNextBusStart(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "busStep",
            "busStep1"
        }
    .end annotation

    .line 354
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getLastBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 355
    invoke-static {p1}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    .line 356
    invoke-direct {p0, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getFirstBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    .line 357
    invoke-static {p2}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p2

    .line 358
    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/LatLng;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 359
    invoke-virtual {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->drawLineArrow(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    :cond_0
    return-void
.end method

.method private checkBusLineToNextRailway(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "busStep",
            "busStep1"
        }
    .end annotation

    .line 177
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getLastBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 178
    invoke-virtual {p2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/services/route/RouteRailwayItem;->getDeparturestop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    .line 179
    invoke-virtual {p1, p2}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 180
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyLineByLatLonPoints(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    :cond_0
    return-void
.end method

.method private checkBusLineToNextWalk(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "busStep",
            "busStep1"
        }
    .end annotation

    .line 370
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getLastBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 371
    invoke-direct {p0, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getFirstWalkPoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    .line 372
    invoke-virtual {p1, p2}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 373
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyLineByLatLonPoints(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    :cond_0
    return-void
.end method

.method private checkBusToNextBusNoWalk(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "busStep",
            "busStep1"
        }
    .end annotation

    .line 337
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getLastBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    .line 339
    invoke-direct {p0, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getFirstBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    invoke-static {p2}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p2

    .line 340
    iget-wide v0, p2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    sub-double/2addr v0, v2

    const-wide v2, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpl-double v4, v0, v2

    if-gtz v4, :cond_0

    iget-wide v0, p2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    sub-double/2addr v0, v4

    cmpl-double v4, v0, v2

    if-lez v4, :cond_1

    .line 342
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->drawLineArrow(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    :cond_1
    return-void
.end method

.method private checkRailwayToNextRailway(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "busStep",
            "busStep1"
        }
    .end annotation

    .line 168
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getArrivalstop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 169
    invoke-virtual {p2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/services/route/RouteRailwayItem;->getDeparturestop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    .line 170
    invoke-virtual {p1, p2}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyLineByLatLonPoints(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    :cond_0
    return-void
.end method

.method private checkRailwayToNextTaxi(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "busStep",
            "busStep1"
        }
    .end annotation

    .line 160
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getArrivalstop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 161
    invoke-virtual {p2}, Lcom/amap/api/services/route/BusStep;->getTaxi()Lcom/amap/api/services/route/TaxiItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/services/route/TaxiItem;->getOrigin()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    .line 162
    invoke-virtual {p1, p2}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 163
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyLineByLatLonPoints(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    :cond_0
    return-void
.end method

.method private checkRailwayToNextWalk(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "busStep",
            "busStep1"
        }
    .end annotation

    .line 186
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteRailwayItem;->getArrivalstop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 187
    invoke-direct {p0, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getFirstWalkPoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    .line 188
    invoke-virtual {p1, p2}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 189
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyLineByLatLonPoints(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    :cond_0
    return-void
.end method

.method private checkWalkToBusline(Lcom/amap/api/services/route/BusStep;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "busStep"
        }
    .end annotation

    .line 383
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getLastWalkPoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    .line 384
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getFirstBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 386
    invoke-virtual {v0, p1}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 387
    invoke-direct {p0, v0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyLineByLatLonPoints(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    :cond_0
    return-void
.end method

.method private getBusSnippet(Lcom/amap/api/services/route/RouteBusLineItem;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "routeBusLineItem"
        }
    .end annotation

    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 452
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusLineItem;->getDepartureBusStation()Lcom/amap/api/services/busline/BusStationItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/busline/BusStationItem;->getBusStationName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusLineItem;->getArrivalBusStation()Lcom/amap/api/services/busline/BusStationItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/busline/BusStationItem;->getBusStationName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") \u7ecf\u8fc7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 455
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusLineItem;->getPassStationNum()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "\u7ad9"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getEntrancePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "busStep"
        }
    .end annotation

    .line 486
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getEntrance()Lcom/amap/api/services/route/Doorway;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 490
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/services/route/Doorway;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    return-object p1
.end method

.method private getExitPoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "busStep"
        }
    .end annotation

    .line 472
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getExit()Lcom/amap/api/services/route/Doorway;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 476
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/services/route/Doorway;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    return-object p1
.end method

.method private getFirstBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "busStep"
        }
    .end annotation

    .line 494
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusLineItem;->getPolyline()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/core/LatLonPoint;

    return-object p1
.end method

.method private getFirstWalkPoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "busStep1"
        }
    .end annotation

    .line 396
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusWalkItem;->getSteps()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/route/WalkStep;

    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/core/LatLonPoint;

    return-object p1
.end method

.method private getLastBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "busStep"
        }
    .end annotation

    .line 480
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusLineItem;->getPolyline()Ljava/util/List;

    move-result-object p1

    .line 482
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/core/LatLonPoint;

    return-object p1
.end method

.method private getLastWalkPoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "busStep"
        }
    .end annotation

    .line 465
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteBusWalkItem;->getSteps()Ljava/util/List;

    move-result-object p1

    .line 466
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/route/WalkStep;

    .line 467
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object p1

    .line 468
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/core/LatLonPoint;

    return-object p1
.end method

.method private getWalkSnippet(Ljava/util/List;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "walkSteps"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/WalkStep;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 438
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/WalkStep;

    .line 439
    invoke-virtual {v1}, Lcom/amap/api/services/route/WalkStep;->getDistance()F

    move-result v1

    add-float/2addr v0, v1

    goto :goto_0

    .line 441
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u6b65\u884c"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u7c73"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public addToMap()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->busPath:Lcom/amap/api/services/route/BusPath;

    .line 70
    invoke-virtual {v0}, Lcom/amap/api/services/route/BusPath;->getSteps()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 71
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_d

    .line 72
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/route/BusStep;

    .line 73
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_7

    add-int/lit8 v3, v1, 0x1

    .line 74
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/route/BusStep;

    .line 76
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 77
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 78
    invoke-direct {p0, v2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->checkWalkToBusline(Lcom/amap/api/services/route/BusStep;)V

    .line 82
    :cond_0
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 83
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 84
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amap/api/services/route/RouteBusWalkItem;->getSteps()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_1

    .line 85
    invoke-direct {p0, v2, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->checkBusLineToNextWalk(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V

    .line 88
    :cond_1
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 89
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v4

    if-nez v4, :cond_2

    .line 90
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 91
    invoke-direct {p0, v2, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->checkBusEndToNextBusStart(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V

    .line 94
    :cond_2
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 95
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v4

    if-nez v4, :cond_3

    .line 96
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 97
    invoke-direct {p0, v2, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->checkBusToNextBusNoWalk(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V

    .line 99
    :cond_3
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 100
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 101
    invoke-direct {p0, v2, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->checkBusLineToNextRailway(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V

    .line 103
    :cond_4
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 104
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amap/api/services/route/RouteBusWalkItem;->getSteps()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_5

    .line 105
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 106
    invoke-direct {p0, v2, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->checkRailwayToNextWalk(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V

    .line 109
    :cond_5
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 110
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 111
    invoke-direct {p0, v2, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->checkRailwayToNextRailway(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V

    .line 114
    :cond_6
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 115
    invoke-virtual {v3}, Lcom/amap/api/services/route/BusStep;->getTaxi()Lcom/amap/api/services/route/TaxiItem;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 116
    invoke-direct {p0, v2, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->checkRailwayToNextTaxi(Lcom/amap/api/services/route/BusStep;Lcom/amap/api/services/route/BusStep;)V

    .line 122
    :cond_7
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 123
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getWalk()Lcom/amap/api/services/route/RouteBusWalkItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/services/route/RouteBusWalkItem;->getSteps()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_8

    .line 124
    invoke-direct {p0, v2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkSteps(Lcom/amap/api/services/route/BusStep;)V

    goto :goto_1

    .line 126
    :cond_8
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v3

    if-nez v3, :cond_9

    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v3

    if-nez v3, :cond_9

    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getTaxi()Lcom/amap/api/services/route/TaxiItem;

    move-result-object v3

    if-nez v3, :cond_9

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->latLng:Lcom/amap/api/maps/model/LatLng;

    .line 127
    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-direct {p0, v3, v4}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyline(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    .line 130
    :cond_9
    :goto_1
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 131
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getBusLine()Lcom/amap/api/services/route/RouteBusLineItem;

    move-result-object v3

    .line 132
    invoke-direct {p0, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addBusLineSteps(Lcom/amap/api/services/route/RouteBusLineItem;)V

    .line 133
    invoke-direct {p0, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addBusStationMarkers(Lcom/amap/api/services/route/RouteBusLineItem;)V

    .line 134
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ne v1, v3, :cond_a

    .line 135
    invoke-direct {p0, v2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getLastBuslinePoint(Lcom/amap/api/services/route/BusStep;)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v3

    invoke-static {v3}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-direct {p0, v3, v4}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyline(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    .line 138
    :cond_a
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 139
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v3

    invoke-direct {p0, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addRailwayStep(Lcom/amap/api/services/route/RouteRailwayItem;)V

    .line 140
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v3

    invoke-direct {p0, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addRailwayMarkers(Lcom/amap/api/services/route/RouteRailwayItem;)V

    .line 141
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ne v1, v3, :cond_b

    .line 142
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getRailway()Lcom/amap/api/services/route/RouteRailwayItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/services/route/RouteRailwayItem;->getArrivalstop()Lcom/amap/api/services/route/RailwayStationItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/services/route/RailwayStationItem;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v3

    invoke-static {v3}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-direct {p0, v3, v4}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addWalkPolyline(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    .line 145
    :cond_b
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getTaxi()Lcom/amap/api/services/route/TaxiItem;

    move-result-object v3

    if-eqz v3, :cond_c

    .line 146
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getTaxi()Lcom/amap/api/services/route/TaxiItem;

    move-result-object v3

    invoke-direct {p0, v3}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addTaxiStep(Lcom/amap/api/services/route/TaxiItem;)V

    .line 147
    invoke-virtual {v2}, Lcom/amap/api/services/route/BusStep;->getTaxi()Lcom/amap/api/services/route/TaxiItem;

    move-result-object v2

    invoke-direct {p0, v2}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addTaxiMarkers(Lcom/amap/api/services/route/TaxiItem;)V

    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 150
    :cond_d
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addStartAndEndMarker()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 153
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public drawLineArrow(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V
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

    .line 446
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/amap/api/maps/model/LatLng;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    const/high16 p2, 0x40400000    # 3.0f

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 447
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getBusColor()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->getRouteWidth()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 446
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method
