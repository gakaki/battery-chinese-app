.class public Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;
.super Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay;
.source "RouteOverlayInner.java"

# interfaces
.implements Lcom/autonavi/base/ae/gmap/gloverlay/IRouteOverlayInner;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay<",
        "Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;",
        "Ljava/lang/Object;",
        ">;",
        "Lcom/autonavi/base/ae/gmap/gloverlay/IRouteOverlayInner;"
    }
.end annotation


# instance fields
.field private maxDisplayLevel:F

.field private minDisplayLevel:F

.field private property:I


# direct methods
.method public constructor <init>(ILandroid/content/Context;Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay;-><init>(ILandroid/content/Context;Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V

    const/high16 p1, 0x40400000    # 3.0f

    iput p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->minDisplayLevel:F

    const/high16 p1, 0x41a00000    # 20.0f

    iput p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->maxDisplayLevel:F

    const/4 p1, 0x1

    iput p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->property:I

    return-void
.end method


# virtual methods
.method public addItem(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public addRouteItem(I[Lcom/amap/api/col/3sl/es;ILcom/amap/api/col/3sl/er;[I)V
    .locals 9

    .line 37
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v8, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$1;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$1;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;I[Lcom/amap/api/col/3sl/es;ILcom/amap/api/col/3sl/er;[I)V

    invoke-interface {v0, v8}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public addRouteName()V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$4;

    invoke-direct {v1, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$4;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getDisplayRange()Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 322
    new-instance v0, Landroid/util/Pair;

    iget v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->minDisplayLevel:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->maxDisplayLevel:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public getOverlayProperty()I
    .locals 1

    iget v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->property:I

    return v0
.end method

.method protected iniGLOverlay()V
    .locals 2

    .line 265
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$17;

    invoke-direct {v1, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$17;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public remove()V
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 255
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$16;

    invoke-direct {v1, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$16;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public removeRouteName()V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$5;

    invoke-direct {v1, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$5;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public resumeMarker(Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method

.method public setArrow3DTexture(Lcom/amap/api/maps/model/BitmapDescriptor;)V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 154
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$9;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$9;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Lcom/amap/api/maps/model/BitmapDescriptor;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setArrowFlow(Z)V
    .locals 2

    .line 237
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 241
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$15;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$15;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Z)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setCar2DPosition(IF)V
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$2;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;IF)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setCar3DPosition(IF)V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$3;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;IF)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setDisplayRange(FF)V
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->minDisplayLevel:F

    iput p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->maxDisplayLevel:F

    .line 311
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$19;

    invoke-direct {v1, p0, p1, p2}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$19;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;FF)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setHighlightParam(Lcom/amap/api/maps/model/RouteOverlay$RouteOverlayHighLightParam;)V
    .locals 2

    .line 195
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$12;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$12;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Lcom/amap/api/maps/model/RouteOverlay$RouteOverlayHighLightParam;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setHighlightType(I)V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 184
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$11;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$11;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;I)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setLine2DWidth(II)V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$7;

    invoke-direct {v1, p0, p1, p2}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$7;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;II)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setLineWidthScale(F)V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$6;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$6;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;F)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setOverlayProperty(I)V
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->property:I

    .line 333
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$20;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$20;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;I)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setRouteItemParam(Lcom/amap/api/col/3sl/es;)V
    .locals 2

    .line 165
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$10;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$10;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Lcom/amap/api/col/3sl/es;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setSelectStatus(Z)V
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$13;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$13;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Z)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setShowArrow(Z)V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 140
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$8;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$8;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Z)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setShowNaviRouteNameCountMap(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 223
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$14;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$14;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Ljava/util/Map;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setVisible(Z)V
    .locals 2

    .line 290
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$18;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$18;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Z)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method
