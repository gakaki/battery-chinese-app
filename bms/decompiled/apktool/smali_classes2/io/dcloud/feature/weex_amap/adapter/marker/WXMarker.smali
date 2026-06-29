.class public Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;
.super Ljava/lang/Object;
.source "WXMarker.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;


# instance fields
.field private mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

.field private mHeight:I

.field private mInstance:Lcom/taobao/weex/WXSDKInstance;

.field private mJoinCluster:Z

.field private mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

.field private mMarker:Lcom/amap/api/maps/model/Marker;

.field mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

.field private mWidth:I

.field private mid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "instance",
            "mapView",
            "data",
            "id"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mWidth:I

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mHeight:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mJoinCluster:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    iput-object p4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mid:Ljava/lang/String;

    .line 67
    invoke-virtual {p2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-direct {p0, p3}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->createMarkerOptions(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p4

    invoke-virtual {p1, p4}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 68
    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->initCalloutAndLabel(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Landroid/graphics/Bitmap;Lcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->loadIcon(Landroid/graphics/Bitmap;Lcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static synthetic access$100(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V
    .locals 0

    .line 42
    invoke-direct/range {p0 .. p5}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->translateAnimation(Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V

    return-void
.end method

.method private createMarkerCallout(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "mapView",
            "m"
        }
    .end annotation

    const-string v0, "customCallout"

    .line 348
    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_0

    .line 349
    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v6

    .line 350
    new-instance p3, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v8

    move-object v3, p3

    move-object v4, p1

    move-object v5, p0

    move-object v7, p2

    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;-><init>(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/weex_amap/adapter/WXMapView;F)V

    .line 351
    invoke-virtual {p3}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/maps/model/Marker;->getZIndex()F

    move-result p2

    add-float/2addr p2, v2

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/Marker;->setZIndex(F)V

    goto :goto_0

    :cond_0
    const-string v0, "callout"

    .line 352
    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 353
    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v6

    .line 355
    new-instance p3, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v8

    move-object v3, p3

    move-object v4, p1

    move-object v5, p0

    move-object v7, p2

    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;-><init>(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/weex_amap/adapter/WXMapView;F)V

    .line 356
    invoke-virtual {p3}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/maps/model/Marker;->getZIndex()F

    move-result p2

    add-float/2addr p2, v2

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/Marker;->setZIndex(F)V

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    return-object p3
.end method

.method private createMarkerOptions(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    .line 98
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 99
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setPosition(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 100
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setTitle(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 101
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setZIndex(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 102
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setIconInfo(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 103
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setRotate(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 104
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setAlphe(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 105
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setAnchor(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 106
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setSnippet(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    const-string v1, "joinCluster"

    .line 107
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 108
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mJoinCluster:Z

    :cond_0
    return-object v0
.end method

.method private getMovePoints(Lcom/alibaba/fastjson/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "points"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/alibaba/fastjson/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    .line 555
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 556
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 557
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 558
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v3, "longitude"

    .line 560
    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getDoubleValue(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const-string v4, "latitude"

    .line 561
    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getDoubleValue(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 562
    new-instance v4, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-direct {v4, v5, v6, v2, v3}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 563
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private loadIcon(Landroid/graphics/Bitmap;Lcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "bitmap",
            "options",
            "m"
        }
    .end annotation

    .line 296
    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    .line 297
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 298
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 300
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 302
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object p1

    if-eqz p1, :cond_2

    if-eqz p3, :cond_2

    .line 303
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->update()V

    :cond_2
    return-void
.end method

.method private loadImageToIcon(Landroid/net/Uri;IILcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x10,
            0x10
        }
        names = {
            "uri",
            "width",
            "height",
            "options",
            "m"
        }
    .end annotation

    .line 264
    invoke-static {}, Lio/dcloud/feature/weex/adapter/FrescoLoadUtil;->getInstance()Lio/dcloud/feature/uniapp/adapter/UniImageLoadAdapter;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;

    invoke-direct {v5, p0, p4, p5}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;-><init>(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V

    move v3, p2

    move v4, p3

    invoke-interface/range {v0 .. v5}, Lio/dcloud/feature/uniapp/adapter/UniImageLoadAdapter;->loadImageBitmap(Landroid/content/Context;Ljava/lang/String;IILio/dcloud/feature/uniapp/utils/bitmap/BitmapLoadCallback;)V

    return-void
.end method

.method private loadImageViewIcon(Landroid/graphics/Bitmap;IILcom/amap/api/maps/model/MarkerOptions;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "bitmap",
            "width",
            "height",
            "options"
        }
    .end annotation

    .line 278
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 279
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 280
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p1, :cond_0

    .line 282
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 284
    :cond_0
    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    .line 285
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 286
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    goto :goto_0

    :cond_1
    if-eqz p4, :cond_2

    .line 288
    invoke-virtual {p4, p1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 290
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 291
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->update()V

    :cond_3
    return-void
.end method

.method private rotateToTranslateAnimation(Lcom/amap/api/maps/model/Marker;FJLcom/amap/api/maps/model/LatLng;ZLcom/taobao/weex/bridge/JSCallback;)V
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0,
            0x10,
            0x10,
            0x0,
            0x10
        }
        names = {
            "m",
            "rotate",
            "duration",
            "d",
            "moveWithRotate",
            "callback"
        }
    .end annotation

    move-object v7, p1

    move/from16 v0, p2

    move-wide/from16 v1, p3

    if-eqz p6, :cond_0

    .line 462
    new-instance v3, Lcom/amap/api/maps/model/animation/RotateAnimation;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getRotateAngle()F

    move-result v4

    invoke-direct {v3, v4, v0}, Lcom/amap/api/maps/model/animation/RotateAnimation;-><init>(FF)V

    .line 463
    invoke-virtual {v3, v1, v2}, Lcom/amap/api/maps/model/animation/RotateAnimation;->setDuration(J)V

    .line 464
    new-instance v0, Lcom/amap/api/maps/model/animation/TranslateAnimation;

    move-object/from16 v4, p5

    invoke-direct {v0, v4}, Lcom/amap/api/maps/model/animation/TranslateAnimation;-><init>(Lcom/amap/api/maps/model/LatLng;)V

    .line 465
    invoke-virtual {v0, v1, v2}, Lcom/amap/api/maps/model/animation/TranslateAnimation;->setDuration(J)V

    .line 466
    new-instance v1, Lcom/amap/api/maps/model/animation/AnimationSet;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/amap/api/maps/model/animation/AnimationSet;-><init>(Z)V

    .line 467
    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/animation/AnimationSet;->addAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    .line 468
    invoke-virtual {v1, v0}, Lcom/amap/api/maps/model/animation/AnimationSet;->addAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    .line 469
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$3;

    move-object v8, p0

    move-object/from16 v6, p7

    invoke-direct {v0, p0, v6}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$3;-><init>(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/taobao/weex/bridge/JSCallback;)V

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/model/animation/AnimationSet;->setAnimationListener(Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    .line 484
    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/Marker;->setAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    .line 485
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->startAnimation()Z

    goto :goto_0

    :cond_0
    move-object v8, p0

    move-object/from16 v4, p5

    move-object/from16 v6, p7

    long-to-double v9, v1

    const-wide v11, 0x3fd3333333333333L    # 0.3

    .line 487
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v11

    double-to-long v9, v9

    sub-long v11, v1, v9

    .line 489
    new-instance v13, Lcom/amap/api/maps/model/animation/RotateAnimation;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getRotateAngle()F

    move-result v1

    invoke-direct {v13, v1, v0}, Lcom/amap/api/maps/model/animation/RotateAnimation;-><init>(FF)V

    .line 490
    invoke-virtual {v13, v9, v10}, Lcom/amap/api/maps/model/animation/RotateAnimation;->setDuration(J)V

    .line 491
    new-instance v9, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;

    move-object v0, v9

    move-object v1, p0

    move-object/from16 v2, p5

    move-wide v3, v11

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;-><init>(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V

    invoke-virtual {v13, v9}, Lcom/amap/api/maps/model/animation/RotateAnimation;->setAnimationListener(Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    .line 501
    invoke-virtual {p1, v13}, Lcom/amap/api/maps/model/Marker;->setAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    .line 502
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->startAnimation()Z

    :goto_0
    return-void
.end method

.method private setAlphe(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "options"
        }
    .end annotation

    const-string v0, "alpha"

    .line 229
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 230
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 231
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 232
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setAlpha(F)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 234
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->alpha(F)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_1
    :goto_0
    return-void
.end method

.method private setAnchor(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "options"
        }
    .end annotation

    const-string v0, "anchor"

    .line 240
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 241
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 243
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    const-string/jumbo v1, "y"

    const-string/jumbo v2, "x"

    if-eqz v0, :cond_0

    .line 244
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p2, v0, p1}, Lcom/amap/api/maps/model/Marker;->setAnchor(FF)V

    goto :goto_0

    .line 246
    :cond_0
    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p2, v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_1
    :goto_0
    return-void
.end method

.method private setIconInfo(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "options"
        }
    .end annotation

    const-string v0, "width"

    .line 185
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 186
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInt(Ljava/lang/Object;)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 187
    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v1

    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mWidth:I

    :cond_0
    const-string v0, "height"

    .line 189
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 190
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInt(Ljava/lang/Object;)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 191
    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v1

    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mHeight:I

    :cond_1
    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mHeight:I

    if-eqz v0, :cond_5

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mWidth:I

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const-string v0, "iconPath"

    .line 197
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 198
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "transparent"

    .line 199
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 202
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "image"

    invoke-virtual {v1, v0, v2}, Lcom/taobao/weex/WXSDKInstance;->rewriteUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iget v5, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mWidth:I

    iget v6, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mHeight:I

    move-object v3, p0

    move-object v7, p2

    move-object v8, p1

    .line 203
    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->loadImageToIcon(Landroid/net/Uri;IILcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 206
    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lio/dcloud/feature/weex_amap/R$drawable;->dcloud_map_marker_ic:I

    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mWidth:I

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mHeight:I

    .line 207
    invoke-direct {p0, p1, v0, v1, p2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->loadImageViewIcon(Landroid/graphics/Bitmap;IILcom/amap/api/maps/model/MarkerOptions;)V

    :goto_0
    return-void

    :cond_5
    :goto_1
    const/4 p1, 0x0

    const/4 v0, 0x1

    .line 194
    invoke-direct {p0, p1, v0, v0, p2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->loadImageViewIcon(Landroid/graphics/Bitmap;IILcom/amap/api/maps/model/MarkerOptions;)V

    return-void
.end method

.method private setPosition(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "options"
        }
    .end annotation

    const-string v0, "latitude"

    .line 135
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getDouble(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    const-string v2, "longitude"

    .line 136
    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getDouble(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    .line 137
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 138
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 140
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    if-eqz p2, :cond_0

    .line 142
    invoke-virtual {p2, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    :cond_0
    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    if-eqz p2, :cond_2

    .line 145
    invoke-virtual {p2, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->setPosition(Lcom/amap/api/maps/model/LatLng;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 152
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private setRotate(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "options"
        }
    .end annotation

    const-string v0, "rotate"

    .line 212
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 213
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    neg-float p1, p1

    .line 214
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getRotateAngle()F

    move-result v0

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_1

    .line 215
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setRotateAngle(F)V

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    if-eqz p2, :cond_0

    .line 217
    invoke-virtual {p2, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->setRotateAngle(F)V

    :cond_0
    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    if-eqz p2, :cond_2

    .line 220
    invoke-virtual {p2, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->setRotateAngle(F)V

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 223
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->rotateAngle(F)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_2
    :goto_0
    return-void
.end method

.method private setSnippet(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "options"
        }
    .end annotation

    const-string v0, "aria-label"

    .line 253
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 254
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 255
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 256
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setSnippet(Ljava/lang/String;)V

    goto :goto_0

    .line 258
    :cond_0
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_1
    :goto_0
    return-void
.end method

.method private setTitle(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "options"
        }
    .end annotation

    const-string v0, "title"

    .line 157
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 158
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 159
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 160
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setTitle(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 162
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_1
    :goto_0
    return-void
.end method

.method private setZIndex(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "m",
            "options"
        }
    .end annotation

    const-string/jumbo v0, "zIndex"

    .line 168
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 169
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 170
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getZIndex()F

    move-result v0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    .line 171
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setZIndex(F)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 173
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/MarkerOptions;->zIndex(F)Lcom/amap/api/maps/model/MarkerOptions;

    .line 175
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object p2

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_2

    .line 176
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object p2

    invoke-virtual {p2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    add-float v1, p1, v0

    invoke-virtual {p2, v1}, Lcom/amap/api/maps/model/Marker;->setZIndex(F)V

    .line 178
    :cond_2
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getLabel()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 179
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getLabel()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    move-result-object p2

    invoke-virtual {p2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    add-float/2addr p1, v0

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setZIndex(F)V

    :cond_3
    return-void
.end method

.method private translateAnimation(Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x10
        }
        names = {
            "d",
            "duration",
            "m",
            "callback"
        }
    .end annotation

    .line 514
    new-instance v0, Lcom/amap/api/maps/model/animation/TranslateAnimation;

    invoke-direct {v0, p1}, Lcom/amap/api/maps/model/animation/TranslateAnimation;-><init>(Lcom/amap/api/maps/model/LatLng;)V

    .line 515
    invoke-virtual {v0, p2, p3}, Lcom/amap/api/maps/model/animation/TranslateAnimation;->setDuration(J)V

    .line 516
    new-instance p1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$5;

    invoke-direct {p1, p0, p5}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$5;-><init>(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/taobao/weex/bridge/JSCallback;)V

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/animation/TranslateAnimation;->setAnimationListener(Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    .line 531
    invoke-virtual {p4, v0}, Lcom/amap/api/maps/model/Marker;->setAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    .line 532
    invoke-virtual {p4}, Lcom/amap/api/maps/model/Marker;->startAnimation()Z

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 309
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setMoveListener(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 310
    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->destroy()V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 313
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->destroy()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    if-eqz v0, :cond_2

    .line 316
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->destroy()V

    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    if-eqz v0, :cond_3

    .line 319
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->destroy()V

    :cond_3
    return-void
.end method

.method public getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mHeight:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mid:Ljava/lang/String;

    return-object v0
.end method

.method public getInstance()Lcom/amap/api/maps/model/Marker;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    return-object v0
.end method

.method public getLabel()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mWidth:I

    return v0
.end method

.method public hideCallout()V
    .locals 2

    .line 549
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->isAlwaysDisPlay()Z

    move-result v0

    if-nez v0, :cond_0

    .line 550
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->setVisible(Z)V

    :cond_0
    return-void
.end method

.method public initCalloutAndLabel(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "mapView",
            "item"
        }
    .end annotation

    .line 324
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v0, "callout"

    .line 325
    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 326
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v1

    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->update(Lcom/alibaba/fastjson/JSONObject;)V

    goto :goto_0

    .line 328
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    goto :goto_0

    .line 332
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->createMarkerCallout(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    .line 333
    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setCallout(Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;)V

    .line 335
    :goto_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->isShowInfoWindow()V

    const-string v0, "label"

    .line 336
    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    if-eqz v1, :cond_2

    .line 338
    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    invoke-virtual {v1, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->update(Lcom/alibaba/fastjson/JSONObject;)V

    goto :goto_1

    .line 340
    :cond_2
    new-instance v1, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v5

    iget-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {p3}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v7

    move-object v2, v1

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v2 .. v7}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;-><init>(Landroid/content/Context;Lcom/amap/api/maps/model/Marker;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/weex_amap/adapter/WXMapView;F)V

    iput-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    :goto_1
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    .line 342
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/maps/model/Marker;->getZIndex()F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    add-float/2addr p2, p3

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/Marker;->setZIndex(F)V

    :cond_3
    return-void
.end method

.method public isCalloutShown()Z
    .locals 1

    .line 536
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 537
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isVisible()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isJoinCluster()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mJoinCluster:Z

    return v0
.end method

.method public isShowInfoWindow()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->isAlwaysDisPlay()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    const/4 v1, 0x1

    .line 93
    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->setVisible(Z)V

    :cond_0
    return-void
.end method

.method public moveAlongMarker(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x10
        }
        names = {
            "mapView",
            "data",
            "callback"
        }
    .end annotation

    const-string v0, "duration"

    .line 363
    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInteger(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    const/16 v0, 0x3e8

    .line 367
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    if-lez v0, :cond_6

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    if-nez v2, :cond_1

    .line 370
    new-instance v2, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v3

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;-><init>(Lcom/amap/api/maps/AMap;Lcom/amap/api/maps/model/BasePointOverlay;)V

    iput-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    :cond_1
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 372
    invoke-virtual {v2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->stopMove()V

    const-string v2, "path"

    .line 374
    invoke-virtual {p2, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 375
    invoke-virtual {p2, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 377
    invoke-direct {p0, p2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getMovePoints(Lcom/alibaba/fastjson/JSONArray;)Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 378
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_3

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 380
    invoke-virtual {v2, p2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setPoints(Ljava/util/List;)V

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :cond_3
    :goto_0
    if-eqz p2, :cond_6

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 386
    div-int/lit16 v3, v0, 0x3e8

    invoke-virtual {v2, v3}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setTotalDuration(I)V

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 387
    new-instance v3, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;

    invoke-direct {v3, p0, p3, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;-><init>(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/taobao/weex/bridge/JSCallback;Ljava/util/Map;)V

    invoke-virtual {v2, v3}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setMoveListener(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;)V

    iget-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    if-eqz p3, :cond_4

    .line 400
    invoke-virtual {p3, p1, v0, p2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->moveAlongMarker(Lio/dcloud/feature/weex_amap/adapter/WXMapView;ILjava/util/List;)V

    :cond_4
    iget-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    if-eqz p3, :cond_5

    .line 403
    invoke-virtual {p3, p1, v0, p2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->moveAlongMarker(Lio/dcloud/feature/weex_amap/adapter/WXMapView;ILjava/util/List;)V

    :cond_5
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 405
    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->startSmoothMove()V

    return-void

    :cond_6
    const-string p1, "type"

    const-string p2, "fail"

    .line 409
    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_7

    .line 411
    invoke-interface {p3, v1}, Lcom/taobao/weex/bridge/JSCallback;->invoke(Ljava/lang/Object;)V

    :cond_7
    return-void
.end method

.method public setCallout(Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mCallout"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    return-void
.end method

.method public setToTop()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    if-eqz v0, :cond_0

    .line 572
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->setToTop()V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    if-eqz v0, :cond_1

    .line 574
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    .line 575
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->setToTop()V

    :cond_1
    return-void
.end method

.method public showCallout()V
    .locals 2

    .line 543
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->isAlwaysDisPlay()Z

    move-result v0

    if-nez v0, :cond_0

    .line 544
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->setVisible(Z)V

    :cond_0
    return-void
.end method

.method public translateMarker(Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    const-string v0, "destination"

    .line 416
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 417
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->crateLatLng(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    const-string v1, "moveWithRotate"

    .line 419
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 420
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    move v9, v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    const/4 v9, 0x0

    :goto_0
    const-string v1, "duration"

    .line 423
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 424
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getLong(Ljava/lang/Object;)J

    move-result-wide v1

    goto :goto_1

    :cond_1
    const-wide/16 v1, 0x3e8

    :goto_1
    move-wide v10, v1

    .line 426
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v5

    const-string v1, "rotate"

    .line 427
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 428
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->parseFloat(Ljava/lang/Object;)F

    move-result p1

    neg-float p1, p1

    move-object v1, p0

    move-object v2, v5

    move v3, p1

    move-wide v4, v10

    move-object v6, v0

    move v7, v9

    move-object v8, p2

    .line 429
    invoke-direct/range {v1 .. v8}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->rotateToTranslateAnimation(Lcom/amap/api/maps/model/Marker;FJLcom/amap/api/maps/model/LatLng;ZLcom/taobao/weex/bridge/JSCallback;)V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    if-eqz v1, :cond_2

    .line 431
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    const/4 v8, 0x0

    move-object v1, p0

    move v3, p1

    move-wide v4, v10

    move-object v6, v0

    move v7, v9

    invoke-direct/range {v1 .. v8}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->rotateToTranslateAnimation(Lcom/amap/api/maps/model/Marker;FJLcom/amap/api/maps/model/LatLng;ZLcom/taobao/weex/bridge/JSCallback;)V

    :cond_2
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    if-eqz p1, :cond_5

    .line 434
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getRotateAngle()F

    move-result v3

    const/4 v8, 0x0

    move-object v1, p0

    move-wide v4, v10

    move-object v6, v0

    move v7, v9

    invoke-direct/range {v1 .. v8}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->rotateToTranslateAnimation(Lcom/amap/api/maps/model/Marker;FJLcom/amap/api/maps/model/LatLng;ZLcom/taobao/weex/bridge/JSCallback;)V

    goto :goto_2

    :cond_3
    move-object v1, p0

    move-object v2, v0

    move-wide v3, v10

    move-object v6, p2

    .line 437
    invoke-direct/range {v1 .. v6}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->translateAnimation(Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mLabel:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    if-eqz p1, :cond_4

    .line 439
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, v0

    move-wide v3, v10

    invoke-direct/range {v1 .. v6}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->translateAnimation(Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V

    :cond_4
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mCallout:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    if-eqz p1, :cond_5

    .line 442
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, v0

    move-wide v3, v10

    invoke-direct/range {v1 .. v6}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->translateAnimation(Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V

    :cond_5
    :goto_2
    if-eqz p2, :cond_6

    .line 446
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string v0, "type"

    const-string v1, "success"

    .line 447
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    invoke-interface {p2, p1}, Lcom/taobao/weex/bridge/JSCallback;->invokeAndKeepAlive(Ljava/lang/Object;)V

    :cond_6
    return-void
.end method

.method public updateMarkerOptions(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    .line 114
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 115
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setPosition(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 116
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setTitle(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 117
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setZIndex(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 118
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setIconInfo(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 119
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setRotate(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 120
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setAlphe(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 121
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setAnchor(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    .line 122
    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->setSnippet(Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/maps/model/MarkerOptions;)V

    const-string v0, "joinCluster"

    .line 123
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 124
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mJoinCluster:Z

    :cond_0
    return-void
.end method
