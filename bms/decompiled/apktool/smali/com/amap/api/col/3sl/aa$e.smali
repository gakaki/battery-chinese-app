.class final Lcom/amap/api/col/3sl/aa$e;
.super Lcom/amap/api/col/3sl/au$b;
.source "GlMapGestureDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/aa;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "e"
.end annotation


# instance fields
.field a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

.field final synthetic b:Lcom/amap/api/col/3sl/aa;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3sl/aa;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/aa$e;->b:Lcom/amap/api/col/3sl/aa;

    .line 971
    invoke-direct {p0}, Lcom/amap/api/col/3sl/au$b;-><init>()V

    .line 972
    new-instance p1, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-direct {p1}, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/aa$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/3sl/aa;B)V
    .locals 0

    .line 971
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/aa$e;-><init>(Lcom/amap/api/col/3sl/aa;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/au;)V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/aa$e;->b:Lcom/amap/api/col/3sl/aa;

    .line 978
    iget-object v0, v0, Lcom/amap/api/col/3sl/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isZoomGesturesEnabled()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    return-void

    .line 994
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/au;->d()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/au;->e()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 996
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/au;->b()J

    move-result-wide v0

    const-wide/16 v2, 0xc8

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/aa$e;->b:Lcom/amap/api/col/3sl/aa;

    .line 998
    invoke-static {v0}, Lcom/amap/api/col/3sl/aa;->n(Lcom/amap/api/col/3sl/aa;)Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/aa$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v1, 0x2

    .line 1000
    iput v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureState:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/aa$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    .line 1001
    iput v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureType:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/aa$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    new-array v1, v1, [F

    .line 1002
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/au;->c()Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/au;->c()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x1

    aput p1, v1, v2

    iput-object v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mLocation:[F

    iget-object p1, p0, Lcom/amap/api/col/3sl/aa$e;->b:Lcom/amap/api/col/3sl/aa;

    .line 1003
    iget-object p1, p1, Lcom/amap/api/col/3sl/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aa$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    move-result p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/aa$e;->b:Lcom/amap/api/col/3sl/aa;

    .line 1004
    iget-object v0, v0, Lcom/amap/api/col/3sl/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/4 v1, 0x4

    invoke-interface {v0, p1, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setGestureStatus(II)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/aa$e;->b:Lcom/amap/api/col/3sl/aa;

    .line 1005
    iget-object v0, v0, Lcom/amap/api/col/3sl/aa;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->zoomOut(I)V

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GLMapGestrureDetector"

    const-string v1, "onZoomOut"

    .line 982
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 984
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
