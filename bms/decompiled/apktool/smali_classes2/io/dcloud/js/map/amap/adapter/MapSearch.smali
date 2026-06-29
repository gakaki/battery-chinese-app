.class public Lio/dcloud/js/map/amap/adapter/MapSearch;
.super Ljava/lang/Object;
.source "MapSearch.java"


# static fields
.field private static final BUS_MODE_SEARCH:I = 0x0

.field private static final DRIVING_MODE_SEARCH:I = 0x1

.field private static final POISEARCH_TYPE:I = 0x0

.field private static final ROUTESEARCH_TYPE:I = 0x1

.field private static final SEARCH_ACTION:I = 0x2710

.field private static final WALK_MODE_SEARCH:I = 0x2


# instance fields
.field private busMode:I

.field private drivingMode:I

.field private mCallResultDatas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;",
            ">;"
        }
    .end annotation
.end field

.field public mCallbackId:Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private mIWebview:Lio/dcloud/common/DHInterface/IWebview;

.field private mIndex:I

.field mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

.field private mPageCapacity:I

.field mPoiSearchListener:Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;

.field mRouteSearchListener:Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

.field private mSearchHandler:Lcom/amap/api/services/route/RouteSearch;

.field private walkMode:I


# direct methods
.method public constructor <init>(Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pIWebview"
        }
    .end annotation

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIndex:I

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->busMode:I

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->drivingMode:I

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->walkMode:I

    .line 95
    new-instance v0, Lio/dcloud/js/map/amap/adapter/MapSearch$1;

    invoke-direct {v0, p0}, Lio/dcloud/js/map/amap/adapter/MapSearch$1;-><init>(Lio/dcloud/js/map/amap/adapter/MapSearch;)V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 759
    new-instance v0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;

    invoke-direct {v0, p0}, Lio/dcloud/js/map/amap/adapter/MapSearch$6;-><init>(Lio/dcloud/js/map/amap/adapter/MapSearch;)V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mRouteSearchListener:Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

    .line 883
    new-instance v0, Lio/dcloud/js/map/amap/adapter/MapSearch$7;

    invoke-direct {v0, p0}, Lio/dcloud/js/map/amap/adapter/MapSearch$7;-><init>(Lio/dcloud/js/map/amap/adapter/MapSearch;)V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mPoiSearchListener:Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;

    :try_start_0
    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 132
    new-instance v0, Lcom/amap/api/services/route/RouteSearch;

    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/amap/api/services/route/RouteSearch;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mSearchHandler:Lcom/amap/api/services/route/RouteSearch;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mRouteSearchListener:Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;

    .line 133
    invoke-virtual {v0, p1}, Lcom/amap/api/services/route/RouteSearch;->setRouteSearchListener(Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic access$000(Lio/dcloud/js/map/amap/adapter/MapSearch;)I
    .locals 0

    .line 59
    iget p0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mPageCapacity:I

    return p0
.end method

.method static synthetic access$100(Lio/dcloud/js/map/amap/adapter/MapSearch;)I
    .locals 0

    .line 59
    iget p0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIndex:I

    return p0
.end method

.method static synthetic access$1000(Lio/dcloud/js/map/amap/adapter/MapSearch;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Position_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$102(Lio/dcloud/js/map/amap/adapter/MapSearch;I)I
    .locals 0

    .line 59
    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIndex:I

    return p1
.end method

.method static synthetic access$1100(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->onSearchComplete(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_SearchPoiResult_Obj(Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/util/ArrayList;)Lorg/json/JSONArray;
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->toPositionArray(Ljava/util/ArrayList;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lio/dcloud/js/map/amap/adapter/MapSearch;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 59
    iget-object p0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$300(Lio/dcloud/js/map/amap/adapter/MapSearch;)Landroid/os/Handler;
    .locals 0

    .line 59
    iget-object p0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->route_error_callback_js(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lio/dcloud/js/map/amap/adapter/MapSearch;Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getMapPoint(Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/js/map/amap/adapter/MapSearch;->toWalkRouteArray(Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/js/map/amap/adapter/MapSearch;->toDriveRouteArray(Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/js/map/amap/adapter/MapSearch;->toBusRouteArray(Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_SearchRouteResult_Obj(Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    move-result-object p0

    return-object p0
.end method

.method private create_jsBusRouteObject(Lcom/amap/api/services/route/BusPath;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "path",
            "startp",
            "endp"
        }
    .end annotation

    .line 708
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "sp"

    .line 710
    invoke-direct {p0, p2, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "ep"

    .line 712
    invoke-direct {p0, p3, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "plus.maps.Route"

    const-string v2, "sp,ep,false"

    const-string v3, "route"

    .line 714
    invoke-static {v0, v3, v1, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->create_Js_Var(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 715
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusPath;->getDistance()F

    move-result v1

    float-to-double v1, v1

    const-string v4, "distance"

    invoke-static {v0, v3, v4, v1, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    const-string v1, "routeTip"

    const-string v2, ""

    .line 716
    invoke-static {v0, v3, v1, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Route_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_UUID_"

    .line 719
    invoke-static {v0, v3, v2, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    new-instance v2, Lio/dcloud/js/map/amap/JsMapRoute;

    iget-object v4, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-direct {v2, v4}, Lio/dcloud/js/map/amap/JsMapRoute;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    .line 721
    invoke-virtual {v2, p1}, Lio/dcloud/js/map/amap/JsMapRoute;->setRoute(Ljava/lang/Object;)V

    .line 722
    invoke-virtual {v2, p2, p3}, Lio/dcloud/js/map/amap/JsMapRoute;->setPoint(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    .line 723
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Lio/dcloud/js/map/amap/JsMapManager;->putJsObject(Ljava/lang/String;Lio/dcloud/js/map/amap/JsMapObject;)V

    .line 751
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private create_jsDriveRouteObject(Lcom/amap/api/services/route/DrivePath;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "dp",
            "startp",
            "endp"
        }
    .end annotation

    .line 658
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "sp"

    .line 660
    invoke-direct {p0, p2, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "ep"

    .line 662
    invoke-direct {p0, p3, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "plus.maps.Route"

    const-string v2, "sp,ep,false"

    const-string v3, "route"

    .line 664
    invoke-static {v0, v3, v1, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->create_Js_Var(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 665
    invoke-virtual {p1}, Lcom/amap/api/services/route/DrivePath;->getSteps()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/DriveStep;

    invoke-virtual {v1}, Lcom/amap/api/services/route/DriveStep;->getPolyline()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-double v4, v1

    const-string v1, "pointCount"

    invoke-static {v0, v3, v1, v4, v5}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    .line 666
    invoke-virtual {p1}, Lcom/amap/api/services/route/DrivePath;->getSteps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/DriveStep;

    invoke-virtual {v1}, Lcom/amap/api/services/route/DriveStep;->getDistance()F

    move-result v1

    float-to-double v4, v1

    const-string v1, "distance"

    invoke-static {v0, v3, v1, v4, v5}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    .line 667
    invoke-virtual {p1}, Lcom/amap/api/services/route/DrivePath;->getSteps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/DriveStep;

    invoke-virtual {v1}, Lcom/amap/api/services/route/DriveStep;->getInstruction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "routeTip"

    invoke-static {v0, v3, v2, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Route_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_UUID_"

    .line 670
    invoke-static {v0, v3, v2, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    new-instance v2, Lio/dcloud/js/map/amap/JsMapRoute;

    iget-object v4, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-direct {v2, v4}, Lio/dcloud/js/map/amap/JsMapRoute;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    .line 672
    invoke-virtual {v2, p1}, Lio/dcloud/js/map/amap/JsMapRoute;->setRoute(Ljava/lang/Object;)V

    .line 673
    invoke-virtual {v2, p2, p3}, Lio/dcloud/js/map/amap/JsMapRoute;->setPoint(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    .line 674
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object p2

    invoke-virtual {p2, v1, v2}, Lio/dcloud/js/map/amap/JsMapManager;->putJsObject(Ljava/lang/String;Lio/dcloud/js/map/amap/JsMapObject;)V

    .line 676
    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    .line 677
    invoke-virtual {p1}, Lcom/amap/api/services/route/DrivePath;->getSteps()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/amap/api/services/route/DriveStep;

    .line 678
    invoke-virtual {p3}, Lcom/amap/api/services/route/DriveStep;->getPolyline()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/core/LatLonPoint;

    .line 679
    invoke-direct {p0, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getMapPoint(Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    const-string p1, "pointList"

    .line 682
    invoke-static {v0, v3, p1, p2}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)V

    .line 683
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private create_jsWalkRouteObject(Lcom/amap/api/services/route/WalkPath;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "walkPath",
            "startp",
            "endp"
        }
    .end annotation

    .line 606
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "sp"

    .line 608
    invoke-direct {p0, p2, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "ep"

    .line 610
    invoke-direct {p0, p3, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "plus.maps.Route"

    const-string v2, "sp,ep,false"

    const-string v3, "route"

    .line 612
    invoke-static {v0, v3, v1, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->create_Js_Var(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 613
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkPath;->getSteps()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/WalkStep;

    invoke-virtual {v1}, Lcom/amap/api/services/route/WalkStep;->getPolyline()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    int-to-double v4, v1

    const-string v1, "pointCount"

    invoke-static {v0, v3, v1, v4, v5}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    .line 614
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkPath;->getSteps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/WalkStep;

    invoke-virtual {v1}, Lcom/amap/api/services/route/WalkStep;->getDistance()F

    move-result v1

    float-to-double v4, v1

    const-string v1, "distance"

    invoke-static {v0, v3, v1, v4, v5}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    .line 615
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkPath;->getSteps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/WalkStep;

    invoke-virtual {v1}, Lcom/amap/api/services/route/WalkStep;->getInstruction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "routeTip"

    invoke-static {v0, v3, v2, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Route_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_UUID_"

    .line 618
    invoke-static {v0, v3, v2, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    new-instance v2, Lio/dcloud/js/map/amap/JsMapRoute;

    iget-object v4, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-direct {v2, v4}, Lio/dcloud/js/map/amap/JsMapRoute;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    .line 620
    invoke-virtual {v2, p1}, Lio/dcloud/js/map/amap/JsMapRoute;->setRoute(Ljava/lang/Object;)V

    .line 621
    invoke-virtual {v2, p2, p3}, Lio/dcloud/js/map/amap/JsMapRoute;->setPoint(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    .line 622
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Lio/dcloud/js/map/amap/JsMapManager;->putJsObject(Ljava/lang/String;Lio/dcloud/js/map/amap/JsMapObject;)V

    .line 631
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pPoint",
            "pName"
        }
    .end annotation

    .line 573
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 574
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatitude()D

    move-result-wide v1

    double-to-float v1, v1

    .line 575
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLongitude()D

    move-result-wide v2

    double-to-float p1, v2

    .line 577
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "plus.maps.Point"

    invoke-static {v0, p2, v1, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->create_Js_Var(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private create_js_Position_Obj(Lcom/amap/api/services/core/PoiItem;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "poi"
        }
    .end annotation

    .line 505
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 507
    invoke-virtual {p1}, Lcom/amap/api/services/core/PoiItem;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getMapPoint(Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v1

    const-string v2, "p"

    invoke-direct {p0, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "plus.maps.Position"

    const-string v3, "pos"

    .line 509
    invoke-static {v0, v3, v1, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->create_Js_Var(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 510
    invoke-virtual {p1}, Lcom/amap/api/services/core/PoiItem;->getSnippet()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/common/util/PdrUtil;->makeQueryStringAllRegExp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "address"

    invoke-static {v0, v3, v2, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 511
    invoke-virtual {p1}, Lcom/amap/api/services/core/PoiItem;->getCityName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/common/util/PdrUtil;->makeQueryStringAllRegExp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "city"

    invoke-static {v0, v3, v2, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    invoke-virtual {p1}, Lcom/amap/api/services/core/PoiItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/common/util/PdrUtil;->makeQueryStringAllRegExp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    invoke-static {v0, v3, v2, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "phone"

    .line 513
    invoke-virtual {p1}, Lcom/amap/api/services/core/PoiItem;->getTel()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v3, v1, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "postcode"

    .line 514
    invoke-virtual {p1}, Lcom/amap/api/services/core/PoiItem;->getPostcode()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v3, v1, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private create_js_Position_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pt",
            "posName"
        }
    .end annotation

    .line 519
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "p"

    .line 521
    invoke-direct {p0, p1, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Point_Obj(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "plus.maps.Position"

    .line 522
    invoke-static {v0, p2, p1, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->create_Js_Var(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private create_js_SearchPoiResult_Obj(Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pName",
            "pRet"
        }
    .end annotation

    const-string v0, "plus.maps.__SearchPoiResult__"

    const/4 v1, 0x0

    .line 500
    invoke-static {p2, p1, v0, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->create_Js_Var(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method private create_js_SearchRouteResult_Obj(Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pName",
            "pRet"
        }
    .end annotation

    const-string v0, "plus.maps.__SearchRouteResult__"

    const/4 v1, 0x0

    .line 535
    invoke-static {p2, p1, v0, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->create_Js_Var(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method private getCityKey(Lcom/amap/api/services/geocoder/RegeocodeQuery;Lio/dcloud/common/DHInterface/ICallBack;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "regeocodeQuery",
            "callBack"
        }
    .end annotation

    .line 463
    :try_start_0
    new-instance v0, Lcom/amap/api/services/geocoder/GeocodeSearch;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/services/geocoder/GeocodeSearch;-><init>(Landroid/content/Context;)V

    .line 464
    new-instance v1, Lio/dcloud/js/map/amap/adapter/MapSearch$5;

    invoke-direct {v1, p0, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch$5;-><init>(Lio/dcloud/js/map/amap/adapter/MapSearch;Lio/dcloud/common/DHInterface/ICallBack;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->setOnGeocodeSearchListener(Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;)V

    .line 478
    invoke-virtual {v0, p1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->getFromLocationAsyn(Lcom/amap/api/services/geocoder/RegeocodeQuery;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 480
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private getGeocodeLatLon(Lcom/amap/api/services/geocoder/GeocodeQuery;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10
        }
        names = {
            "query",
            "data",
            "pointType"
        }
    .end annotation

    .line 424
    :try_start_0
    new-instance v0, Lcom/amap/api/services/geocoder/GeocodeSearch;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/services/geocoder/GeocodeSearch;-><init>(Landroid/content/Context;)V

    .line 425
    invoke-virtual {v0, p1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->getFromLocationNameAsyn(Lcom/amap/api/services/geocoder/GeocodeQuery;)V

    .line 426
    new-instance p1, Lio/dcloud/js/map/amap/adapter/MapSearch$4;

    invoke-direct {p1, p0, p3, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch$4;-><init>(Lio/dcloud/js/map/amap/adapter/MapSearch;ILio/dcloud/js/map/amap/adapter/AMapSearchResultData;)V

    invoke-virtual {v0, p1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->setOnGeocodeSearchListener(Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 452
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private getLatLonPoint(Ljava/lang/Object;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)Lcom/amap/api/services/core/LatLonPoint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "lonPoint",
            "city",
            "data",
            "pointType"
        }
    .end annotation

    .line 401
    instance-of v0, p1, Lcom/amap/api/services/core/LatLonPoint;

    if-eqz v0, :cond_0

    .line 402
    check-cast p1, Lcom/amap/api/services/core/LatLonPoint;

    return-object p1

    .line 403
    :cond_0
    instance-of v0, p1, Lio/dcloud/js/map/amap/adapter/MapPoint;

    if-eqz v0, :cond_2

    const/4 p2, 0x1

    if-ne p4, p2, :cond_1

    .line 405
    move-object p2, p1

    check-cast p2, Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {p2}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    iput-object p2, p3, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pStart:Ljava/lang/Object;

    goto :goto_0

    .line 407
    :cond_1
    move-object p2, p1

    check-cast p2, Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {p2}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    iput-object p2, p3, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pEnd:Ljava/lang/Object;

    .line 409
    :goto_0
    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    return-object p1

    .line 411
    :cond_2
    new-instance v0, Lcom/amap/api/services/geocoder/GeocodeQuery;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, p1, p2}, Lcom/amap/api/services/geocoder/GeocodeQuery;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    invoke-direct {p0, v0, p3, p4}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getGeocodeLatLon(Lcom/amap/api/services/geocoder/GeocodeQuery;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private getMapPoint(Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "point"
        }
    .end annotation

    .line 950
    new-instance v0, Lio/dcloud/js/map/amap/adapter/MapPoint;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private onSearchComplete(ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "searchType",
            "pScript"
        }
    .end annotation

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mCallbackId:Ljava/lang/String;

    .line 493
    invoke-static {p1, v0, p2}, Lio/dcloud/js/map/amap/MapJsUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mCallbackId:Ljava/lang/String;

    .line 495
    invoke-static {p1, v0, p2}, Lio/dcloud/js/map/amap/MapJsUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private route_error_callback_js(ILjava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "state",
            "msg"
        }
    .end annotation

    .line 876
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "srr"

    .line 877
    invoke-direct {p0, v0, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_SearchRouteResult_Obj(Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    const-string v1, "__state__"

    int-to-double v2, p1

    .line 878
    invoke-static {p2, v0, v1, v2, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    const-string p1, "__type__"

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 879
    invoke-static {p2, v0, p1, v1, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    .line 880
    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-direct {p0, p2, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->onSearchComplete(ILjava/lang/String;)V

    return-void
.end method

.method private toBusRouteArray(Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "list",
            "startp",
            "endp"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/BusPath;",
            ">;",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ")",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    .line 693
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 694
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/BusPath;

    .line 695
    invoke-direct {p0, v1, p2, p3}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_jsBusRouteObject(Lcom/amap/api/services/route/BusPath;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private toDriveRouteArray(Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "list",
            "startp",
            "endp"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/DrivePath;",
            ">;",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ")",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    .line 643
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 644
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/DrivePath;

    .line 645
    invoke-direct {p0, v1, p2, p3}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_jsDriveRouteObject(Lcom/amap/api/services/route/DrivePath;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private toPositionArray(Ljava/util/ArrayList;)Lorg/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/services/core/PoiItem;",
            ">;)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    .line 527
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 528
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/core/PoiItem;

    .line 529
    invoke-direct {p0, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_js_Position_Obj(Lcom/amap/api/services/core/PoiItem;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private toWalkRouteArray(Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "list",
            "startp",
            "endp"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/WalkPath;",
            ">;",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ")",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    .line 589
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 590
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/route/WalkPath;

    .line 592
    invoke-direct {p0, v1, p2, p3}, Lio/dcloud/js/map/amap/adapter/MapSearch;->create_jsWalkRouteObject(Lcom/amap/api/services/route/WalkPath;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public drivingSearch(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pStart",
            "startCity",
            "pEnd",
            "endCity"
        }
    .end annotation

    .line 356
    new-instance v6, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

    const/4 v1, 0x1

    move-object v0, v6

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;-><init>(ILjava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 357
    invoke-direct {p0, p1, p2, v6, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getLatLonPoint(Ljava/lang/Object;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    const/4 p2, 0x2

    .line 358
    invoke-direct {p0, p3, p4, v6, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getLatLonPoint(Ljava/lang/Object;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 363
    :cond_0
    new-instance v1, Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    invoke-direct {v1, p1, p2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;-><init>(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    .line 365
    new-instance p1, Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;

    iget v2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->drivingMode:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;-><init>(Lcom/amap/api/services/route/RouteSearch$FromAndTo;ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mSearchHandler:Lcom/amap/api/services/route/RouteSearch;

    .line 366
    invoke-virtual {p2, p1}, Lcom/amap/api/services/route/RouteSearch;->calculateDriveRouteAsyn(Lcom/amap/api/services/route/RouteSearch$DriveRouteQuery;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public getPageCapacity()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mPageCapacity:I

    return v0
.end method

.method public poiSearchInCity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pCity",
            "pKeyCode",
            "index"
        }
    .end annotation

    .line 180
    new-instance v0, Lcom/amap/api/services/poisearch/PoiSearch$Query;

    const-string v1, ""

    invoke-direct {v0, p2, v1, p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 181
    invoke-static {p3, p1}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIndex:I

    add-int/lit8 p1, p1, 0x1

    .line 182
    invoke-virtual {v0, p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageNum(I)V

    iget p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mPageCapacity:I

    .line 183
    invoke-virtual {v0, p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageSize(I)V

    .line 185
    :try_start_0
    new-instance p1, Lcom/amap/api/services/poisearch/PoiSearch;

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2, v0}, Lcom/amap/api/services/poisearch/PoiSearch;-><init>(Landroid/content/Context;Lcom/amap/api/services/poisearch/PoiSearch$Query;)V

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mPoiSearchListener:Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;

    .line 186
    invoke-virtual {p1, p2}, Lcom/amap/api/services/poisearch/PoiSearch;->setOnPoiSearchListener(Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;)V

    .line 187
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch;->searchPOIAsyn()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 189
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public poiSearchInbounds(Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "pKeyCode",
            "ptLB",
            "ptRT",
            "index"
        }
    .end annotation

    .line 241
    new-instance v0, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p2}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    const/high16 v2, 0x43480000    # 200.0f

    const-string v3, "autonavi"

    invoke-direct {v0, v1, v2, v3}, Lcom/amap/api/services/geocoder/RegeocodeQuery;-><init>(Lcom/amap/api/services/core/LatLonPoint;FLjava/lang/String;)V

    .line 242
    new-instance v1, Lio/dcloud/js/map/amap/adapter/MapSearch$3;

    move-object v4, v1

    move-object v5, p0

    move-object v6, p1

    move-object v7, p4

    move-object v8, p2

    move-object v9, p3

    invoke-direct/range {v4 .. v9}, Lio/dcloud/js/map/amap/adapter/MapSearch$3;-><init>(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/lang/String;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    invoke-direct {p0, v0, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getCityKey(Lcom/amap/api/services/geocoder/RegeocodeQuery;Lio/dcloud/common/DHInterface/ICallBack;)V

    return-void
.end method

.method public poiSearchNearBy(Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x0,
            0x10
        }
        names = {
            "pKeyCode",
            "pCenter",
            "pRadius",
            "index"
        }
    .end annotation

    const/4 v0, 0x0

    .line 204
    invoke-static {p3, v0}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;I)I

    move-result v6

    .line 205
    new-instance p3, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p2}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    int-to-float v1, v6

    const-string v2, "autonavi"

    invoke-direct {p3, v0, v1, v2}, Lcom/amap/api/services/geocoder/RegeocodeQuery;-><init>(Lcom/amap/api/services/core/LatLonPoint;FLjava/lang/String;)V

    .line 206
    new-instance v0, Lio/dcloud/js/map/amap/adapter/MapSearch$2;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p4

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Lio/dcloud/js/map/amap/adapter/MapSearch$2;-><init>(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/lang/String;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/MapPoint;I)V

    invoke-direct {p0, p3, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getCityKey(Lcom/amap/api/services/geocoder/RegeocodeQuery;Lio/dcloud/common/DHInterface/ICallBack;)V

    return-void
.end method

.method public setDrivingPolicy(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pDrivingPolicy"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->drivingMode:I

    return-void
.end method

.method public setDrivingPolicy(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pPolicy"
        }
    .end annotation

    const-string v0, "DRIVING_DIS_FIRST"

    .line 309
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 p1, 0x2

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->drivingMode:I

    goto :goto_0

    :cond_0
    const-string v0, "DRIVING_FEE_FIRST"

    .line 313
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->drivingMode:I

    goto :goto_0

    :cond_1
    const-string v0, "DRIVING_NO_EXPRESSWAY"

    .line 317
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x6

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->drivingMode:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public setMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapView"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    return-void
.end method

.method public setPageCapacity(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pageCapacity"
        }
    .end annotation

    const/16 v0, 0xa

    .line 149
    invoke-static {p1, v0}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mPageCapacity:I

    return-void
.end method

.method public setTransitPolicy(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pTransitPolicy"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->busMode:I

    return-void
.end method

.method public setTransitPolicy(Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pPolicy"
        }
    .end annotation

    const-string v0, "TRANSIT_FEE_FIRST"

    .line 277
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iput v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->busMode:I

    goto :goto_0

    :cond_0
    const-string v0, "TRANSIT_TIME_FIRST"

    .line 281
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iput v2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->busMode:I

    goto :goto_0

    :cond_1
    const-string v0, "TRANSIT_TRANSFER_FIRST"

    .line 285
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x2

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->busMode:I

    goto :goto_0

    :cond_2
    const-string v0, "TRANSIT_WALK_FIRST"

    .line 289
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x3

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->busMode:I

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public setWalkPolicy(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "walkPolicy"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->walkMode:I

    return-void
.end method

.method public transitSearch(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pStart",
            "pEnd",
            "city"
        }
    .end annotation

    .line 338
    new-instance v6, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, v6

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;-><init>(ILjava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 339
    invoke-direct {p0, p1, p3, v6, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getLatLonPoint(Ljava/lang/Object;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    const/4 v0, 0x2

    .line 340
    invoke-direct {p0, p2, p3, v6, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getLatLonPoint(Ljava/lang/Object;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 344
    :cond_0
    new-instance v0, Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    invoke-direct {v0, p1, p2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;-><init>(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    .line 346
    new-instance p1, Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;

    iget p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->busMode:I

    const/4 v1, 0x0

    invoke-direct {p1, v0, p2, p3, v1}, Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;-><init>(Lcom/amap/api/services/route/RouteSearch$FromAndTo;ILjava/lang/String;I)V

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mSearchHandler:Lcom/amap/api/services/route/RouteSearch;

    .line 347
    invoke-virtual {p2, p1}, Lcom/amap/api/services/route/RouteSearch;->calculateBusRouteAsyn(Lcom/amap/api/services/route/RouteSearch$BusRouteQuery;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public walkingSearch(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pStart",
            "startCity",
            "pEnd",
            "endCity"
        }
    .end annotation

    .line 380
    new-instance v6, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

    const/4 v1, 0x2

    move-object v0, v6

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;-><init>(ILjava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 381
    invoke-direct {p0, p1, p2, v6, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getLatLonPoint(Ljava/lang/Object;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    const/4 p2, 0x2

    .line 382
    invoke-direct {p0, p3, p4, v6, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->getLatLonPoint(Ljava/lang/Object;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;I)Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 386
    :cond_0
    new-instance p3, Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    invoke-direct {p3, p1, p2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;-><init>(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    .line 388
    new-instance p1, Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;

    iget p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->walkMode:I

    invoke-direct {p1, p3, p2}, Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;-><init>(Lcom/amap/api/services/route/RouteSearch$FromAndTo;I)V

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch;->mSearchHandler:Lcom/amap/api/services/route/RouteSearch;

    .line 389
    invoke-virtual {p2, p1}, Lcom/amap/api/services/route/RouteSearch;->calculateWalkRouteAsyn(Lcom/amap/api/services/route/RouteSearch$WalkRouteQuery;)V

    :cond_1
    :goto_0
    return-void
.end method
