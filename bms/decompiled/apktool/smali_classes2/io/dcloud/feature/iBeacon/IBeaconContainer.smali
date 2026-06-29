.class public Lio/dcloud/feature/iBeacon/IBeaconContainer;
.super Ljava/lang/Object;
.source "IBeaconContainer.java"


# static fields
.field private static WxBeaconUUID:Lorg/json/JSONArray;


# instance fields
.field private iBeaconRecordMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/iBeacon/IBeaconRecord;",
            ">;"
        }
    .end annotation
.end field

.field private mExpireProcessTimeStampMillis:J

.field private mExpireTimeMillis:J

.field private mRssiMinFilter:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->iBeaconRecordMap:Ljava/util/Map;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->mExpireProcessTimeStampMillis:J

    const-wide/16 v0, 0x1f40

    iput-wide v0, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->mExpireTimeMillis:J

    const/16 v0, -0x4b

    iput v0, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->mRssiMinFilter:I

    return-void
.end method

.method private processExpireBeacons()V
    .locals 10

    .line 47
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->mExpireProcessTimeStampMillis:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v6, v2, v4

    if-ltz v6, :cond_2

    .line 49
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iget-object v3, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->iBeaconRecordMap:Ljava/util/Map;

    .line 50
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 51
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/dcloud/feature/iBeacon/IBeaconRecord;

    iget-wide v5, v5, Lio/dcloud/feature/iBeacon/IBeaconRecord;->timeStampMillis:J

    sub-long v5, v0, v5

    iget-wide v7, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->mExpireTimeMillis:J

    cmp-long v9, v5, v7

    if-gtz v9, :cond_0

    .line 52
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/dcloud/feature/iBeacon/IBeaconRecord;

    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->iBeaconRecordMap:Ljava/util/Map;

    .line 55
    invoke-interface {v3}, Ljava/util/Map;->clear()V

    iget-object v3, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->iBeaconRecordMap:Ljava/util/Map;

    .line 56
    invoke-interface {v3, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    iput-wide v0, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->mExpireProcessTimeStampMillis:J

    :cond_2
    return-void
.end method

.method public static setWxBeaconUUID(Lorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "wxBeaconUUID"
        }
    .end annotation

    sput-object p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->WxBeaconUUID:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public declared-synchronized getBeacons()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/iBeacon/IBeaconRecord;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 42
    :try_start_0
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/IBeaconContainer;->processExpireBeacons()V

    .line 43
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->iBeaconRecordMap:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized update(Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "device",
            "rssi",
            "scanData"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->mRssiMinFilter:I

    if-lt p2, v0, :cond_2

    const/4 v0, -0x1

    if-ge p2, v0, :cond_2

    .line 22
    invoke-static {p1, p3, p2}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->fromScanData(Landroid/bluetooth/BluetoothDevice;[BI)Lio/dcloud/feature/iBeacon/IBeaconRecord;

    move-result-object p1

    if-eqz p1, :cond_2

    sget-object p2, Lio/dcloud/feature/iBeacon/IBeaconContainer;->WxBeaconUUID:Lorg/json/JSONArray;

    if-eqz p2, :cond_1

    .line 24
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-lez p2, :cond_1

    const/4 p2, 0x0

    :goto_0
    sget-object p3, Lio/dcloud/feature/iBeacon/IBeaconContainer;->WxBeaconUUID:Lorg/json/JSONArray;

    .line 25
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result p3

    if-ge p2, p3, :cond_2

    sget-object p3, Lio/dcloud/feature/iBeacon/IBeaconContainer;->WxBeaconUUID:Lorg/json/JSONArray;

    .line 26
    invoke-virtual {p3, p2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->getUuid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    iget-object p3, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->iBeaconRecordMap:Ljava/util/Map;

    .line 27
    iget-object v0, p1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->address:Ljava/lang/String;

    invoke-interface {p3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lio/dcloud/feature/iBeacon/IBeaconContainer;->iBeaconRecordMap:Ljava/util/Map;

    .line 31
    iget-object p3, p1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->address:Ljava/lang/String;

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    :cond_2
    invoke-direct {p0}, Lio/dcloud/feature/iBeacon/IBeaconContainer;->processExpireBeacons()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method
