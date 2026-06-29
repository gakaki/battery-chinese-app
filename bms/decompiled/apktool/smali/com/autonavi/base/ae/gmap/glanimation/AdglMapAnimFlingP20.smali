.class public Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;
.super Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimation;
.source "AdglMapAnimFlingP20.java"


# instance fields
.field private hasCheckParams:Z

.field private moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

.field private needMove:Z

.field private velocityScreenX:F

.field private velocityScreenY:F


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 13
    invoke-direct {p0}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimation;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    .line 15
    invoke-virtual {p0}, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->reset()V

    .line 16
    iput p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->duration:I

    return-void
.end method


# virtual methods
.method public commitAnimation(Ljava/lang/Object;)V
    .locals 17

    move-object/from16 v0, p0

    .line 49
    move-object/from16 v1, p1

    check-cast v1, Lcom/autonavi/base/ae/gmap/GLMapState;

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->hasCheckParams:Z

    const/4 v3, 0x1

    .line 55
    iput-boolean v3, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->isOver:Z

    iget v4, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->velocityScreenX:F

    .line 57
    iget v5, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->duration:I

    int-to-float v5, v5

    mul-float v4, v4, v5

    const/high16 v5, 0x44fa0000    # 2000.0f

    div-float/2addr v4, v5

    iget v6, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->velocityScreenY:F

    .line 58
    iget v7, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->duration:I

    int-to-float v7, v7

    mul-float v6, v6, v7

    div-float/2addr v6, v5

    .line 60
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/4 v7, 0x0

    cmpl-float v5, v5, v7

    if-eqz v5, :cond_1

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v7

    if-eqz v5, :cond_1

    .line 61
    iput-boolean v2, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->isOver:Z

    .line 62
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v2

    .line 63
    invoke-virtual {v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapGeoCenter(Lcom/autonavi/amap/mapcore/IPoint;)V

    iget-object v5, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    .line 64
    iget v7, v2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v7, v7

    iget v9, v2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v9, v9

    invoke-virtual {v5, v7, v8, v9, v10}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;->setFromValue(DD)V

    .line 66
    invoke-virtual {v1, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapLenWithWin(I)F

    move-result v5

    .line 69
    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapAngle()F

    move-result v1

    float-to-double v7, v1

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    const-wide v9, 0x4066800000000000L    # 180.0

    div-double/2addr v7, v9

    .line 72
    iget v1, v2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v9, v1

    float-to-double v11, v5

    float-to-double v4, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v13, v13, v4

    move-wide v15, v4

    float-to-double v3, v6

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v3

    sub-double/2addr v13, v5

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v13, v13, v11

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v9, v13

    .line 73
    iget v1, v2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v5, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v13, v13, v15

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v7

    add-double/2addr v13, v3

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v11, v11, v13

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v5, v11

    iget-object v1, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    .line 75
    invoke-virtual {v1, v9, v10, v5, v6}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;->setToValue(DD)V

    iget-object v1, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    .line 76
    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;->needToCaculate()Z

    move-result v1

    iput-boolean v1, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->needMove:Z

    .line 77
    invoke-virtual {v2}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->hasCheckParams:Z

    .line 85
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->startTime:J

    return-void
.end method

.method public doAnimation(Ljava/lang/Object;)V
    .locals 5

    .line 91
    move-object v0, p1

    check-cast v0, Lcom/autonavi/base/ae/gmap/GLMapState;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->hasCheckParams:Z

    if-nez v1, :cond_1

    .line 96
    invoke-virtual {p0, p1}, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->commitAnimation(Ljava/lang/Object;)V

    .line 99
    :cond_1
    iget-boolean p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->isOver:Z

    if-eqz p1, :cond_2

    return-void

    .line 104
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 105
    iget-wide v3, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->startTime:J

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->offsetTime:J

    .line 107
    iget-wide v1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->offsetTime:J

    long-to-float p1, v1

    iget v1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->duration:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p1, v1

    if-lez v2, :cond_3

    const/4 p1, 0x1

    .line 110
    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->isOver:Z

    const/high16 p1, 0x3f800000    # 1.0f

    :cond_3
    const/4 v2, 0x0

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_4

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_4

    iget-boolean v1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->needMove:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    .line 116
    invoke-virtual {v1, p1}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;->setNormalizedTime(F)V

    iget-object p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    .line 117
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;->getCurXValue()D

    move-result-wide v1

    iget-object p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    .line 118
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;->getCurYValue()D

    move-result-wide v3

    .line 119
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapGeoCenter(DD)V

    :cond_4
    return-void
.end method

.method public reset()V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    if-eqz v0, :cond_0

    .line 22
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;->reset()V

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->velocityScreenX:F

    iput v0, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->velocityScreenY:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->needMove:Z

    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->hasCheckParams:Z

    return-void
.end method

.method public setPositionAndVelocity(FF)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    iput p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->velocityScreenX:F

    iput p2, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->velocityScreenY:F

    .line 39
    new-instance p1, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    invoke-direct {p1}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;-><init>()V

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->moveParam:Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;

    const/4 p2, 0x2

    const v0, 0x3f99999a    # 1.2f

    .line 40
    invoke-virtual {p1, p2, v0}, Lcom/autonavi/base/ae/gmap/glanimation/AbstractAdglAnimationParam2V;->setInterpolatorType(IF)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->needMove:Z

    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimFlingP20;->hasCheckParams:Z

    return-void
.end method
