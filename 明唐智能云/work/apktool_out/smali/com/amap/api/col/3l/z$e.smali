.class final Lcom/amap/api/col/3l/z$e;
.super Lcom/amap/api/col/3l/at$b;
.source "GlMapGestureDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/z;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "e"
.end annotation


# instance fields
.field a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

.field final synthetic b:Lcom/amap/api/col/3l/z;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3l/z;)V
    .locals 0

    .line 971
    iput-object p1, p0, Lcom/amap/api/col/3l/z$e;->b:Lcom/amap/api/col/3l/z;

    invoke-direct {p0}, Lcom/amap/api/col/3l/at$b;-><init>()V

    .line 972
    new-instance p1, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-direct {p1}, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/z$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/3l/z;B)V
    .locals 0

    .line 971
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/z$e;-><init>(Lcom/amap/api/col/3l/z;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3l/at;)V
    .locals 5

    .line 978
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/z$e;->b:Lcom/amap/api/col/3l/z;

    iget-object v0, v0, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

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
    invoke-virtual {p1}, Lcom/amap/api/col/3l/at;->d()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    invoke-virtual {p1}, Lcom/amap/api/col/3l/at;->e()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 996
    invoke-virtual {p1}, Lcom/amap/api/col/3l/at;->b()J

    move-result-wide v0

    const-wide/16 v2, 0xc8

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    .line 998
    iget-object v0, p0, Lcom/amap/api/col/3l/z$e;->b:Lcom/amap/api/col/3l/z;

    invoke-static {v0}, Lcom/amap/api/col/3l/z;->n(Lcom/amap/api/col/3l/z;)Z

    .line 1000
    iget-object v0, p0, Lcom/amap/api/col/3l/z$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v1, 0x2

    iput v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureState:I

    .line 1001
    iget-object v0, p0, Lcom/amap/api/col/3l/z$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    iput v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureType:I

    .line 1002
    iget-object v0, p0, Lcom/amap/api/col/3l/z$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    new-array v1, v1, [F

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/amap/api/col/3l/at;->c()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    aput v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/amap/api/col/3l/at;->c()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    aput p1, v1, v2

    iput-object v1, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mLocation:[F

    .line 1003
    iget-object p1, p0, Lcom/amap/api/col/3l/z$e;->b:Lcom/amap/api/col/3l/z;

    iget-object p1, p1, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget-object v0, p0, Lcom/amap/api/col/3l/z$e;->a:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    move-result p1

    .line 1004
    iget-object v0, p0, Lcom/amap/api/col/3l/z$e;->b:Lcom/amap/api/col/3l/z;

    iget-object v0, v0, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/4 v1, 0x4

    invoke-interface {v0, p1, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setGestureStatus(II)V

    .line 1005
    iget-object v0, p0, Lcom/amap/api/col/3l/z$e;->b:Lcom/amap/api/col/3l/z;

    iget-object v0, v0, Lcom/amap/api/col/3l/z;->a:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->zoomOut(I)V

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GLMapGestrureDetector"

    const-string v1, "onZoomOut"

    .line 982
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 984
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
