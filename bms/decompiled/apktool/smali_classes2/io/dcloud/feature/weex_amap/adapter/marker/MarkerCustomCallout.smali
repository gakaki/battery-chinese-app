.class public Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;
.super Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;
.source "MarkerCustomCallout.java"


# instance fields
.field mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/weex_amap/adapter/WXMapView;F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "rootMarker",
            "c",
            "mapView",
            "viewPort"
        }
    .end annotation

    .line 27
    invoke-direct/range {p0 .. p5}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;-><init>(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/weex_amap/adapter/WXMapView;F)V

    iput-object p4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 29
    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    return-void
.end method


# virtual methods
.method protected getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 4

    .line 36
    invoke-static {}, Lcom/taobao/weex/WXSDKManager;->getInstance()Lcom/taobao/weex/WXSDKManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKManager;->getWXRenderManager()Lcom/taobao/weex/ui/WXRenderManager;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getUniSDKInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v1

    invoke-virtual {v1}, Lio/dcloud/feature/uniapp/UniSDKInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getCoverViewCalloutComponetRef()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/taobao/weex/ui/WXRenderManager;->getWXComponent(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/weex/ui/component/WXComponent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 37
    instance-of v1, v0, Lio/dcloud/feature/weex/extend/DCCoverViewComponent;

    if-eqz v1, :cond_1

    .line 38
    check-cast v0, Lio/dcloud/feature/weex/extend/DCCoverViewComponent;

    invoke-virtual {v0}, Lio/dcloud/feature/weex/extend/DCCoverViewComponent;->getCalloutMarkerIds()Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 39
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 40
    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 41
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 42
    invoke-static {}, Lcom/taobao/weex/WXSDKManager;->getInstance()Lcom/taobao/weex/WXSDKManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKManager;->getWXRenderManager()Lcom/taobao/weex/ui/WXRenderManager;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getUniSDKInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v2

    invoke-virtual {v2}, Lio/dcloud/feature/uniapp/UniSDKInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/taobao/weex/ui/WXRenderManager;->getWXComponent(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/weex/ui/component/WXComponent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 44
    invoke-virtual {v0}, Lcom/taobao/weex/ui/component/WXComponent;->getHostView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->getViewToBitmamp(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 45
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 46
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 49
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v3, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCustomCallout;->initCalloutAnchor(FF)V

    .line 51
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 52
    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0

    .line 58
    :cond_1
    invoke-super {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method public getViewToBitmamp(Landroid/view/View;)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    const/4 v0, 0x1

    .line 62
    invoke-virtual {p1, v0}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 64
    invoke-virtual {p1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 67
    invoke-static {v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_0
    const/4 v1, 0x0

    .line 70
    invoke-virtual {p1, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    return-object v0
.end method
