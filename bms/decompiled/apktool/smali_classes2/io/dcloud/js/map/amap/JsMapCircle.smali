.class Lio/dcloud/js/map/amap/JsMapCircle;
.super Lio/dcloud/js/map/amap/JsMapObject;
.source "JsMapCircle.java"

# interfaces
.implements Lio/dcloud/js/map/amap/adapter/IFJsOverlay;


# instance fields
.field private mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;


# direct methods
.method public constructor <init>(Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pWebview"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/JsMapObject;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    return-void
.end method


# virtual methods
.method protected createObject(Lorg/json/JSONArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pJsArgs"
        }
    .end annotation

    .line 57
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    const/4 v2, 0x0

    invoke-static {p1, v2}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object v0

    const/4 v1, 0x1

    .line 58
    invoke-static {p1, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 59
    new-instance v1, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    invoke-virtual {v0}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v0

    int-to-double v2, p1

    invoke-direct {v1, v0, v2, v3}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;-><init>(Lio/dcloud/js/map/amap/adapter/MapPoint;D)V

    iput-object v1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    return-void
.end method

.method public getMapOverlay()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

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

    .line 69
    invoke-super {p0, p1}, Lio/dcloud/js/map/amap/JsMapObject;->onAddToMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 70
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->initMapCircle(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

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

    const-string v0, "setCenter"

    .line 34
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 35
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 36
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object p1

    invoke-virtual {p2, p1}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->setCenter(Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    goto/16 :goto_0

    :cond_0
    const-string v0, "setRadius"

    .line 37
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 38
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->setRadius(D)V

    goto/16 :goto_0

    :cond_1
    const-string v0, "setStrokeColor"

    .line 39
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 40
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lio/dcloud/js/map/amap/JsMapManager;->hexString2Int(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->setStrokeColor(I)V

    goto :goto_0

    :cond_2
    const-string v0, "setStrokeOpacity"

    .line 41
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 42
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    float-to-double v0, p2

    invoke-virtual {p1, v0, v1}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->setStrokeOpacity(D)V

    goto :goto_0

    :cond_3
    const-string v0, "setFillColor"

    .line 43
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 44
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lio/dcloud/js/map/amap/JsMapManager;->hexString2Int(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->setFillColor(I)V

    goto :goto_0

    :cond_4
    const-string v0, "setFillOpacity"

    .line 45
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 46
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    float-to-double v0, p2

    invoke-virtual {p1, v0, v1}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->setFillOpacity(D)V

    goto :goto_0

    :cond_5
    const-string v0, "setLineWidth"

    .line 47
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapCircle:Lio/dcloud/js/map/amap/adapter/MapCircleProxy;

    .line 48
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    float-to-double v0, p2

    invoke-virtual {p1, v0, v1}, Lio/dcloud/js/map/amap/adapter/MapCircleProxy;->setLineWidth(D)V

    .line 50
    :cond_6
    :goto_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    if-eqz p1, :cond_7

    .line 51
    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapCircle;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->refreshDrawableState()V

    :cond_7
    return-void
.end method
