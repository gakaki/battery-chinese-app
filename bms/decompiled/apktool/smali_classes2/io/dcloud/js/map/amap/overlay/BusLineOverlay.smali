.class public Lio/dcloud/js/map/amap/overlay/BusLineOverlay;
.super Ljava/lang/Object;
.source "BusLineOverlay.java"


# instance fields
.field private busBit:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private endBit:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private mAMap:Lcom/amap/api/maps/AMap;

.field private mBusLineItem:Lcom/amap/api/services/busline/BusLineItem;

.field private mBusLinePolyline:Lcom/amap/api/maps/model/Polyline;

.field private mBusStationMarks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/Marker;",
            ">;"
        }
    .end annotation
.end field

.field private mBusStations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/busline/BusStationItem;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private startBit:Lcom/amap/api/maps/model/BitmapDescriptor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/busline/BusLineItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "amap",
            "busLineItem"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStationMarks:Ljava/util/ArrayList;

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mContext:Landroid/content/Context;

    iput-object p3, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusLineItem:Lcom/amap/api/services/busline/BusLineItem;

    iput-object p2, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 52
    invoke-virtual {p3}, Lcom/amap/api/services/busline/BusLineItem;->getBusStations()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    return-void
.end method

.method private destroyBit()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->startBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BitmapDescriptor;->recycle()V

    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->startBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->endBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz v0, :cond_1

    .line 110
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BitmapDescriptor;->recycle()V

    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->endBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->busBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz v0, :cond_2

    .line 114
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BitmapDescriptor;->recycle()V

    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->busBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    :cond_2
    return-void
.end method

.method private getLatLngBounds(Ljava/util/List;)Lcom/amap/api/maps/model/LatLngBounds;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "coordin"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;)",
            "Lcom/amap/api/maps/model/LatLngBounds;"
        }
    .end annotation

    .line 139
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 140
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 141
    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v3}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v3

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/services/core/LatLonPoint;

    .line 142
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 141
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 144
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object p1

    return-object p1
.end method

.method private getMarkerOptions(I)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 148
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    .line 150
    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/busline/BusStationItem;

    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusStationItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    .line 151
    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v2

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/amap/api/services/busline/BusStationItem;

    .line 152
    invoke-virtual {v4}, Lcom/amap/api/services/busline/BusStationItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 149
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 153
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getTitle(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getSnippet(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    if-nez p1, :cond_0

    .line 155
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getStartBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    .line 156
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_1

    .line 157
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getEndBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f000000    # 0.5f

    .line 159
    invoke-virtual {v0, p1, p1}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    .line 160
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getBusBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    :goto_0
    return-object v0
.end method


# virtual methods
.method public addToMap()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusLineItem:Lcom/amap/api/services/busline/BusLineItem;

    .line 62
    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusLineItem;->getDirectionsCoordinates()Ljava/util/List;

    move-result-object v0

    .line 63
    invoke-static {v0}, Lio/dcloud/js/map/amap/overlay/AMapServicesUtil;->convertArrList(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 64
    new-instance v2, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v2}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    .line 65
    invoke-virtual {v2, v0}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getBusColor()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    .line 66
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getBuslineWidth()F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    .line 64
    invoke-virtual {v1, v0}, Lcom/amap/api/maps/AMap;->addPolyline(Lcom/amap/api/maps/model/PolylineOptions;)Lcom/amap/api/maps/model/Polyline;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusLinePolyline:Lcom/amap/api/maps/model/Polyline;

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    .line 67
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    .line 70
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 71
    invoke-direct {p0, v0}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getMarkerOptions(I)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStationMarks:Ljava/util/ArrayList;

    .line 72
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    const/4 v2, 0x0

    .line 74
    invoke-direct {p0, v2}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getMarkerOptions(I)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStationMarks:Ljava/util/ArrayList;

    .line 75
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    .line 77
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-direct {p0, v2}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getMarkerOptions(I)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStationMarks:Ljava/util/ArrayList;

    .line 78
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 80
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

.method protected getBusBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 176
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_BUS:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->busBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method protected getBusColor()I
    .locals 1

    const-string v0, "#537edc"

    .line 234
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getBusStationIndex(Lcom/amap/api/maps/model/Marker;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "marker"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStationMarks:Ljava/util/ArrayList;

    .line 211
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStationMarks:Ljava/util/ArrayList;

    .line 212
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v1, p1}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public getBusStationItem(I)Lcom/amap/api/services/busline/BusStationItem;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    if-ltz p1, :cond_1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    .line 227
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    .line 230
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/busline/BusStationItem;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected getBuslineWidth()F
    .locals 1

    const/high16 v0, 0x41900000    # 18.0f

    return v0
.end method

.method protected getEndBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 171
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_END:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->endBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method protected getSnippet(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    const-string p1, ""

    return-object p1
.end method

.method protected getStartBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 166
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_START:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->startBit:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method protected getTitle(I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStations:Ljava/util/List;

    .line 188
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/busline/BusStationItem;

    invoke-virtual {p1}, Lcom/amap/api/services/busline/BusStationItem;->getBusStationName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public removeFromMap()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusLinePolyline:Lcom/amap/api/maps/model/Polyline;

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Polyline;->remove()V

    :cond_0
    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusStationMarks:Ljava/util/ArrayList;

    .line 95
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    .line 96
    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->remove()V

    goto :goto_0

    .line 98
    :cond_1
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->destroyBit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 100
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public zoomToSpan()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mBusLineItem:Lcom/amap/api/services/busline/BusLineItem;

    .line 128
    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusLineItem;->getDirectionsCoordinates()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 129
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 130
    invoke-direct {p0, v0}, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->getLatLngBounds(Ljava/util/List;)Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/BusLineOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    const/4 v2, 0x5

    .line 131
    invoke-static {v0, v2}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLngBounds(Lcom/amap/api/maps/model/LatLngBounds;I)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 134
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
