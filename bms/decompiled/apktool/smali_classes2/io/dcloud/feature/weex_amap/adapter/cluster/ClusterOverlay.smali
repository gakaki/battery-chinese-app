.class public Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;
.super Ljava/lang/Object;
.source "ClusterOverlay.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnCameraChangeListener;
.implements Lcom/amap/api/maps/AMap$OnMarkerClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;,
        Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;,
        Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MyAnimationListener;
    }
.end annotation


# instance fields
.field private isEnableDefaultStyle:Z

.field private isZoomOnClick:Z

.field private mADDAnimation:Lcom/amap/api/maps/model/animation/AlphaAnimation;

.field private mAddMarkers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;",
            ">;"
        }
    .end annotation
.end field

.field private mClusterClickListener:Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;

.field private mClusterCreateListener:Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;

.field private mClusterDistance:D

.field private mClusterItems:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;",
            ">;"
        }
    .end annotation
.end field

.field private mClusterSize:I

.field private mClusters:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mDynamicID:I

.field private mInstance:Lio/dcloud/feature/uniapp/UniSDKInstance;

.field private mIsCanceled:Z

.field private mLruCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

.field private mMarkerHandlerThread:Landroid/os/HandlerThread;

.field private mMarkerhandler:Landroid/os/Handler;

.field private mPXInMeters:F

.field private mSignClusterHandler:Landroid/os/Handler;

.field private mSignClusterThread:Landroid/os/HandlerThread;


# direct methods
.method public constructor <init>(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/uniapp/UniSDKInstance;IZZLandroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "amap",
            "instance",
            "clusterSize",
            "enableDefaultStyle",
            "zoomOnClick",
            "context"
        }
    .end annotation

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    .line 82
    invoke-direct/range {v0 .. v7}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;-><init>(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/uniapp/UniSDKInstance;Ljava/util/LinkedHashMap;IZZLandroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/uniapp/UniSDKInstance;Ljava/util/LinkedHashMap;IZZLandroid/content/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "amap",
            "instance",
            "clusterItems",
            "clusterSize",
            "enableDefaultStyle",
            "zoomOnClick",
            "context"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/dcloud/feature/weex_amap/adapter/WXMapView;",
            "Lio/dcloud/feature/uniapp/UniSDKInstance;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;",
            ">;IZZ",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 60
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "addMarker"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerHandlerThread:Landroid/os/HandlerThread;

    .line 61
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "calculateCluster"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterThread:Landroid/os/HandlerThread;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mIsCanceled:Z

    const/16 v0, 0x64

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mDynamicID:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->isEnableDefaultStyle:Z

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->isZoomOnClick:Z

    .line 396
    new-instance v0, Lcom/amap/api/maps/model/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Lcom/amap/api/maps/model/animation/AlphaAnimation;-><init>(FF)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mADDAnimation:Lcom/amap/api/maps/model/animation/AlphaAnimation;

    .line 96
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$1;

    const/16 v1, 0x50

    invoke-direct {v0, p0, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$1;-><init>(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;I)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mLruCache:Landroid/util/LruCache;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mInstance:Lio/dcloud/feature/uniapp/UniSDKInstance;

    if-eqz p3, :cond_0

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterItems:Ljava/util/LinkedHashMap;

    goto :goto_0

    .line 105
    :cond_0
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterItems:Ljava/util/LinkedHashMap;

    :goto_0
    iput-object p7, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mContext:Landroid/content/Context;

    .line 108
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    iput-boolean p5, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->isEnableDefaultStyle:Z

    iput-boolean p6, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->isZoomOnClick:Z

    iput p4, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterSize:I

    .line 113
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/AMap;->getScalePerPixel()F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mPXInMeters:F

    iget p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterSize:I

    int-to-float p2, p2

    mul-float p1, p1, p2

    float-to-double p1, p1

    iput-wide p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterDistance:D

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 115
    invoke-virtual {p1, p0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->addCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 116
    invoke-virtual {p1, p0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->addMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V

    .line 117
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->initThreadHandler()V

    .line 118
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->assignClusters()V

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->reycleBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$100(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/util/LinkedHashMap;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->addClusterToMap(Ljava/util/LinkedHashMap;)V

    return-void
.end method

.method static synthetic access$1000(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/util/ArrayList;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->calculateSingleCluster(Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$1100(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/util/ArrayList;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->calculateRemoveSingleClusters(Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$1200(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->calculateRemoveSingleCluster(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V

    return-void
.end method

.method static synthetic access$200(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->addSingleClusterToMap(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V

    return-void
.end method

.method static synthetic access$300(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->updateCluster(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V

    return-void
.end method

.method static synthetic access$400(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/lang/Object;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->triggerCreateListener(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$500(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Ljava/util/List;
    .locals 0

    .line 48
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;
    .locals 0

    .line 48
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    return-object p0
.end method

.method static synthetic access$700(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Lio/dcloud/feature/uniapp/UniSDKInstance;
    .locals 0

    .line 48
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mInstance:Lio/dcloud/feature/uniapp/UniSDKInstance;

    return-object p0
.end method

.method static synthetic access$800(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->calculateClusters()V

    return-void
.end method

.method static synthetic access$900(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Ljava/util/LinkedHashMap;
    .locals 0

    .line 48
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterItems:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method private addClusterToMap(Ljava/util/LinkedHashMap;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clusters"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;",
            ">;)V"
        }
    .end annotation

    .line 320
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 323
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 324
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 325
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 326
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    .line 327
    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->isMultiplexing()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 328
    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v5

    if-le v5, v4, :cond_2

    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->isContUpdate()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 329
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    :cond_2
    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 332
    :cond_3
    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v5

    if-le v5, v4, :cond_1

    .line 333
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 337
    :cond_4
    invoke-direct {p0, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->triggerCreateListener(Ljava/lang/Object;)V

    .line 338
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 341
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    if-eqz v1, :cond_5

    .line 346
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->destroy()V

    goto :goto_1

    .line 349
    :cond_6
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    .line 350
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->isMultiplexing()Z

    move-result v1

    if-nez v1, :cond_8

    .line 351
    invoke-direct {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->addSingleClusterToMap(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V

    goto :goto_2

    .line 353
    :cond_8
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v1

    .line 354
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object v2

    instance-of v2, v2, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    if-eqz v2, :cond_a

    .line 355
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    if-ne v1, v4, :cond_9

    const/4 v1, 0x0

    .line 357
    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->setMarker(Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;)V

    .line 358
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->destroy()V

    .line 360
    invoke-direct {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->addSingleClusterToMap(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V

    goto :goto_2

    .line 362
    :cond_9
    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->getMarkerCount()I

    move-result v1

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v3

    if-eq v1, v3, :cond_7

    .line 364
    invoke-direct {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->triggerCreateListener(Ljava/lang/Object;)V

    .line 365
    invoke-direct {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getBitmapDes(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v0

    invoke-virtual {v2, v1, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->updateIcon(Lcom/amap/api/maps/model/BitmapDescriptor;I)V

    goto :goto_2

    :cond_a
    if-le v1, v4, :cond_7

    .line 368
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 369
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object v1

    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->destroy()V

    .line 371
    :cond_b
    invoke-direct {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->addSingleClusterToMap(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V

    goto :goto_2

    :cond_c
    return-void
.end method

.method private addSingleClusterToMap(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cluster"
        }
    .end annotation

    .line 403
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getCenterLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    .line 405
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    .line 406
    invoke-virtual {p1, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterItem(I)Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 407
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 409
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 410
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 412
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 414
    :goto_0
    new-instance v3, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v4}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getUniSDKInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v4

    iget-object v5, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-direct {v3, v4, v5, v1, v2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-nez v3, :cond_2

    .line 418
    new-instance v3, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getBitmapDes(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v4

    invoke-direct {v3, v1, v2, v0, v4}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;-><init>(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/amap/api/maps/model/BitmapDescriptor;Lcom/amap/api/maps/model/LatLng;I)V

    .line 420
    :cond_2
    invoke-interface {v3}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mADDAnimation:Lcom/amap/api/maps/model/animation/AlphaAnimation;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Marker;->setAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    .line 421
    invoke-interface {v3}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setObject(Ljava/lang/Object;)V

    .line 423
    invoke-interface {v3}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->getInstance()Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->startAnimation()Z

    .line 424
    invoke-virtual {p1, v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->setMarker(Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 425
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private assignClusters()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mIsCanceled:Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    .line 490
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    .line 491
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private calculateClusters()V
    .locals 9

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mIsCanceled:Z

    .line 434
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    .line 435
    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V

    .line 436
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    if-eqz v3, :cond_0

    .line 438
    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->clearClusterItems()V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    .line 440
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    .line 441
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 442
    invoke-virtual {v3}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/maps/AMap;->getProjection()Lcom/amap/api/maps/Projection;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/maps/Projection;->getVisibleRegion()Lcom/amap/api/maps/model/VisibleRegion;

    move-result-object v3

    iget-object v3, v3, Lcom/amap/api/maps/model/VisibleRegion;->latLngBounds:Lcom/amap/api/maps/model/LatLngBounds;

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterItems:Ljava/util/LinkedHashMap;

    .line 443
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    iget-boolean v6, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mIsCanceled:Z

    if-eqz v6, :cond_3

    return-void

    .line 447
    :cond_3
    invoke-interface {v5}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v6

    .line 448
    invoke-virtual {v3, v6}, Lcom/amap/api/maps/model/LatLngBounds;->contains(Lcom/amap/api/maps/model/LatLng;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 449
    invoke-direct {p0, v6, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getCluster(Lcom/amap/api/maps/model/LatLng;Ljava/util/LinkedHashMap;)Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    move-result-object v7

    if-eqz v7, :cond_4

    .line 451
    invoke-virtual {v7}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    invoke-virtual {v7, v5}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->addClusterItem(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V

    const/4 v5, 0x1

    .line 453
    invoke-virtual {v7, v5}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->setMultiplexing(Z)V

    goto :goto_1

    .line 455
    :cond_4
    invoke-direct {p0, v6, v2}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getCluster(Lcom/amap/api/maps/model/LatLng;Ljava/util/LinkedHashMap;)Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    move-result-object v7

    if-nez v7, :cond_5

    .line 457
    new-instance v7, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    invoke-direct {p0, v5}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getClusterId(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8, v6}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;-><init>(Ljava/lang/String;Lcom/amap/api/maps/model/LatLng;)V

    .line 459
    :cond_5
    invoke-virtual {v7}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    invoke-virtual {v7, v5}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->addClusterItem(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V

    goto :goto_1

    :cond_6
    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    .line 464
    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V

    .line 465
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 466
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 467
    iput v0, v1, Landroid/os/Message;->what:I

    .line 468
    iput-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mIsCanceled:Z

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerhandler:Landroid/os/Handler;

    .line 472
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private calculateRemoveSingleCluster(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clusterItem"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 542
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getProjection()Lcom/amap/api/maps/Projection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/Projection;->getVisibleRegion()Lcom/amap/api/maps/model/VisibleRegion;

    move-result-object v0

    iget-object v0, v0, Lcom/amap/api/maps/model/VisibleRegion;->latLngBounds:Lcom/amap/api/maps/model/LatLngBounds;

    .line 543
    invoke-interface {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    .line 544
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds;->contains(Lcom/amap/api/maps/model/LatLng;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    .line 547
    invoke-direct {p0, v1, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getCluster(Lcom/amap/api/maps/model/LatLng;Ljava/util/LinkedHashMap;)Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 549
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 550
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object p1

    invoke-interface {p1}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->destroy()V

    goto :goto_0

    .line 552
    :cond_1
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->removeClusterItem(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V

    .line 553
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/4 v1, 0x2

    .line 554
    iput v1, p1, Landroid/os/Message;->what:I

    .line 555
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerhandler:Landroid/os/Handler;

    .line 556
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerhandler:Landroid/os/Handler;

    const-wide/16 v1, 0x5

    .line 557
    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private calculateRemoveSingleClusters(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;",
            ">;)V"
        }
    .end annotation

    .line 536
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    .line 537
    invoke-direct {p0, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->calculateRemoveSingleCluster(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private calculateSingleCluster(Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "list"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 500
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getProjection()Lcom/amap/api/maps/Projection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/Projection;->getVisibleRegion()Lcom/amap/api/maps/model/VisibleRegion;

    move-result-object v0

    iget-object v0, v0, Lcom/amap/api/maps/model/VisibleRegion;->latLngBounds:Lcom/amap/api/maps/model/LatLngBounds;

    .line 501
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    .line 502
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v2

    .line 503
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/LatLngBounds;->contains(Lcom/amap/api/maps/model/LatLng;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterItems:Ljava/util/LinkedHashMap;

    .line 506
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 508
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    .line 509
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private getBitmapDes(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cluster"
        }
    .end annotation

    .line 588
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result p1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mLruCache:Landroid/util/LruCache;

    .line 589
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/BitmapDescriptor;

    if-nez v0, :cond_1

    .line 591
    new-instance v0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;-><init>(Landroid/content/Context;Z)V

    const/4 v1, 0x1

    if-le p1, v1, :cond_0

    .line 593
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 594
    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const/high16 v1, 0x42480000    # 50.0f

    .line 596
    invoke-static {v1}, Lio/dcloud/feature/uniapp/utils/UniViewUtils;->dip2px(F)I

    move-result v1

    .line 597
    div-int/lit8 v3, v1, 0x2

    invoke-virtual {v0, v3}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setRadius(I)V

    const/16 v3, 0x11

    .line 598
    invoke-virtual {v0, v3}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setGravity(I)V

    const/4 v3, -0x1

    .line 599
    invoke-virtual {v0, v3}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setTextColor(I)V

    .line 600
    invoke-virtual {v0, v2}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setIncludeFontPadding(Z)V

    const/high16 v2, 0x41700000    # 15.0f

    const/4 v3, 0x2

    .line 601
    invoke-virtual {v0, v3, v2}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setTextSize(IF)V

    const v2, -0xffff01

    .line 602
    invoke-virtual {v0, v2}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setBgColor(I)V

    .line 603
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x3

    .line 604
    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 605
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mContext:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 606
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 607
    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mLruCache:Landroid/util/LruCache;

    .line 608
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method private getCluster(Lcom/amap/api/maps/model/LatLng;Ljava/util/LinkedHashMap;)Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "latLng",
            "clusters"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/maps/model/LatLng;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;",
            ">;)",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;"
        }
    .end annotation

    .line 569
    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    .line 570
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getCenterLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    .line 571
    invoke-static {p1, v1}, Lcom/amap/api/maps/AMapUtils;->calculateLineDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F

    move-result v1

    float-to-double v1, v1

    const-wide/16 v3, 0x0

    cmpg-double v5, v1, v3

    if-gtz v5, :cond_1

    const-wide/high16 v1, 0x4034000000000000L    # 20.0

    :cond_1
    iget-wide v3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterDistance:D

    cmpg-double v5, v1, v3

    if-gez v5, :cond_0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 575
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v1

    iget v1, v1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    const/high16 v2, 0x41a80000    # 21.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    return-object v0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private getClusterId(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clusterItem"
        }
    .end annotation

    .line 476
    invoke-interface {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    const-string v1, "clusterId"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 477
    invoke-interface {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getData()Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    iget p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mDynamicID:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mDynamicID:I

    .line 481
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private initThreadHandler()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerHandlerThread:Landroid/os/HandlerThread;

    .line 262
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterThread:Landroid/os/HandlerThread;

    .line 263
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 264
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;-><init>(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Landroid/os/Looper;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerhandler:Landroid/os/Handler;

    .line 265
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;-><init>(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Landroid/os/Looper;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    return-void
.end method

.method private reycleBitmap(Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bitmap"
        }
    .end annotation

    return-void
.end method

.method private declared-synchronized triggerCreateListener(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->isEnableDefaultStyle:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterCreateListener:Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;

    if-eqz v0, :cond_2

    .line 384
    instance-of v0, p1, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    if-eqz v0, :cond_0

    .line 385
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 386
    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 387
    :cond_0
    instance-of v0, p1, Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 388
    move-object v0, p1

    check-cast v0, Ljava/util/List;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterCreateListener:Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;

    .line 391
    invoke-interface {p1, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;->onClusterCreate(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 394
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private updateCluster(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cluster"
        }
    .end annotation

    .line 618
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 620
    instance-of v1, v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    if-eqz v1, :cond_0

    .line 621
    check-cast v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getBitmapDes(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;->updateIcon(Lcom/amap/api/maps/model/BitmapDescriptor;I)V

    goto :goto_0

    .line 623
    :cond_0
    instance-of v1, v0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    .line 625
    invoke-interface {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->destroy()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 626
    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 628
    :cond_1
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->getBitmapDes(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getCenterLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;-><init>(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/amap/api/maps/model/BitmapDescriptor;Lcom/amap/api/maps/model/LatLng;I)V

    .line 629
    invoke-virtual {p1, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->setMarker(Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 630
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public addClusterItem(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 165
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x1

    .line 166
    iput v1, v0, Landroid/os/Message;->what:I

    .line 167
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    .line 168
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public addClusterItems(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "items"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;",
            ">;)V"
        }
    .end annotation

    .line 189
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x1

    .line 190
    iput v1, v0, Landroid/os/Message;->what:I

    .line 191
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    .line 192
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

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

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    return-object v0
.end method

.method public getClusterInfo(Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)Lcom/alibaba/fastjson/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cluster"
        }
    .end annotation

    .line 778
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const-string v1, "clusterId"

    .line 779
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 780
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getCenterLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->createJsLatLng(Lcom/amap/api/maps/model/LatLng;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    const-string v2, "center"

    invoke-virtual {v0, v2, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "markerIds"

    .line 781
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarkerIds()Lcom/alibaba/fastjson/JSONArray;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public onCameraChange(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    return-void
.end method

.method public onCameraChangeFinish(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 276
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/AMap;->getScalePerPixel()F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mPXInMeters:F

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterSize:I

    int-to-float v0, v0

    mul-float p1, p1, v0

    float-to-double v0, p1

    iput-wide v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterDistance:D

    .line 278
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->assignClusters()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mIsCanceled:Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    .line 224
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerhandler:Landroid/os/Handler;

    .line 225
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterThread:Landroid/os/HandlerThread;

    .line 226
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerHandlerThread:Landroid/os/HandlerThread;

    .line 227
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 228
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    .line 229
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->destroy()V

    goto :goto_0

    :cond_0
    const/16 v0, 0x64

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mDynamicID:I

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 232
    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mLruCache:Landroid/util/LruCache;

    .line 233
    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterItems:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_1

    .line 235
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_2

    .line 238
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    :cond_2
    return-void
.end method

.method public onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "arg0"
        }
    .end annotation

    .line 285
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    .line 286
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    .line 287
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    invoke-virtual {v2}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getCenterLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v4

    invoke-static {v3, v4}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->equalsLatLng(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v1, v2

    goto :goto_0

    .line 292
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    if-eqz v0, :cond_2

    .line 293
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    :cond_2
    :goto_0
    const/4 v0, 0x0

    if-eqz v1, :cond_6

    .line 295
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object v2

    instance-of v2, v2, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterMarker;

    if-eqz v2, :cond_6

    iget-boolean v2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->isZoomOnClick:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 296
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterCount()I

    move-result v2

    if-le v2, v3, :cond_4

    .line 297
    new-instance v2, Lcom/amap/api/maps/model/LatLngBounds$Builder;

    invoke-direct {v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;-><init>()V

    .line 298
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getClusterItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    .line 299
    invoke-interface {v5}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    goto :goto_1

    :cond_3
    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 301
    invoke-virtual {v4}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v4

    invoke-virtual {v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v2

    const/16 v5, 0x32

    invoke-static {v2, v5}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLngBounds(Lcom/amap/api/maps/model/LatLngBounds;I)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/amap/api/maps/AMap;->animateCamera(Lcom/amap/api/maps/CameraUpdate;)V

    :cond_4
    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterClickListener:Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;

    if-nez v2, :cond_5

    return v0

    :cond_5
    if-eqz v1, :cond_6

    .line 307
    invoke-interface {v2, p1, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;->onClick(Lcom/amap/api/maps/model/Marker;Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V

    return v3

    :cond_6
    return v0
.end method

.method public removeClusterItem(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "item"
        }
    .end annotation

    .line 177
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x2

    .line 178
    iput v1, v0, Landroid/os/Message;->what:I

    .line 179
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    .line 180
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public removeClusterItems(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "markerIds"
        }
    .end annotation

    .line 200
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x2

    .line 201
    iput v1, v0, Landroid/os/Message;->what:I

    .line 202
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    .line 203
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mIsCanceled:Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mSignClusterHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    .line 244
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerhandler:Landroid/os/Handler;

    .line 245
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 246
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    .line 247
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->destroy()V

    goto :goto_0

    :cond_0
    const/16 v0, 0x64

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mDynamicID:I

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mAddMarkers:Ljava/util/List;

    .line 250
    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mLruCache:Landroid/util/LruCache;

    .line 251
    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterItems:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_1

    .line 253
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_2

    .line 256
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    :cond_2
    return-void
.end method

.method public setClusterCreateListener(Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clusterCreateListener"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterCreateListener:Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;

    return-void
.end method

.method public setClusterRenderer(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "render"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    .line 212
    invoke-interface {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;->getClusterId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusters:Ljava/util/LinkedHashMap;

    .line 213
    invoke-interface {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;->getClusterId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    .line 214
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->setClusterRender(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;)V

    .line 215
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/4 v1, 0x3

    .line 216
    iput v1, p1, Landroid/os/Message;->what:I

    .line 217
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMarkerhandler:Landroid/os/Handler;

    const-wide/16 v1, 0x5

    .line 218
    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_0
    return-void
.end method

.method public setOnClusterClickListener(Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clusterClickListener"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterClickListener:Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;

    return-void
.end method

.method public updateClusterOverlay(IZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "clusterSize",
            "enableDefaultStyle",
            "zoomOnClick"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterSize:I

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 123
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/AMap;->getScalePerPixel()F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mPXInMeters:F

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterSize:I

    int-to-float v0, v0

    mul-float p1, p1, v0

    float-to-double v0, p1

    iput-wide v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->mClusterDistance:D

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->isEnableDefaultStyle:Z

    iput-boolean p3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->isZoomOnClick:Z

    return-void
.end method
