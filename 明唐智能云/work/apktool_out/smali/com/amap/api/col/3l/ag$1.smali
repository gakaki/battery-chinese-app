.class final Lcom/amap/api/col/3l/ag$1;
.super Landroid/os/Handler;
.source "UiSettingsDelegateImp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/ag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/ag;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/ag;Landroid/os/Looper;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 42
    iget-object v0, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {v0}, Lcom/amap/api/col/3l/ag;->a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 47
    :cond_0
    :try_start_0
    iget p1, p1, Landroid/os/Message;->what:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 75
    :pswitch_0
    iget-object p1, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {p1}, Lcom/amap/api/col/3l/ag;->a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object p1

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->refreshLogo()V

    goto :goto_0

    .line 71
    :pswitch_1
    iget-object p1, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {p1}, Lcom/amap/api/col/3l/ag;->a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {v0}, Lcom/amap/api/col/3l/ag;->g(Lcom/amap/api/col/3l/ag;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->showLogoEnabled(Z)V

    return-void

    .line 67
    :pswitch_2
    iget-object p1, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {p1}, Lcom/amap/api/col/3l/ag;->a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {v0}, Lcom/amap/api/col/3l/ag;->f(Lcom/amap/api/col/3l/ag;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->showIndoorSwitchControlsEnabled(Z)V

    return-void

    .line 62
    :pswitch_3
    iget-object p1, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {p1}, Lcom/amap/api/col/3l/ag;->a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {v0}, Lcom/amap/api/col/3l/ag;->e(Lcom/amap/api/col/3l/ag;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->showMyLocationButtonEnabled(Z)V

    return-void

    .line 57
    :pswitch_4
    iget-object p1, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {p1}, Lcom/amap/api/col/3l/ag;->a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {v0}, Lcom/amap/api/col/3l/ag;->d(Lcom/amap/api/col/3l/ag;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->showCompassEnabled(Z)V

    return-void

    .line 53
    :pswitch_5
    iget-object p1, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {p1}, Lcom/amap/api/col/3l/ag;->a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {v0}, Lcom/amap/api/col/3l/ag;->c(Lcom/amap/api/col/3l/ag;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->showScaleEnabled(Z)V

    return-void

    .line 49
    :pswitch_6
    iget-object p1, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {p1}, Lcom/amap/api/col/3l/ag;->a(Lcom/amap/api/col/3l/ag;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3l/ag$1;->a:Lcom/amap/api/col/3l/ag;

    invoke-static {v0}, Lcom/amap/api/col/3l/ag;->b(Lcom/amap/api/col/3l/ag;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->showZoomControlsEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "UiSettingsDelegateImp"

    const-string v1, "handleMessage"

    .line 82
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
