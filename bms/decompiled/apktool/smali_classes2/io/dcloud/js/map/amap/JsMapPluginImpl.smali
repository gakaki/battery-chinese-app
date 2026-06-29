.class public Lio/dcloud/js/map/amap/JsMapPluginImpl;
.super Ljava/lang/Object;
.source "JsMapPluginImpl.java"

# interfaces
.implements Lio/dcloud/common/DHInterface/IWaiter;
.implements Lio/dcloud/common/DHInterface/IFeature;


# instance fields
.field mMapManager:Lio/dcloud/js/map/amap/JsMapManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispose(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pAppid"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 195
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/JsMapManager;->dispose(Ljava/lang/String;)V

    return-void
.end method

.method public doForFeature(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "actionType",
            "args"
        }
    .end annotation

    const-string v0, "appendToFrameView"

    .line 200
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 201
    check-cast p2, [Ljava/lang/Object;

    const/4 p1, 0x0

    .line 202
    aget-object p1, p2, p1

    check-cast p1, Lio/dcloud/common/adapter/ui/AdaFrameView;

    const/4 v0, 0x1

    .line 203
    aget-object p2, p2, v0

    check-cast p2, Ljava/lang/String;

    .line 204
    invoke-virtual {p1}, Lio/dcloud/common/adapter/ui/AdaFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 205
    invoke-virtual {v1, v0, p2}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapViewByUuid(Ljava/lang/String;Ljava/lang/String;)Lio/dcloud/js/map/amap/JsMapView;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 207
    invoke-virtual {p2, p1}, Lio/dcloud/js/map/amap/JsMapView;->appendToFrameView(Lio/dcloud/common/adapter/ui/AdaFrameView;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public execute(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pWebViewImpl",
            "pActionName",
            "pJsArgs"
        }
    .end annotation

    .line 45
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v2

    invoke-interface {v2}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 46
    aget-object v4, p3, v3

    invoke-static {v4}, Lio/dcloud/common/util/JSONUtil;->createJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 47
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Maps-"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    const-string v5, "createObject"

    .line 48
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v5, :cond_7

    .line 49
    invoke-static {v4, v7}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v1

    const-string v5, "mapview"

    .line 51
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 52
    new-instance v1, Lio/dcloud/js/map/amap/JsMapView;

    invoke-direct {v1, p1}, Lio/dcloud/js/map/amap/JsMapView;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    .line 53
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v5, 0x3

    if-le v0, v5, :cond_0

    .line 54
    invoke-static {v4, v5}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v0

    .line 55
    invoke-virtual {v1, v0}, Lio/dcloud/js/map/amap/JsMapObject;->setJsId(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 57
    invoke-static {v4, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v5

    move-object v7, v1

    check-cast v7, Lio/dcloud/js/map/amap/JsMapView;

    invoke-virtual {v0, v2, v5, v1}, Lio/dcloud/js/map/amap/JsMapManager;->putJsMapView(Ljava/lang/String;Ljava/lang/String;Lio/dcloud/js/map/amap/JsMapView;)V

    goto :goto_0

    :cond_1
    const-string v2, "marker"

    .line 58
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 59
    new-instance v1, Lio/dcloud/js/map/amap/JsMapMarker;

    invoke-direct {v1, p1}, Lio/dcloud/js/map/amap/JsMapMarker;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    goto :goto_0

    :cond_2
    const-string v2, "search"

    .line 60
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 61
    new-instance v1, Lio/dcloud/js/map/amap/JsMapSearch;

    invoke-direct {v1, p1}, Lio/dcloud/js/map/amap/JsMapSearch;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    goto :goto_0

    :cond_3
    const-string v2, "polyline"

    .line 62
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 63
    new-instance v1, Lio/dcloud/js/map/amap/JsMapPolyline;

    invoke-direct {v1, p1}, Lio/dcloud/js/map/amap/JsMapPolyline;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    goto :goto_0

    :cond_4
    const-string v2, "polygon"

    .line 64
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 65
    new-instance v1, Lio/dcloud/js/map/amap/JsMapPolygon;

    invoke-direct {v1, p1}, Lio/dcloud/js/map/amap/JsMapPolygon;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    goto :goto_0

    :cond_5
    const-string v2, "circle"

    .line 66
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 67
    new-instance v1, Lio/dcloud/js/map/amap/JsMapCircle;

    invoke-direct {v1, p1}, Lio/dcloud/js/map/amap/JsMapCircle;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    goto :goto_0

    :cond_6
    move-object v1, v8

    .line 69
    :goto_0
    invoke-static {v4, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/dcloud/js/map/amap/JsMapObject;->setUUID(Ljava/lang/String;)V

    .line 70
    invoke-static {v4, v6}, Lio/dcloud/common/util/JSONUtil;->getJSONArray(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/dcloud/js/map/amap/JsMapObject;->createObject(Lorg/json/JSONArray;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 71
    invoke-static {v4, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lio/dcloud/js/map/amap/JsMapManager;->putJsObject(Ljava/lang/String;Lio/dcloud/js/map/amap/JsMapObject;)V

    goto/16 :goto_5

    :cond_7
    const-string v5, "updateObject"

    .line 72
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 73
    new-instance v0, Lio/dcloud/js/map/amap/JsMapPluginImpl$1;

    invoke-direct {v0, p0, v4}, Lio/dcloud/js/map/amap/JsMapPluginImpl$1;-><init>(Lio/dcloud/js/map/amap/JsMapPluginImpl;Lorg/json/JSONArray;)V

    invoke-static {v0, v8}, Lio/dcloud/common/adapter/util/MessageHandler;->sendMessage(Lio/dcloud/common/adapter/util/MessageHandler$IMessages;Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_8
    const-string v5, "execMethod"

    .line 85
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 86
    invoke-static {v4, v7}, Lio/dcloud/common/util/JSONUtil;->getJSONArray(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object v1

    .line 87
    invoke-static {v1, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "openSysMap"

    .line 88
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 89
    invoke-static {v1, v7}, Lio/dcloud/common/util/JSONUtil;->getJSONArray(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object v1

    .line 91
    invoke-static {v1, v3}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "longitude"

    .line 92
    invoke-static {v2, v4}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "latitude"

    .line 93
    invoke-static {v2, v9}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 95
    invoke-static {v1, v7}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v10

    .line 97
    invoke-static {v1, v6}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 98
    invoke-static {v1, v4}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 99
    invoke-static {v1, v9}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v6, v6, [[Ljava/lang/String;

    .line 101
    filled-new-array {v2, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v6, v3

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v7

    const-string v1, ""

    invoke-static {p1, v1, v6, v10}, Lio/dcloud/js/map/amap/adapter/DHMapUtil;->openSysMap(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;[[Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_9
    const-string v3, "close"

    .line 102
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 103
    invoke-static {v1, v7}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 104
    invoke-virtual {v2, v1}, Lio/dcloud/js/map/amap/JsMapManager;->getJsObject(Ljava/lang/String;)Lio/dcloud/js/map/amap/JsMapObject;

    move-result-object v2

    if-eqz v2, :cond_16

    .line 106
    check-cast v2, Lio/dcloud/js/map/amap/IFMapDispose;

    invoke-interface {v2}, Lio/dcloud/js/map/amap/IFMapDispose;->close()V

    iget-object v2, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 107
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0, v1}, Lio/dcloud/js/map/amap/JsMapManager;->removeJsObject(Ljava/lang/String;Ljava/lang/String;)Lio/dcloud/js/map/amap/JsMapObject;

    goto/16 :goto_5

    :cond_a
    const-string v5, "geocode"

    .line 110
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v9, "city"

    const-string v10, "coordType"

    if-eqz v5, :cond_d

    .line 111
    aget-object v1, p3, v3

    .line 112
    aget-object v2, p3, v7

    invoke-static {v2}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_b

    move-object v3, v8

    goto :goto_1

    .line 113
    :cond_b
    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    if-nez v2, :cond_c

    move-object v2, v8

    goto :goto_2

    .line 114
    :cond_c
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 115
    :goto_2
    aget-object v4, p3, v6

    .line 116
    invoke-static {p1, v1, v3, v2, v4}, Lio/dcloud/js/map/amap/adapter/DHMapUtil;->geocode(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_d
    const-string v5, "reverseGeocode"

    .line 117
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    .line 118
    aget-object v1, p3, v3

    invoke-static {v1}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 119
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object v1

    .line 121
    aget-object v2, p3, v7

    invoke-static {v2}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_e

    move-object v3, v8

    goto :goto_3

    .line 122
    :cond_e
    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_3
    if-nez v2, :cond_f

    move-object v2, v8

    goto :goto_4

    .line 123
    :cond_f
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 124
    :goto_4
    aget-object v4, p3, v6

    .line 125
    invoke-virtual {v1}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v1

    invoke-static {p1, v1, v3, v2, v4}, Lio/dcloud/js/map/amap/adapter/DHMapUtil;->reverseGeocode(Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_10
    const-string v5, "updateObjectSYNC"

    .line 126
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 127
    invoke-static {v4, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/dcloud/js/map/amap/JsMapManager;->getJsObject(Ljava/lang/String;)Lio/dcloud/js/map/amap/JsMapObject;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 129
    invoke-static {v4, v7}, Lio/dcloud/common/util/JSONUtil;->getJSONArray(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object v1

    .line 130
    invoke-static {v1, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v7}, Lio/dcloud/common/util/JSONUtil;->getJSONArray(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lio/dcloud/js/map/amap/JsMapObject;->updateObjectSYNC(Ljava/lang/String;Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_5

    :cond_11
    const-string v5, "calculateDistance"

    .line 132
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 133
    aget-object v1, p3, v3

    invoke-static {v1}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 134
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object v1

    .line 136
    aget-object v2, p3, v7

    invoke-static {v2}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 137
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v3

    invoke-virtual {v3, p1, v2}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object v2

    .line 139
    aget-object v3, p3, v6

    .line 140
    invoke-virtual {v1}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v1

    invoke-virtual {v2}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v2

    invoke-static {p1, v1, v2, v3}, Lio/dcloud/js/map/amap/adapter/DHMapUtil;->calculateDistance(Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_12
    const-string v5, "calculateArea"

    .line 141
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 142
    aget-object v1, p3, v3

    invoke-static {v1}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 143
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v2

    const-string v3, "southwest"

    .line 144
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 143
    invoke-virtual {v2, p1, v3}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object v2

    .line 145
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v3

    const-string v4, "northease"

    .line 146
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 145
    invoke-virtual {v3, p1, v1}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object v1

    .line 147
    aget-object v3, p3, v7

    .line 148
    invoke-virtual {v2}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v2

    invoke-virtual {v1}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v1

    invoke-static {p1, v2, v1, v3}, Lio/dcloud/js/map/amap/adapter/DHMapUtil;->calculateArea(Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)V

    goto :goto_5

    :cond_13
    const-string v5, "convertCoordinates"

    .line 149
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14

    .line 150
    aget-object v1, p3, v6

    const-string/jumbo v2, "\u9ad8\u5fb7\u5730\u56fe\u4e0d\u652f\u6301\u8be5\u529f\u80fd"

    .line 151
    invoke-static {v2}, Lio/dcloud/common/constant/DOMException;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0x64

    invoke-static {v3, v2}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 152
    sget v3, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto :goto_5

    :cond_14
    const-string v5, "getMapById"

    .line 153
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 154
    invoke-static {v4, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 155
    invoke-virtual {v3, v2, v1}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapViewById(Ljava/lang/String;Ljava/lang/String;)Lio/dcloud/js/map/amap/JsMapView;

    move-result-object v1

    if-eqz v1, :cond_16

    .line 157
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getWebviewUUID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/dcloud/js/map/amap/JsMapView;->setCallBackWebUuid(Ljava/lang/String;)V

    .line 158
    invoke-virtual {v1}, Lio/dcloud/js/map/amap/JsMapView;->getJsJsonMap()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 160
    invoke-static {v0}, Lio/dcloud/common/util/JSUtil;->wrapJsVar(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    goto :goto_5

    :cond_15
    const-string v0, "setStyles"

    .line 163
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 164
    invoke-static {v4, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v0

    .line 165
    invoke-static {v4, v7}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 166
    invoke-virtual {v3, v2, v0}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapViewByUuid(Ljava/lang/String;Ljava/lang/String;)Lio/dcloud/js/map/amap/JsMapView;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 168
    invoke-virtual {v0, v1}, Lio/dcloud/js/map/amap/JsMapView;->setStyles(Lorg/json/JSONObject;)V

    :cond_16
    :goto_5
    return-object v8
.end method

.method public init(Lio/dcloud/common/DHInterface/AbsMgr;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pFeatureMgr",
            "pFeatureName"
        }
    .end annotation

    const-string p2, "com.amap.api.maps.MapsInitializer"

    .line 176
    invoke-virtual {p1}, Lio/dcloud/common/DHInterface/AbsMgr;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 178
    :try_start_0
    invoke-static {v0}, Lcom/amap/api/maps/MapsInitializer;->initialize(Landroid/content/Context;)V

    .line 179
    invoke-static {v0}, Lio/dcloud/common/util/AppRuntime;->hasPrivacyForNotShown(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    xor-int/2addr v1, v3

    const-string v4, "updatePrivacyShow"

    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Class;

    .line 181
    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x2

    aput-object v7, v6, v8

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v2

    .line 182
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v8

    const/4 v7, 0x0

    .line 181
    invoke-static {p2, v4, v7, v6, v5}, Lio/dcloud/common/adapter/util/PlatformUtil;->invokeMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "updatePrivacyAgree"

    new-array v5, v8, [Ljava/lang/Class;

    .line 184
    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v2

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    new-array v6, v8, [Ljava/lang/Object;

    aput-object v0, v6, v2

    .line 185
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    aput-object v0, v6, v3

    .line 184
    invoke-static {p2, v4, v7, v5, v6}, Lio/dcloud/common/adapter/util/PlatformUtil;->invokeMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 187
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 189
    :goto_0
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object p2

    iput-object p2, p0, Lio/dcloud/js/map/amap/JsMapPluginImpl;->mMapManager:Lio/dcloud/js/map/amap/JsMapManager;

    .line 190
    invoke-virtual {p2, p1}, Lio/dcloud/js/map/amap/JsMapManager;->setFeatureMgr(Lio/dcloud/common/DHInterface/AbsMgr;)V

    return-void
.end method
