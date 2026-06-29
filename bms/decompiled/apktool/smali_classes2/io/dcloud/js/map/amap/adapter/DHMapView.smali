.class public Lio/dcloud/js/map/amap/adapter/DHMapView;
.super Lcom/amap/api/maps/TextureMapView;
.source "DHMapView.java"

# interfaces
.implements Lio/dcloud/js/map/amap/IFMapDispose;
.implements Lcom/amap/api/maps/AMap$OnMarkerClickListener;
.implements Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;
.implements Lcom/amap/api/maps/AMap$OnCameraChangeListener;
.implements Lcom/amap/api/maps/AMap$OnMarkerDragListener;
.implements Lcom/amap/api/maps/AMap$InfoWindowAdapter;
.implements Lcom/amap/api/maps/AMap$OnMapClickListener;
.implements Lcom/amap/api/maps/AMap$OnMapLongClickListener;
.implements Lcom/amap/api/location/AMapLocationListener;


# static fields
.field static final GET_USER_LOCATION_TEMPLATE:Ljava/lang/String; = "{state:%s,point:%s}"

.field public static final MAPTYPE_NORMAL:I = 0x0

.field public static final MAPTYPE_SATELLITE:I = 0x1

.field public static final MAPTYPE_TRAFFIC:I = 0x3e9

.field public static final MAPTYPE_UNTRAFFIC:I = 0x3ea

.field private static final MAP_STATUS_CHANGE:Ljava/lang/String; = "{ callbackType:\'%s\',center:{long:%f,lat:%f},northease:{long:%f,lat:%f},southwest:{long:%f,lat:%f},zoom:%f}"

.field static final PLUS_MAPS_POINT_TEMPLATE:Ljava/lang/String; = "new plus.maps.Point(%s,%s)"

.field private static final POINT_CLICK_TEMPLATE:Ljava/lang/String; = "{callbackType:\'%s\',payload:new plus.maps.Point(%f, %f)}"

.field static final SCAN_SPAN_TIME:I = 0x2710

.field private static final T_GETBOUNDS:Ljava/lang/String; = "{ northease:{longitude:%f,latitude:%f},southwest:{longitude:%f,latitude:%f}}"

.field static aaaaaaaaaaa:I


# instance fields
.field private flag:Ljava/lang/String;

.field private isLoctionReduction:Z

.field private mAMap:Lcom/amap/api/maps/AMap;

.field public mAutoPopFromStack:Z

.field mChangedListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

.field private mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

.field mGULClient:Lcom/amap/api/location/AMapLocationClient;

.field public mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

.field mLocationSource:Lcom/amap/api/maps/LocationSource;

.field private mMapCallBackWebUuids:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMapCircleProxyList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapCircleProxy;",
            ">;"
        }
    .end annotation
.end field

.field private mMapRoutes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapRoute;",
            ">;"
        }
    .end annotation
.end field

.field private mMarkersOverlay:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapMarker;",
            ">;"
        }
    .end annotation
.end field

.field private mPolygonProxiesList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;",
            ">;"
        }
    .end annotation
.end field

.field private mPolylineOptionsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;",
            ">;"
        }
    .end annotation
.end field

.field private mRootView:Landroid/widget/LinearLayout;

.field mSULClient:Lcom/amap/api/location/AMapLocationClient;

.field public mUUID:Ljava/lang/String;

.field protected mWebView:Lio/dcloud/common/DHInterface/IWebview;

.field show:Z

.field tGetUserLocCallbackId:Ljava/lang/String;

.field tGetUserLocWebview:Lio/dcloud/common/DHInterface/IWebview;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/dcloud/common/DHInterface/IWebview;Lcom/amap/api/maps/model/LatLng;IIZZLandroid/widget/LinearLayout;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pContext",
            "pWebView",
            "center",
            "zoom",
            "mapType",
            "traffic",
            "zoomControls",
            "rootView"
        }
    .end annotation

    .line 90
    invoke-direct {p0, p1}, Lcom/amap/api/maps/TextureMapView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAutoPopFromStack:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mUUID:Ljava/lang/String;

    const-string v1, ""

    iput-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->flag:Ljava/lang/String;

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->show:Z

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 394
    new-instance v1, Lio/dcloud/js/map/amap/adapter/DHMapView$3;

    invoke-direct {v1, p0}, Lio/dcloud/js/map/amap/adapter/DHMapView$3;-><init>(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    iput-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationSource:Lcom/amap/api/maps/LocationSource;

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->tGetUserLocWebview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->tGetUserLocCallbackId:Ljava/lang/String;

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->isLoctionReduction:Z

    .line 90
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u6211\u662f\u7f16\u53f7\uff1a"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->aaaaaaaaaaa:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lio/dcloud/js/map/amap/adapter/DHMapView;->aaaaaaaaaaa:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->flag:Ljava/lang/String;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mWebView:Lio/dcloud/common/DHInterface/IWebview;

    .line 92
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapCallBackWebUuids:Ljava/util/ArrayList;

    iput-object p8, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mRootView:Landroid/widget/LinearLayout;

    .line 94
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->getWebviewUUID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->addMapCallBackWebUuid(Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onResume()V

    .line 96
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->initMap()V

    if-nez p3, :cond_0

    .line 98
    invoke-virtual {p0, p4}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setZoom(I)V

    goto :goto_0

    :cond_0
    int-to-float p1, p4

    .line 100
    invoke-static {p3, p1}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLngZoom(Lcom/amap/api/maps/model/LatLng;F)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 101
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V

    :goto_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 105
    invoke-virtual {p1, p6}, Lcom/amap/api/maps/AMap;->setTrafficEnabled(Z)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 106
    invoke-virtual {p1, p5}, Lcom/amap/api/maps/AMap;->setMapType(I)V

    .line 108
    invoke-virtual {p0, p7}, Lio/dcloud/js/map/amap/adapter/DHMapView;->showZoomControls(Z)V

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/js/map/amap/adapter/DHMapView;Lcom/amap/api/location/AMapLocationClient;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->disposeClientResource(Lcom/amap/api/location/AMapLocationClient;)V

    return-void
.end method

.method private disposeClientResource(Lcom/amap/api/location/AMapLocationClient;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "aMapLocationClient"
        }
    .end annotation

    .line 488
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 489
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    return-void
.end method

.method private execCallBack(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMessage"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapCallBackWebUuids:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 733
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 734
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mWebView:Lio/dcloud/common/DHInterface/IWebview;

    invoke-virtual {v2, v3, v1}, Lio/dcloud/js/map/amap/JsMapManager;->findWebviewByUuid(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mUUID:Ljava/lang/String;

    .line 736
    invoke-static {v1, v2, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getMapMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/js/map/amap/adapter/MapMarker;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "marker"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMarkersOverlay:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 587
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 588
    invoke-virtual {v1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public static isRightLocation(DD)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "lat",
            "lng"
        }
    .end annotation

    const-wide/16 v0, 0x1

    cmpl-double v2, p0, v0

    if-eqz v2, :cond_0

    cmpl-double p0, p2, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public addMapCallBackWebUuid(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "uuid"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapCallBackWebUuids:Ljava/util/ArrayList;

    .line 721
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapCallBackWebUuids:Ljava/util/ArrayList;

    .line 722
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addOverlay(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pOverlay"
        }
    .end annotation

    .line 254
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapMarker;

    if-eqz v0, :cond_0

    .line 255
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapMarker;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMarkersOverlay:Ljava/util/ArrayList;

    .line 256
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 257
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->checkPop()V

    goto :goto_0

    .line 258
    :cond_0
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    if-eqz v0, :cond_1

    .line 259
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mPolylineOptionsList:Ljava/util/ArrayList;

    .line 260
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 261
    :cond_1
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;

    if-eqz v0, :cond_2

    .line 262
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mPolygonProxiesList:Ljava/util/ArrayList;

    .line 263
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 264
    :cond_2
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapRoute;

    if-eqz v0, :cond_3

    .line 265
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapRoute;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapRoutes:Ljava/util/ArrayList;

    .line 266
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 267
    :cond_3
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapCircleProxyList:Ljava/util/ArrayList;

    .line 268
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    return-void
.end method

.method public clearMapCallBack()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapCallBackWebUuids:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 727
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_0
    return-void
.end method

.method public clearOverlays()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 321
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->clear()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mPolygonProxiesList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 323
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mPolylineOptionsList:Ljava/util/ArrayList;

    .line 324
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMarkersOverlay:Ljava/util/ArrayList;

    .line 325
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapRoutes:Ljava/util/ArrayList;

    .line 326
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 328
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->refreshDrawableState()V

    return-void
.end method

.method public close()V
    .locals 0

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->show:Z

    if-eqz v0, :cond_0

    .line 115
    invoke-super {p0, p1}, Lcom/amap/api/maps/TextureMapView;->dispatchDraw(Landroid/graphics/Canvas;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->show:Z

    .line 118
    new-instance p1, Lio/dcloud/js/map/amap/adapter/DHMapView$1;

    invoke-direct {p1, p0}, Lio/dcloud/js/map/amap/adapter/DHMapView$1;-><init>(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    const-wide/16 v0, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method

.method public dispose()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 177
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->clear()V

    .line 178
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->clearMapCallBack()V

    return-void
.end method

.method public getBounds()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 714
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getProjection()Lcom/amap/api/maps/Projection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/Projection;->getVisibleRegion()Lcom/amap/api/maps/model/VisibleRegion;

    move-result-object v0

    .line 715
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, v0, Lcom/amap/api/maps/model/VisibleRegion;->farRight:Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v3, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 716
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, v0, Lcom/amap/api/maps/model/VisibleRegion;->farRight:Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v3, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    iget-object v3, v0, Lcom/amap/api/maps/model/VisibleRegion;->nearLeft:Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v3, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 717
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    iget-object v0, v0, Lcom/amap/api/maps/model/VisibleRegion;->nearLeft:Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const/4 v3, 0x3

    aput-object v0, v2, v3

    const-string/jumbo v0, "{ northease:{longitude:%f,latitude:%f},southwest:{longitude:%f,latitude:%f}}"

    .line 715
    invoke-static {v1, v0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentCenter(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "webview",
            "callBackId"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 492
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v0

    iget-object v0, v0, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    const-string v1, "new plus.maps.Point(%s,%s)"

    const-string/jumbo v2, "{state:%s,point:%s}"

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    .line 497
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v0, :cond_0

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v5

    .line 495
    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    iget-wide v8, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    aput-object v8, v4, v5

    iget-wide v8, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v4, v3

    invoke-static {v6, v1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v7, v3

    invoke-static {v2, v7}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-array v0, v4, [Ljava/lang/Object;

    const/4 v7, -0x1

    .line 497
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v0, v5

    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v6, v4, v5

    aput-object v6, v4, v3

    invoke-static {v7, v1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v2, v0}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 500
    :goto_0
    invoke-static {p1, p2, v0}, Lio/dcloud/js/map/amap/MapJsUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getInfoContents(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getInfoWindow(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    .line 663
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMapMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/js/map/amap/adapter/MapMarker;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    if-eqz p1, :cond_2

    .line 665
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getLoadImageDataURL()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 666
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 667
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->base64ToBitmap(Landroid/widget/ImageView;)V

    return-object p1

    :cond_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 669
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getLoadImage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 670
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 671
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->loadImageBitmap(Landroid/widget/ImageView;)V

    return-object p1

    .line 674
    :cond_1
    new-instance p1, Lio/dcloud/js/map/amap/adapter/PopViewLayout;

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    invoke-virtual {v1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getBubbleLabel()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    invoke-virtual {v2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getPopIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-direct {p1, v0, v1, v2}, Lio/dcloud/js/map/amap/adapter/PopViewLayout;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getUserLocation(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "webview",
            "callBackId"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->tGetUserLocWebview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->tGetUserLocCallbackId:Ljava/lang/String;

    .line 450
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 p2, 0x0

    .line 451
    invoke-virtual {p1, p2}, Lcom/amap/api/location/AMapLocationClientOption;->setNoLocReqCgiEnable(Z)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 p2, 0x1

    .line 452
    invoke-virtual {p1, p2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 455
    invoke-virtual {p1, p2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocationLatest(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 457
    :try_start_0
    new-instance p1, Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mGULClient:Lcom/amap/api/location/AMapLocationClient;

    .line 459
    invoke-virtual {p1, p0}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mGULClient:Lcom/amap/api/location/AMapLocationClient;

    .line 460
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 462
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public initMap()V
    .locals 2

    const/4 v0, 0x0

    .line 126
    invoke-static {v0}, Lcom/amap/apis/utils/core/api/AMapUtilCoreApi;->setCollectInfoEnable(Z)V

    .line 127
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 129
    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 130
    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnInfoWindowClickListener(Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 131
    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 132
    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMarkerDragListener(Lcom/amap/api/maps/AMap$OnMarkerDragListener;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 133
    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setInfoWindowAdapter(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 134
    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMapClickListener(Lcom/amap/api/maps/AMap$OnMapClickListener;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 135
    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMapLongClickListener(Lcom/amap/api/maps/AMap$OnMapLongClickListener;)V

    .line 136
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/util/language/LanguageUtil;->getCurrentLocaleLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string/jumbo v1, "zh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    const-string v1, "en"

    .line 138
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    const-string/jumbo v1, "zh_cn"

    .line 140
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    .line 142
    :goto_0
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->initMarkerOverlays()V

    .line 143
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->initUserLocationOverlay()V

    return-void
.end method

.method public initMarkerOverlays()V
    .locals 4

    const-string v0, "res/point.png"

    .line 155
    invoke-static {v0}, Lio/dcloud/common/adapter/util/PlatformUtil;->getResInputStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 156
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    .line 157
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v2, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 158
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMarkersOverlay:Ljava/util/ArrayList;

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mPolylineOptionsList:Ljava/util/ArrayList;

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mPolygonProxiesList:Ljava/util/ArrayList;

    .line 161
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapCircleProxyList:Ljava/util/ArrayList;

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapRoutes:Ljava/util/ArrayList;

    return-void
.end method

.method public initUserLocationOverlay()V
    .locals 0

    return-void
.end method

.method public locationReStart()V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->isLoctionReduction:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 527
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->showUserLocation(Z)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->isLoctionReduction:Z

    :cond_0
    return-void
.end method

.method public locationStop()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mChangedListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 518
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->showUserLocation(Z)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->isLoctionReduction:Z

    :cond_0
    return-void
.end method

.method public onCameraChange(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    return-void
.end method

.method public onCameraChangeFinish(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 615
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getProjection()Lcom/amap/api/maps/Projection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/Projection;->getVisibleRegion()Lcom/amap/api/maps/model/VisibleRegion;

    move-result-object v0

    .line 616
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string/jumbo v2, "{ callbackType:\'%s\',center:{long:%f,lat:%f},northease:{long:%f,lat:%f},southwest:{long:%f,lat:%f},zoom:%f}"

    const/16 v3, 0x8

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "change"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget-object v4, p1, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    iget-object v4, p1, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 617
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v3, v5

    iget-object v4, v0, Lcom/amap/api/maps/model/VisibleRegion;->farRight:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v3, v5

    iget-object v4, v0, Lcom/amap/api/maps/model/VisibleRegion;->farRight:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const/4 v5, 0x4

    aput-object v4, v3, v5

    iget-object v4, v0, Lcom/amap/api/maps/model/VisibleRegion;->nearLeft:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 618
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const/4 v5, 0x5

    aput-object v4, v3, v5

    iget-object v0, v0, Lcom/amap/api/maps/model/VisibleRegion;->nearLeft:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const/4 v4, 0x6

    aput-object v0, v3, v4

    iget p1, p1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 v0, 0x7

    aput-object p1, v3, v0

    .line 616
    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->execCallBack(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 620
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAutoPopFromStack:Z

    if-nez v0, :cond_0

    .line 537
    invoke-super {p0}, Lcom/amap/api/maps/TextureMapView;->onDetachedFromWindow()V

    :cond_0
    return-void
.end method

.method public onInfoWindowClick(Lcom/amap/api/maps/model/Marker;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    .line 561
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    .line 562
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMapMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/js/map/amap/adapter/MapMarker;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 576
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getWebview()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v0

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getUuid()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "{type:\'bubbleclick\'}"

    invoke-static {v0, p1, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "aMapLocation"
        }
    .end annotation

    .line 473
    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    .line 474
    sget-object p1, Lio/dcloud/common/constant/DOMException;->MSG_GEOLOCATION_PROVIDER_ERROR:Ljava/lang/String;

    const/4 v0, 0x0

    const/16 v4, 0x11

    const-string v5, "geolocation"

    invoke-static {v4, v5, p1, v0}, Lio/dcloud/common/constant/DOMException;->toString(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-array v0, v3, [Ljava/lang/Object;

    .line 475
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    aput-object p1, v0, v1

    const-string/jumbo p1, "{code:%d,message:\'%s\'}"

    invoke-static {p1, v0}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-array v0, v3, [Ljava/lang/Object;

    .line 477
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v2

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v3, v2

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    aput-object p1, v3, v1

    const-string p1, "new plus.maps.Point(%s,%s)"

    invoke-static {v4, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string/jumbo p1, "{state:%s,point:%s}"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->tGetUserLocWebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->tGetUserLocCallbackId:Ljava/lang/String;

    .line 479
    invoke-static {v0, v1, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mGULClient:Lcom/amap/api/location/AMapLocationClient;

    .line 480
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->disposeClientResource(Lcom/amap/api/location/AMapLocationClient;)V

    return-void
.end method

.method public onMapClick(Lcom/amap/api/maps/model/LatLng;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    if-eqz v0, :cond_0

    .line 695
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 696
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    .line 698
    :cond_0
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "click"

    aput-object v3, v1, v2

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v1, v2

    const-string/jumbo p1, "{callbackType:\'%s\',payload:new plus.maps.Point(%f, %f)}"

    invoke-static {v0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->execCallBack(Ljava/lang/String;)V

    return-void
.end method

.method public onMapLongClick(Lcom/amap/api/maps/model/LatLng;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    .line 703
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "click"

    aput-object v3, v1, v2

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v1, v2

    const-string/jumbo p1, "{callbackType:\'%s\',payload:new plus.maps.Point(%f, %f)}"

    invoke-static {v0, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->execCallBack(Ljava/lang/String;)V

    return-void
.end method

.method public onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    .line 544
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMapMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/js/map/amap/adapter/MapMarker;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    if-eqz p1, :cond_2

    .line 546
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getBubbleLabel()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 547
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 548
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 550
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    :cond_1
    :goto_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 553
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getWebview()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mClickMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getUuid()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "{type:\'markerclick\'}"

    invoke-static {p1, v0, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public onMarkerDrag(Lcom/amap/api/maps/model/Marker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    return-void
.end method

.method public onMarkerDragEnd(Lcom/amap/api/maps/model/Marker;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    .line 631
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMapMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/js/map/amap/adapter/MapMarker;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 637
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    .line 638
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getWebview()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v1

    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getUuid()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const/4 v4, 0x1

    aput-object p1, v3, v4

    const-string/jumbo p1, "{type:\'onDrag\',pt:new plus.maps.Point(%f, %f)}"

    invoke-static {v2, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onMarkerDragStart(Lcom/amap/api/maps/model/Marker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    return-void
.end method

.method public removeOverlay(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pOverlay"
        }
    .end annotation

    .line 282
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapMarker;

    if-eqz v0, :cond_0

    .line 283
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapMarker;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMarkersOverlay:Ljava/util/ArrayList;

    .line 284
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 285
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMarkersOverlay:Ljava/util/ArrayList;

    .line 286
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 288
    :cond_0
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    if-eqz v0, :cond_1

    .line 289
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    .line 290
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->getPolyline()Lcom/amap/api/maps/model/Polyline;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 291
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->getPolyline()Lcom/amap/api/maps/model/Polyline;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Polyline;->remove()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mPolylineOptionsList:Ljava/util/ArrayList;

    .line 292
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 294
    :cond_1
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;

    if-eqz v0, :cond_2

    .line 295
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;

    .line 296
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->getPolygon()Lcom/amap/api/maps/model/Polygon;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 297
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPolygonProxy;->getPolygon()Lcom/amap/api/maps/model/Polygon;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Polygon;->remove()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mPolygonProxiesList:Ljava/util/ArrayList;

    .line 298
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 300
    :cond_2
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapRoute;

    if-eqz v0, :cond_3

    .line 301
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapRoute;

    .line 302
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapRoute;->removeFromMap()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapRoutes:Ljava/util/ArrayList;

    .line 303
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 304
    :cond_3
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    if-eqz v0, :cond_4

    .line 305
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 306
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->getCircle()Lcom/amap/api/maps/model/Circle;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 307
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->getCircle()Lcom/amap/api/maps/model/Circle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Circle;->remove()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mMapCircleProxyList:Ljava/util/ArrayList;

    .line 308
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    return-void
.end method

.method public setCenter(Lio/dcloud/js/map/amap/adapter/MapPoint;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "pCenter"
        }
    .end annotation

    .line 197
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/maps/CameraUpdateFactory;->changeLatLng(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 199
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/AMap;->animateCamera(Lcom/amap/api/maps/CameraUpdate;)V

    return-void
.end method

.method public setCenterAndZoom(Lio/dcloud/js/map/amap/adapter/MapPoint;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pCenter",
            "pZoom"
        }
    .end annotation

    .line 217
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLngZoom(Lcom/amap/api/maps/model/LatLng;F)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 218
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/AMap;->animateCamera(Lcom/amap/api/maps/CameraUpdate;)V

    return-void
.end method

.method public setMapType(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pType"
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v0, :cond_2

    const/16 v1, 0x3e9

    if-eq p1, v1, :cond_1

    const/16 v0, 0x3ea

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    const/4 v0, 0x0

    .line 360
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setTrafficEnabled(Z)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 357
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setTrafficEnabled(Z)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    const/4 v0, 0x2

    .line 354
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setMapType(I)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 363
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setMapType(I)V

    :goto_0
    return-void
.end method

.method protected setVisible(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pIsVisible"
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mRootView:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    .line 231
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 232
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mRootView:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    .line 234
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mRootView:Landroid/widget/LinearLayout;

    .line 235
    new-instance v0, Lio/dcloud/js/map/amap/adapter/DHMapView$2;

    invoke-direct {v0, p0}, Lio/dcloud/js/map/amap/adapter/DHMapView$2;-><init>(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public setZoom(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pZoom"
        }
    .end annotation

    int-to-float p1, p1

    .line 212
    invoke-static {p1}, Lcom/amap/api/maps/CameraUpdateFactory;->zoomTo(F)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 213
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V

    return-void
.end method

.method public showUserLocation(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pDisplay"
        }
    .end annotation

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    const/4 v0, 0x0

    .line 384
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mLocationSource:Lcom/amap/api/maps/LocationSource;

    .line 386
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setLocationSource(Lcom/amap/api/maps/LocationSource;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    const/4 v0, 0x1

    .line 387
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 390
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->setMyLocationType(I)V

    :goto_0
    return-void
.end method

.method public showZoomControls(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pDisplay"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAMap:Lcom/amap/api/maps/AMap;

    .line 339
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getUiSettings()Lcom/amap/api/maps/UiSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/UiSettings;->setZoomControlsEnabled(Z)V

    return-void
.end method
