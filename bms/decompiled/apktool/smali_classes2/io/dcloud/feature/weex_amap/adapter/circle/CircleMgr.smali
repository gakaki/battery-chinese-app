.class public Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;
.super Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;
.source "CircleMgr.java"


# instance fields
.field mCircleCaches:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/Circle;",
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

    .line 24
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    .line 25
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;->mCircleCaches:Ljava/util/ArrayList;

    return-void
.end method

.method private createCircleOptions(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/CircleOptions;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const-string v1, "latitude"

    .line 45
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 46
    new-instance v0, Lcom/amap/api/maps/model/CircleOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/CircleOptions;-><init>()V

    .line 47
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getDouble(Ljava/lang/Object;)D

    move-result-wide v1

    const-string v3, "longitude"

    .line 48
    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getDouble(Ljava/lang/Object;)D

    move-result-wide v3

    .line 49
    new-instance v5, Lcom/amap/api/maps/model/LatLng;

    invoke-direct {v5, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 50
    invoke-virtual {v0, v5}, Lcom/amap/api/maps/model/CircleOptions;->center(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CircleOptions;

    const-string v1, "color"

    .line 54
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 55
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CircleOptions;->strokeColor(I)Lcom/amap/api/maps/model/CircleOptions;

    :cond_0
    const-string v1, "fillColor"

    .line 57
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 58
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CircleOptions;->fillColor(I)Lcom/amap/api/maps/model/CircleOptions;

    :cond_1
    const-string v1, "radius"

    .line 60
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 61
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->parseFloat(Ljava/lang/Object;)F

    move-result v1

    float-to-double v1, v1

    .line 62
    invoke-virtual {v0, v1, v2}, Lcom/amap/api/maps/model/CircleOptions;->radius(D)Lcom/amap/api/maps/model/CircleOptions;

    :cond_2
    const-string v1, "strokeWidth"

    .line 64
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 65
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->parseFloat(Ljava/lang/Object;)F

    move-result p1

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v1

    invoke-static {p1, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealPxByWidth2(FF)I

    move-result p1

    int-to-float p1, p1

    .line 66
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/CircleOptions;->strokeWidth(F)Lcom/amap/api/maps/model/CircleOptions;

    nop

    :cond_3
    return-object v0
.end method


# virtual methods
.method public clearCircles()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;->mCircleCaches:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 74
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Circle;

    if-eqz v1, :cond_0

    .line 76
    invoke-virtual {v1}, Lcom/amap/api/maps/model/Circle;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setCircles(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "circles"
        }
    .end annotation

    .line 29
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;->clearCircles()V

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 31
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 32
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 33
    invoke-direct {p0, v1}, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;->createCircleOptions(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 35
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/amap/api/maps/AMap;->addCircle(Lcom/amap/api/maps/model/CircleOptions;)Lcom/amap/api/maps/model/Circle;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;->mCircleCaches:Ljava/util/ArrayList;

    .line 36
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
