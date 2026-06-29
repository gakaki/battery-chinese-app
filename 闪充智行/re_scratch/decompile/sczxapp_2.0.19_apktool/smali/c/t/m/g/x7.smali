.class public Lc/t/m/g/x7;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lcom/tencent/map/geolocation/TencentLocationBridge;


# instance fields
.field public a:Lc/t/m/g/v5;

.field public b:Lc/t/m/g/p6;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/x7;->init(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public addLocationListener(Lcom/tencent/map/geolocation/TencentLocationListener;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    return-void
.end method

.method public changeCallbackInterval(J)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/p6;->a(J)V

    return-void
.end method

.method public getBuild()Ljava/lang/String;
    .locals 1

    const-string v0, "250818"

    return-object v0
.end method

.method public getCoordinateType()I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0}, Lc/t/m/g/p6;->i()I

    move-result v0

    return v0
.end method

.method public getLastKnownLocation()Lcom/tencent/map/geolocation/TencentLocation;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0}, Lc/t/m/g/p6;->k()Lcom/tencent/map/geolocation/TencentLocation;

    move-result-object v0

    return-object v0
.end method

.method public getOaid()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {}, Lc/t/m/g/b1;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPosition()Lcom/tencent/map/geolocation/TencentLocation;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->a:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/s8;->a(Lc/t/m/g/v5;)Lc/t/m/g/s8;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/s8;->a()Lcom/tencent/map/geolocation/TencentLocation;

    move-result-object v0

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "7.6.1.3.official_1"

    return-object v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-static {p1}, Lc/t/m/g/f8;->a(Landroid/content/Context;)V

    .line 2
    invoke-static {p1}, Lc/t/m/g/x3;->a(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 3
    invoke-static {v0}, Lc/t/m/g/x3;->a(Z)V

    .line 4
    invoke-static {p1}, Lc/t/m/g/v5;->a(Landroid/content/Context;)Lc/t/m/g/v5;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/x7;->a:Lc/t/m/g/v5;

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "NewTxLocationManagerImpl"

    const-string v0, "TencentLocationManager new TxLocationManagerImpl"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    new-instance p1, Lc/t/m/g/p6;

    iget-object v0, p0, Lc/t/m/g/x7;->a:Lc/t/m/g/v5;

    invoke-direct {p1, v0}, Lc/t/m/g/p6;-><init>(Lc/t/m/g/v5;)V

    iput-object p1, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    return-void
.end method

.method public isSupport()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->a:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/s8;->a(Lc/t/m/g/v5;)Lc/t/m/g/s8;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/s8;->b()Z

    move-result v0

    return v0
.end method

.method public isSupportBeiDou()I
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_0

    const/4 v0, -0x1

    return v0

    .line 4
    :cond_0
    invoke-static {}, Lc/t/m/g/v6;->k()I

    move-result v0

    return v0
.end method

.method public removeLocationListener(Lcom/tencent/map/geolocation/TencentLocationListener;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1}, Lc/t/m/g/p6;->b(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    return-void
.end method

.method public removeUpdates(Lcom/tencent/map/geolocation/TencentLocationListener;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1}, Lc/t/m/g/p6;->c(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    return-void
.end method

.method public requestLocationUpdates(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationListener;Landroid/os/Looper;)I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1, p2, p3}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationListener;Landroid/os/Looper;)I

    move-result p1

    return p1
.end method

.method public requestLocationWithScene(ILcom/tencent/map/geolocation/TencentLocationListener;)I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/p6;->a(ILcom/tencent/map/geolocation/TencentLocationListener;)I

    move-result p1

    return p1
.end method

.method public requestSingleFreshLocation(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationListener;Landroid/os/Looper;)I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1, p2, p3}, Lc/t/m/g/p6;->b(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationListener;Landroid/os/Looper;)I

    move-result p1

    return p1
.end method

.method public setCoordinateType(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1}, Lc/t/m/g/p6;->c(I)V

    return-void
.end method

.method public setDebuggable(Z)V
    .locals 1

    .line 1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "CONF_USER_DEBUGGABLE"

    invoke-static {v0, p1}, Lc/t/m/g/z3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setDeviceID(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-string p1, "LocationSDK"

    const-string v0, "location_device_id"

    .line 1
    invoke-static {p1, v0, p2}, Lc/t/m/g/k8;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-static {p2}, Lc/t/m/g/v4;->c(Ljava/lang/String;)V

    .line 3
    invoke-static {p2}, Lc/t/m/g/f6;->b(Ljava/lang/String;)V

    .line 4
    invoke-static {p2}, Lc/t/m/g/u5;->b(Ljava/lang/String;)V

    .line 5
    sget-object p1, Lc/t/m/g/l;->m:Lc/t/m/g/a;

    invoke-virtual {p1, p2}, Lc/t/m/g/a;->a(Ljava/lang/String;)V

    return-void
.end method

.method public setExtraData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/p6;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public startDrEngine(I)I
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/x7;->a:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/s8;->a(Lc/t/m/g/v5;)Lc/t/m/g/s8;

    move-result-object v0

    invoke-virtual {v0, p1}, Lc/t/m/g/s8;->a(I)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/16 p1, -0x3e7

    return p1
.end method

.method public startIndoorLocation()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0}, Lc/t/m/g/p6;->p()Z

    move-result v0

    return v0
.end method

.method public stopIndoorLocation()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0}, Lc/t/m/g/p6;->s()Z

    move-result v0

    return v0
.end method

.method public stopLocationWithScene(ILcom/tencent/map/geolocation/TencentLocationListener;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->b:Lc/t/m/g/p6;

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/p6;->b(ILcom/tencent/map/geolocation/TencentLocationListener;)V

    return-void
.end method

.method public terminateDrEngine()V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/x7;->a:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/s8;->a(Lc/t/m/g/v5;)Lc/t/m/g/s8;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/s8;->d()V

    return-void
.end method

.method public triggerCodeGuarder(Z)V
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/tencent/map/geolocation/util/SoUtils;->fun_x(Z)V

    return-void
.end method
