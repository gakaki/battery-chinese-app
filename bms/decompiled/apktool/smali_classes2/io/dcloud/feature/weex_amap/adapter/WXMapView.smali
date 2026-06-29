.class public Lio/dcloud/feature/weex_amap/adapter/WXMapView;
.super Lcom/amap/api/maps/TextureMapView;
.source "WXMapView.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnCameraChangeListener;
.implements Lcom/amap/api/maps/AMap$OnMarkerClickListener;


# instance fields
.field private mCameraChangeListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/AMap$OnCameraChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

.field private mCoverViewCalloutComponetRef:Ljava/lang/String;

.field private mInstance:Lio/dcloud/feature/uniapp/UniSDKInstance;

.field private mMarkerClickListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/AMap$OnMarkerClickListener;",
            ">;"
        }
    .end annotation
.end field

.field private transparentBitmap:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/dcloud/feature/uniapp/UniSDKInstance;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "instance"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1}, Lcom/amap/api/maps/TextureMapView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mInstance:Lio/dcloud/feature/uniapp/UniSDKInstance;

    const/4 p1, 0x1

    .line 37
    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p1, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->transparentBitmap:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public addCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cameraChangeListener"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCameraChangeListeners:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCameraChangeListeners:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCameraChangeListeners:Ljava/util/ArrayList;

    .line 180
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCameraChangeListeners:Ljava/util/ArrayList;

    .line 181
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public addCluster(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "markers"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 75
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 76
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 77
    invoke-virtual {v2}, Lcom/alibaba/fastjson/JSONObject;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "id"

    .line 78
    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 79
    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_0
    const-string v4, "joinCluster"

    .line 81
    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 82
    invoke-static {v2}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->crateLatLng(Lcom/alibaba/fastjson/JSONObject;)Lcom/amap/api/maps/model/LatLng;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 84
    new-instance v5, Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;

    invoke-direct {v5, v3, v4, v2}, Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;-><init>(Ljava/lang/String;Lcom/amap/api/maps/model/LatLng;Lcom/alibaba/fastjson/JSONObject;)V

    .line 85
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    const-string v4, "clusterId"

    .line 87
    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 88
    new-instance v5, Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;

    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4, v3, v2}, Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 89
    invoke-virtual {v2, v5}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->setClusterRenderer(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;)V

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 92
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_5

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-nez p1, :cond_4

    .line 94
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->createClusterOverlay(Lcom/alibaba/fastjson/JSONObject;)V

    goto :goto_2

    .line 96
    :cond_4
    invoke-virtual {p1, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->addClusterItems(Ljava/util/ArrayList;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public addMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "markerClickListener"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mMarkerClickListeners:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 188
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mMarkerClickListeners:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mMarkerClickListeners:Ljava/util/ArrayList;

    .line 190
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mMarkerClickListeners:Ljava/util/ArrayList;

    .line 191
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public clearCluster()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->reset()V

    :cond_0
    return-void
.end method

.method public createClusterOverlay(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    const-string v0, "gridSize"

    .line 46
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x3c

    if-eqz v1, :cond_0

    .line 47
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInteger(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_0
    int-to-float v0, v2

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mInstance:Lio/dcloud/feature/uniapp/UniSDKInstance;

    .line 49
    invoke-virtual {v1}, Lio/dcloud/feature/uniapp/UniSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v1

    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXViewUtils;->getRealPxByWidth2(FF)I

    move-result v5

    const-string v0, "enableDefaultStyle"

    .line 51
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 52
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    move v6, v0

    goto :goto_0

    :cond_1
    const/4 v6, 0x1

    :goto_0
    const-string/jumbo v0, "zoomOnClick"

    .line 55
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 56
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result p1

    move v7, p1

    goto :goto_1

    :cond_2
    const/4 v7, 0x1

    :goto_1
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-nez p1, :cond_3

    .line 59
    new-instance p1, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mInstance:Lio/dcloud/feature/uniapp/UniSDKInstance;

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getContext()Landroid/content/Context;

    move-result-object v8

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;-><init>(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/uniapp/UniSDKInstance;IZZLandroid/content/Context;)V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    goto :goto_2

    .line 61
    :cond_3
    invoke-virtual {p1, v5, v6, v7}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->updateClusterOverlay(IZZ)V

    :goto_2
    return-void
.end method

.method public destroy()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->onDestroy()V

    .line 148
    :cond_0
    invoke-super {p0}, Lcom/amap/api/maps/TextureMapView;->onDestroy()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->transparentBitmap:Landroid/graphics/Bitmap;

    .line 149
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCameraChangeListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 151
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCameraChangeListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 154
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_2
    return-void
.end method

.method public getClusterAddMarkers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-eqz v0, :cond_0

    .line 160
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getClusterInfo(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/alibaba/fastjson/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cluster"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-eqz v0, :cond_0

    .line 113
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getClusterInfo(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    goto :goto_0

    .line 115
    :cond_0
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    :goto_0
    return-object p1
.end method

.method public getClusterOverlay()Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    return-object v0
.end method

.method public getCoverViewCalloutComponetRef()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCoverViewCalloutComponetRef:Ljava/lang/String;

    return-object v0
.end method

.method public getTransparentBitmap()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->transparentBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getUniSDKInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mInstance:Lio/dcloud/feature/uniapp/UniSDKInstance;

    return-object v0
.end method

.method public onCameraChange(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cameraPosition"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCameraChangeListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 198
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    .line 199
    invoke-interface {v1, p1}, Lcom/amap/api/maps/AMap$OnCameraChangeListener;->onCameraChange(Lcom/amap/api/maps/model/CameraPosition;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onCameraChangeFinish(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cameraPosition"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCameraChangeListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 207
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    .line 208
    invoke-interface {v1, p1}, Lcom/amap/api/maps/AMap$OnCameraChangeListener;->onCameraChangeFinish(Lcom/amap/api/maps/model/CameraPosition;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "marker"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mMarkerClickListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 216
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    .line 217
    invoke-interface {v1, p1}, Lcom/amap/api/maps/AMap$OnMarkerClickListener;->onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public removeCluster(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "markerIds"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 105
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->removeClusterItems(Lcom/alibaba/fastjson/JSONArray;)V

    :cond_0
    return-void
.end method

.method public setClusterClickListener(Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-eqz v0, :cond_0

    .line 122
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->setOnClusterClickListener(Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;)V

    :cond_0
    return-void
.end method

.method public setClusterCreateListener(Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mClusterOverlay:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    if-eqz v0, :cond_0

    .line 128
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->setClusterCreateListener(Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;)V

    :cond_0
    return-void
.end method

.method public setCoverViewCalloutComponetRef(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "coverViewCalloutComponetRef"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->mCoverViewCalloutComponetRef:Ljava/lang/String;

    return-void
.end method
