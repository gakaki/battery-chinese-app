.class public Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;
.super Lio/dcloud/js/map/amap/overlay/RouteOverlay;
.source "TruckRouteColorfulOverLay.java"


# instance fields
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

.field private truckPath:Lcom/amap/api/services/route/TruckPath;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/maps/AMap;Lcom/amap/api/services/route/TruckPath;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;Ljava/util/List;)V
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
            "Lcom/amap/api/services/route/TruckPath;",
            "Lcom/amap/api/services/core/LatLonPoint;",
            "Lcom/amap/api/services/core/LatLonPoint;",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;-><init>(Landroid/content/Context;)V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerVisible:Z

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->isColorfulline:Z

    const/high16 v0, 0x41880000    # 17.0f

    iput v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mContext:Landroid/content/Context;

    .line 57
    iput-object p2, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mAMap:Lcom/amap/api/maps/AMap;

    iput-object p3, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->truckPath:Lcom/amap/api/services/route/TruckPath;

    .line 59
    invoke-static {p4}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    .line 60
    invoke-static {p5}, Lio/dcloud/js/map/amap/util/AMapUtil;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    iput-object p6, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointList:Ljava/util/List;

    return-void
.end method

.method private addLimitMarker(Lcom/amap/api/services/route/TruckStep;Lcom/amap/api/maps/model/LatLng;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "step",
            "latLng"
        }
    .end annotation

    return-void
.end method

.method private addThroughPointMarker()V
    .locals 10

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 268
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointList:Ljava/util/List;

    .line 270
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointList:Ljava/util/List;

    .line 271
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/core/LatLonPoint;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    .line 273
    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mAMap:Lcom/amap/api/maps/AMap;

    new-instance v4, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v4}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    new-instance v5, Lcom/amap/api/maps/model/LatLng;

    .line 277
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v6

    .line 278
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v8

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 275
    invoke-virtual {v4, v5}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    iget-boolean v4, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerVisible:Z

    .line 279
    invoke-virtual {v1, v4}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 280
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->getThroughPointBitDes()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    const-string/jumbo v4, "\u9014\u7ecf\u70b9"

    .line 281
    invoke-virtual {v1, v4}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 274
    invoke-virtual {v3, v1}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v1

    .line 273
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

    .line 313
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    .line 314
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    .line 315
    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    .line 316
    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide p2

    .line 317
    invoke-static {p4, p5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    .line 318
    invoke-static {p6, p7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    .line 319
    invoke-static {p4, p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide p4

    .line 320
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

    .line 325
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    const-wide/high16 p2, 0x4000000000000000L    # 2.0

    div-double/2addr p0, p2

    .line 327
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

    .line 300
    iget-wide v0, p0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 301
    iget-wide v2, p0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 302
    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 303
    iget-wide v6, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 304
    invoke-static/range {v0 .. v7}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->calculateDistance(DDDD)I

    move-result p0

    return p0
.end method

.method private colorWayUpdate(Ljava/util/List;)V
    .locals 17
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

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 149
    iget-object v2, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mAMap:Lcom/amap/api/maps/AMap;

    if-nez v2, :cond_0

    return-void

    :cond_0
    iget-object v2, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    if-eqz v2, :cond_c

    .line 152
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_1

    goto/16 :goto_7

    :cond_1
    if-eqz v1, :cond_c

    .line 155
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_2

    goto/16 :goto_7

    :cond_2
    iget-object v2, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    const/4 v3, 0x0

    .line 159
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/LatLng;

    .line 163
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 165
    new-instance v5, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v5}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    const/4 v6, 0x2

    new-array v7, v6, [Lcom/amap/api/maps/model/LatLng;

    iget-object v8, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    aput-object v8, v7, v3

    const/4 v8, 0x1

    aput-object v2, v7, v8

    invoke-virtual {v5, v7}, Lcom/amap/api/maps/model/PolylineOptions;->add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v5

    .line 166
    invoke-virtual {v5, v8}, Lcom/amap/api/maps/model/PolylineOptions;->setDottedLine(Z)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v5

    .line 165
    invoke-virtual {v0, v5}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    .line 168
    new-instance v5, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v5}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    new-array v7, v6, [Lcom/amap/api/maps/model/LatLng;

    iget-object v9, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v8

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/amap/api/maps/model/LatLng;

    aput-object v9, v7, v3

    iget-object v9, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    aput-object v9, v7, v8

    invoke-virtual {v5, v7}, Lcom/amap/api/maps/model/PolylineOptions;->add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v5

    .line 169
    invoke-virtual {v5, v8}, Lcom/amap/api/maps/model/PolylineOptions;->setDottedLine(Z)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v5

    .line 168
    invoke-virtual {v0, v5}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-wide/16 v11, 0x0

    :goto_0
    iget-object v13, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    .line 170
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    if-ge v5, v13, :cond_c

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v13

    if-ge v7, v13, :cond_c

    .line 171
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/amap/api/services/route/TMC;

    iget-object v14, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    .line 172
    invoke-interface {v14, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/amap/api/maps/model/LatLng;

    .line 173
    invoke-static {v2, v14}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->calculateDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)I

    move-result v15

    int-to-double v9, v15

    .line 174
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v11, v9

    .line 175
    invoke-virtual {v13}, Lcom/amap/api/services/route/TMC;->getDistance()I

    move-result v15

    add-int/2addr v15, v8

    move/from16 v16, v7

    int-to-double v6, v15

    cmpl-double v15, v11, v6

    if-lez v15, :cond_3

    .line 176
    invoke-virtual {v13}, Lcom/amap/api/services/route/TMC;->getDistance()I

    move-result v6

    int-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    sub-double v6, v11, v6

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v9, v6

    .line 177
    invoke-static {v2, v14, v9, v10}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->getPointForDis(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;D)Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    .line 178
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    .line 182
    :cond_3
    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v14

    .line 185
    :goto_1
    invoke-virtual {v13}, Lcom/amap/api/services/route/TMC;->getDistance()I

    move-result v6

    int-to-double v6, v6

    cmpl-double v9, v11, v6

    if-gez v9, :cond_5

    iget-object v6, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v8

    if-ne v5, v6, :cond_4

    goto :goto_2

    :cond_4
    move/from16 v7, v16

    goto/16 :goto_5

    .line 186
    :cond_5
    :goto_2
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v8

    move/from16 v7, v16

    if-ne v7, v6, :cond_6

    iget-object v6, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v8

    if-ge v5, v6, :cond_6

    :goto_3
    add-int/lit8 v5, v5, 0x1

    iget-object v6, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    .line 187
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_6

    iget-object v6, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    .line 188
    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/amap/api/maps/model/LatLng;

    .line 189
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    add-int/lit8 v7, v7, 0x1

    .line 193
    invoke-virtual {v13}, Lcom/amap/api/services/route/TMC;->getStatus()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v9, "\u7545\u901a"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 194
    new-instance v6, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v6}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {v6, v4}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    iget v9, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

    .line 195
    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    const v9, -0xff0100

    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    .line 194
    invoke-virtual {v0, v6}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    goto/16 :goto_4

    .line 196
    :cond_7
    invoke-virtual {v13}, Lcom/amap/api/services/route/TMC;->getStatus()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v9, "\u7f13\u884c"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 197
    new-instance v6, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v6}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {v6, v4}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    iget v9, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

    .line 198
    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    const/16 v9, -0x100

    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    .line 197
    invoke-virtual {v0, v6}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    goto :goto_4

    .line 199
    :cond_8
    invoke-virtual {v13}, Lcom/amap/api/services/route/TMC;->getStatus()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v9, "\u62e5\u5835"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 200
    new-instance v6, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v6}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {v6, v4}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    iget v9, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

    .line 201
    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    const/high16 v9, -0x10000

    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    .line 200
    invoke-virtual {v0, v6}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    goto :goto_4

    .line 202
    :cond_9
    invoke-virtual {v13}, Lcom/amap/api/services/route/TMC;->getStatus()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v9, "\u4e25\u91cd\u62e5\u5835"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 203
    new-instance v6, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v6}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {v6, v4}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    iget v9, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

    .line 204
    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    const-string v9, "#990033"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    .line 203
    invoke-virtual {v0, v6}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    goto :goto_4

    .line 206
    :cond_a
    new-instance v6, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v6}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    invoke-virtual {v6, v4}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    iget v9, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

    .line 207
    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    const-string v9, "#537edc"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v6, v9}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    .line 206
    invoke-virtual {v0, v6}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    .line 209
    :goto_4
    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 210
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-wide/16 v11, 0x0

    :goto_5
    iget-object v6, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    .line 213
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v8

    if-ne v5, v6, :cond_b

    .line 214
    new-instance v6, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v6}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    const/4 v9, 0x2

    new-array v10, v9, [Lcom/amap/api/maps/model/LatLng;

    aput-object v14, v10, v3

    iget-object v13, v0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    aput-object v13, v10, v8

    invoke-virtual {v6, v10}, Lcom/amap/api/maps/model/PolylineOptions;->add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    .line 215
    invoke-virtual {v6, v8}, Lcom/amap/api/maps/model/PolylineOptions;->setDottedLine(Z)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v6

    .line 214
    invoke-virtual {v0, v6}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    goto :goto_6

    :cond_b
    const/4 v9, 0x2

    :goto_6
    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x2

    goto/16 :goto_0

    :cond_c
    :goto_7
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

    .line 333
    invoke-static {p0, p1}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->calculateDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)I

    move-result v0

    int-to-double v0, v0

    .line 334
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p2, v0

    .line 335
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

    .line 288
    sget v0, Lio/dcloud/js/map/amap/adapter/AMapR;->AMAP_DRAWABLE_AMAP_THROUGH:I

    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method private initPolylineOptions()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 134
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 135
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->getDriveColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v0

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->getRouteWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method

.method private showPolyline()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 139
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addPolyLine(Lcom/amap/api/maps/model/PolylineOptions;)V

    return-void
.end method


# virtual methods
.method public addToMap()V
    .locals 5

    .line 82
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->initPolylineOptions()V

    .line 84
    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mAMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_7

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->truckPath:Lcom/amap/api/services/route/TruckPath;

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 91
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->tmcs:Ljava/util/List;

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->truckPath:Lcom/amap/api/services/route/TruckPath;

    .line 93
    invoke-virtual {v0}, Lcom/amap/api/services/route/TruckPath;->getSteps()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 94
    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->startPoint:Lcom/amap/api/maps/model/LatLng;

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

    check-cast v1, Lcom/amap/api/services/route/TruckStep;

    .line 96
    invoke-virtual {v1}, Lcom/amap/api/services/route/TruckStep;->getPolyline()Ljava/util/List;

    move-result-object v2

    .line 97
    invoke-virtual {v1}, Lcom/amap/api/services/route/TruckStep;->getTMCs()Ljava/util/List;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->tmcs:Ljava/util/List;

    .line 98
    invoke-interface {v3, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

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

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 101
    invoke-virtual {p0, v2}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mLatLngsOfPath:Ljava/util/List;

    .line 102
    invoke-virtual {p0, v2}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->convertToLatLng(Lcom/amap/api/services/core/LatLonPoint;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mPolylineOptions:Lcom/amap/api/maps/model/PolylineOptions;

    .line 105
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->add(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    .line 106
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->startMarker:Lcom/amap/api/maps/model/Marker;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 107
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->startMarker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 108
    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->startMarker:Lcom/amap/api/maps/model/Marker;

    .line 110
    :cond_4
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_5

    .line 111
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endMarker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 112
    iput-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endMarker:Lcom/amap/api/maps/model/Marker;

    .line 114
    :cond_5
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addStartAndEndMarker()V

    .line 115
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->addThroughPointMarker()V

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->isColorfulline:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->tmcs:Ljava/util/List;

    .line 116
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->tmcs:Ljava/util/List;

    .line 117
    invoke-direct {p0, v0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->colorWayUpdate(Ljava/util/List;)V

    goto :goto_2

    .line 119
    :cond_6
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->showPolyline()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_7
    :goto_1
    return-void

    :catchall_0
    move-exception v0

    .line 123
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

    .line 221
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

    .line 240
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    .line 241
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->startPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    .line 242
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v4, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->endPoint:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointList:Ljava/util/List;

    if-eqz v1, :cond_0

    .line 243
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointList:Ljava/util/List;

    .line 244
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 245
    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    iget-object v3, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointList:Ljava/util/List;

    .line 246
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v3}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v3

    iget-object v5, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointList:Ljava/util/List;

    .line 247
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 245
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 250
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    return-object v0
.end method

.method public getRouteWidth()F
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

    return v0
.end method

.method public removeFromMap()V
    .locals 2

    .line 343
    :try_start_0
    invoke-super {p0}, Lio/dcloud/js/map/amap/overlay/RouteOverlay;->removeFromMap()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 345
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    .line 346
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    .line 347
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->remove()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    .line 349
    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 352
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

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->isColorfulline:Z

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

    iput p1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->mWidth:F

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
    iput-boolean p1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerVisible:Z

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 257
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    .line 258
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lio/dcloud/js/map/amap/overlay/TruckRouteColorfulOverLay;->throughPointMarkerList:Ljava/util/List;

    .line 259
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

    .line 263
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method
