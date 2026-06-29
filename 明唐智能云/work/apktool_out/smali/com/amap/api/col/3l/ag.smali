.class final Lcom/amap/api/col/3l/ag;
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

    .line 15
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ag;->c:Z

    .line 16
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ag;->d:Z

    .line 17
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ag;->e:Z

    const/4 v1, 0x0

    .line 18
    iput-boolean v1, p0, Lcom/amap/api/col/3l/ag;->f:Z

    .line 19
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ag;->g:Z

    .line 20
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ag;->h:Z

    .line 21
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ag;->i:Z

    .line 22
    iput-boolean v1, p0, Lcom/amap/api/col/3l/ag;->j:Z

    .line 23
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ag;->k:Z

    .line 24
    iput v1, p0, Lcom/amap/api/col/3l/ag;->l:I

    .line 25
    iput v0, p0, Lcom/amap/api/col/3l/ag;->m:I

    .line 26
    iput-boolean v0, p0, Lcom/amap/api/col/3l/ag;->n:Z

    .line 36
    iput-boolean v1, p0, Lcom/amap/api/col/3l/ag;->o:Z

    .line 37
    iput-boolean v1, p0, Lcom/amap/api/col/3l/ag;->p:Z

    .line 39
    new-instance v0, Lcom/amap/api/col/3l/ag$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3l/ag$1;-><init>(Lcom/amap/api/col/3l/ag;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/ag;->a:Landroid/os/Handler;

    .line 89
    iput-object p1, p0, Lcom/amap/api/col/3l/ag;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/amap/api/col/3l/ag;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3l/ag;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3l/ag;->h:Z

    return p0
.end method

.method static synthetic c(Lcom/amap/api/col/3l/ag;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3l/ag;->j:Z

    return p0
.end method

.method static synthetic d(Lcom/amap/api/col/3l/ag;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3l/ag;->i:Z

    return p0
.end method

.method static synthetic e(Lcom/amap/api/col/3l/ag;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3l/ag;->f:Z

    return p0
.end method

.method static synthetic f(Lcom/amap/api/col/3l/ag;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3l/ag;->n:Z

    return p0
.end method

.method static synthetic g(Lcom/amap/api/col/3l/ag;)Z
    .locals 0

    .line 12
    iget-boolean p0, p0, Lcom/amap/api/col/3l/ag;->k:Z

    return p0
.end method


# virtual methods
.method public final getLogoMarginRate(I)F
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/amap/api/col/3l/ag;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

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

    .line 216
    iget v0, p0, Lcom/amap/api/col/3l/ag;->l:I

    return v0
.end method

.method public final getZoomPosition()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 221
    iget v0, p0, Lcom/amap/api/col/3l/ag;->m:I

    return v0
.end method

.method public final isCompassEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 186
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->i:Z

    return v0
.end method

.method public final isGestureScaleByMapCenter()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 261
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->p:Z

    return v0
.end method

.method public final isIndoorSwitchEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 94
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->n:Z

    return v0
.end method

.method public final isLogoEnable()Z
    .locals 1

    .line 277
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->k:Z

    return v0
.end method

.method public final isMyLocationButtonEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 191
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->f:Z

    return v0
.end method

.method public final isRotateGesturesEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 211
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->c:Z

    return v0
.end method

.method public final isScaleControlsEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 176
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->j:Z

    return v0
.end method

.method public final isScrollGesturesEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 196
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->d:Z

    return v0
.end method

.method public final isTiltGesturesEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 206
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->e:Z

    return v0
.end method

.method public final isZoomControlsEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 181
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->h:Z

    return v0
.end method

.method public final isZoomGesturesEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 201
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->g:Z

    return v0
.end method

.method public final isZoomInByScreenCenter()Z
    .locals 1

    .line 231
    iget-boolean v0, p0, Lcom/amap/api/col/3l/ag;->o:Z

    return v0
.end method

.method public final requestRefreshLogo()V
    .locals 2

    .line 272
    iget-object v0, p0, Lcom/amap/api/col/3l/ag;->a:Landroid/os/Handler;

    const/4 v1, 0x6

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
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/ag;->setRotateGesturesEnabled(Z)V

    .line 157
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/ag;->setTiltGesturesEnabled(Z)V

    .line 158
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/ag;->setZoomGesturesEnabled(Z)V

    .line 159
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/ag;->setScrollGesturesEnabled(Z)V

    return-void
.end method

.method public final setCompassEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->i:Z

    .line 120
    iget-object p1, p0, Lcom/amap/api/col/3l/ag;->a:Landroid/os/Handler;

    const/4 v0, 0x2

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

    .line 256
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->p:Z

    return-void
.end method

.method public final setIndoorSwitchEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 99
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->n:Z

    .line 100
    iget-object p1, p0, Lcom/amap/api/col/3l/ag;->a:Landroid/os/Handler;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setLogoBottomMargin(I)V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/amap/api/col/3l/ag;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setLogoBottomMargin(I)V

    return-void
.end method

.method public final setLogoEnable(Z)V
    .locals 1

    .line 266
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->k:Z

    .line 267
    iget-object p1, p0, Lcom/amap/api/col/3l/ag;->a:Landroid/os/Handler;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final setLogoLeftMargin(I)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/amap/api/col/3l/ag;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setLogoLeftMargin(I)V

    return-void
.end method

.method public final setLogoMarginRate(IF)V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/amap/api/col/3l/ag;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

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

    .line 164
    iput p1, p0, Lcom/amap/api/col/3l/ag;->l:I

    .line 165
    iget-object v0, p0, Lcom/amap/api/col/3l/ag;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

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

    .line 127
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->f:Z

    .line 128
    iget-object p1, p0, Lcom/amap/api/col/3l/ag;->a:Landroid/os/Handler;

    const/4 v0, 0x3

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

    .line 151
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->c:Z

    return-void
.end method

.method public final setScaleControlsEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 105
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->j:Z

    .line 106
    iget-object p1, p0, Lcom/amap/api/col/3l/ag;->a:Landroid/os/Handler;

    const/4 v0, 0x1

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

    .line 135
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->d:Z

    return-void
.end method

.method public final setTiltGesturesEnabled(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 145
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->e:Z

    return-void
.end method

.method public final setZoomControlsEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 112
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->h:Z

    .line 113
    iget-object p1, p0, Lcom/amap/api/col/3l/ag;->a:Landroid/os/Handler;

    const/4 v0, 0x0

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

    .line 140
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->g:Z

    return-void
.end method

.method public final setZoomInByScreenCenter(Z)V
    .locals 0

    .line 226
    iput-boolean p1, p0, Lcom/amap/api/col/3l/ag;->o:Z

    return-void
.end method

.method public final setZoomPosition(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 170
    iput p1, p0, Lcom/amap/api/col/3l/ag;->m:I

    .line 171
    iget-object v0, p0, Lcom/amap/api/col/3l/ag;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setZoomPosition(I)V

    return-void
.end method
