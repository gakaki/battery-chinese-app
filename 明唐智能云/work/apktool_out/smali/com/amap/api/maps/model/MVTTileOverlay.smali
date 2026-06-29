.class public final Lcom/amap/api/maps/model/MVTTileOverlay;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "MVTTileOverlay.java"


# instance fields
.field private glOverlayLayerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/maps/interfaces/IGlOverlayLayer;",
            ">;"
        }
    .end annotation
.end field

.field private mMVTTileOverlayOptions:Lcom/amap/api/maps/model/MVTTileOverlayOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MVTTileOverlayOptions;Ljava/lang/String;)V
    .locals 1

    .line 21
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 22
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 23
    iput-object p2, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->mMVTTileOverlayOptions:Lcom/amap/api/maps/model/MVTTileOverlayOptions;

    if-eqz p2, :cond_0

    .line 26
    invoke-virtual {p2}, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->getTileProviderInner()Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    move-result-object p2

    .line 27
    invoke-virtual {p2, p1, p3}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->init(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final getZIndex()F
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->mMVTTileOverlayOptions:Lcom/amap/api/maps/model/MVTTileOverlayOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->getZIndex()F

    move-result v0

    return v0
.end method

.method public final remove()V
    .locals 2

    .line 38
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 40
    iget-object v1, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 43
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    return-void
.end method

.method public final setVisible(Z)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->mMVTTileOverlayOptions:Lcom/amap/api/maps/model/MVTTileOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->setVisible(Z)V

    .line 58
    invoke-virtual {p0}, Lcom/amap/api/maps/model/MVTTileOverlay;->updateOption()V

    return-void
.end method

.method public final setZIndex(F)V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->mMVTTileOverlayOptions:Lcom/amap/api/maps/model/MVTTileOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->setZIndex(F)V

    .line 49
    invoke-virtual {p0}, Lcom/amap/api/maps/model/MVTTileOverlay;->updateOption()V

    return-void
.end method

.method protected final updateOption()V
    .locals 3

    .line 67
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 68
    iget-object v1, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 69
    iget-object v1, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->mMVTTileOverlayOptions:Lcom/amap/api/maps/model/MVTTileOverlayOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public final visible()Z
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/amap/api/maps/model/MVTTileOverlay;->mMVTTileOverlayOptions:Lcom/amap/api/maps/model/MVTTileOverlayOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MVTTileOverlayOptions;->visible()Z

    move-result v0

    return v0
.end method
