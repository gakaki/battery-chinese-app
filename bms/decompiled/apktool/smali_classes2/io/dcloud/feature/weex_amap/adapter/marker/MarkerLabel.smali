.class public Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;
.super Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;
.source "MarkerLabel.java"


# instance fields
.field mContext:Landroid/content/Context;

.field mData:Lcom/alibaba/fastjson/JSONObject;

.field private mHeight:I

.field mLabelSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

.field private mMarker:Lcom/amap/api/maps/model/Marker;

.field private mRootMarker:Lcom/amap/api/maps/model/Marker;

.field private mViewProt:F

.field private mWidth:I

.field private x:F

.field private y:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/maps/model/Marker;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/weex_amap/adapter/WXMapView;F)V
    .locals 1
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
            "data",
            "mapView",
            "viewPort"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p3, p5}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;-><init>(Lcom/alibaba/fastjson/JSONObject;F)V

    const/4 v0, -0x2

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mWidth:I

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mHeight:I

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mLabelSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mRootMarker:Lcom/amap/api/maps/model/Marker;

    iput p5, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mViewProt:F

    .line 40
    invoke-direct {p0, p3}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->setData(Lcom/alibaba/fastjson/JSONObject;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mRootMarker:Lcom/amap/api/maps/model/Marker;

    .line 41
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    invoke-virtual {p0, p1, p4}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->createMarker(Lcom/amap/api/maps/model/LatLng;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    return-void
.end method

.method private getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 5

    .line 90
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    .line 91
    invoke-virtual {p0, v1, v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getTextView(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 93
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mWidth:I

    iget v4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mHeight:I

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 94
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BitmapDescriptor;->getWidth()I

    move-result v1

    iput v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mWidth:I

    .line 98
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BitmapDescriptor;->getHeight()I

    move-result v1

    iput v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mHeight:I

    :cond_0
    return-object v0
.end method

.method private setData(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mData:Lcom/alibaba/fastjson/JSONObject;

    const-string v0, "anchorX"

    .line 62
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 63
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getJSONIntValue(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mViewProt:F

    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result v0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->x:F

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "x"

    .line 64
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 65
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getJSONIntValue(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mViewProt:F

    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result v0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->x:F

    :cond_1
    :goto_0
    const-string v0, "anchorY"

    .line 67
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 68
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getJSONIntValue(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mViewProt:F

    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result v0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->y:F

    goto :goto_1

    :cond_2
    const-string/jumbo v0, "y"

    .line 69
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 70
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getJSONIntValue(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mViewProt:F

    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result v0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->y:F

    :cond_3
    :goto_1
    const-string v0, "width"

    .line 72
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 73
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInt(Ljava/lang/Object;)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mViewProt:F

    .line 74
    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mWidth:I

    :cond_4
    const-string v0, "height"

    .line 76
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 77
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInt(Ljava/lang/Object;)I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mViewProt:F

    .line 78
    invoke-static {p1, v0}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mHeight:I

    :cond_5
    return-void
.end method


# virtual methods
.method public createMarker(Lcom/amap/api/maps/model/LatLng;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "point",
            "mapView"
        }
    .end annotation

    .line 45
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 46
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mWidth:I

    if-eqz v1, :cond_1

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mHeight:I

    if-nez v1, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    iget p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->x:F

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mWidth:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    const/4 v1, 0x0

    sub-float p1, v1, p1

    iget v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->y:F

    iget v3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mHeight:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    .line 51
    invoke-virtual {v0, p1, v1}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    .line 52
    invoke-virtual {p2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mMarker:Lcom/amap/api/maps/model/Marker;

    :cond_1
    :goto_0
    return-void
.end method

.method public destroy()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    :cond_0
    return-void
.end method

.method public getInstance()Lcom/amap/api/maps/model/Marker;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mMarker:Lcom/amap/api/maps/model/Marker;

    return-object v0
.end method

.method public moveAlongMarker(Lio/dcloud/feature/weex_amap/adapter/WXMapView;ILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "mapView",
            "duration",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/dcloud/feature/weex_amap/adapter/WXMapView;",
            "I",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mLabelSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    if-nez v0, :cond_1

    .line 127
    new-instance v0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;-><init>(Lcom/amap/api/maps/AMap;Lcom/amap/api/maps/model/BasePointOverlay;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mLabelSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mLabelSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 129
    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->stopMove()V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mLabelSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 130
    invoke-virtual {p1, p3}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setPoints(Ljava/util/List;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mLabelSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 131
    div-int/lit16 p2, p2, 0x3e8

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setTotalDuration(I)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mLabelSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 132
    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->startSmoothMove()V

    return-void
.end method

.method public setPosition(Lcom/amap/api/maps/model/LatLng;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "latLng"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 111
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    :cond_0
    return-void
.end method

.method public setRotateAngle(F)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "var1"
        }
    .end annotation

    return-void
.end method

.method public update(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    .line 83
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->setData(Lcom/alibaba/fastjson/JSONObject;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_0

    .line 85
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    :cond_0
    return-void
.end method
