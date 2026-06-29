.class public Lcom/amap/api/maps/model/GLTFOverlay;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "GLTFOverlay.java"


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

.field private mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/GLTFOverlayOptions;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 25
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/maps/model/GLTFOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    return-void
.end method

.method private a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 287
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 288
    iget-object v2, p0, Lcom/amap/api/maps/model/GLTFOverlay;->overlayName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    if-eqz v1, :cond_0

    .line 289
    iget-object v2, p0, Lcom/amap/api/maps/model/GLTFOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v1, v2, p1, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    :cond_0
    return-object v0
.end method

.method private a()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 299
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 300
    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlay;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 301
    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlay;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method public getCurrentAnimationIndex()I
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->getCurrentAnimationIndex()I

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 63
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->overlayName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 66
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getInfoWindowView()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->getInfoWindowView()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLatlng()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOptions()Lcom/amap/api/maps/model/GLTFOverlayOptions;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    .line 52
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->clone()Lcom/amap/api/maps/model/GLTFOverlayOptions;

    move-result-object v0

    return-object v0
.end method

.method public getZIndex()F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 280
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->getZIndex()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 76
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public isAnimated()Z
    .locals 2

    const-string v0, "isAnimated"

    .line 254
    invoke-direct {p0, v0}, Lcom/amap/api/maps/model/GLTFOverlay;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 255
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    .line 256
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isClickable()Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 148
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isDraggable()Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public isInfoWindowShow()Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 175
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isInfoWindowShow()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public remove()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 35
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 37
    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 41
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setClickable(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->setClickable(Z)V

    :cond_0
    return-void
.end method

.method public setCurrentAnimationIndex(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 236
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->setCurrentAnimationIndex(I)V

    .line 237
    invoke-direct {p0}, Lcom/amap/api/maps/model/GLTFOverlay;->a()V

    :cond_0
    return-void
.end method

.method public setDraggable(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->setDraggable(Z)V

    :cond_0
    return-void
.end method

.method public setInfoWindowView(Lcom/amap/api/maps/model/BitmapDescriptor;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 187
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->infoWindowView(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    .line 188
    invoke-direct {p0}, Lcom/amap/api/maps/model/GLTFOverlay;->a()V

    :cond_0
    return-void
.end method

.method public setLatLng(Lcom/amap/api/maps/model/LatLng;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->latLng(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/GLTFOverlayOptions;

    .line 88
    invoke-direct {p0}, Lcom/amap/api/maps/model/GLTFOverlay;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 91
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setZIndex(F)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 268
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->setZIndex(F)V

    .line 269
    invoke-direct {p0}, Lcom/amap/api/maps/model/GLTFOverlay;->a()V

    :cond_0
    return-void
.end method

.method public tapClick()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlay;->mOptions:Lcom/amap/api/maps/model/GLTFOverlayOptions;

    if-eqz v0, :cond_0

    .line 158
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->tapClick()V

    :cond_0
    :try_start_0
    const-string v0, "tapClick"

    .line 162
    invoke-direct {p0, v0}, Lcom/amap/api/maps/model/GLTFOverlay;->a(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 164
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
