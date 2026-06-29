.class public final Lcom/amap/api/col/3l/cl;
.super Ljava/lang/Object;
.source "MyLocationOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/cl$a;
    }
.end annotation


# instance fields
.field a:Lcom/amap/api/col/3l/cl$a;

.field b:Landroid/animation/ValueAnimator;

.field c:Landroid/animation/Animator$AnimatorListener;

.field d:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private f:Lcom/amap/api/maps/model/Marker;

.field private g:Lcom/amap/api/maps/model/Circle;

.field private h:Lcom/amap/api/maps/model/MyLocationStyle;

.field private i:Lcom/amap/api/maps/model/LatLng;

.field private j:D

.field private k:Landroid/content/Context;

.field private l:Lcom/amap/api/col/3l/ae;

.field private m:I

.field private n:Z

.field private o:Z

.field private p:Z

.field private q:Z

.field private r:Z

.field private s:Z


# direct methods
.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V
    .locals 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MyLocationStyle;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    const/4 v0, 0x4

    .line 40
    iput v0, p0, Lcom/amap/api/col/3l/cl;->m:I

    const/4 v1, 0x0

    .line 41
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->n:Z

    .line 48
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->o:Z

    .line 49
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->p:Z

    .line 54
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->q:Z

    .line 59
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->r:Z

    .line 63
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->s:Z

    const/4 v1, 0x0

    .line 518
    iput-object v1, p0, Lcom/amap/api/col/3l/cl;->a:Lcom/amap/api/col/3l/cl$a;

    .line 521
    new-instance v1, Lcom/amap/api/col/3l/cl$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/cl$1;-><init>(Lcom/amap/api/col/3l/cl;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/cl;->c:Landroid/animation/Animator$AnimatorListener;

    .line 544
    new-instance v1, Lcom/amap/api/col/3l/cl$2;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/cl$2;-><init>(Lcom/amap/api/col/3l/cl;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/cl;->d:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 66
    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/cl;->k:Landroid/content/Context;

    .line 67
    iput-object p1, p0, Lcom/amap/api/col/3l/cl;->e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 68
    new-instance v1, Lcom/amap/api/col/3l/ae;

    invoke-direct {v1, p2, p1}, Lcom/amap/api/col/3l/ae;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    const/4 p1, 0x1

    .line 70
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3l/cl;->a(IZ)V

    return-void
.end method

.method private a(I)V
    .locals 1

    const/4 v0, 0x0

    .line 104
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3l/cl;->a(IZ)V

    return-void
.end method

.method private a(IZ)V
    .locals 3

    .line 108
    iput p1, p0, Lcom/amap/api/col/3l/cl;->m:I

    const/4 v0, 0x0

    .line 109
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cl;->n:Z

    .line 110
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cl;->p:Z

    .line 111
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cl;->o:Z

    .line 112
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cl;->r:Z

    .line 113
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cl;->s:Z

    const/4 v1, 0x1

    if-eq p1, v1, :cond_5

    const/4 v2, 0x2

    if-eq p1, v2, :cond_4

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1

    const/4 v2, 0x5

    if-eq p1, v2, :cond_0

    const/4 v2, 0x7

    if-eq p1, v2, :cond_3

    goto :goto_0

    .line 150
    :cond_0
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->r:Z

    .line 151
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cl;->q:Z

    goto :goto_0

    .line 143
    :cond_1
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->o:Z

    .line 144
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->r:Z

    .line 145
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cl;->q:Z

    goto :goto_0

    .line 137
    :cond_2
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->o:Z

    .line 159
    :cond_3
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->s:Z

    goto :goto_0

    .line 131
    :cond_4
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->o:Z

    .line 132
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->q:Z

    goto :goto_0

    .line 123
    :cond_5
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->o:Z

    .line 125
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->p:Z

    .line 126
    iput-boolean v1, p0, Lcom/amap/api/col/3l/cl;->q:Z

    .line 169
    :goto_0
    iget-boolean p1, p0, Lcom/amap/api/col/3l/cl;->r:Z

    if-nez p1, :cond_8

    iget-boolean p1, p0, Lcom/amap/api/col/3l/cl;->s:Z

    if-eqz p1, :cond_6

    goto :goto_1

    .line 193
    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_7

    .line 194
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Marker;->setFlat(Z)V

    .line 196
    :cond_7
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->i()V

    .line 197
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->h()V

    .line 198
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->g()V

    goto :goto_4

    .line 170
    :cond_8
    :goto_1
    iget-boolean p1, p0, Lcom/amap/api/col/3l/cl;->s:Z

    if-eqz p1, :cond_a

    .line 171
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/ae;->a(Z)V

    if-nez p2, :cond_9

    .line 175
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/high16 p2, 0x41880000    # 17.0f

    invoke-static {p2}, Lcom/amap/api/col/3l/al;->a(F)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 177
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_9
    :goto_2
    const/high16 p1, 0x42340000    # 45.0f

    .line 180
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/cl;->b(F)V

    goto :goto_3

    .line 182
    :cond_a
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/ae;->a(Z)V

    .line 185
    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/ae;->a()V

    .line 188
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_b

    .line 189
    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/Marker;->setFlat(Z)V

    :cond_b
    :goto_4
    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/cl;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->k()V

    return-void
.end method

.method private a(Lcom/amap/api/maps/model/LatLng;)V
    .locals 7

    .line 492
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    .line 495
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    invoke-direct {v0, v1, v2, v1, v2}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 497
    :cond_0
    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->a:Lcom/amap/api/col/3l/cl$a;

    if-nez v3, :cond_1

    .line 498
    new-instance v3, Lcom/amap/api/col/3l/cl$a;

    invoke-direct {v3}, Lcom/amap/api/col/3l/cl$a;-><init>()V

    iput-object v3, p0, Lcom/amap/api/col/3l/cl;->a:Lcom/amap/api/col/3l/cl$a;

    .line 500
    :cond_1
    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->b:Landroid/animation/ValueAnimator;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-nez v3, :cond_2

    .line 501
    new-instance v3, Lcom/amap/api/col/3l/cl$a;

    invoke-direct {v3}, Lcom/amap/api/col/3l/cl$a;-><init>()V

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v0, v6, v5

    aput-object p1, v6, v4

    invoke-static {v3, v6}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/cl;->b:Landroid/animation/ValueAnimator;

    .line 502
    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->c:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {p1, v3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 503
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->b:Landroid/animation/ValueAnimator;

    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->d:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {p1, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_0

    :cond_2
    new-array v6, v6, [Ljava/lang/Object;

    aput-object v0, v6, v5

    aput-object p1, v6, v4

    .line 505
    invoke-virtual {v3, v6}, Landroid/animation/ValueAnimator;->setObjectValues([Ljava/lang/Object;)V

    .line 506
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->b:Landroid/animation/ValueAnimator;

    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->a:Lcom/amap/api/col/3l/cl$a;

    invoke-virtual {p1, v3}, Landroid/animation/ValueAnimator;->setEvaluator(Landroid/animation/TypeEvaluator;)V

    .line 508
    :goto_0
    iget-wide v3, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    cmpl-double p1, v3, v1

    if-nez p1, :cond_3

    iget-wide v3, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    cmpl-double p1, v3, v1

    if-nez p1, :cond_3

    .line 510
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->b:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    goto :goto_1

    .line 513
    :cond_3
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->b:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 515
    :goto_1
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->b:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private a(Z)V
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    .line 400
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Circle;->isVisible()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 401
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Circle;->setVisible(Z)V

    .line 404
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 405
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isVisible()Z

    move-result v0

    if-eq v0, p1, :cond_1

    .line 406
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V

    :cond_1
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/cl;)Lcom/amap/api/maps/model/Circle;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    return-object p0
.end method

.method private b(F)V
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    .line 244
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/amap/api/col/3l/al;->c(F)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 246
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/3l/cl;)Lcom/amap/api/maps/model/Marker;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    return-object p0
.end method

.method private c(F)V
    .locals 2

    .line 309
    iget-boolean v0, p0, Lcom/amap/api/col/3l/cl;->q:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    const/high16 v1, 0x43340000    # 180.0f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_1

    sub-float/2addr p1, v0

    goto :goto_0

    :cond_1
    const/high16 v1, -0x3ccc0000    # -180.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_2

    add-float/2addr p1, v0

    .line 320
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_3

    neg-float p1, p1

    .line 321
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setRotateAngle(F)V

    :cond_3
    return-void
.end method

.method private g()V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ae;->b()V

    return-void
.end method

.method private h()V
    .locals 1

    const/4 v0, 0x0

    .line 229
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/cl;->b(F)V

    return-void
.end method

.method private i()V
    .locals 0

    .line 236
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->j()V

    return-void
.end method

.method private j()V
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 255
    :try_start_0
    invoke-static {v1}, Lcom/amap/api/col/3l/al;->d(F)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 257
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private k()V
    .locals 5

    .line 329
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    if-nez v0, :cond_0

    return-void

    .line 333
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/cl;->o:Z

    if-nez v0, :cond_1

    return-void

    .line 336
    :cond_1
    iget-boolean v0, p0, Lcom/amap/api/col/3l/cl;->p:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/amap/api/col/3l/cl;->n:Z

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x1

    .line 339
    iput-boolean v0, p0, Lcom/amap/api/col/3l/cl;->n:Z

    .line 341
    :try_start_0
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    .line 342
    iget-object v1, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v3, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v1, v2, v3, v4, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 343
    iget-object v1, p0, Lcom/amap/api/col/3l/cl;->e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-static {v0}, Lcom/amap/api/col/3l/al;->a(Landroid/graphics/Point;)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->animateCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "MyLocationOverlay"

    const-string v2, "moveMapToLocation"

    .line 345
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private l()V
    .locals 2

    .line 351
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    const-string v1, "location_map_gps_locked.png"

    if-nez v0, :cond_0

    .line 352
    new-instance v0, Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MyLocationStyle;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    .line 353
    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromAsset(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MyLocationStyle;->myLocationIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MyLocationStyle;

    goto :goto_0

    .line 357
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_2

    .line 358
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromAsset(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MyLocationStyle;->myLocationIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MyLocationStyle;

    .line 360
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->n()V

    return-void
.end method

.method private m()V
    .locals 4

    .line 373
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 375
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Circle;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->removeGLOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v2, "MyLocationOverlay"

    const-string v3, "locationIconRemove"

    .line 377
    invoke-static {v0, v2, v3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 380
    :goto_0
    iput-object v1, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    .line 383
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 384
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 385
    iput-object v1, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    .line 386
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ae;->a(Lcom/amap/api/maps/model/Marker;)V

    :cond_1
    return-void
.end method

.method private n()V
    .locals 5

    .line 417
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    if-nez v0, :cond_0

    .line 418
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/amap/api/maps/model/CircleOptions;

    invoke-direct {v1}, Lcom/amap/api/maps/model/CircleOptions;-><init>()V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/CircleOptions;->zIndex(F)Lcom/amap/api/maps/model/CircleOptions;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->addCircle(Lcom/amap/api/maps/model/CircleOptions;)Lcom/amap/api/maps/model/Circle;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    .line 420
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    .line 421
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Circle;->getStrokeWidth()F

    move-result v0

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getStrokeWidth()F

    move-result v2

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_1

    .line 422
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getStrokeWidth()F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/Circle;->setStrokeWidth(F)V

    .line 424
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Circle;->getFillColor()I

    move-result v0

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getRadiusFillColor()I

    move-result v2

    if-eq v0, v2, :cond_2

    .line 425
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getRadiusFillColor()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/Circle;->setFillColor(I)V

    .line 427
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Circle;->getStrokeColor()I

    move-result v0

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getStrokeColor()I

    move-result v2

    if-eq v0, v2, :cond_3

    .line 428
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getStrokeColor()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/Circle;->setStrokeColor(I)V

    .line 430
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_4

    .line 431
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/Circle;->setCenter(Lcom/amap/api/maps/model/LatLng;)V

    .line 433
    :cond_4
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    iget-wide v2, p0, Lcom/amap/api/col/3l/cl;->j:D

    invoke-virtual {v0, v2, v3}, Lcom/amap/api/maps/model/Circle;->setRadius(D)V

    .line 435
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Circle;->setVisible(Z)V

    .line 437
    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    const/4 v2, 0x0

    if-nez v0, :cond_6

    .line 438
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->e:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v3, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v3}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    invoke-virtual {v3, v2}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    .line 440
    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_c

    .line 441
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getAnchorU()F

    move-result v0

    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v3}, Lcom/amap/api/maps/model/MyLocationStyle;->getAnchorU()F

    move-result v3

    cmpl-float v0, v0, v3

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getAnchorV()F

    move-result v0

    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v3}, Lcom/amap/api/maps/model/MyLocationStyle;->getAnchorV()F

    move-result v3

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_8

    .line 442
    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    iget-object v3, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v3}, Lcom/amap/api/maps/model/MyLocationStyle;->getAnchorU()F

    move-result v3

    iget-object v4, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/MyLocationStyle;->getAnchorV()F

    move-result v4

    invoke-virtual {v0, v3, v4}, Lcom/amap/api/maps/model/Marker;->setAnchor(FF)V

    .line 445
    :cond_8
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getIcons()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getIcons()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_0

    .line 447
    :cond_9
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getIcons()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/BitmapDescriptor;

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/BitmapDescriptor;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 448
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    goto :goto_1

    .line 446
    :cond_a
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    .line 450
    :cond_b
    :goto_1
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_c

    .line 451
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    iget-object v2, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    .line 452
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V

    .line 455
    :cond_c
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->k()V

    .line 456
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    iget-object v1, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ae;->a(Lcom/amap/api/maps/model/Marker;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "MyLocationOverlay"

    const-string v2, "myLocStyle"

    .line 458
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public final a()Lcom/amap/api/maps/model/MyLocationStyle;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    return-object v0
.end method

.method public final a(F)V
    .locals 1

    .line 464
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 465
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setRotateAngle(F)V

    :cond_0
    return-void
.end method

.method public final a(Landroid/location/Location;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyLocationStyle;->isMyLocationShowing()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/cl;->a(Z)V

    .line 271
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyLocationStyle;->isMyLocationShowing()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 275
    :cond_1
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    .line 276
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    iput-object v0, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    .line 278
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    float-to-double v0, v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/cl;->j:D

    .line 279
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    if-nez v0, :cond_2

    .line 280
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->l()V

    .line 282
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_3

    .line 285
    :try_start_0
    iget-wide v1, p0, Lcom/amap/api/col/3l/cl;->j:D

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    cmpl-double v5, v1, v3

    if-eqz v5, :cond_3

    .line 286
    iget-wide v1, p0, Lcom/amap/api/col/3l/cl;->j:D

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/maps/model/Circle;->setRadius(D)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "MyLocationOverlay"

    const-string v2, "setCentAndRadius"

    .line 289
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 294
    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/cl;->c(F)V

    .line 296
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/LatLng;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 297
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->i:Lcom/amap/api/maps/model/LatLng;

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/cl;->a(Lcom/amap/api/maps/model/LatLng;)V

    return-void

    .line 300
    :cond_4
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->k()V

    return-void
.end method

.method public final a(Lcom/amap/api/maps/model/MyLocationStyle;)V
    .locals 2

    .line 75
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    .line 77
    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->isMyLocationShowing()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/cl;->a(Z)V

    .line 78
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->isMyLocationShowing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 80
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/ae;->a(Z)V

    .line 82
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationType()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/cl;->m:I

    return-void

    .line 86
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->l()V

    .line 87
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    if-nez p1, :cond_1

    return-void

    .line 90
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/ae;->a(Lcom/amap/api/maps/model/Marker;)V

    .line 91
    iget-object p1, p0, Lcom/amap/api/col/3l/cl;->h:Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationType()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/cl;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "MyLocationOverlay"

    const-string v1, "setMyLocationStyle"

    .line 94
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final b()V
    .locals 2

    .line 210
    iget v0, p0, Lcom/amap/api/col/3l/cl;->m:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    if-eqz v0, :cond_0

    .line 212
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ae;->a()V

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 365
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->m()V

    .line 366
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    if-eqz v0, :cond_0

    .line 367
    invoke-direct {p0}, Lcom/amap/api/col/3l/cl;->g()V

    const/4 v0, 0x0

    .line 368
    iput-object v0, p0, Lcom/amap/api/col/3l/cl;->l:Lcom/amap/api/col/3l/ae;

    :cond_0
    return-void
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 470
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 471
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 477
    iget-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    if-eqz v0, :cond_0

    .line 478
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Circle;->getId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final f()V
    .locals 1

    const/4 v0, 0x0

    .line 484
    iput-object v0, p0, Lcom/amap/api/col/3l/cl;->g:Lcom/amap/api/maps/model/Circle;

    .line 485
    iput-object v0, p0, Lcom/amap/api/col/3l/cl;->f:Lcom/amap/api/maps/model/Marker;

    return-void
.end method
