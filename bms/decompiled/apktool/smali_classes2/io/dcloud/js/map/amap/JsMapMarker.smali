.class Lio/dcloud/js/map/amap/JsMapMarker;
.super Lio/dcloud/js/map/amap/JsMapObject;
.source "JsMapMarker.java"

# interfaces
.implements Lio/dcloud/js/map/amap/adapter/IFJsOverlay;


# instance fields
.field private mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;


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

    .line 45
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/JsMapObject;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    return-void
.end method

.method private init(Lio/dcloud/js/map/amap/JsMapPoint;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapPoint"
        }
    .end annotation

    .line 49
    new-instance v0, Lio/dcloud/js/map/amap/adapter/MapMarker;

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object p1

    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-direct {v0, p1, v1}, Lio/dcloud/js/map/amap/adapter/MapMarker;-><init>(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/common/DHInterface/IWebview;)V

    iput-object v0, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 50
    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mUUID:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setUuid(Ljava/lang/String;)V

    return-void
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

    .line 54
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    const/4 v2, 0x0

    .line 55
    invoke-static {p1, v2}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 54
    invoke-virtual {v0, v1, p1}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object p1

    .line 56
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/JsMapMarker;->init(Lio/dcloud/js/map/amap/JsMapPoint;)V

    return-void
.end method

.method public getMapOverlay()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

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

    .line 104
    invoke-super {p0, p1}, Lio/dcloud/js/map/amap/JsMapObject;->onAddToMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 105
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->initMapMarker(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    return-void
.end method

.method protected updateObject(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 3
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

    const-string v0, "setPoint"

    .line 61
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 62
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 63
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 62
    invoke-virtual {p1, v0, p2}, Lio/dcloud/js/map/amap/JsMapManager;->getMapPoint(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;)Lio/dcloud/js/map/amap/JsMapPoint;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 64
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object p1

    invoke-virtual {p2, p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setMapPoint(Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    goto/16 :goto_0

    :cond_0
    const-string v0, "setLabel"

    .line 65
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 66
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setLabel(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_1
    const-string v0, "setBubble"

    .line 67
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 68
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v2}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->optBoolean(I)Z

    move-result p2

    invoke-virtual {p1, v0, v1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setBubble(Ljava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_0

    :cond_2
    const-string v0, "setIcon"

    .line 69
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 70
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setIcon(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_3
    const-string v0, "setBubbleIcon"

    .line 71
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 72
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setBubbleIcon(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_4
    const-string v0, "setBubbleLabel"

    .line 73
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 74
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setBubbleLabel(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_5
    const-string v0, "hide"

    .line 75
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 76
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->hide()V

    goto/16 :goto_0

    :cond_6
    const-string v0, "show"

    .line 77
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 78
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->show()V

    goto :goto_0

    :cond_7
    const-string v0, "bringToTop"

    .line 79
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 80
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->bringToTop()V

    goto :goto_0

    :cond_8
    const-string v0, "hideBubble"

    .line 81
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 82
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->hideBubble()V

    goto :goto_0

    :cond_9
    const-string v0, "setIcons"

    .line 83
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 84
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getJSONArray(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object p1

    .line 85
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result p2

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 86
    invoke-virtual {v0, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setIcons(Lorg/json/JSONArray;I)V

    goto :goto_0

    :cond_a
    const-string v0, "setDraggable"

    .line 87
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 88
    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->optBoolean(I)Z

    move-result p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->setDraggable(Z)V

    goto :goto_0

    :cond_b
    const-string v0, "loadImage"

    .line 89
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 90
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->loadImage(Ljava/lang/String;)V

    goto :goto_0

    :cond_c
    const-string v0, "loadImageDataURL"

    .line 91
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapMarker;->mMapMarker:Lio/dcloud/js/map/amap/adapter/MapMarker;

    .line 92
    invoke-static {p2, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->loadImageDataURL(Ljava/lang/String;)V

    :cond_d
    :goto_0
    return-void
.end method
