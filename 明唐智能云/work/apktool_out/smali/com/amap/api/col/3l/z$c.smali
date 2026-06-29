.class final Lcom/amap/api/col/3l/z$c;
.super Ljava/lang/Object;
.source "GlMapGestureDetector.java"

# interfaces
.implements Lcom/amap/api/col/3l/aq$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/z;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/z;

.field private b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3l/z;)V
    .locals 0

    .line 739
    iput-object p1, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 744
    new-instance p1, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-direct {p1}, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/3l/z;B)V
    .locals 0

    .line 739
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/z$c;-><init>(Lcom/amap/api/col/3l/z;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3l/aq;)Z
    .locals 7

    .line 748
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    invoke-static {v0}, Lcom/amap/api/col/3l/z;->i(Lcom/amap/api/col/3l/z;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 752
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v0, v0, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isScrollGesturesEnabled()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    invoke-static {v0}, Lcom/amap/api/col/3l/z;->j(Lcom/amap/api/col/3l/z;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 762
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v2, 0x2

    iput v2, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureState:I

    .line 763
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v3, 0x3

    iput v3, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureType:I

    .line 764
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    new-array v2, v2, [F

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    aput v3, v2, v1

    iput-object v2, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mLocation:[F

    .line 765
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v0, v0, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget-object v2, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-interface {v0, v2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    move-result v0

    .line 767
    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->d()Landroid/graphics/PointF;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    .line 770
    iget-object v5, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    invoke-static {v5}, Lcom/amap/api/col/3l/z;->k(Lcom/amap/api/col/3l/z;)I

    move-result v5

    if-nez v5, :cond_2

    const/high16 v3, 0x40800000    # 4.0f

    .line 774
    :cond_2
    iget v5, v2, Landroid/graphics/PointF;->x:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v3

    if-gtz v5, :cond_4

    iget v5, v2, Landroid/graphics/PointF;->y:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v3, v5, v3

    if-lez v3, :cond_3

    goto :goto_0

    :cond_3
    return v4

    .line 777
    :cond_4
    :goto_0
    iget-object v3, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    invoke-static {v3}, Lcom/amap/api/col/3l/z;->k(Lcom/amap/api/col/3l/z;)I

    move-result v3

    if-nez v3, :cond_5

    .line 778
    iget-object v3, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v3, v3, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v3

    invoke-virtual {v3, v0, v4}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->clearAnimations(IZ)V

    .line 780
    :cond_5
    iget-object v3, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v3, v3, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/16 v4, 0x65

    iget v5, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v4, v5, v2, v6, p1}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->obtain(IFFFF)Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;

    move-result-object p1

    invoke-interface {v3, v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->addGestureMapMessage(ILcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;)V

    .line 781
    iget-object p1, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    invoke-static {p1}, Lcom/amap/api/col/3l/z;->l(Lcom/amap/api/col/3l/z;)I

    :cond_6
    :goto_1
    return v1

    :catchall_0
    move-exception p1

    const-string v0, "GLMapGestrureDetector"

    const-string v2, "onMove"

    .line 756
    invoke-static {p1, v0, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 758
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v1
.end method

.method public final b(Lcom/amap/api/col/3l/aq;)Z
    .locals 6

    const/4 v0, 0x1

    .line 791
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v1, v1, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isScrollGesturesEnabled()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    return v0

    .line 800
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    iput v0, v1, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureState:I

    .line 801
    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v2, 0x3

    iput v2, v1, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureType:I

    .line 802
    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    aput v4, v2, v3

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    aput v3, v2, v0

    iput-object v2, v1, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mLocation:[F

    .line 803
    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v1, v1, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget-object v2, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-interface {v1, v2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    move-result v1

    .line 804
    iget-object v2, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v2, v2, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/16 v3, 0x64

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v5, 0x0

    invoke-static {v3, v5, v5, v4, p1}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->obtain(IFFFF)Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;

    move-result-object p1

    invoke-interface {v2, v1, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->addGestureMapMessage(ILcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;)V

    return v0

    :catchall_0
    move-exception p1

    const-string v1, "GLMapGestrureDetector"

    const-string v2, "onMoveBegin"

    .line 795
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 797
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final c(Lcom/amap/api/col/3l/aq;)V
    .locals 5

    .line 811
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v0, v0, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isScrollGesturesEnabled()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    return-void

    .line 822
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v1, 0x3

    iput v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureState:I

    .line 823
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    iput v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureType:I

    .line 824
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    aput v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    aput v3, v1, v2

    iput-object v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mLocation:[F

    .line 825
    iget-object v0, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v0, v0, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->b:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    move-result v0

    .line 826
    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    invoke-static {v1}, Lcom/amap/api/col/3l/z;->k(Lcom/amap/api/col/3l/z;)I

    move-result v1

    if-lez v1, :cond_1

    .line 827
    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v1, v1, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/4 v2, 0x5

    invoke-interface {v1, v0, v2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setGestureStatus(II)V

    .line 829
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/z$c;->a:Lcom/amap/api/col/3l/z;

    iget-object v1, v1, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/16 v2, 0x66

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Lcom/amap/api/col/3l/aq;->c()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v4, 0x0

    invoke-static {v2, v4, v4, v3, p1}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->obtain(IFFFF)Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->addGestureMapMessage(ILcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;)V

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GLMapGestrureDetector"

    const-string v1, "onMoveEnd"

    .line 815
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 817
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
