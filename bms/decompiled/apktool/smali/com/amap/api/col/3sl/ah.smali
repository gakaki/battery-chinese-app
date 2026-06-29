.class final Lcom/amap/api/col/3sl/ah;
.super Ljava/lang/Object;
.source "UiSettingsDelegateImp.java"

# interfaces
.implements Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;


# instance fields
.field final a:Landroid/os/Handler;

.field private b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private c:Z

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Z

.field private h:Z

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:I

.field private m:I

.field private n:Z

.field private o:Z

.field private p:Z


# direct methods
.method constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 2

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->c:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->d:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->e:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/ah;->f:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->g:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->h:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->i:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/ah;->j:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->k:Z

    iput v1, p0, Lcom/amap/api/col/3sl/ah;->l:I

    iput v0, p0, Lcom/amap/api/col/3sl/ah;->m:I

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->n:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/ah;->o:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/ah;->p:Z

    .line 39
    new-instance v0, Lcom/amap/api/col/3sl/ah$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/ah$1;-><init>(Lcom/amap/api/col/3sl/ah;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ah;->a:Landroid/os/Handler;

    iput-object p1, p0, Lcom/amap/api/col/3sl/ah;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/ah;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/amap/api/col/3sl/ah;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/ah;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/ah;->h:Z

    return p0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/ah;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/ah;->j:Z

    return p0
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/ah;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/ah;->i:Z

    return p0
.end method

.method static synthetic e(Lcom/amap/api/col/3sl/ah;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/ah;->f:Z

    return p0
.end method

.method static synthetic f(Lcom/amap/api/col/3sl/ah;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/ah;->n:Z

    return p0
.end method

.method static synthetic g(Lcom/amap/api/col/3sl/ah;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/ah;->k:Z

    return p0
.end method


# virtual methods
.method public final getLogoMarginRate(I)F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ah;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 246
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getLogoMarginRate(I)F

    move-result p1

    return p1
.end method

.method public final getLogoPosition()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget v0, p0, Lcom/amap/api/col/3sl/ah;->l:I

    return v0
.end method

.method public final getZoomPosition()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget v0, p0, Lcom/amap/api/col/3sl/ah;->m:I

    return v0
.end method

.method public final isCompassEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->i:Z

    return v0
.end method

.method public final isGestureScaleByMapCenter()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->p:Z

    return v0
.end method

.method public final isIndoorSwitchEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->n:Z

    return v0
.end method

.method public final isLogoEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->k:Z

    return v0
.end method

.method public final isMyLocationButtonEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->f:Z

    return v0
.end method

.method public final isRotateGesturesEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->c:Z

    return v0
.end method

.method public final isScaleControlsEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->j:Z

    return v0
.end method

.method public final isScrollGesturesEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->d:Z

    return v0
.end method

.method public final isTiltGesturesEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->e:Z

    return v0
.end method

.method public final isZoomControlsEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->h:Z

    return v0
.end method

.method public final isZoomGesturesEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->g:Z

    return v0
.end method

.method public final isZoomInByScreenCenter()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ah;->o:Z

    return v0
.end method

.method public final requestRefreshLogo()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ah;->a:Landroid/os/Handler;

    const/4 v1, 0x6

    .line 272
    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setAllGesturesEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 156
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ah;->setRotateGesturesEnabled(Z)V

    .line 157
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ah;->setTiltGesturesEnabled(Z)V

    .line 158
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ah;->setZoomGesturesEnabled(Z)V

    .line 159
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ah;->setScrollGesturesEnabled(Z)V

    return-void
.end method

.method public final setCompassEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->i:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/ah;->a:Landroid/os/Handler;

    const/4 v0, 0x2

    .line 120
    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setGestureScaleByMapCenter(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->p:Z

    return-void
.end method

.method public final setIndoorSwitchEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->n:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/ah;->a:Landroid/os/Handler;

    const/4 v0, 0x4

    .line 100
    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setLogoBottomMargin(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ah;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 236
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setLogoBottomMargin(I)V

    return-void
.end method

.method public final setLogoEnable(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->k:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/ah;->a:Landroid/os/Handler;

    const/4 v0, 0x5

    .line 267
    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setLogoLeftMargin(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ah;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 241
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setLogoLeftMargin(I)V

    return-void
.end method

.method public final setLogoMarginRate(IF)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ah;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 251
    invoke-interface {v0, p1, p2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setLogoMarginRate(IF)V

    return-void
.end method

.method public final setLogoPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput p1, p0, Lcom/amap/api/col/3sl/ah;->l:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/ah;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 165
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setLogoPosition(I)V

    return-void
.end method

.method public final setMyLocationButtonEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->f:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/ah;->a:Landroid/os/Handler;

    const/4 v0, 0x3

    .line 128
    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setRotateGesturesEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->c:Z

    return-void
.end method

.method public final setScaleControlsEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->j:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/ah;->a:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 106
    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setScrollGesturesEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->d:Z

    return-void
.end method

.method public final setTiltGesturesEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->e:Z

    return-void
.end method

.method public final setZoomControlsEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->h:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/ah;->a:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 113
    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setZoomGesturesEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->g:Z

    return-void
.end method

.method public final setZoomInByScreenCenter(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ah;->o:Z

    return-void
.end method

.method public final setZoomPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput p1, p0, Lcom/amap/api/col/3sl/ah;->m:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/ah;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 171
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setZoomPosition(I)V

    return-void
.end method
