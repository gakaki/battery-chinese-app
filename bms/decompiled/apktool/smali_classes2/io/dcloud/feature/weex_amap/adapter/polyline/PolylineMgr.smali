.class public Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;
.super Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;
.source "PolylineMgr.java"


# instance fields
.field mPolylineCaches:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/Polyline;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "instance",
            "map"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    .line 29
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->mPolylineCaches:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public clearPolylines()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->mPolylineCaches:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 113
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Polyline;

    .line 114
    invoke-virtual {v1}, Lcom/amap/api/maps/model/Polyline;->remove()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->mPolylineCaches:Ljava/util/ArrayList;

    .line 116
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    return-void
.end method

.method public createPolylineOptions(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/PolylineOptions;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    const-string v1, "points"

    .line 57
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 58
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    .line 59
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    .line 60
    invoke-static {v1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->crateLatLngs(Lcom/alibaba/fastjson/JSONArray;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->setPoints(Ljava/util/List;)V

    const-string v1, "width"

    .line 65
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 66
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/taobao/weex/utils/WXUtils;->getFloat(Ljava/lang/Object;)F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v2}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v2

    invoke-static {v1, v2}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    :cond_0
    const-string v1, "colorList"

    .line 68
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 69
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 70
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    if-lez v2, :cond_3

    .line 72
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 73
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 74
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getColor(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 76
    :cond_1
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/PolylineOptions;->colorValues(Ljava/util/List;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/PolylineOptions;->useGradient(Z)Lcom/amap/api/maps/model/PolylineOptions;

    goto :goto_1

    :cond_2
    const-string v1, "color"

    .line 79
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 80
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    :cond_3
    :goto_1
    const-string v1, "dottedLine"

    .line 83
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 84
    invoke-virtual {v0, v3}, Lcom/amap/api/maps/model/PolylineOptions;->setDottedLine(Z)Lcom/amap/api/maps/model/PolylineOptions;

    .line 85
    invoke-virtual {v0, v4}, Lcom/amap/api/maps/model/PolylineOptions;->setDottedLineType(I)Lcom/amap/api/maps/model/PolylineOptions;

    goto :goto_2

    .line 87
    :cond_4
    invoke-virtual {v0, v4}, Lcom/amap/api/maps/model/PolylineOptions;->setDottedLine(Z)Lcom/amap/api/maps/model/PolylineOptions;

    :goto_2
    const-string v1, "arrowLine"

    .line 89
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 90
    invoke-virtual {v0, v3}, Lcom/amap/api/maps/model/PolylineOptions;->setUseTexture(Z)Lcom/amap/api/maps/model/PolylineOptions;

    const-string v1, "arrowIconPath"

    .line 91
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 92
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "image"

    invoke-virtual {v2, p1, v1}, Lcom/taobao/weex/WXSDKInstance;->rewriteUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 93
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromPath(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 95
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->setCustomTexture(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/PolylineOptions;

    goto :goto_3

    .line 98
    :cond_5
    sget p1, Lio/dcloud/feature/weex_amap/R$drawable;->dcloud_traffic_texture_blue:I

    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 100
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolylineOptions;->setCustomTexture(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/PolylineOptions;

    goto :goto_3

    .line 104
    :cond_6
    invoke-virtual {v0, v4}, Lcom/amap/api/maps/model/PolylineOptions;->setUseTexture(Z)Lcom/amap/api/maps/model/PolylineOptions;

    nop

    :cond_7
    :goto_3
    return-object v0
.end method

.method public setPolyline(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "polylines"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 33
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 35
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 36
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 37
    invoke-virtual {p0, v2}, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->createPolylineOptions(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 39
    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/amap/api/maps/AMap;->addPolyline(Lcom/amap/api/maps/model/PolylineOptions;)Lcom/amap/api/maps/model/Polyline;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 41
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 45
    :cond_1
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->clearPolylines()V

    .line 46
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_3

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->mPolylineCaches:Ljava/util/ArrayList;

    .line 47
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 50
    :cond_2
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;->clearPolylines()V

    :cond_3
    :goto_1
    return-void
.end method
