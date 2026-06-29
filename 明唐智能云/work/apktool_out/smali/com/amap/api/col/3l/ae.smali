.class public final Lcom/amap/api/col/3l/ae;
.super Ljava/lang/Object;
.source "SensorEventHelper.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field private a:Landroid/hardware/SensorManager;

.field private b:Landroid/hardware/Sensor;

.field private c:Landroid/hardware/Sensor;

.field private d:Landroid/hardware/Sensor;

.field private e:Landroid/content/Context;

.field private f:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private g:Lcom/amap/api/maps/model/Marker;

.field private h:F

.field private i:[F

.field private j:[F

.field private k:[F

.field private l:[F

.field private m:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 3

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 37
    iput-object v1, p0, Lcom/amap/api/col/3l/ae;->i:[F

    new-array v1, v0, [F

    .line 38
    iput-object v1, p0, Lcom/amap/api/col/3l/ae;->j:[F

    new-array v1, v0, [F

    .line 39
    iput-object v1, p0, Lcom/amap/api/col/3l/ae;->k:[F

    const/16 v1, 0x9

    new-array v1, v1, [F

    .line 40
    iput-object v1, p0, Lcom/amap/api/col/3l/ae;->l:[F

    const/4 v1, 0x1

    .line 45
    iput-boolean v1, p0, Lcom/amap/api/col/3l/ae;->m:Z

    .line 48
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3l/ae;->e:Landroid/content/Context;

    .line 49
    iput-object p2, p0, Lcom/amap/api/col/3l/ae;->f:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    :try_start_0
    const-string p2, "sensor"

    .line 52
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    if-eqz p1, :cond_0

    .line 53
    invoke-direct {p0}, Lcom/amap/api/col/3l/ae;->c()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 54
    iget-object p1, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/ae;->b:Landroid/hardware/Sensor;

    return-void

    .line 56
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    invoke-virtual {p1, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/ae;->c:Landroid/hardware/Sensor;

    .line 57
    iget-object p1, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/ae;->d:Landroid/hardware/Sensor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 60
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private a(F)F
    .locals 0

    .line 154
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/ae;->b(F)F

    move-result p1

    return p1
.end method

.method private a([F[F)F
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->l:[F

    const/4 v1, 0x0

    invoke-static {v0, v1, p1, p2}, Landroid/hardware/SensorManager;->getRotationMatrix([F[F[F[F)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 165
    iget-object p1, p0, Lcom/amap/api/col/3l/ae;->l:[F

    iget-object p2, p0, Lcom/amap/api/col/3l/ae;->k:[F

    invoke-static {p1, p2}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    .line 167
    iget-object p1, p0, Lcom/amap/api/col/3l/ae;->k:[F

    const/4 p2, 0x0

    aget v0, p1, p2

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, p1, p2

    .line 169
    iget-object p1, p0, Lcom/amap/api/col/3l/ae;->k:[F

    aget p1, p1, p2

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static a(Landroid/content/Context;)I
    .locals 1

    if-eqz p0, :cond_3

    const-string v0, "window"

    .line 215
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-eqz p0, :cond_3

    .line 220
    :try_start_0
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 222
    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p0, -0x5a

    return p0

    :cond_1
    const/16 p0, 0xb4

    return p0

    :cond_2
    const/16 p0, 0x5a

    return p0

    :catchall_0
    :cond_3
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private b(F)F
    .locals 2

    .line 176
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/ae;->a(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p1, v0

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    const/high16 v1, 0x43340000    # 180.0f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_0

    sub-float/2addr p1, v0

    goto :goto_0

    :cond_0
    const/high16 v1, -0x3ccc0000    # -180.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_1

    add-float/2addr p1, v0

    .line 184
    :cond_1
    :goto_0
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x0

    :cond_2
    return p1
.end method

.method private c(F)V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->g:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 190
    :try_start_0
    iget-boolean v1, p0, Lcom/amap/api/col/3l/ae;->m:Z

    if-eqz v1, :cond_0

    .line 191
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->f:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 192
    invoke-static {p1}, Lcom/amap/api/col/3l/al;->d(F)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object v1

    .line 191
    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

    .line 193
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->g:Lcom/amap/api/maps/model/Marker;

    neg-float p1, p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setRotateAngle(F)V

    return-void

    :cond_0
    const/high16 v1, 0x43b40000    # 360.0f

    sub-float/2addr v1, p1

    .line 196
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Marker;->setRotateAngle(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 199
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    return-void
.end method

.method private c()Z
    .locals 4

    .line 66
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, -0x1

    .line 70
    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object v0

    .line 71
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/Sensor;

    .line 72
    invoke-virtual {v2}, Landroid/hardware/Sensor;->getType()I

    move-result v3

    .line 73
    invoke-virtual {v2}, Landroid/hardware/Sensor;->getStringType()Ljava/lang/String;

    const/4 v2, 0x3

    if-ne v3, v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 82
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3l/ae;->b:Landroid/hardware/Sensor;

    if-eqz v2, :cond_0

    .line 83
    invoke-virtual {v0, p0, v2, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/amap/api/col/3l/ae;->c:Landroid/hardware/Sensor;

    if-eqz v2, :cond_1

    iget-object v3, p0, Lcom/amap/api/col/3l/ae;->d:Landroid/hardware/Sensor;

    if-eqz v3, :cond_1

    .line 87
    invoke-virtual {v0, p0, v2, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 88
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    iget-object v2, p0, Lcom/amap/api/col/3l/ae;->d:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v2, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_1
    return-void
.end method

.method public final a(Lcom/amap/api/maps/model/Marker;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/amap/api/col/3l/ae;->g:Lcom/amap/api/maps/model/Marker;

    return-void
.end method

.method public final a(Z)V
    .locals 0

    .line 107
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ae;->m:Z

    return-void
.end method

.method public final b()V
    .locals 3

    .line 93
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3l/ae;->b:Landroid/hardware/Sensor;

    if-eqz v1, :cond_0

    .line 94
    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3l/ae;->c:Landroid/hardware/Sensor;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/amap/api/col/3l/ae;->d:Landroid/hardware/Sensor;

    if-eqz v2, :cond_1

    .line 97
    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 98
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->a:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/amap/api/col/3l/ae;->d:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    :cond_1
    return-void
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 3

    .line 120
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->f:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->f:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getAnimateionsCount()I

    move-result v0

    if-lez v0, :cond_0

    return-void

    .line 124
    :cond_0
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x3

    const/high16 v2, 0x40400000    # 3.0f

    if-ne v0, v1, :cond_2

    .line 126
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x0

    aget p1, p1, v0

    .line 127
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/ae;->a(F)F

    move-result v0

    .line 128
    iget v1, p0, Lcom/amap/api/col/3l/ae;->h:F

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v2

    if-gez p1, :cond_1

    return-void

    .line 131
    :cond_1
    iput v0, p0, Lcom/amap/api/col/3l/ae;->h:F

    .line 132
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/ae;->c(F)V

    return-void

    :cond_2
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 135
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iput-object p1, p0, Lcom/amap/api/col/3l/ae;->i:[F

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    .line 137
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iput-object p1, p0, Lcom/amap/api/col/3l/ae;->j:[F

    .line 140
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/ae;->i:[F

    iget-object v0, p0, Lcom/amap/api/col/3l/ae;->j:[F

    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3l/ae;->a([F[F)F

    move-result p1

    .line 141
    iget v0, p0, Lcom/amap/api/col/3l/ae;->h:F

    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_5

    return-void

    .line 144
    :cond_5
    iput p1, p0, Lcom/amap/api/col/3l/ae;->h:F

    .line 145
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/ae;->c(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 147
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
