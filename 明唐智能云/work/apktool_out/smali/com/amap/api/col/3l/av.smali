.class public final Lcom/amap/api/col/3l/av;
.super Ljava/lang/Object;
.source "InfoWindowDelegate.java"


# instance fields
.field a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

.field b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

.field c:Landroid/content/Context;

.field private d:Z

.field private e:Landroid/view/View;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/graphics/drawable/Drawable;

.field private i:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

.field private j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

.field private k:Lcom/amap/api/maps/model/BaseOverlay;

.field private l:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

.field private m:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    .line 37
    iput-object v0, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    const/4 v1, 0x1

    .line 42
    iput-boolean v1, p0, Lcom/amap/api/col/3l/av;->d:Z

    .line 50
    iput-object v0, p0, Lcom/amap/api/col/3l/av;->h:Landroid/graphics/drawable/Drawable;

    .line 88
    new-instance v0, Lcom/amap/api/col/3l/av$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/av$1;-><init>(Lcom/amap/api/col/3l/av;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/av;->l:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    .line 133
    new-instance v0, Lcom/amap/api/col/3l/av$2;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/av$2;-><init>(Lcom/amap/api/col/3l/av;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/av;->m:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    .line 60
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->c:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/av;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/amap/api/col/3l/av;->h:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3l/av;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->h:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method static synthetic a(Lcom/amap/api/col/3l/av;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->e:Landroid/view/View;

    return-object p1
.end method

.method static synthetic a(Lcom/amap/api/col/3l/av;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->f:Landroid/widget/TextView;

    return-object p1
.end method

.method private static a(Landroid/view/View;Lcom/amap/api/maps/model/BasePointOverlay;)V
    .locals 2

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 284
    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 285
    invoke-static {}, Lcom/amap/api/col/3l/dl;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 286
    invoke-static {p0}, Lcom/amap/api/col/3l/dx;->b(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 287
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 289
    invoke-static {}, Lcom/amap/api/col/3l/dl;->a()Lcom/amap/api/col/3l/dl;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {v0, p1, p0, v1}, Lcom/amap/api/col/3l/dl;->a(Lcom/amap/api/maps/model/LatLng;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/av;)Landroid/view/View;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/amap/api/col/3l/av;->e:Landroid/view/View;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3l/av;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->g:Landroid/widget/TextView;

    return-object p1
.end method

.method private static b(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)Z
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    return v1

    .line 233
    :cond_1
    new-instance v2, Lcom/amap/api/maps/model/Marker;

    const/4 v3, 0x0

    new-instance v4, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v4}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    const-string v5, "check"

    invoke-direct {v2, v3, v4, v5}, Lcom/amap/api/maps/model/Marker;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MarkerOptions;Ljava/lang/String;)V

    .line 234
    invoke-interface {p0, v2}, Lcom/amap/api/maps/AMap$InfoWindowAdapter;->getInfoWindow(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2

    invoke-interface {p0, v2}, Lcom/amap/api/maps/AMap$InfoWindowAdapter;->getInfoContents(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method static synthetic c(Lcom/amap/api/col/3l/av;)Landroid/widget/TextView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/amap/api/col/3l/av;->f:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic d(Lcom/amap/api/col/3l/av;)Landroid/widget/TextView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/amap/api/col/3l/av;->g:Landroid/widget/TextView;

    return-object p0
.end method

.method private declared-synchronized d()Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;
    .locals 2

    monitor-enter p0

    .line 407
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    if-eqz v0, :cond_1

    .line 408
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    instance-of v0, v0, Lcom/amap/api/maps/AMap$ImageInfoWindowAdapter;

    if-eqz v0, :cond_0

    .line 409
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 411
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    instance-of v0, v0, Lcom/amap/api/maps/AMap$MultiPositionInfoWindowAdapter;

    if-eqz v0, :cond_1

    .line 412
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 415
    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    if-eqz v0, :cond_2

    .line 416
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;->getInfoWindowParams(Lcom/amap/api/maps/model/BasePointOverlay;)Lcom/amap/api/maps/InfoWindowParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/maps/InfoWindowParams;->getInfoWindowType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 418
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 421
    :cond_2
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->i:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public final a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;
    .locals 2

    .line 298
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    if-eqz v0, :cond_0

    .line 299
    move-object v1, p1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/AMap$InfoWindowAdapter;->getInfoWindow(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;

    move-result-object v0

    .line 300
    invoke-static {v0, p1}, Lcom/amap/api/col/3l/av;->a(Landroid/view/View;Lcom/amap/api/maps/model/BasePointOverlay;)V

    return-object v0

    .line 304
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    if-eqz v0, :cond_1

    .line 305
    invoke-interface {v0, p1}, Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;->getInfoWindowParams(Lcom/amap/api/maps/model/BasePointOverlay;)Lcom/amap/api/maps/InfoWindowParams;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 307
    invoke-virtual {v0}, Lcom/amap/api/maps/InfoWindowParams;->getInfoWindow()Landroid/view/View;

    move-result-object v0

    .line 308
    invoke-static {v0, p1}, Lcom/amap/api/col/3l/av;->a(Landroid/view/View;Lcom/amap/api/maps/model/BasePointOverlay;)V

    return-object v0

    .line 313
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->m:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    invoke-interface {v0, p1}, Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;->getInfoWindowParams(Lcom/amap/api/maps/model/BasePointOverlay;)Lcom/amap/api/maps/InfoWindowParams;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 315
    invoke-virtual {p1}, Lcom/amap/api/maps/InfoWindowParams;->getInfoWindow()Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(Landroid/view/MotionEvent;)Lcom/amap/api/maps/model/BaseOverlay;
    .locals 1

    .line 433
    invoke-direct {p0}, Lcom/amap/api/col/3l/av;->d()Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 435
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->onInfoWindowTap(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 436
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->k:Lcom/amap/api/maps/model/BaseOverlay;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final declared-synchronized a(Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;)V
    .locals 1

    monitor-enter p0

    .line 238
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    const/4 v0, 0x0

    .line 239
    iput-object v0, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    if-nez p1, :cond_0

    .line 241
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->m:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    iput-object p1, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    const/4 p1, 0x1

    .line 242
    iput-boolean p1, p0, Lcom/amap/api/col/3l/av;->d:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 244
    iput-boolean p1, p0, Lcom/amap/api/col/3l/av;->d:Z

    .line 246
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    if-eqz p1, :cond_1

    .line 247
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->hideInfoWindow()V

    .line 250
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->i:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    if-eqz p1, :cond_2

    .line 252
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->i:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->hideInfoWindow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 254
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized a(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)V
    .locals 1

    monitor-enter p0

    .line 208
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    const/4 v0, 0x0

    .line 209
    iput-object v0, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    .line 210
    invoke-static {p1}, Lcom/amap/api/col/3l/av;->b(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 211
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->l:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    iput-object p1, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    const/4 p1, 0x1

    .line 212
    iput-boolean p1, p0, Lcom/amap/api/col/3l/av;->d:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 214
    iput-boolean p1, p0, Lcom/amap/api/col/3l/av;->d:Z

    .line 216
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    if-eqz p1, :cond_1

    .line 217
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->hideInfoWindow()V

    .line 220
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->i:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    if-eqz p1, :cond_2

    .line 222
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->i:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->hideInfoWindow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a(Lcom/amap/api/maps/model/BaseOverlay;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 457
    invoke-direct {p0}, Lcom/amap/api/col/3l/av;->d()Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 459
    instance-of v1, p1, Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v1, :cond_0

    .line 460
    move-object v1, p1

    check-cast v1, Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->showInfoWindow(Lcom/amap/api/maps/model/BasePointOverlay;)V

    .line 461
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->k:Lcom/amap/api/maps/model/BaseOverlay;

    :cond_0
    return-void
.end method

.method public final a(Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 450
    invoke-direct {p0}, Lcom/amap/api/col/3l/av;->d()Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 452
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->showInfoWindow(Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;)V

    :cond_0
    return-void
.end method

.method public final a(Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;)V
    .locals 0

    .line 67
    monitor-enter p0

    .line 68
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->i:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    if-eqz p1, :cond_0

    .line 70
    invoke-interface {p1, p0}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->setInfoWindowAdapterManager(Lcom/amap/api/col/3l/av;)V

    .line 72
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->f:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 190
    invoke-virtual {v0}, Landroid/widget/TextView;->requestLayout()V

    .line 191
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->f:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->g:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 194
    invoke-virtual {p1}, Landroid/widget/TextView;->requestLayout()V

    .line 195
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->g:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/av;->e:Landroid/view/View;

    if-eqz p1, :cond_2

    .line 198
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_2
    return-void
.end method

.method public final declared-synchronized a()Z
    .locals 1

    monitor-enter p0

    .line 178
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/av;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final b(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;
    .locals 2

    .line 322
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    if-eqz v0, :cond_0

    .line 323
    move-object v1, p1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/AMap$InfoWindowAdapter;->getInfoContents(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;

    move-result-object v0

    .line 324
    invoke-static {v0, p1}, Lcom/amap/api/col/3l/av;->a(Landroid/view/View;Lcom/amap/api/maps/model/BasePointOverlay;)V

    return-object v0

    .line 328
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    if-eqz v0, :cond_1

    .line 329
    invoke-interface {v0, p1}, Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;->getInfoWindowParams(Lcom/amap/api/maps/model/BasePointOverlay;)Lcom/amap/api/maps/InfoWindowParams;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 331
    invoke-virtual {v0}, Lcom/amap/api/maps/InfoWindowParams;->getInfoContents()Landroid/view/View;

    move-result-object v0

    .line 332
    invoke-static {v0, p1}, Lcom/amap/api/col/3l/av;->a(Landroid/view/View;Lcom/amap/api/maps/model/BasePointOverlay;)V

    return-object v0

    .line 337
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->m:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    invoke-interface {v0, p1}, Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;->getInfoWindowParams(Lcom/amap/api/maps/model/BasePointOverlay;)Lcom/amap/api/maps/InfoWindowParams;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 339
    invoke-virtual {p1}, Lcom/amap/api/maps/InfoWindowParams;->getInfoContents()Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public final b()V
    .locals 1

    .line 394
    invoke-direct {p0}, Lcom/amap/api/col/3l/av;->d()Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 396
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->redrawInfoWindow()V

    :cond_0
    return-void
.end method

.method public final b(Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;)V
    .locals 0

    .line 76
    monitor-enter p0

    .line 77
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/3l/av;->j:Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    if-eqz p1, :cond_0

    .line 79
    invoke-interface {p1, p0}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->setInfoWindowAdapterManager(Lcom/amap/api/col/3l/av;)V

    .line 81
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final c(Lcom/amap/api/maps/model/BasePointOverlay;)J
    .locals 2

    .line 380
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->a:Lcom/amap/api/maps/AMap$InfoWindowAdapter;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/amap/api/maps/AMap$ImageInfoWindowAdapter;

    if-eqz v1, :cond_0

    .line 381
    check-cast v0, Lcom/amap/api/maps/AMap$ImageInfoWindowAdapter;

    invoke-interface {v0}, Lcom/amap/api/maps/AMap$ImageInfoWindowAdapter;->getInfoWindowUpdateTime()J

    move-result-wide v0

    return-wide v0

    .line 383
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/av;->b:Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;

    if-eqz v0, :cond_1

    .line 384
    invoke-interface {v0, p1}, Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;->getInfoWindowParams(Lcom/amap/api/maps/model/BasePointOverlay;)Lcom/amap/api/maps/InfoWindowParams;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 386
    invoke-virtual {p1}, Lcom/amap/api/maps/InfoWindowParams;->getInfoWindowUpdateTime()J

    move-result-wide v0

    return-wide v0

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final c()V
    .locals 1

    .line 443
    invoke-direct {p0}, Lcom/amap/api/col/3l/av;->d()Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 445
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;->hideInfoWindow()V

    :cond_0
    return-void
.end method
