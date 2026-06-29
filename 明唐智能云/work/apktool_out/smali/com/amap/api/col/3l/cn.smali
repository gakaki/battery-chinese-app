.class public final Lcom/amap/api/col/3l/cn;
.super Ljava/lang/Object;
.source "NativePopupOverlay.java"

# interfaces
.implements Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;
.implements Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;


# instance fields
.field a:Lcom/amap/api/col/3l/av;

.field private final b:Landroid/content/Context;

.field private final c:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

.field private final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Landroid/content/Context;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "PopupOverlay"

    .line 28
    iput-object v0, p0, Lcom/amap/api/col/3l/cn;->d:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/amap/api/col/3l/cn;->b:Landroid/content/Context;

    .line 39
    iput-object p1, p0, Lcom/amap/api/col/3l/cn;->c:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    return-void
.end method


# virtual methods
.method public final declared-synchronized hideInfoWindow()V
    .locals 4

    monitor-enter p0

    .line 126
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cn;->c:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/amap/api/col/3l/cn;->c:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "PopupOverlay"

    const-string v2, "hideInfoWindow"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final isInfoWindowShown()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final onInfoWindowTap(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 115
    iget-object v0, p0, Lcom/amap/api/col/3l/cn;->c:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 116
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v3, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    aput-object p1, v2, v3

    const-string p1, "PopupOverlay"

    const-string v3, "onInfoWindowTap"

    invoke-interface {v0, p1, v3, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 117
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 118
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    return v1
.end method

.method public final redrawInfoWindow()V
    .locals 4

    .line 108
    iget-object v0, p0, Lcom/amap/api/col/3l/cn;->c:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const-string v2, "PopupOverlay"

    const-string v3, "redrawInfoWindow"

    .line 109
    invoke-interface {v0, v2, v3, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final setInfoWindowAdapterManager(Lcom/amap/api/col/3l/av;)V
    .locals 0

    .line 145
    monitor-enter p0

    .line 146
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/3l/cn;->a:Lcom/amap/api/col/3l/av;

    .line 147
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final setInfoWindowAnimation(Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V
    .locals 0

    return-void
.end method

.method public final setInfoWindowAppearAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public final setInfoWindowBackColor(I)V
    .locals 0

    return-void
.end method

.method public final setInfoWindowBackEnable(Z)V
    .locals 0

    return-void
.end method

.method public final setInfoWindowBackScale(FF)V
    .locals 0

    return-void
.end method

.method public final setInfoWindowDisappearAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public final setInfoWindowMovingAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public final declared-synchronized showInfoWindow(Lcom/amap/api/maps/model/BasePointOverlay;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 84
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cn;->c:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 85
    iget-object v0, p0, Lcom/amap/api/col/3l/cn;->c:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "showInfoWindow"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    invoke-interface {v0, v1, v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized showInfoWindow(Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 91
    monitor-exit p0

    return-void
.end method

.method public final startAnimation()V
    .locals 0

    return-void
.end method
