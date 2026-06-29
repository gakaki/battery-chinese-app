.class public Lcom/amap/api/maps/model/MultiPointOverlay;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "MultiPointOverlay.java"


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

.field private options:Lcom/amap/api/maps/model/MultiPointOverlayOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MultiPointOverlayOptions;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 30
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 31
    iput-object p2, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->options:Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    return-void
.end method

.method private a()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 129
    iget-object v1, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 130
    iget-object v1, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->options:Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    .line 117
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 119
    iget-object v1, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/MultiPointItem;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->options:Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->getMultiPointItems()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public remove()V
    .locals 2

    .line 97
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 99
    iget-object v1, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public setAnchor(FF)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->options:Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    if-eqz v0, :cond_0

    .line 72
    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->anchor(FF)Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    .line 73
    invoke-direct {p0}, Lcom/amap/api/maps/model/MultiPointOverlay;->a()V

    :cond_0
    return-void
.end method

.method public setEnable(Z)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->options:Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->setEnable(Z)V

    .line 86
    invoke-direct {p0}, Lcom/amap/api/maps/model/MultiPointOverlay;->a()V

    :cond_0
    return-void
.end method

.method public setItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/MultiPointItem;",
            ">;)V"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/amap/api/maps/model/MultiPointOverlay;->options:Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->setMultiPointItems(Ljava/util/List;)V

    .line 45
    invoke-direct {p0}, Lcom/amap/api/maps/model/MultiPointOverlay;->a()V

    :cond_0
    return-void
.end method
