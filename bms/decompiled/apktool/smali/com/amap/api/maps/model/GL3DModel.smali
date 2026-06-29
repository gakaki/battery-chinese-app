.class public Lcom/amap/api/maps/model/GL3DModel;
.super Lcom/amap/api/maps/model/BasePointOverlay;
.source "GL3DModel.java"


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

.field private object:Ljava/lang/Object;

.field private options:Lcom/amap/api/maps/model/GL3DModelOptions;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/GL3DModelOptions;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BasePointOverlay;-><init>(Ljava/lang/String;)V

    .line 26
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/maps/model/GL3DModel;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    return-void
.end method

.method private a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 371
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 372
    iget-object v1, p0, Lcom/amap/api/maps/model/GL3DModel;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 373
    iget-object v1, p0, Lcom/amap/api/maps/model/GL3DModel;->overlayName:Ljava/lang/String;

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

.method private a()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 357
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 358
    iget-object v1, p0, Lcom/amap/api/maps/model/GL3DModel;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    if-eqz v0, :cond_0

    .line 360
    iget-object v1, p0, Lcom/amap/api/maps/model/GL3DModel;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 271
    invoke-virtual {p0}, Lcom/amap/api/maps/model/GL3DModel;->remove()V

    return-void
.end method

.method public getAltitude()D
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 84
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GL3DModelOptions;->getAltitude()D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    move-exception v0

    .line 86
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getAngle()F
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 99
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GL3DModelOptions;->getAngle()F

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 102
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 128
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->overlayName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 131
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public getObject()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->object:Ljava/lang/Object;

    return-object v0
.end method

.method public getPosition()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 116
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GL3DModelOptions;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 119
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRotateAngle()F
    .locals 1

    .line 257
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/maps/model/GL3DModel;->getAngle()F

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 259
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public getSnippet()Ljava/lang/String;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    if-eqz v0, :cond_0

    .line 305
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GL3DModelOptions;->getSnippet()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 308
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    if-eqz v0, :cond_0

    .line 293
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GL3DModelOptions;->getTitle()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 296
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getZIndex()I
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 352
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GL3DModelOptions;->getZIndex()I

    move-result v0

    return v0
.end method

.method public isInfoWindowEnable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isVisible()Z
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 206
    invoke-virtual {v0}, Lcom/amap/api/maps/model/GL3DModelOptions;->isVisible()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 209
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public remove()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 192
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 194
    iget-object v1, p0, Lcom/amap/api/maps/model/GL3DModel;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 198
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setAltitude(D)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 70
    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/GL3DModelOptions;->setAltitude(D)Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 71
    invoke-direct {p0}, Lcom/amap/api/maps/model/GL3DModel;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 73
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setAngle(F)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 55
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GL3DModelOptions;->angle(F)Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 56
    invoke-direct {p0}, Lcom/amap/api/maps/model/GL3DModel;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 59
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 3

    :try_start_0
    const-string v0, "setAnimation"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 145
    invoke-direct {p0, v0, v1}, Lcom/amap/api/maps/model/GL3DModel;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 148
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public setGeoPoint(Lcom/autonavi/amap/mapcore/IPoint;)V
    .locals 0

    return-void
.end method

.method public setModelFixedLength(I)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 176
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GL3DModelOptions;->setModelFixedLength(I)Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 177
    invoke-direct {p0}, Lcom/amap/api/maps/model/GL3DModel;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 181
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setObject(Ljava/lang/Object;)V
    .locals 0

    :try_start_0
    iput-object p1, p0, Lcom/amap/api/maps/model/GL3DModel;->object:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 234
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setPosition(Lcom/amap/api/maps/model/LatLng;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 39
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GL3DModelOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 40
    invoke-direct {p0}, Lcom/amap/api/maps/model/GL3DModel;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 43
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setRotateAngle(F)V
    .locals 0

    .line 248
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/amap/api/maps/model/GL3DModel;->setAngle(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 250
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setSnippet(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    if-eqz v0, :cond_0

    .line 317
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GL3DModelOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 318
    invoke-direct {p0}, Lcom/amap/api/maps/model/GL3DModel;->a()V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GL3DModelOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 285
    invoke-direct {p0}, Lcom/amap/api/maps/model/GL3DModel;->a()V

    :cond_0
    return-void
.end method

.method public setVisible(Z)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 218
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GL3DModelOptions;->setVisible(Z)Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 219
    invoke-direct {p0}, Lcom/amap/api/maps/model/GL3DModel;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 223
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setZIndex(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->options:Lcom/amap/api/maps/model/GL3DModelOptions;

    if-eqz v0, :cond_0

    .line 343
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GL3DModelOptions;->setzIndex(I)Lcom/amap/api/maps/model/GL3DModelOptions;

    .line 344
    invoke-direct {p0}, Lcom/amap/api/maps/model/GL3DModel;->a()V

    :cond_0
    return-void
.end method

.method public setZoomLimit(F)V
    .locals 0

    return-void
.end method

.method public showInfoWindow()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/GL3DModel;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 326
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 327
    iget-object v1, p0, Lcom/amap/api/maps/model/GL3DModel;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 328
    iget-object v1, p0, Lcom/amap/api/maps/model/GL3DModel;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->showInfoWindow(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 332
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public startAnimation()Z
    .locals 2

    const-string v0, "startAnimation"

    const/4 v1, 0x0

    .line 160
    invoke-direct {p0, v0, v1}, Lcom/amap/api/maps/model/GL3DModel;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 161
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    .line 162
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
