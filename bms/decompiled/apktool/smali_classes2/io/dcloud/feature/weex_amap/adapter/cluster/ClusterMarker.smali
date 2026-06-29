.class public Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;
.super Ljava/lang/Object;
.source "ClusterMarker.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;


# instance fields
.field private mDiyMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

.field private mMarker:Lcom/amap/api/maps/model/Marker;

.field private mMarkermCount:I


# direct methods
.method public constructor <init>(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/amap/api/maps/model/BitmapDescriptor;Lcom/amap/api/maps/model/LatLng;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "mapView",
            "bitmapDescriptor",
            "latLng",
            "count"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p4, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarkermCount:I

    .line 25
    new-instance p4, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {p4}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    const/high16 v0, 0x3f000000    # 0.5f

    .line 26
    invoke-virtual {p4, v0, v0}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 27
    invoke-virtual {v0, p2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 28
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mDiyMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->destroy()V

    iput-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mDiyMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 80
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->destroy()V

    iput-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    :cond_1
    return-void
.end method

.method public getInstance()Lcom/amap/api/maps/model/Marker;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mDiyMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    return-object v0
.end method

.method public getMarkerCount()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarkermCount:I

    return v0
.end method

.method public updateClusterForRender(Lio/dcloud/feature/uniapp/UniSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "instance",
            "mapView",
            "render"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 46
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mDiyMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v0, :cond_1

    .line 50
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->destroy()V

    .line 53
    :cond_1
    invoke-interface {p3}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;->getMarkerData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    const-string v1, "iconPath"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 54
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "transparent"

    if-eqz v2, :cond_2

    .line 55
    invoke-interface {p3}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;->getMarkerData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v1, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v3

    .line 58
    :cond_2
    new-instance v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    invoke-interface {p3}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;->getMarkerData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    invoke-interface {p3}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;->getMarkerId()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v1, p1, p2, v2, p3}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    iput-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mDiyMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 60
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mDiyMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 61
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getTransparentBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {p2}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    :cond_3
    return-void
.end method

.method public updateIcon(Lcom/amap/api/maps/model/BitmapDescriptor;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "bitmapDescriptor",
            "count"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mDiyMarker:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    :cond_0
    iput p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->mMarkermCount:I

    return-void
.end method
