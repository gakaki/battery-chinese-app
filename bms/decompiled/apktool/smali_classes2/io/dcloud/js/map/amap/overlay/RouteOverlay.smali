.class public Lio/dcloud/js/map/amap/overlay/RouteOverlay;
.super Ljava/lang/Object;
.source "RouteOverlay.java"


# instance fields
.field protected allPolyLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/Polyline;",
            ">;"
        }
    .end annotation
.end field

.field private busBit:Landroid/graphics/Bitmap;

.field private driveBit:Landroid/graphics/Bitmap;

.field private endBit:Landroid/graphics/Bitmap;

.field protected endMarker:Lcom/amap/api/maps/model/Marker;

.field protected endPoint:Lcom/amap/api/maps/model/LatLng;

.field protected mAMap:Lcom/amap/api/maps/AMap;

.field private mContext:Landroid/content/Context;

.field protected nodeIconVisible:Z

.field private startBit:Landroid/graphics/Bitmap;

.field protected startMarker:Lcom/amap/api/maps/model/Marker;

.field protected startPoint:Lcom/amap/api/maps/model/LatLng;

.field protected stationMarkers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/Marker;",
            ">;"
        }
    .end annotation
.end field

.field private walkBit:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->stationMarkers:Ljava/util/List;

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->allPolyLines:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->nodeIconVisible:Z

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->mContext:Landroid/content/Context;

    return-void
.end method

.method private destroyBit()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->startBit:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->startBit:Landroid/graphics/Bitmap;

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->endBit:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 66
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->endBit:Landroid/graphics/Bitmap;

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->busBit:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 70
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->busBit:Landroid/graphics/Bitmap;

    :cond_2
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->walkBit:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    .line 74
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->walkBit:Landroid/graphics/Bitmap;

    :cond_3
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->driveBit:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    .line 78
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->driveBit:Landroid/graphics/Bitmap;

    :cond_4
    return-void
.end method


# virtual methods
.method protected addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "options"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 188
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/AMap;->addPolyline(Lcom/amap/api/maps/model/PolylineOptions;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->allPolyLines:Ljava/util/List;

    .line 190
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method protected addStartAndEndMarker()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 120
    new-instance v1, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v1}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    .line 121
    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->getStartBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    const-string/jumbo v2, "\u8d77\u70b9"

    .line 122
    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 120
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->startMarker:Lcom/amap/api/maps/model/Marker;

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 125
    new-instance v1, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v1}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 126
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->getEndBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    const-string/jumbo v2, "\u7ec8\u70b9"

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 125
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->endMarker:Lcom/amap/api/maps/model/Marker;

    return-void
.end method

.method protected addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "options"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 177
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->stationMarkers:Ljava/util/List;

    .line 179
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method protected getBusBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 104
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_BUS:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method protected getBusColor()I
    .locals 1

    const-string v0, "#537edc"

    .line 208
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected getDriveBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 116
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_CAR:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method protected getDriveColor()I
    .locals 1

    const-string v0, "#537edc"

    .line 212
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected getEndBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 96
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_END:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method protected getLatLngBounds()Lcom/amap/api/maps/model/LatLngBounds;
    .locals 6

    .line 150
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    .line 151
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    .line 152
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    .line 153
    invoke-virtual {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    return-object v0
.end method

.method protected getRouteWidth()F
    .locals 1

    const/high16 v0, 0x41900000    # 18.0f

    return v0
.end method

.method protected getStartBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 88
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_START:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method protected getWalkBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 112
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_MAN:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method protected getWalkColor()I
    .locals 1

    const-string v0, "#6db74d"

    .line 199
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public removeFromMap()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->startMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->endMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 49
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->stationMarkers:Ljava/util/List;

    .line 51
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    .line 52
    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->remove()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->allPolyLines:Ljava/util/List;

    .line 54
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Polyline;

    .line 55
    invoke-virtual {v1}, Lcom/amap/api/maps/model/Polyline;->remove()V

    goto :goto_1

    .line 57
    :cond_3
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->destroyBit()V

    return-void
.end method

.method public setNodeIconVisibility(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    :try_start_0
    iput-boolean p1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->nodeIconVisible:Z

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->stationMarkers:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 163
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->stationMarkers:Ljava/util/List;

    .line 164
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->stationMarkers:Ljava/util/List;

    .line 165
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v1, p1}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 169
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public zoomToSpan()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    return-void

    .line 140
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->getLatLngBounds()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    const/16 v2, 0x64

    .line 142
    invoke-static {v0, v2}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLngBounds(Lcom/amap/api/maps/model/LatLngBounds;I)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v0

    .line 141
    invoke-virtual {v1, v0}, Lcom/amap/api/maps/AMap;->animateCamera(Lcom/amap/api/maps/CameraUpdate;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 144
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
