.class public Lcom/amap/api/maps/model/NavigateArrow;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "NavigateArrow.java"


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

.field private options:Lcom/amap/api/maps/model/NavigateArrowOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/NavigateArrowOptions;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 39
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/maps/model/NavigateArrow;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 40
    iput-object p2, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    return-void
.end method

.method private a()V
    .locals 3

    .line 366
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 367
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 368
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 338
    instance-of v1, p1, Lcom/amap/api/maps/model/NavigateArrow;

    if-nez v1, :cond_0

    goto :goto_1

    .line 343
    :cond_0
    :try_start_0
    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    check-cast p1, Lcom/amap/api/maps/model/NavigateArrow;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/NavigateArrow;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/amap/api/maps/model/NavigateArrow;->getId()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    .line 347
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->overlayName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 75
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPoints()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 108
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->getPoints()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v1

    .line 112
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v0
.end method

.method public getSideColor()I
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 217
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->getSideColor()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 221
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public getTopColor()I
    .locals 2

    const/4 v0, 0x0

    .line 179
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->getTopColor()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 183
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public getWidth()F
    .locals 2

    const/4 v0, 0x0

    .line 144
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->getWidth()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 148
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public getZIndex()F
    .locals 2

    const/4 v0, 0x0

    .line 253
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->getZIndex()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 257
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 356
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 360
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public is3DModel()Z
    .locals 2

    const/4 v0, 0x0

    .line 324
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->is3DModel()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 329
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public isVisible()Z
    .locals 2

    const/4 v0, 0x0

    .line 288
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->isVisible()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    .line 292
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public remove()V
    .locals 2

    .line 51
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 53
    iget-object v1, p0, Lcom/amap/api/maps/model/NavigateArrow;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 58
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public set3DModel(Z)V
    .locals 1

    .line 305
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v0, :cond_0

    .line 306
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->set3DModel(Z)Lcom/amap/api/maps/model/NavigateArrowOptions;

    .line 307
    invoke-direct {p0}, Lcom/amap/api/maps/model/NavigateArrow;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 311
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setPoints(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    .line 88
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->setPoints(Ljava/util/List;)V

    .line 90
    invoke-direct {p0}, Lcom/amap/api/maps/model/NavigateArrow;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 94
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setSideColor(I)V
    .locals 1

    .line 197
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->sideColor(I)Lcom/amap/api/maps/model/NavigateArrowOptions;

    .line 199
    invoke-direct {p0}, Lcom/amap/api/maps/model/NavigateArrow;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 203
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setTopColor(I)V
    .locals 1

    .line 161
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->topColor(I)Lcom/amap/api/maps/model/NavigateArrowOptions;

    .line 163
    invoke-direct {p0}, Lcom/amap/api/maps/model/NavigateArrow;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 166
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setVisible(Z)V
    .locals 1

    .line 270
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->visible(Z)Lcom/amap/api/maps/model/NavigateArrowOptions;

    .line 272
    invoke-direct {p0}, Lcom/amap/api/maps/model/NavigateArrow;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 276
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setWidth(F)V
    .locals 1

    .line 125
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->width(F)Lcom/amap/api/maps/model/NavigateArrowOptions;

    .line 127
    invoke-direct {p0}, Lcom/amap/api/maps/model/NavigateArrow;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 131
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setZIndex(F)V
    .locals 1

    .line 234
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    if-eqz v0, :cond_0

    .line 235
    iget-object v0, p0, Lcom/amap/api/maps/model/NavigateArrow;->options:Lcom/amap/api/maps/model/NavigateArrowOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->zIndex(F)Lcom/amap/api/maps/model/NavigateArrowOptions;

    .line 236
    invoke-direct {p0}, Lcom/amap/api/maps/model/NavigateArrow;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 240
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
