.class Lio/dcloud/js/map/amap/JsMapPolyline;
.super Lio/dcloud/js/map/amap/JsMapObject;
.source "JsMapPolyline.java"

# interfaces
.implements Lio/dcloud/js/map/amap/adapter/IFJsOverlay;


# instance fields
.field private mPolyline:Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;


# direct methods
.method protected constructor <init>(Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pWebview"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/JsMapObject;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    return-void
.end method

.method private jsArrToPointArr(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pArrayJsPoint"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/JsMapPoint;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lio/dcloud/js/map/amap/adapter/MapPoint;",
            ">;"
        }
    .end annotation

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 69
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 70
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/js/map/amap/JsMapPoint;

    invoke-virtual {v2}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method protected createObject(Lorg/json/JSONArray;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pJsArgs"
        }
    .end annotation

    .line 43
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    const/4 v2, 0x0

    invoke-static {p1, v2}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/dcloud/js/map/amap/JsMapManager;->getJsToPointArry(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 44
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/JsMapPolyline;->jsArrToPointArr(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    .line 45
    new-instance v0, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    invoke-direct {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;-><init>(Ljava/util/ArrayList;)V

    iput-object v0, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mPolyline:Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    return-void
.end method

.method public getMapOverlay()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mPolyline:Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    return-object v0
.end method

.method public onAddToMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapView"
        }
    .end annotation

    .line 83
    invoke-super {p0, p1}, Lio/dcloud/js/map/amap/JsMapObject;->onAddToMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mPolyline:Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    .line 84
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->initMapPolyline(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    return-void
.end method

.method protected updateObject(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pStrEvent",
            "pJsArgs"
        }
    .end annotation

    const-string v0, "setPath"

    .line 50
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 51
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lio/dcloud/js/map/amap/JsMapManager;->getJsToPointArry(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 52
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/JsMapPolyline;->jsArrToPointArr(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mPolyline:Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    .line 53
    invoke-virtual {p2, p1}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->setPath(Ljava/util/ArrayList;)V

    goto :goto_0

    :cond_0
    const-string v0, "setStrokeColor"

    .line 54
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mPolyline:Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    .line 55
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lio/dcloud/common/util/PdrUtil;->stringToColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->setStrokeColor(I)V

    goto :goto_0

    :cond_1
    const-string v0, "setStrokeOpacity"

    .line 56
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mPolyline:Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    .line 57
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;F)F

    move-result p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->setStrokeOpacity(F)V

    goto :goto_0

    :cond_2
    const-string v0, "setLineWidth"

    .line 58
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mPolyline:Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;

    .line 59
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapPolylineProxy;->setLineWidth(I)V

    .line 61
    :cond_3
    :goto_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    if-eqz p1, :cond_4

    .line 62
    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapPolyline;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->refreshDrawableState()V

    :cond_4
    return-void
.end method
