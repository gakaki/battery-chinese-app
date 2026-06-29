.class public Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;
.super Lio/dcloud/js/map/amap/overlay/RouteOverlay;
.source "DrivingRouteOverlay.java"


# instance fields
.field private drivePath:Lcom/amap/api/services/route/DrivePath;

.field private isColorfulline:Z

.field private mContext:Landroid/content/Context;

.field private mLatLngsOfPath:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

.field private mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

.field private mWidth:F

.field private throughPointList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;"
        }
    .end annotation
.end field

.field private throughPointMarkerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/Marker;",
            ">;"
        }
    .end annotation
.end field

.field private throughPointMarkerVisible:Z

.field private tmcs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/TMC;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/route/DrivePath;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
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
            "end",
            "throughPointList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/maps/AMap;",
            "Lcom/amap/api/services/route/DrivePath;",
            "Lcom/amap/api/services/core/LatLonPoint;",
            "Lcom/amap/api/services/core/LatLonPoint;",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;-><init>(Landroid/content/Context;)V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerVisible:Z

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->isColorfulline:Z

    const/high16 v0, 0x41c80000    # 25.0f

    iput v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mWidth:F

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mContext:Landroid/content/Context;

    .line 58
    iput-object p2, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    iput-object p3, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->drivePath:Lcom/amap/api/services/route/DrivePath;

    .line 60
    invoke-static {p4}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    .line 61
    invoke-static {p5}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    iput-object p6, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointList:Ljava/util/List;

    return-void
.end method

.method private addDrivingStationMarkers(Lcom/amap/api/services/route/DriveStep;Lcom/amap/api/maps/model/LatLng;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "driveStep",
            "latLng"
        }
    .end annotation

    .line 206
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 207
    invoke-virtual {v0, p2}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u65b9\u5411:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 208
    invoke-virtual {p1}, Lcom/amap/api/services/route/DriveStep;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u9053\u8def:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    invoke-virtual {p1}, Lcom/amap/api/services/route/DriveStep;->getRoad()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 208
    invoke-virtual {p2, v0}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p2

    .line 210
    invoke-virtual {p1}, Lcom/amap/api/services/route/DriveStep;->getInstruction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    iget-boolean p2, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->nodeIconVisible:Z

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    const/high16 p2, 0x3f000000    # 0.5f

    .line 211
    invoke-virtual {p1, p2, p2}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->getDriveBitmapDescriptor()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p1

    .line 206
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->addStationMarker(Lcom/amap/api/maps/model/MarkerOptions;)V

    return-void
.end method

.method private addThroughPointMarker()V
    .locals 10

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 244
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointList:Ljava/util/List;

    .line 246
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointList:Ljava/util/List;

    .line 247
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/core/LatLonPoint;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    .line 249
    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    new-instance v4, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v4}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    new-instance v5, Lcom/amap/api/maps/model/LatLng;

    .line 253
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v6

    .line 254
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v8

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 251
    invoke-virtual {v4, v5}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    iget-boolean v4, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerVisible:Z

    .line 255
    invoke-virtual {v1, v4}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 256
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->getThroughPointBitDes()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    const-string/jumbo v4, "\u9014\u7ecf\u70b9"

    .line 257
    invoke-virtual {v1, v4}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 250
    invoke-virtual {v3, v1}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v1

    .line 249
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static calculateDistance(DDDD)I
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "x1",
            "y1",
            "x2",
            "y2"
        }
    .end annotation

    const-wide v0, 0x3f91df46a2529d37L    # 0.01745329251994329

    mul-double p0, p0, v0

    mul-double p2, p2, v0

    mul-double p4, p4, v0

    mul-double p6, p6, v0

    .line 289
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    .line 290
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    .line 291
    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    .line 292
    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide p2

    .line 293
    invoke-static {p4, p5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    .line 294
    invoke-static {p6, p7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    .line 295
    invoke-static {p4, p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide p4

    .line 296
    invoke-static {p6, p7}, Ljava/lang/Math;->cos(D)D

    move-result-wide p6

    mul-double p0, p0, p2

    mul-double p4, p4, p6

    sub-double/2addr p0, p4

    mul-double p2, p2, v0

    mul-double p6, p6, v4

    sub-double/2addr p2, p6

    sub-double/2addr v2, v6

    mul-double p0, p0, p0

    mul-double p2, p2, p2

    add-double/2addr p0, p2

    mul-double v2, v2, v2

    add-double/2addr p0, v2

    .line 301
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    const-wide/high16 p2, 0x4000000000000000L    # 2.0

    div-double/2addr p0, p2

    .line 303
    invoke-static {p0, p1}, Ljava/lang/Math;->asin(D)D

    move-result-wide p0

    const-wide p2, 0x41684dae328e2ad1L    # 1.27420015798544E7

    mul-double p0, p0, p2

    double-to-int p0, p0

    return p0
.end method

.method public static calculateDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)I
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "start",
            "end"
        }
    .end annotation

    .line 276
    iget-wide v0, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 277
    iget-wide v2, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 278
    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 279
    iget-wide v6, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 280
    invoke-static/range {v0 .. v7}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->calculateDistance(DDDD)I

    move-result p0

    return p0
.end method

.method private colorWayUpdate(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "tmcSection"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/TMC;",
            ">;)V"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_4

    .line 157
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_1

    goto/16 :goto_2

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

    .line 162
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

    .line 163
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->getRouteWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

    .line 165
    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

    const/4 v2, 0x0

    .line 166
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/route/TMC;

    invoke-virtual {v3}, Lcom/amap/api/services/route/TMC;->getPolyline()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    invoke-static {v3}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    .line 167
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->getDriveColor()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_3

    .line 169
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/TMC;

    .line 170
    invoke-virtual {v1}, Lcom/amap/api/services/route/TMC;->getStatus()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->getcolor(Ljava/lang/String;)I

    move-result v3

    .line 171
    invoke-virtual {v1}, Lcom/amap/api/services/route/TMC;->getPolyline()Ljava/util/List;

    move-result-object v1

    const/4 v4, 0x1

    .line 172
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    iget-object v5, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

    .line 173
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/amap/api/services/core/LatLonPoint;

    invoke-static {v6}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    .line 174
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

    .line 177
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    .line 178
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->getDriveColor()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

    .line 179
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/PolylineOptions;->colorValues(Ljava/util/List;)Lcom/amap/api/maps/model/PolylineOptions;

    :cond_4
    :goto_2
    return-void
.end method

.method public static getPointForDis(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;D)Lcom/amap/api/maps/model/LatLng;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "sPt",
            "ePt",
            "dis"
        }
    .end annotation

    .line 309
    invoke-static {p0, p1}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->calculateDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)I

    move-result v0

    int-to-double v0, v0

    .line 310
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p2, v0

    .line 311
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v3, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    sub-double/2addr v1, v3

    mul-double v1, v1, p2

    iget-wide v3, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    add-double/2addr v1, v3

    iget-wide v3, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v5, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    sub-double/2addr v3, v5

    mul-double v3, v3, p2

    iget-wide p0, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    add-double/2addr v3, p0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    return-object v0
.end method

.method private getThroughPointBitDes()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    .line 264
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_THROUGH:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method private getcolor(Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "status"
        }
    .end annotation

    const-string/jumbo v0, "\u7545\u901a"

    .line 184
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, -0xff0100

    return p1

    :cond_0
    const-string/jumbo v0, "\u7f13\u884c"

    .line 186
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p1, -0x100

    return p1

    :cond_1
    const-string/jumbo v0, "\u62e5\u5835"

    .line 188
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/high16 p1, -0x10000

    return p1

    :cond_2
    const-string/jumbo v0, "\u4e25\u91cd\u62e5\u5835"

    .line 190
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "#990033"

    .line 191
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_3
    const-string p1, "#537edc"

    .line 193
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private initPolylineOptions()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 135
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 136
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->getDriveColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->getRouteWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method

.method private showPolyline()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 140
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method

.method private showcolorPolyline()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptionscolor:Lcom/amap/api/maps/model/PolylineOptions;

    .line 144
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method


# virtual methods
.method public addToMap()V
    .locals 5

    .line 82
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->initPolylineOptions()V

    .line 84
    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mWidth:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_7

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->drivePath:Lcom/amap/api/services/route/DrivePath;

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 91
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mLatLngsOfPath:Ljava/util/List;

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->tmcs:Ljava/util/List;

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->drivePath:Lcom/amap/api/services/route/DrivePath;

    .line 93
    invoke-virtual {v0}, Lcom/amap/api/services/route/DrivePath;->getSteps()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 94
    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    .line 95
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/DriveStep;

    .line 96
    invoke-virtual {v1}, Lcom/amap/api/services/route/DriveStep;->getPolyline()Ljava/util/List;

    move-result-object v2

    .line 97
    invoke-virtual {v1}, Lcom/amap/api/services/route/DriveStep;->getTMCs()Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->tmcs:Ljava/util/List;

    .line 98
    invoke-interface {v4, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v3, 0x0

    .line 99
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p0, v3}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    invoke-direct {p0, v1, v3}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->addDrivingStationMarkers(Lcom/amap/api/services/route/DriveStep;Lcom/amap/api/maps/model/LatLng;)V

    .line 100
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/core/LatLonPoint;

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 101
    invoke-virtual {p0, v2}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mLatLngsOfPath:Ljava/util/List;

    .line 102
    invoke-virtual {p0, v2}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 105
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    .line 106
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->startMarker:Lcom/amap/api/maps/model/Marker;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 107
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->startMarker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 108
    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->startMarker:Lcom/amap/api/maps/model/Marker;

    .line 110
    :cond_4
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->endMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_5

    .line 111
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->endMarker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 112
    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->endMarker:Lcom/amap/api/maps/model/Marker;

    .line 114
    :cond_5
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->addStartAndEndMarker()V

    .line 115
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->addThroughPointMarker()V

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->isColorfulline:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->tmcs:Ljava/util/List;

    .line 116
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->tmcs:Ljava/util/List;

    .line 117
    invoke-direct {p0, v0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->colorWayUpdate(Ljava/util/List;)V

    .line 118
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->showcolorPolyline()V

    goto :goto_2

    .line 120
    :cond_6
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->showPolyline()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_7
    :goto_1
    return-void

    :catchall_0
    move-exception v0

    .line 124
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "point"
        }
    .end annotation

    .line 198
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    return-object v0
.end method

.method protected getLatLngBounds()Lcom/amap/api/maps/model/LatLngBounds;
    .locals 7

    .line 216
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    .line 217
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    .line 218
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointList:Ljava/util/List;

    if-eqz v1, :cond_0

    .line 219
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointList:Ljava/util/List;

    .line 220
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 221
    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointList:Ljava/util/List;

    .line 222
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v3}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v3

    iget-object v5, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointList:Ljava/util/List;

    .line 223
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 221
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 226
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    return-object v0
.end method

.method public getRouteWidth()F
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mWidth:F

    return v0
.end method

.method public removeFromMap()V
    .locals 2

    .line 319
    :try_start_0
    invoke-super {p0}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->removeFromMap()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 321
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    .line 322
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    .line 323
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->remove()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    .line 325
    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 328
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_1
    return-void
.end method

.method public setIsColorfulline(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iscolorfulline"
        }
    .end annotation

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->isColorfulline:Z

    return-void
.end method

.method public setRouteWidth(F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mWidth"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->mWidth:F

    return-void
.end method

.method public setThroughPointIconVisibility(Z)V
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
    iput-boolean p1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerVisible:Z

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 233
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    .line 234
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/DrivingRouteOverlay;->throughPointMarkerList:Ljava/util/List;

    .line 235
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

    .line 239
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method
