.class public Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;
.super Ljava/lang/Object;
.source "Cluster.java"


# instance fields
.field private isMultiplexing:Z

.field private mClusterItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;",
            ">;"
        }
    .end annotation
.end field

.field private mClusterRender:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;

.field private mId:Ljava/lang/String;

.field private mLatLng:Lcom/amap/api/maps/model/LatLng;

.field private mMarker:Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

.field private oldCont:I


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/amap/api/maps/model/LatLng;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "id",
            "latLng"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->oldCont:I

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->isMultiplexing:Z

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mId:Ljava/lang/String;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    .line 33
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    return-void
.end method


# virtual methods
.method addClusterItem(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clusterItem"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 37
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method clearClusterItems()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 48
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->oldCont:I

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 49
    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method public getCenterLatLng()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method getClusterCount()I
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 54
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getClusterItem(I)Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 79
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, p1, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 80
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method getClusterItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    return-object v0
.end method

.method public getClusterRender()Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterRender:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mId:Ljava/lang/String;

    return-object v0
.end method

.method getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mMarker:Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    return-object v0
.end method

.method public getMarkerIds()Lcom/alibaba/fastjson/JSONArray;
    .locals 4

    .line 90
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 91
    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 92
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    if-eqz v3, :cond_0

    .line 94
    invoke-interface {v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 97
    :cond_1
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public getOldCont()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->oldCont:I

    return v0
.end method

.method public isContUpdate()Z
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->oldCont:I

    .line 151
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eq v2, v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method isMarker()Z
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 58
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isMultiplexing()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->isMultiplexing:Z

    return v0
.end method

.method removeClusterItem(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clusterItem"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 41
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterItems:Ljava/util/List;

    .line 42
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setClusterRender(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "render"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterRender:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;

    return-void
.end method

.method setMarker(Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "marker"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mMarker:Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    return-void
.end method

.method public setMultiplexing(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "multiplexing"
        }
    .end annotation

    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->isMultiplexing:Z

    return-void
.end method

.method public updateClusterForRender(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/uniapp/UniSDKInstance;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "mapView",
            "instance"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mMarker:Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    if-eqz v0, :cond_0

    .line 136
    instance-of v1, v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->mClusterRender:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;

    if-eqz v1, :cond_0

    .line 137
    check-cast v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    invoke-virtual {v0, p2, p1, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->updateClusterForRender(Lio/dcloud/feature/uniapp/UniSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;)V

    :cond_0
    return-void
.end method
