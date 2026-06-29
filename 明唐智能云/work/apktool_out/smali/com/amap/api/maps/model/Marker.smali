.class public final Lcom/amap/api/maps/model/Marker;
.super Lcom/amap/api/maps/model/BasePointOverlay;
.source "Marker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/model/Marker$a;
    }
.end annotation


# instance fields
.field private geoPoint:Lcom/autonavi/amap/mapcore/IPoint;

.field private glOverlayLayerRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/maps/interfaces/IGlOverlayLayer;",
            ">;"
        }
    .end annotation
.end field

.field private isClickable:Z

.field private isInfoWindowEnable:Z

.field private isRemoved:Z

.field private isUseAnimation:Z

.field private mCurAnimation:Lcom/amap/api/maps/model/animation/Animation;

.field private mCurAnimationListener:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

.field private mCurInnerAnimationListener:Lcom/amap/api/maps/model/Marker$a;

.field private object:Ljava/lang/Object;

.field private options:Lcom/amap/api/maps/model/MarkerOptions;

.field private viewModeLatLng:Lcom/amap/api/maps/model/LatLng;

.field private viewModeLatLngDp:Lcom/autonavi/amap/mapcore/DPoint;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MarkerOptions;Ljava/lang/String;)V
    .locals 1

    .line 62
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BasePointOverlay;-><init>(Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 41
    iput-boolean p3, p0, Lcom/amap/api/maps/model/Marker;->isRemoved:Z

    .line 43
    new-instance v0, Lcom/autonavi/amap/mapcore/DPoint;

    invoke-direct {v0}, Lcom/autonavi/amap/mapcore/DPoint;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLngDp:Lcom/autonavi/amap/mapcore/DPoint;

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLng:Lcom/amap/api/maps/model/LatLng;

    .line 47
    iput-boolean p3, p0, Lcom/amap/api/maps/model/Marker;->isUseAnimation:Z

    .line 49
    iput-object v0, p0, Lcom/amap/api/maps/model/Marker;->mCurAnimation:Lcom/amap/api/maps/model/animation/Animation;

    .line 50
    iput-object v0, p0, Lcom/amap/api/maps/model/Marker;->mCurAnimationListener:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

    .line 51
    iput-object v0, p0, Lcom/amap/api/maps/model/Marker;->mCurInnerAnimationListener:Lcom/amap/api/maps/model/Marker$a;

    const/4 p3, 0x1

    .line 54
    iput-boolean p3, p0, Lcom/amap/api/maps/model/Marker;->isClickable:Z

    .line 56
    iput-boolean p3, p0, Lcom/amap/api/maps/model/Marker;->isInfoWindowEnable:Z

    .line 63
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    .line 64
    iput-object p2, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    return-void
.end method

.method private a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 1010
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 1011
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 1012
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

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

    .line 1022
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 1023
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 1024
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-interface {v0, v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->updateOption(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method public final destroy()V
    .locals 1

    .line 157
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/maps/model/Marker;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 159
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 511
    instance-of v1, p1, Lcom/amap/api/maps/model/Marker;

    if-nez v1, :cond_0

    goto :goto_0

    .line 514
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v1, :cond_2

    .line 515
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    move-object v2, p1

    check-cast v2, Lcom/amap/api/maps/model/Marker;

    iget-object v2, v2, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    check-cast p1, Lcom/amap/api/maps/model/Marker;

    iget-object p1, p1, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v0

    :catchall_0
    move-exception p1

    .line 518
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    return v0
.end method

.method public final getAlpha()F
    .locals 2

    .line 769
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_1

    .line 770
    iget-boolean v0, p0, Lcom/amap/api/maps/model/Marker;->isUseAnimation:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "getAlpha"

    .line 771
    invoke-direct {p0, v1, v0}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 773
    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->floatValue()F

    move-result v0

    return v0

    .line 776
    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getAlpha()F

    move-result v0

    return v0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public final getAltitude()F
    .locals 1

    .line 465
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 466
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getAltitude()F

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 469
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getAnchorU()F
    .locals 1

    .line 987
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 988
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getAnchorU()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getAnchorV()F
    .locals 1

    .line 1001
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 1002
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getAnchorV()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getDisplayLevel()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method

.method public final getGeoPoint()Lcom/autonavi/amap/mapcore/IPoint;
    .locals 7

    .line 630
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->geoPoint:Lcom/autonavi/amap/mapcore/IPoint;

    if-nez v0, :cond_0

    .line 631
    new-instance v0, Lcom/autonavi/amap/mapcore/IPoint;

    invoke-direct {v0}, Lcom/autonavi/amap/mapcore/IPoint;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/Marker;->geoPoint:Lcom/autonavi/amap/mapcore/IPoint;

    .line 633
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 635
    iget-wide v1, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v3, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    const/16 v5, 0x14

    iget-object v6, p0, Lcom/amap/api/maps/model/Marker;->geoPoint:Lcom/autonavi/amap/mapcore/IPoint;

    invoke-static/range {v1 .. v6}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->latLongToPixels(DDILandroid/graphics/Point;)V

    .line 637
    :cond_1
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->geoPoint:Lcom/autonavi/amap/mapcore/IPoint;

    return-object v0
.end method

.method public final getIcons()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;"
        }
    .end annotation

    .line 122
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getIcons()Ljava/util/ArrayList;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 124
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 171
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 173
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getObject()Ljava/lang/Object;
    .locals 1

    .line 554
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->object:Ljava/lang/Object;

    return-object v0
.end method

.method public final getOptions()Lcom/amap/api/maps/model/MarkerOptions;
    .locals 1

    .line 815
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getPeriod()I
    .locals 1

    .line 90
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getPeriod()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 92
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getPosition()Lcom/amap/api/maps/model/LatLng;
    .locals 6

    const/4 v0, 0x0

    .line 226
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v1, :cond_3

    .line 227
    invoke-virtual {p0}, Lcom/amap/api/maps/model/Marker;->isViewMode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 229
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getMap()Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/MarkerOptions;->getScreenX()I

    move-result v2

    iget-object v3, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v3}, Lcom/amap/api/maps/model/MarkerOptions;->getScreenY()I

    move-result v3

    iget-object v4, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLngDp:Lcom/autonavi/amap/mapcore/DPoint;

    invoke-interface {v1, v2, v3, v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 230
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLng:Lcom/amap/api/maps/model/LatLng;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLng:Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v3, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLngDp:Lcom/autonavi/amap/mapcore/DPoint;

    iget-wide v3, v3, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    cmpl-double v5, v1, v3

    if-nez v5, :cond_0

    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLng:Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v3, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLngDp:Lcom/autonavi/amap/mapcore/DPoint;

    iget-wide v3, v3, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    cmpl-double v5, v1, v3

    if-nez v5, :cond_0

    .line 233
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLng:Lcom/amap/api/maps/model/LatLng;

    return-object v0

    .line 235
    :cond_0
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLngDp:Lcom/autonavi/amap/mapcore/DPoint;

    iget-wide v2, v2, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-object v4, p0, Lcom/amap/api/maps/model/Marker;->viewModeLatLngDp:Lcom/autonavi/amap/mapcore/DPoint;

    iget-wide v4, v4, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    return-object v1

    .line 237
    :cond_1
    iget-boolean v1, p0, Lcom/amap/api/maps/model/Marker;->isUseAnimation:Z

    if-eqz v1, :cond_2

    const-string v1, "getPosition"

    .line 238
    invoke-direct {p0, v1, v0}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 240
    check-cast v1, Lcom/amap/api/maps/model/LatLng;

    return-object v1

    .line 244
    :cond_2
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/MarkerOptions;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v1

    .line 248
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    return-object v0
.end method

.method public final getRotateAngle()F
    .locals 3

    .line 581
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_1

    .line 582
    iget-boolean v0, p0, Lcom/amap/api/maps/model/Marker;->isUseAnimation:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "getRotateAngle"

    .line 583
    invoke-direct {p0, v1, v0}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 584
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getRotateAngle "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "mapcore"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_0

    .line 586
    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->floatValue()F

    move-result v0

    return v0

    .line 589
    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getRotateAngle()F

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public final getSnippet()Ljava/lang/String;
    .locals 1

    .line 312
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 313
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getSnippet()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 316
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 278
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 279
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getTitle()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 282
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getZIndex()F
    .locals 1

    .line 704
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 705
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->getZIndex()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final hashCode()I
    .locals 2

    .line 526
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_1

    .line 529
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    .line 530
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0

    .line 533
    :cond_1
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final hideInfoWindow()V
    .locals 2

    .line 414
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 415
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 416
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->hideInfoWindow(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 419
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final isClickable()Z
    .locals 2

    const-string v0, "isClickable"

    const/4 v1, 0x0

    .line 829
    invoke-direct {p0, v0, v1}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 830
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    .line 831
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 833
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/maps/model/Marker;->isClickable:Z

    return v0
.end method

.method public final isDraggable()Z
    .locals 1

    .line 385
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 386
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->isDraggable()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isFlat()Z
    .locals 1

    .line 664
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 665
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->isFlat()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isInfoWindowAutoOverturn()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final isInfoWindowEnable()Z
    .locals 1

    .line 853
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 854
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->isInfoWindowEnable()Z

    move-result v0

    return v0

    .line 856
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/maps/model/Marker;->isInfoWindowEnable:Z

    return v0
.end method

.method public final isInfoWindowShown()Z
    .locals 2

    .line 430
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 431
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "isInfoWindowShown"

    .line 432
    invoke-direct {p0, v1, v0}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 433
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    .line 434
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isPerspective()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final isRemoved()Z
    .locals 1

    .line 940
    iget-boolean v0, p0, Lcom/amap/api/maps/model/Marker;->isRemoved:Z

    return v0
.end method

.method public final isViewMode()Z
    .locals 1

    .line 1036
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 1037
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->isViewMode()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    .line 499
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 500
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions;->isVisible()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 503
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final remove()V
    .locals 2

    .line 136
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    invoke-virtual {p0}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_1

    .line 141
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z

    :cond_1
    const/4 v0, 0x1

    .line 143
    iput-boolean v0, p0, Lcom/amap/api/maps/model/Marker;->isRemoved:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 145
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setAlpha(F)V
    .locals 1

    .line 789
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 790
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->alpha(F)Lcom/amap/api/maps/model/MarkerOptions;

    .line 791
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V

    :cond_0
    return-void
.end method

.method public final setAltitude(F)V
    .locals 1

    .line 448
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 449
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->altitude(F)Lcom/amap/api/maps/model/MarkerOptions;

    .line 450
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 453
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public final setAnchor(FF)V
    .locals 1

    .line 351
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 352
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;

    .line 353
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 356
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 719
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->mCurAnimationListener:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

    if-eqz v0, :cond_0

    .line 720
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->mCurAnimationListener:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/animation/Animation;->setAnimationListener(Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    .line 722
    :cond_0
    iput-object p1, p0, Lcom/amap/api/maps/model/Marker;->mCurAnimation:Lcom/amap/api/maps/model/animation/Animation;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 723
    :goto_0
    iput-boolean v2, p0, Lcom/amap/api/maps/model/Marker;->isUseAnimation:Z

    const-string v2, "setAnimation"

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    .line 724
    invoke-direct {p0, v2, v0}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_2

    .line 726
    invoke-virtual {p1}, Lcom/amap/api/maps/model/animation/Animation;->resetUpdateFlags()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public final setAnimationListener(Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V
    .locals 2

    .line 755
    iput-object p1, p0, Lcom/amap/api/maps/model/Marker;->mCurAnimationListener:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

    .line 756
    new-instance v0, Lcom/amap/api/maps/model/Marker$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/amap/api/maps/model/Marker$a;-><init>(Lcom/amap/api/maps/model/Marker;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;B)V

    iput-object v0, p0, Lcom/amap/api/maps/model/Marker;->mCurInnerAnimationListener:Lcom/amap/api/maps/model/Marker$a;

    .line 757
    iget-object p1, p0, Lcom/amap/api/maps/model/Marker;->mCurAnimation:Lcom/amap/api/maps/model/animation/Animation;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    aput-object v0, p1, v1

    const-string v0, "setAnimationListener"

    .line 759
    invoke-direct {p0, v0, p1}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final setAutoOverturnInfoWindow(Z)V
    .locals 0

    return-void
.end method

.method public final setBelowMaskLayer(Z)V
    .locals 1

    .line 971
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 972
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->belowMaskLayer(Z)Lcom/amap/api/maps/model/MarkerOptions;

    .line 973
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V

    :cond_0
    return-void
.end method

.method public final setClickable(Z)V
    .locals 2

    .line 904
    iput-boolean p1, p0, Lcom/amap/api/maps/model/Marker;->isClickable:Z

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 905
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "setClickable"

    invoke-direct {p0, p1, v0}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final setDisplayLevel(I)V
    .locals 0

    return-void
.end method

.method public final setDraggable(Z)V
    .locals 1

    .line 369
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 370
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    .line 371
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 374
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setFixingPointEnable(Z)V
    .locals 0

    return-void
.end method

.method public final setFlat(Z)V
    .locals 1

    .line 648
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 649
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->setFlat(Z)Lcom/amap/api/maps/model/MarkerOptions;

    .line 650
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 653
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setGeoPoint(Lcom/autonavi/amap/mapcore/IPoint;)V
    .locals 7

    .line 614
    iput-object p1, p0, Lcom/amap/api/maps/model/Marker;->geoPoint:Lcom/autonavi/amap/mapcore/IPoint;

    if-eqz p1, :cond_0

    .line 617
    iget v0, p1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-long v0, v0

    iget p1, p1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-long v2, p1

    const/16 p1, 0x14

    invoke-static {v0, v1, v2, v3, p1}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(JJI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 618
    new-instance v6, Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v3, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 620
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 621
    iget-object p1, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {p1, v6}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 622
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V

    :cond_0
    return-void
.end method

.method public final setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 330
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 332
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 336
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public final setIcons(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;)V"
        }
    .end annotation

    .line 107
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->icons(Ljava/util/ArrayList;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 108
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 110
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setInfoWindowEnable(Z)V
    .locals 1

    .line 867
    iput-boolean p1, p0, Lcom/amap/api/maps/model/Marker;->isInfoWindowEnable:Z

    .line 868
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 869
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->infoWindowEnable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    .line 870
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V

    :cond_0
    return-void
.end method

.method public final setMarkerOptions(Lcom/amap/api/maps/model/MarkerOptions;)V
    .locals 0

    .line 882
    iput-object p1, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    .line 883
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V

    return-void
.end method

.method public final setObject(Ljava/lang/Object;)V
    .locals 0

    .line 544
    iput-object p1, p0, Lcom/amap/api/maps/model/Marker;->object:Ljava/lang/Object;

    return-void
.end method

.method public final setPeriod(I)V
    .locals 1

    .line 75
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->period(I)Lcom/amap/api/maps/model/MarkerOptions;

    .line 76
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 78
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setPerspective(Z)V
    .locals 0

    return-void
.end method

.method public final setPosition(Lcom/amap/api/maps/model/LatLng;)V
    .locals 1

    .line 209
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 211
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 214
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setPositionByPixels(II)V
    .locals 1

    .line 678
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 679
    invoke-virtual {v0, p1, p2}, Lcom/amap/api/maps/model/MarkerOptions;->setScreenPosition(II)V

    .line 680
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V

    :cond_0
    return-void
.end method

.method public final setPositionNotUpdate(Lcom/amap/api/maps/model/LatLng;)V
    .locals 0

    .line 950
    invoke-virtual {p0, p1}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    return-void
.end method

.method public final setRotateAngle(F)V
    .locals 1

    .line 565
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 566
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->rotateAngle(F)Lcom/amap/api/maps/model/MarkerOptions;

    .line 567
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 570
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setRotateAngleNotUpdate(F)V
    .locals 0

    return-void
.end method

.method public final setSnippet(Ljava/lang/String;)V
    .locals 1

    .line 295
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 296
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 297
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 300
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 1

    .line 261
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 262
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    .line 263
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 266
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setToTop()V
    .locals 2

    .line 601
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 602
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 603
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 606
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setVisible(Z)V
    .locals 1

    .line 482
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 483
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->visible(Z)Lcom/amap/api/maps/model/MarkerOptions;

    .line 484
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 487
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setZIndex(F)V
    .locals 1

    .line 691
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->options:Lcom/amap/api/maps/model/MarkerOptions;

    if-eqz v0, :cond_0

    .line 692
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MarkerOptions;->zIndex(F)Lcom/amap/api/maps/model/MarkerOptions;

    .line 693
    invoke-direct {p0}, Lcom/amap/api/maps/model/Marker;->a()V

    :cond_0
    return-void
.end method

.method public final showInfoWindow()V
    .locals 2

    .line 398
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker;->glOverlayLayerRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 399
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 400
    iget-object v1, p0, Lcom/amap/api/maps/model/Marker;->overlayName:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->showInfoWindow(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 403
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final startAnimation()Z
    .locals 2

    const-string v0, "startAnimation"

    const/4 v1, 0x0

    .line 739
    invoke-direct {p0, v0, v1}, Lcom/amap/api/maps/model/Marker;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 740
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    .line 741
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
