.class public Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;
.super Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;
.source "GroundMgr.java"


# instance fields
.field mGroundCaches:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/maps/model/GroundOverlay;",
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

    .line 36
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    .line 37
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;
    .locals 0

    .line 32
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    return-object p0
.end method

.method private editGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ops",
            "callback"
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    move-object/from16 v8, p2

    const-string v1, "opacity"

    const-string v2, "visible"

    const-string v3, "bounds"

    const-string v4, "src"

    const-string v5, "id"

    const-string v9, "msg"

    const-string v10, "fail"

    const-string v11, "type"

    .line 49
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 51
    :try_start_0
    invoke-virtual {v0, v5}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v0, v4}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v0, v3}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 52
    invoke-virtual {v0, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v7, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    .line 54
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const/4 v13, 0x1

    xor-int/2addr v6, v13

    .line 57
    invoke-virtual {v0, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 58
    invoke-virtual {v0, v3}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v3

    .line 60
    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_0

    .line 61
    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    const-string/jumbo v14, "zIndex"

    .line 63
    invoke-virtual {v0, v14}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v14, v13}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInteger(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 65
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x0

    if-eqz v14, :cond_3

    .line 66
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getFloatValue(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v14, v0, v1

    if-ltz v14, :cond_1

    goto :goto_1

    :cond_1
    cmpg-float v14, v0, v15

    if-gtz v14, :cond_2

    const/high16 v15, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    sub-float v15, v1, v0

    .line 75
    :cond_3
    :goto_1
    invoke-direct {v7, v3}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->getBounds(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    if-nez v0, :cond_4

    .line 77
    invoke-interface {v12, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lio/dcloud/feature/weex_amap/R$string;->dcloud_feature_weex_amap_msg_bounds_create_fail:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    invoke-interface {v8, v12}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    return-void

    :cond_4
    if-eqz v6, :cond_5

    .line 83
    new-instance v6, Lcom/amap/api/maps/model/GroundOverlayOptions;

    invoke-direct {v6}, Lcom/amap/api/maps/model/GroundOverlayOptions;-><init>()V

    .line 84
    invoke-virtual {v6, v2}, Lcom/amap/api/maps/model/GroundOverlayOptions;->visible(Z)Lcom/amap/api/maps/model/GroundOverlayOptions;

    .line 85
    invoke-virtual {v6, v15}, Lcom/amap/api/maps/model/GroundOverlayOptions;->transparency(F)Lcom/amap/api/maps/model/GroundOverlayOptions;

    int-to-float v1, v13

    .line 86
    invoke-virtual {v6, v1}, Lcom/amap/api/maps/model/GroundOverlayOptions;->zIndex(F)Lcom/amap/api/maps/model/GroundOverlayOptions;

    .line 87
    invoke-virtual {v6, v0}, Lcom/amap/api/maps/model/GroundOverlayOptions;->positionFromBounds(Lcom/amap/api/maps/model/LatLngBounds;)Lcom/amap/api/maps/model/GroundOverlayOptions;

    const/4 v0, 0x0

    move-object/from16 v1, p0

    move-object v2, v5

    move-object v3, v4

    move-object v4, v6

    move-object v5, v0

    move-object/from16 v6, p2

    .line 88
    invoke-direct/range {v1 .. v6}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->loadImageToIcon(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/GroundOverlayOptions;Lcom/amap/api/maps/model/GroundOverlay;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    goto :goto_2

    :cond_5
    iget-object v1, v7, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    .line 90
    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/amap/api/maps/model/GroundOverlay;

    .line 91
    invoke-virtual {v6, v2}, Lcom/amap/api/maps/model/GroundOverlay;->setVisible(Z)V

    .line 92
    invoke-virtual {v6, v15}, Lcom/amap/api/maps/model/GroundOverlay;->setTransparency(F)V

    int-to-float v1, v13

    .line 93
    invoke-virtual {v6, v1}, Lcom/amap/api/maps/model/GroundOverlay;->setZIndex(F)V

    .line 94
    invoke-virtual {v6, v0}, Lcom/amap/api/maps/model/GroundOverlay;->setPositionFromBounds(Lcom/amap/api/maps/model/LatLngBounds;)V

    const/4 v0, 0x0

    move-object/from16 v1, p0

    move-object v2, v5

    move-object v3, v4

    move-object v4, v0

    move-object v5, v6

    move-object/from16 v6, p2

    .line 95
    invoke-direct/range {v1 .. v6}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->loadImageToIcon(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/GroundOverlayOptions;Lcom/amap/api/maps/model/GroundOverlay;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    goto :goto_2

    .line 99
    :cond_6
    invoke-interface {v12, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lio/dcloud/feature/weex_amap/R$string;->dcloud_feature_weex_amap_msg_bounds_cannot_null:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    invoke-interface {v8, v12}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 104
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 105
    invoke-interface {v12, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    invoke-interface {v8, v12}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :goto_2
    return-void
.end method

.method private getBounds(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/LatLngBounds;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "boundsJson"
        }
    .end annotation

    if-eqz p1, :cond_0

    const-string v0, "southwest"

    .line 172
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "northeast"

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 173
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 174
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const-string v1, "latitude"

    .line 175
    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "longitude"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 176
    new-instance v3, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getDoubleValue(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getDoubleValue(Ljava/lang/String;)D

    move-result-wide v6

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 177
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getDoubleValue(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getDoubleValue(Ljava/lang/String;)D

    move-result-wide v1

    invoke-direct {v0, v4, v5, v1, v2}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 178
    new-instance p1, Lcom/amap/api/maps/model/LatLngBounds;

    invoke-direct {p1, v3, v0}, Lcom/amap/api/maps/model/LatLngBounds;-><init>(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)V

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private loadImageToIcon(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/GroundOverlayOptions;Lcom/amap/api/maps/model/GroundOverlay;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x10,
            0x10,
            0x10
        }
        names = {
            "id",
            "src",
            "options",
            "current",
            "callback"
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-string v1, "image"

    invoke-virtual {v0, p2, v1}, Lcom/taobao/weex/WXSDKInstance;->rewriteUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 137
    invoke-static {}, Lio/dcloud/feature/weex/adapter/FrescoLoadUtil;->getInstance()Lio/dcloud/feature/uniapp/adapter/UniImageLoadAdapter;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v8, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p4

    move-object v5, p3

    move-object v6, p1

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;-><init>(Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;Lcom/amap/api/maps/model/GroundOverlay;Lcom/amap/api/maps/model/GroundOverlayOptions;Ljava/lang/String;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-interface {v0, v1, p2, v8}, Lio/dcloud/feature/uniapp/adapter/UniImageLoadAdapter;->loadImageBitmap(Landroid/content/Context;Ljava/lang/String;Lio/dcloud/feature/uniapp/utils/bitmap/BitmapLoadCallback;)V

    return-void
.end method


# virtual methods
.method public addGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ops",
            "callback"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->editGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    return-void
.end method

.method public destroy()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    if-eqz v0, :cond_1

    .line 186
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    .line 187
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    .line 188
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/GroundOverlay;

    if-eqz v1, :cond_0

    .line 189
    invoke-virtual {v1}, Lcom/amap/api/maps/model/GroundOverlay;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 190
    invoke-virtual {v1}, Lcom/amap/api/maps/model/GroundOverlay;->remove()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    .line 194
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public removeGroundOverlay(Ljava/lang/String;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "id",
            "callback"
        }
    .end annotation

    const-string v0, "type"

    .line 112
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    :try_start_0
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    if-eqz v2, :cond_0

    .line 114
    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    if-lez v2, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    .line 115
    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    .line 116
    invoke-virtual {v2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/GroundOverlay;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/GroundOverlay;->remove()V

    :cond_0
    const-string p1, "success"

    .line 119
    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    invoke-interface {p2, v1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 122
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v2, "fail"

    .line 123
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "msg"

    .line 124
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    invoke-interface {p2, v1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public updateGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "ops",
            "callback"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->editGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    return-void
.end method
