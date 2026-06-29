.class public Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;
.super Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;
.source "MarkerMgr.java"


# instance fields
.field mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;",
            ">;"
        }
    .end annotation
.end field

.field mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;",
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
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 26
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private destroyMarkers(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "markers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;",
            ">;)V"
        }
    .end annotation

    .line 172
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 173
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

    .line 174
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v1, :cond_0

    .line 176
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->destroy()V

    goto :goto_0

    .line 179
    :cond_1
    invoke-interface {p1}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private getMarker(Ljava/lang/String;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "id"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 204
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 205
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    return-object p1

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 207
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 208
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public destroy()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_2

    .line 218
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 219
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

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 220
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v1, :cond_0

    .line 222
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->destroy()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 225
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 227
    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_3

    .line 228
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->clearCluster()V

    :cond_3
    return-void
.end method

.method public getCalloutToWXMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    if-eqz p1, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 115
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 116
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 117
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 118
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 119
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v2

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 124
    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 125
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    .line 126
    instance-of v2, v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v2, :cond_2

    .line 127
    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 128
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 129
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v2

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLabelToWXMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    if-eqz p1, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 142
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 143
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 144
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 145
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getLabel()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 146
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getLabel()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    move-result-object v2

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 151
    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 152
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    .line 153
    instance-of v2, v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v2, :cond_2

    .line 154
    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 155
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getLabel()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 156
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getLabel()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;

    move-result-object v2

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerLabel;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public getWXMarker(Lcom/amap/api/maps/model/Marker;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    if-eqz p1, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 87
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 88
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 89
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 90
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 94
    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 95
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    .line 96
    instance-of v2, v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v2, :cond_2

    .line 97
    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 98
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/Marker;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public hideMarkerCallout()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 238
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 239
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 240
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v2, :cond_0

    .line 242
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 243
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v3

    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->isAlwaysDisPlay()Z

    move-result v3

    if-nez v3, :cond_0

    .line 244
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v2

    invoke-virtual {v2, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->setVisible(Z)V

    goto :goto_0

    .line 246
    :cond_1
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 247
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    goto :goto_0

    .line 252
    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 253
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    .line 254
    instance-of v3, v2, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v3, :cond_3

    .line 255
    check-cast v2, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v2, :cond_3

    .line 257
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v3

    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->isAlwaysDisPlay()Z

    move-result v3

    if-nez v3, :cond_4

    .line 258
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v2

    invoke-virtual {v2, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->setVisible(Z)V

    goto :goto_1

    .line 259
    :cond_4
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 260
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_5
    return-void
.end method

.method public moveAlongMarker(Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;)V
    .locals 4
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

    const-string v0, "fail"

    const-string v1, "type"

    if-eqz p1, :cond_1

    const-string v2, "markerId"

    .line 320
    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 321
    invoke-direct {p0, v2}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->getMarker(Ljava/lang/String;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    move-result-object v2

    .line 322
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    if-eqz v2, :cond_0

    .line 324
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v2, v0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->moveAlongMarker(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;)V

    goto :goto_0

    .line 326
    :cond_0
    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_2

    .line 328
    invoke-interface {p2, v3}, Lcom/taobao/weex/bridge/JSCallback;->invoke(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 333
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 334
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    invoke-interface {p2, p1}, Lcom/taobao/weex/bridge/JSCallback;->invokeAndKeepAlive(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public refreshCalloutVisible()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_1

    .line 277
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 278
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

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 279
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v1, :cond_0

    .line 281
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 282
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v1

    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->updateVisible()V

    goto :goto_0

    .line 287
    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 288
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getClusterAddMarkers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    .line 289
    instance-of v2, v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v2, :cond_2

    .line 290
    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 291
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 292
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v1

    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->updateVisible()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_3
    return-void
.end method

.method public removeMarkers(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ids"
        }
    .end annotation

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 188
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 189
    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v1, p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->removeCluster(Lcom/alibaba/fastjson/JSONArray;)V

    .line 190
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->getMarker(Ljava/lang/String;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 192
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->destroy()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public declared-synchronized setMarkers(Lcom/alibaba/fastjson/JSONArray;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "markers",
            "isClear"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    if-eqz p1, :cond_7

    .line 34
    :try_start_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lez v0, :cond_7

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 35
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 36
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->addCluster(Lcom/alibaba/fastjson/JSONArray;)V

    const/4 v0, 0x0

    .line 37
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 38
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    const-string v2, "joinCluster"

    .line 40
    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "clusterId"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 43
    :cond_0
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONObject;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    .line 44
    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v2, "id"

    .line 45
    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1
    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 47
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 48
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 49
    invoke-virtual {v3, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->updateMarkerOptions(Lcom/alibaba/fastjson/JSONObject;)V

    .line 50
    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v4}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v3, v4, v5, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->initCalloutAndLabel(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;)V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 51
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 52
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 53
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 54
    invoke-virtual {v3, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->updateMarkerOptions(Lcom/alibaba/fastjson/JSONObject;)V

    .line 55
    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v4}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v3, v4, v5, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->initCalloutAndLabel(Landroid/content/Context;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;)V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 56
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 58
    :cond_3
    new-instance v3, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    iget-object v5, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-direct {v3, v4, v5, v1, v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 59
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_5
    if-eqz p2, :cond_6

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 63
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->destroyMarkers(Ljava/util/Map;)V

    :cond_6
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 65
    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->putAll(Ljava/util/Map;)V

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_7
    if-eqz p2, :cond_8

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 67
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->destroyMarkers(Ljava/util/Map;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->mMarkerTemporary:Ljava/util/concurrent/ConcurrentHashMap;

    .line 68
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    monitor-exit p0

    throw p1

    .line 70
    :cond_8
    :goto_3
    monitor-exit p0

    return-void
.end method

.method public translateMarker(Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;)V
    .locals 2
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

    if-eqz p1, :cond_0

    const-string v0, "markerId"

    .line 304
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 305
    invoke-direct {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->getMarker(Ljava/lang/String;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 307
    invoke-virtual {v0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->translateMarker(Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 311
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string v0, "type"

    const-string v1, "fail"

    .line 312
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    invoke-interface {p2, p1}, Lcom/taobao/weex/bridge/JSCallback;->invokeAndKeepAlive(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public updateMarkerCallout(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "markerId"
        }
    .end annotation

    .line 341
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->getMarker(Ljava/lang/String;)Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 343
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 344
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->getCallout()Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerCallout;->update()V

    :cond_0
    return-void
.end method
