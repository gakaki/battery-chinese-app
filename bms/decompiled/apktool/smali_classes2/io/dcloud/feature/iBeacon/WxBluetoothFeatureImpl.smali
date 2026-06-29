.class public Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;
.super Lio/dcloud/common/DHInterface/StandardFeature;
.source "WxBluetoothFeatureImpl.java"


# static fields
.field private static final MSG_BEACON_SCAN_RESTART_NOTIFY:I = 0x2

.field private static final MSG_BEACON_SCAN_UPDATE_NOTIFY:I = 0x1

.field private static final TAG:Ljava/lang/String; = "WxBluetoothFeatureImpl"


# instance fields
.field private accelerometerSensor:Landroid/hardware/Sensor;

.field private accelerometerValues:[F

.field private beaconScanRestartMillis:J

.field private beaconScanUpdateMillis:J

.field private bindCallbackID:Ljava/lang/String;

.field private bindWebview:Lio/dcloud/common/DHInterface/IWebview;

.field private bluetoothStatuReceiver:Landroid/content/BroadcastReceiver;

.field private df:Ljava/text/DecimalFormat;

.field private df_heading:Ljava/text/DecimalFormat;

.field private handler:Landroid/os/Handler;

.field private iBeaconContainer:Lio/dcloud/feature/iBeacon/IBeaconContainer;

.field private leScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

.field private mBeaconScanFlag:Z

.field private magneticSensor:Landroid/hardware/Sensor;

.field private magneticValues:[F

.field private orientationSensor:Landroid/hardware/Sensor;

.field private resultValues:[F

.field private rotateDegree:D

.field private rotateValues:[F

.field private sensorEventListener:Landroid/hardware/SensorEventListener;

.field private sm:Landroid/hardware/SensorManager;

.field private updateListener:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/dcloud/common/DHInterface/IWebview;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 116
    invoke-direct {p0}, Lio/dcloud/common/DHInterface/StandardFeature;-><init>()V

    .line 46
    new-instance v0, Lio/dcloud/feature/iBeacon/IBeaconContainer;

    invoke-direct {v0}, Lio/dcloud/feature/iBeacon/IBeaconContainer;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->iBeaconContainer:Lio/dcloud/feature/iBeacon/IBeaconContainer;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mBeaconScanFlag:Z

    const-wide/16 v0, 0x3e8

    iput-wide v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->beaconScanUpdateMillis:J

    const-wide/16 v0, 0x3a98

    iput-wide v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->beaconScanRestartMillis:J

    .line 53
    new-instance v0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;

    invoke-direct {v0, p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;-><init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sm:Landroid/hardware/SensorManager;

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->orientationSensor:Landroid/hardware/Sensor;

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->accelerometerSensor:Landroid/hardware/Sensor;

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->magneticSensor:Landroid/hardware/Sensor;

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->accelerometerValues:[F

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->magneticValues:[F

    const/16 v1, 0x9

    new-array v1, v1, [F

    iput-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->rotateValues:[F

    const/4 v1, 0x3

    new-array v1, v1, [F

    iput-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->resultValues:[F

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->rotateDegree:D

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bindWebview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bindCallbackID:Ljava/lang/String;

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->updateListener:Ljava/util/Map;

    .line 454
    new-instance v0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$5;

    invoke-direct {v0, p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$5;-><init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->leScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    .line 478
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.000000"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->df:Ljava/text/DecimalFormat;

    .line 479
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.0000"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->df_heading:Ljava/text/DecimalFormat;

    .line 516
    new-instance v0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;

    invoke-direct {v0, p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;-><init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sensorEventListener:Landroid/hardware/SensorEventListener;

    .line 564
    new-instance v0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;

    invoke-direct {v0, p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;-><init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bluetoothStatuReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->processBeaconRecords()V

    return-void
.end method

.method static synthetic access$100(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->startBeaconScanNotifyCheck()V

    return-void
.end method

.method static synthetic access$1000(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->resultValues:[F

    return-object p0
.end method

.method static synthetic access$1102(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;D)D
    .locals 0

    .line 41
    iput-wide p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->rotateDegree:D

    return-wide p1
.end method

.method static synthetic access$1200(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bindWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$1300(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bindCallbackID:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->stopDiscovery()V

    return-void
.end method

.method static synthetic access$200(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mBeaconScanFlag:Z

    return p0
.end method

.method static synthetic access$202(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Z)Z
    .locals 0

    .line 41
    iput-boolean p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mBeaconScanFlag:Z

    return p1
.end method

.method static synthetic access$300(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Landroid/bluetooth/BluetoothAdapter$LeScanCallback;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->leScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    return-object p0
.end method

.method static synthetic access$400(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->startBeaconScanRestartNotify()V

    return-void
.end method

.method static synthetic access$500(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Lio/dcloud/feature/iBeacon/IBeaconContainer;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->iBeaconContainer:Lio/dcloud/feature/iBeacon/IBeaconContainer;

    return-object p0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    sget-object v0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->accelerometerValues:[F

    return-object p0
.end method

.method static synthetic access$702(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;[F)[F
    .locals 0

    .line 41
    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->accelerometerValues:[F

    return-object p1
.end method

.method static synthetic access$800(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->magneticValues:[F

    return-object p0
.end method

.method static synthetic access$802(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;[F)[F
    .locals 0

    .line 41
    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->magneticValues:[F

    return-object p1
.end method

.method static synthetic access$900(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->rotateValues:[F

    return-object p0
.end method

.method private getBeaconsJSON()Lorg/json/JSONArray;
    .locals 8

    .line 482
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->iBeaconContainer:Lio/dcloud/feature/iBeacon/IBeaconContainer;

    .line 484
    invoke-virtual {v1}, Lio/dcloud/feature/iBeacon/IBeaconContainer;->getBeacons()Ljava/util/Map;

    move-result-object v1

    .line 485
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 487
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 488
    new-instance v1, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$6;

    invoke-direct {v1, p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$6;-><init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    invoke-static {v2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 496
    :try_start_0
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/iBeacon/IBeaconRecord;

    .line 497
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "uuid"

    .line 499
    invoke-virtual {v2}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->getUuid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "major"

    .line 500
    invoke-virtual {v2}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->getMajor()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "minor"

    .line 501
    invoke-virtual {v2}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->getMinor()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "rssi"

    .line 502
    invoke-virtual {v2}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->getRssi()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "accuracy"

    iget-object v5, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->df:Ljava/text/DecimalFormat;

    .line 503
    invoke-virtual {v2}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->getAccuracy()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "heading"

    iget-object v4, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->df_heading:Ljava/text/DecimalFormat;

    iget-wide v5, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->rotateDegree:D

    .line 504
    invoke-virtual {v4, v5, v6}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 506
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 510
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-object v0
.end method

.method public static final isGpsEnable(Landroid/content/Context;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "context"
        }
    .end annotation

    const-string v0, "location"

    .line 240
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;

    const-string v0, "gps"

    .line 241
    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "network"

    .line 242
    invoke-virtual {p0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private processBeaconRecords()V
    .locals 6

    iget-boolean v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mBeaconScanFlag:Z

    if-nez v0, :cond_0

    return-void

    .line 465
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "code"

    const/4 v2, 0x0

    .line 467
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 468
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->getBeaconsJSON()Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "beacons"

    .line 469
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 471
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    iget-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->updateListener:Ljava/util/Map;

    .line 473
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->updateListener:Ljava/util/Map;

    .line 474
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/common/DHInterface/IWebview;

    sget v4, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v5, 0x1

    invoke-static {v3, v2, v0, v4, v5}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private startBeaconScanNotifyCheck()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->handler:Landroid/os/Handler;

    const/4 v1, 0x1

    .line 99
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->handler:Landroid/os/Handler;

    iget-wide v2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->beaconScanUpdateMillis:J

    .line 100
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private startBeaconScanRestartNotify()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->handler:Landroid/os/Handler;

    const/4 v1, 0x2

    .line 108
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->handler:Landroid/os/Handler;

    iget-wide v2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->beaconScanRestartMillis:J

    .line 109
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private stopBeaconScanNotifyCheck()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->handler:Landroid/os/Handler;

    const/4 v1, 0x1

    .line 104
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private stopBeaconScanRestartNotify()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->handler:Landroid/os/Handler;

    const/4 v1, 0x2

    .line 113
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private stopDiscovery()V
    .locals 2

    .line 375
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 380
    :cond_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->leScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    .line 383
    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mBeaconScanFlag:Z

    return-void
.end method


# virtual methods
.method public closeBluetoothAdapter(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pWebview",
            "array"
        }
    .end annotation

    .line 188
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Geolocation-closeBluetoothAdapter"

    invoke-static {v0, v1}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 189
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p2

    .line 190
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    const/16 v2, 0x2711

    if-nez v1, :cond_0

    goto :goto_0

    .line 196
    :cond_0
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 199
    :cond_1
    :goto_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "code"

    .line 201
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 203
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    if-nez v2, :cond_2

    .line 206
    sget v2, Lio/dcloud/common/util/JSUtil;->OK:I

    goto :goto_2

    :cond_2
    sget v2, Lio/dcloud/common/util/JSUtil;->ERROR:I

    :goto_2
    invoke-static {p1, p2, v1, v2, v0}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    return-void
.end method

.method public dispose(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 139
    invoke-super {p0, p1}, Lio/dcloud/common/DHInterface/StandardFeature;->dispose(Ljava/lang/String;)V

    .line 140
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->stopBeaconScanNotifyCheck()V

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sm:Landroid/hardware/SensorManager;

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->accelerometerSensor:Landroid/hardware/Sensor;

    .line 141
    invoke-virtual {p1, v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sm:Landroid/hardware/SensorManager;

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->magneticSensor:Landroid/hardware/Sensor;

    .line 142
    invoke-virtual {p1, v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    iget-boolean p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mBeaconScanFlag:Z

    if-eqz p1, :cond_0

    .line 144
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->leScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    .line 146
    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mBeaconScanFlag:Z

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bindWebview:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz p1, :cond_1

    .line 151
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bluetoothStatuReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_1
    return-void
.end method

.method public getBeacons(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pWebview",
            "array"
        }
    .end annotation

    .line 390
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Geolocation-getBeacons"

    invoke-static {v0, v1}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 391
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p2

    .line 392
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/16 v1, 0x2af8

    const-string v3, "Bluetooth is not supported on this hardware platform"

    goto :goto_0

    .line 399
    :cond_0
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    const/16 v1, 0x2af9

    const-string v3, "Bluetooth is off"

    goto :goto_0

    .line 404
    :cond_1
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->getBeaconsJSON()Lorg/json/JSONArray;

    move-result-object v2

    const-string v3, "success"

    const/4 v1, 0x0

    .line 407
    :goto_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v5, "code"

    .line 409
    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    if-eqz v2, :cond_2

    const-string v3, "beacons"

    .line 411
    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    const-string v2, "message"

    .line 413
    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 416
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    if-nez v1, :cond_3

    .line 419
    sget v1, Lio/dcloud/common/util/JSUtil;->OK:I

    goto :goto_2

    :cond_3
    sget v1, Lio/dcloud/common/util/JSUtil;->ERROR:I

    :goto_2
    invoke-static {p1, p2, v4, v1, v0}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    return-void
.end method

.method public getBluetoothAdapterState(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pWebview",
            "array"
        }
    .end annotation

    return-void
.end method

.method public init(Lio/dcloud/common/DHInterface/AbsMgr;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "absMgr",
            "s"
        }
    .end annotation

    .line 122
    invoke-super {p0, p1, p2}, Lio/dcloud/common/DHInterface/StandardFeature;->init(Lio/dcloud/common/DHInterface/AbsMgr;Ljava/lang/String;)V

    .line 123
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->startBeaconScanNotifyCheck()V

    .line 125
    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mApplicationContext:Landroid/content/Context;

    const-string p2, "sensor"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sm:Landroid/hardware/SensorManager;

    const/4 p2, 0x3

    .line 126
    invoke-virtual {p1, p2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->orientationSensor:Landroid/hardware/Sensor;

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sm:Landroid/hardware/SensorManager;

    const/4 p2, 0x1

    .line 127
    invoke-virtual {p1, p2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->accelerometerSensor:Landroid/hardware/Sensor;

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sm:Landroid/hardware/SensorManager;

    const/4 v0, 0x2

    .line 128
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->magneticSensor:Landroid/hardware/Sensor;

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sm:Landroid/hardware/SensorManager;

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->accelerometerSensor:Landroid/hardware/Sensor;

    .line 130
    invoke-virtual {p1, v0, v1, p2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sm:Landroid/hardware/SensorManager;

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->sensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->magneticSensor:Landroid/hardware/Sensor;

    .line 131
    invoke-virtual {p1, v0, v1, p2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 133
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->updateListener:Ljava/util/Map;

    return-void
.end method

.method public onBeaconServiceChange(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pWebview",
            "array"
        }
    .end annotation

    .line 443
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Geolocation-onBeaconServiceChange"

    invoke-static {v0, v1}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 444
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bindCallbackID:Ljava/lang/String;

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bindWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 446
    new-instance p2, Landroid/content/IntentFilter;

    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {p2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 447
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.bluetooth.device.action.ACL_CONNECTED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 448
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.bluetooth.device.action.ACL_DISCONNECTED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 449
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bluetoothStatuReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 450
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bluetoothStatuReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p2, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 451
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->bluetoothStatuReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public onBeaconUpdate(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pWebview",
            "array"
        }
    .end annotation

    .line 428
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Geolocation-onBeaconUpdate"

    invoke-static {v0, v1}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 429
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->updateListener:Ljava/util/Map;

    .line 434
    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onStart(Landroid/content/Context;Landroid/os/Bundle;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "bundle",
            "strings"
        }
    .end annotation

    .line 157
    invoke-super {p0, p1, p2, p3}, Lio/dcloud/common/DHInterface/StandardFeature;->onStart(Landroid/content/Context;Landroid/os/Bundle;[Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 162
    invoke-super {p0}, Lio/dcloud/common/DHInterface/StandardFeature;->onStop()V

    return-void
.end method

.method public openBluetoothAdapter(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pWebview",
            "array"
        }
    .end annotation

    .line 166
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Geolocation-openBluetoothAdapter"

    invoke-static {v0, v1}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 167
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p2

    .line 168
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    const/16 v2, 0x2711

    if-nez v1, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 177
    :cond_1
    :goto_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "code"

    .line 179
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 181
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    if-nez v2, :cond_2

    .line 184
    sget v2, Lio/dcloud/common/util/JSUtil;->OK:I

    goto :goto_2

    :cond_2
    sget v2, Lio/dcloud/common/util/JSUtil;->ERROR:I

    :goto_2
    invoke-static {p1, p2, v1, v2, v0}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    return-void
.end method

.method public startBeaconDiscovery(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "pWebview",
            "array"
        }
    .end annotation

    .line 250
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Geolocation-startBeaconDiscovery"

    invoke-static {v0, v1}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    .line 253
    new-instance v0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;

    invoke-direct {v0, p0, p2, p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;-><init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Lorg/json/JSONArray;Lio/dcloud/common/DHInterface/IWebview;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    const-string v3, "android.permission.ACCESS_COARSE_LOCATION"

    if-lt v1, v2, :cond_0

    .line 301
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const-string v2, "android.permission.BLUETOOTH_CONNECT"

    const-string v4, "android.permission.ACCESS_FINE_LOCATION"

    const-string v5, "android.permission.BLUETOOTH_SCAN"

    filled-new-array {v5, v2, v4, v3}, [Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;

    invoke-direct {v3, p0, v0, p2, p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;-><init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Lio/dcloud/common/DHInterface/ICallBack;Lorg/json/JSONArray;Lio/dcloud/common/DHInterface/IWebview;)V

    invoke-static {v1, v2, v3}, Lio/dcloud/common/adapter/util/PermissionUtil;->useSystemPermissions(Landroid/app/Activity;[Ljava/lang/String;Lio/dcloud/common/adapter/util/PermissionUtil$Request;)V

    goto :goto_0

    .line 327
    :cond_0
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance p2, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$4;

    invoke-direct {p2, p0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$4;-><init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    invoke-static {p1, v3, p2}, Lio/dcloud/common/adapter/util/PermissionUtil;->useSystemPermission(Landroid/app/Activity;Ljava/lang/String;Lio/dcloud/common/adapter/util/PermissionUtil$Request;)Z

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 338
    invoke-interface {v0, p1, p2}, Lio/dcloud/common/DHInterface/ICallBack;->onCallBack(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public stopBeaconDiscovery(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pWebview",
            "array"
        }
    .end annotation

    .line 342
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Geolocation-stopBeaconDiscovery"

    invoke-static {v0, v1}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 343
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p2

    .line 344
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    if-nez v1, :cond_0

    const/16 v1, 0x2af8

    const-string v2, "Bluetooth is not supported on this hardware platform"

    goto :goto_0

    .line 351
    :cond_0
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_1

    const/16 v1, 0x2af9

    const-string v2, "Bluetooth is off"

    goto :goto_0

    .line 354
    :cond_1
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->isGpsEnable(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2

    const/16 v1, 0x2afa

    const-string v2, "location service unavailable"

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->leScanCallback:Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    .line 358
    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    const-string v2, "success"

    const/4 v1, 0x0

    :goto_0
    iput-boolean v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->mBeaconScanFlag:Z

    .line 362
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v4, "code"

    .line 364
    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "message"

    .line 365
    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 367
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    if-nez v1, :cond_3

    .line 370
    sget v1, Lio/dcloud/common/util/JSUtil;->OK:I

    goto :goto_2

    :cond_3
    sget v1, Lio/dcloud/common/util/JSUtil;->ERROR:I

    :goto_2
    invoke-static {p1, p2, v3, v1, v0}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    return-void
.end method
