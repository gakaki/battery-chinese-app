.class public Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;
.super Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;
.source "MarkerCallout.java"


# instance fields
.field private anchorX:F

.field private anchorY:F

.field mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

.field mContext:Landroid/content/Context;

.field protected mMarker:Lcom/amap/api/maps/model/Marker;

.field protected mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/weex_amap/adapter/WXMapView;F)V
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
            "c",
            "mapView",
            "viewPort"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p3, p5}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;-><init>(Lcom/alibaba/fastjson/JSONObject;F)V

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->anchorX:F

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->anchorY:F

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 33
    invoke-virtual {p2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    invoke-virtual {p0, p1, p4}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->createMarker(Lcom/amap/api/maps/model/LatLng;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    const-string p1, "anchorX"

    .line 34
    invoke-virtual {p3, p1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 35
    invoke-virtual {p3, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getJSONIntValue(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    invoke-static {p1, p5}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->anchorX:F

    :cond_0
    const-string p1, "anchorY"

    .line 37
    invoke-virtual {p3, p1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 38
    invoke-virtual {p3, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getJSONIntValue(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    invoke-static {p1, p5}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->anchorY:F

    :cond_1
    return-void
.end method


# virtual methods
.method public createMarker(Lcom/amap/api/maps/model/LatLng;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 1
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

    .line 47
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 48
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    const/4 p1, 0x0

    .line 49
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    .line 50
    invoke-virtual {p2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    return-void
.end method

.method public destroy()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 83
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setMoveListener(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 84
    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->destroy()V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 87
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    :cond_1
    return-void
.end method

.method protected getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 4

    .line 68
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mContext:Landroid/content/Context;

    const/4 v2, 0x1

    .line 69
    invoke-virtual {p0, v1, v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getTextView(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 70
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 71
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x0

    .line 72
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 74
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 76
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->measure(II)V

    .line 77
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0, v1, v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->initCalloutAnchor(FF)V

    .line 78
    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0
.end method

.method public getInstance()Lcom/amap/api/maps/model/Marker;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    return-object v0
.end method

.method public initCalloutAnchor(FF)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "iconWidth",
            "iconHeight"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 146
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getHeight()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 147
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getHeight()I

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 148
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getWidth()I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 149
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getHeight()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getIcons()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 150
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getIcons()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/BitmapDescriptor;->getHeight()I

    move-result v0

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 151
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/maps/model/Marker;->getIcons()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getWidth()I

    move-result v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/4 v2, 0x0

    const/high16 v3, 0x3f000000    # 0.5f

    if-lez v1, :cond_2

    int-to-float v1, v1

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 154
    invoke-virtual {v4}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amap/api/maps/model/Marker;->getAnchorU()F

    move-result v4

    sub-float/2addr v4, v3

    mul-float v1, v1, v4

    div-float/2addr v1, p1

    add-float/2addr v3, v1

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->anchorX:F

    cmpl-float v4, v1, v2

    if-eqz v4, :cond_2

    div-float/2addr v1, p1

    sub-float/2addr v3, v1

    :cond_2
    const/high16 p1, 0x3f800000    # 1.0f

    if-lez v0, :cond_3

    int-to-float v0, v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mRootMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 161
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->getAnchorV()F

    move-result v1

    mul-float v0, v0, v1

    div-float/2addr v0, p2

    add-float/2addr p1, v0

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->anchorY:F

    cmpl-float v1, v0, v2

    if-eqz v1, :cond_3

    div-float/2addr v0, p2

    sub-float/2addr p1, v0

    :cond_3
    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    .line 168
    invoke-virtual {p2, v3, p1}, Lcom/amap/api/maps/model/Marker;->setAnchor(FF)V

    return-void
.end method

.method public isVisible()Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isVisible()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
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

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    if-nez v0, :cond_0

    .line 133
    new-instance v0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;-><init>(Lcom/amap/api/maps/AMap;Lcom/amap/api/maps/model/BasePointOverlay;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 135
    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->stopMove()V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 136
    invoke-virtual {p1, p3}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setPoints(Ljava/util/List;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 137
    div-int/lit16 p2, p2, 0x3e8

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setTotalDuration(I)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mCalloutSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 138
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

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 119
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

.method public setVisible(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 101
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isVisible()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    const/4 v0, 0x1

    .line 102
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    .line 104
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 106
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public update()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    :cond_0
    return-void
.end method

.method public update(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    .line 55
    invoke-super {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->update(Lcom/alibaba/fastjson/JSONObject;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_0

    .line 57
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    :cond_0
    return-void
.end method

.method public updateVisible()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 113
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isVisible()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V

    :cond_0
    return-void
.end method
