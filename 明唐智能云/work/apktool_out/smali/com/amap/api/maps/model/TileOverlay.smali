.class public final Lcom/amap/api/maps/model/TileOverlay;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "TileOverlay.java"


# instance fields
.field protected glOverlayLayerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/maps/interfaces/IGlOverlayLayer;",
            ">;"
        }
    .end annotation
.end field

.field protected options:Lcom/amap/api/maps/model/TileOverlayOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/TileOverlayOptions;Ljava/lang/String;)V
    .locals 1

    .line 31
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 32
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 33
    iput-object p2, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    if-eqz p2, :cond_0

    .line 36
    invoke-virtual {p2}, Lcom/amap/api/maps/model/TileOverlayOptions;->getTileProviderInner()Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 38
    invoke-virtual {p2, p1, p3}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->init(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected final callNativeFunction(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 150
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 151
    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 152
    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final clearTileCache()V
    .locals 2

    const-string v0, "clearTileCache"

    const/4 v1, 0x0

    .line 66
    invoke-virtual {p0, v0, v1}, Lcom/amap/api/maps/model/TileOverlay;->callNativeFunction(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 123
    instance-of v1, p1, Lcom/amap/api/maps/model/TileOverlay;

    if-nez v1, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    if-eqz v1, :cond_2

    .line 128
    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    move-object v2, p1

    check-cast v2, Lcom/amap/api/maps/model/TileOverlay;

    iget-object v2, v2, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    check-cast p1, Lcom/amap/api/maps/model/TileOverlay;

    iget-object p1, p1, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v0

    :catchall_0
    move-exception p1

    .line 131
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    return v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    return-object v0
.end method

.method public final getZIndex()F
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TileOverlayOptions;->getZIndex()F

    move-result v0

    return v0
.end method

.method public final hashCode()I
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    if-eqz v0, :cond_1

    .line 141
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    .line 142
    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0

    .line 145
    :cond_1
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/TileOverlayOptions;->isVisible()Z

    move-result v0

    return v0
.end method

.method public final remove()V
    .locals 2

    .line 51
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 53
    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 56
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    return-void
.end method

.method public final setVisible(Z)V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/TileOverlayOptions;->visible(Z)Lcom/amap/api/maps/model/TileOverlayOptions;

    .line 108
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TileOverlay;->updateOption()V

    return-void
.end method

.method public final setZIndex(F)V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/TileOverlayOptions;->zIndex(F)Lcom/amap/api/maps/model/TileOverlayOptions;

    .line 87
    invoke-virtual {p0}, Lcom/amap/api/maps/model/TileOverlay;->updateOption()V

    return-void
.end method

.method protected final updateOption()V
    .locals 3

    .line 162
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/TileOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 163
    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 164
    iget-object v1, p0, Lcom/amap/api/maps/model/TileOverlay;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/TileOverlay;->options:Lcom/amap/api/maps/model/TileOverlayOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
