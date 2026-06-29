.class public Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;
.super Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;
.source "BaseRouteOverlay.java"

# interfaces
.implements Lcom/autonavi/base/ae/gmap/gloverlay/IRouteOverlayInner;


# direct methods
.method public constructor <init>(ILcom/autonavi/base/amap/api/mapcore/IAMapDelegate;I)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;-><init>(ILcom/autonavi/base/amap/api/mapcore/IAMapDelegate;I)V

    .line 21
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 22
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance p3, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay$1;

    invoke-direct {p3, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay$1;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;I)V

    invoke-interface {p2, p3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private static native nativeAddRouteItem(JI[Lcom/amap/api/col/3sl/es;ILcom/amap/api/col/3sl/er;[I)V
.end method

.method private static native nativeAddRouteName(J)V
.end method

.method private static native nativeRemoveRouteName(JJ)V
.end method

.method private static native nativeSetArrow3DTexture(JI)V
.end method

.method private static native nativeSetArrowFlow(JZ)V
.end method

.method private static native nativeSetCar2DPosition(JIF)V
.end method

.method private static native nativeSetCar3DPosition(JIF)V
.end method

.method private static native nativeSetHighlightParam(J[I)V
.end method

.method private static native nativeSetHighlightType(JI)V
.end method

.method private static native nativeSetLine2DWidth(JII)V
.end method

.method private static native nativeSetLineWidthScale(JF)V
.end method

.method private static native nativeSetRouteItemParam(JLcom/amap/api/col/3sl/es;)V
.end method

.method private static native nativeSetSelectStatus(JZ)V
.end method

.method private static native nativeSetShowArrow(JZ)V
.end method

.method private static native nativeSetShowNaviRouteNameCountMap(J[I[I)V
.end method


# virtual methods
.method public addRouteItem(I[Lcom/amap/api/col/3sl/es;ILcom/amap/api/col/3sl/er;[I)V
    .locals 8

    .line 52
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 57
    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_5

    .line 58
    aget-object v1, p2, v0

    if-nez v1, :cond_1

    return-void

    .line 63
    :cond_1
    iget-object v2, v1, Lcom/amap/api/col/3sl/es;->a:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz v2, :cond_2

    .line 64
    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget v3, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mEngineID:I

    iget-object v4, v1, Lcom/amap/api/col/3sl/es;->a:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->createOverlayTexture(ILandroid/graphics/Bitmap;)I

    move-result v2

    if-ltz v2, :cond_2

    .line 66
    iput v2, v1, Lcom/amap/api/col/3sl/es;->b:I

    .line 69
    :cond_2
    iget-object v2, v1, Lcom/amap/api/col/3sl/es;->c:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz v2, :cond_3

    .line 70
    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget v3, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mEngineID:I

    iget-object v4, v1, Lcom/amap/api/col/3sl/es;->c:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->createOverlayTexture(ILandroid/graphics/Bitmap;)I

    move-result v2

    if-ltz v2, :cond_3

    .line 72
    iput v2, v1, Lcom/amap/api/col/3sl/es;->d:I

    .line 75
    :cond_3
    iget-object v2, v1, Lcom/amap/api/col/3sl/es;->e:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz v2, :cond_4

    .line 76
    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget v3, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mEngineID:I

    iget-object v4, v1, Lcom/amap/api/col/3sl/es;->e:Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->createOverlayTexture(ILandroid/graphics/Bitmap;)I

    move-result v2

    if-ltz v2, :cond_4

    .line 78
    iput v2, v1, Lcom/amap/api/col/3sl/es;->f:I

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 82
    :cond_5
    iget-wide v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-static/range {v1 .. v7}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeAddRouteItem(JI[Lcom/amap/api/col/3sl/es;ILcom/amap/api/col/3sl/er;[I)V

    return-void
.end method

.method public addRouteName()V
    .locals 5

    .line 105
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 109
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeAddRouteName(J)V

    return-void
.end method

.method public getDisplayRange()Landroid/util/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getOverlayProperty()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method releaseInstance()V
    .locals 4

    .line 33
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    .line 34
    iput-wide v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    .line 35
    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v2

    iget v3, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mEngineID:I

    invoke-virtual {v2, v3, v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->destroyOverlay(IJ)V

    .line 36
    invoke-super {p0}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;->releaseInstance()V

    return-void
.end method

.method public remove()V
    .locals 0

    return-void
.end method

.method public removeRouteName()V
    .locals 5

    .line 114
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 118
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeRemoveRouteName(JJ)V

    return-void
.end method

.method public setArrow3DTexture(Lcom/amap/api/maps/model/BitmapDescriptor;)V
    .locals 5

    .line 150
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_3

    .line 154
    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 158
    :cond_1
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mGLMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mEngineID:I

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->createOverlayTexture(ILandroid/graphics/Bitmap;)I

    move-result p1

    if-gez p1, :cond_2

    return-void

    .line 163
    :cond_2
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetArrow3DTexture(JI)V

    :cond_3
    :goto_0
    return-void
.end method

.method public setArrowFlow(Z)V
    .locals 5

    .line 231
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 235
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetArrowFlow(JZ)V

    return-void
.end method

.method public setCar2DPosition(IF)V
    .locals 5

    .line 87
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 91
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1, p2}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetCar2DPosition(JIF)V

    return-void
.end method

.method public setCar3DPosition(IF)V
    .locals 5

    .line 96
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 100
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1, p2}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetCar3DPosition(JIF)V

    return-void
.end method

.method public setDisplayRange(FF)V
    .locals 0

    return-void
.end method

.method public setHighlightParam(Lcom/amap/api/maps/model/RouteOverlay$RouteOverlayHighLightParam;)V
    .locals 5

    .line 186
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 192
    :cond_0
    iget v0, p1, Lcom/amap/api/maps/model/RouteOverlay$RouteOverlayHighLightParam;->fillColorHightLight:I

    .line 193
    iget v1, p1, Lcom/amap/api/maps/model/RouteOverlay$RouteOverlayHighLightParam;->borderColorHightLight:I

    .line 194
    iget v2, p1, Lcom/amap/api/maps/model/RouteOverlay$RouteOverlayHighLightParam;->fillColorNormal:I

    .line 195
    iget v3, p1, Lcom/amap/api/maps/model/RouteOverlay$RouteOverlayHighLightParam;->borderColorNormal:I

    .line 196
    iget p1, p1, Lcom/amap/api/maps/model/RouteOverlay$RouteOverlayHighLightParam;->arrowColorNormal:I

    filled-new-array {v0, v1, v2, v3, p1}, [I

    move-result-object p1

    .line 198
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetHighlightParam(J[I)V

    return-void
.end method

.method public setHighlightType(I)V
    .locals 5

    .line 177
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 181
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetHighlightType(JI)V

    return-void
.end method

.method public setLine2DWidth(II)V
    .locals 5

    .line 132
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 136
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1, p2}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetLine2DWidth(JII)V

    return-void
.end method

.method public setLineWidthScale(F)V
    .locals 5

    .line 123
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 127
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetLineWidthScale(JF)V

    return-void
.end method

.method public setOverlayProperty(I)V
    .locals 0

    return-void
.end method

.method public setRouteItemParam(Lcom/amap/api/col/3sl/es;)V
    .locals 5

    .line 168
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 172
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetRouteItemParam(JLcom/amap/api/col/3sl/es;)V

    return-void
.end method

.method public setSelectStatus(Z)V
    .locals 5

    .line 203
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 207
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetSelectStatus(JZ)V

    return-void
.end method

.method public setShowArrow(Z)V
    .locals 5

    .line 141
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 145
    :cond_0
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetShowArrow(JZ)V

    return-void
.end method

.method public setShowNaviRouteNameCountMap(Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 212
    iget-wide v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    .line 216
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 217
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 220
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 221
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v0, v2

    .line 222
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 226
    :cond_1
    iget-wide v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->mNativeInstance:J

    invoke-static {v2, v3, v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->nativeSetShowNaviRouteNameCountMap(J[I[I)V

    return-void
.end method
