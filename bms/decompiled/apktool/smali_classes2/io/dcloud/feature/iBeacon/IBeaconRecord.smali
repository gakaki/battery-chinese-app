.class public Lio/dcloud/feature/iBeacon/IBeaconRecord;
.super Ljava/lang/Object;
.source "IBeaconRecord.java"


# static fields
.field private static final hexArray:[C


# instance fields
.field address:Ljava/lang/String;

.field major:I

.field minor:I

.field rssi:I

.field timeStampMillis:J

.field txPower:I

.field uuid:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->hexArray:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bytesToHex([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bytes"
        }
    .end annotation

    .line 159
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 161
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 162
    aget-byte v2, p0, v1

    and-int/lit16 v3, v2, 0xff

    mul-int/lit8 v4, v1, 0x2

    sget-object v5, Lio/dcloud/feature/iBeacon/IBeaconRecord;->hexArray:[C

    ushr-int/lit8 v3, v3, 0x4

    .line 163
    aget-char v3, v5, v3

    aput-char v3, v0, v4

    add-int/lit8 v4, v4, 0x1

    and-int/lit8 v2, v2, 0xf

    .line 164
    aget-char v2, v5, v2

    aput-char v2, v0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 166
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static fromScanData(Landroid/bluetooth/BluetoothDevice;[BI)Lio/dcloud/feature/iBeacon/IBeaconRecord;
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "device",
            "scanData",
            "rssi"
        }
    .end annotation

    const-string v0, "-"

    const/4 v1, 0x2

    const/4 v2, 0x2

    :goto_0
    const/4 v3, 0x5

    const/4 v4, 0x0

    if-gt v2, v3, :cond_3

    add-int/lit8 v3, v2, 0x2

    .line 94
    aget-byte v3, p1, v3

    and-int/lit16 v5, v3, 0xff

    add-int/lit8 v6, v2, 0x3

    .line 95
    aget-byte v6, p1, v6

    and-int/lit16 v7, v6, 0xff

    if-ne v5, v1, :cond_0

    const/16 v5, 0x15

    if-ne v7, v5, :cond_0

    .line 121
    new-instance v1, Lio/dcloud/feature/iBeacon/IBeaconRecord;

    invoke-direct {v1}, Lio/dcloud/feature/iBeacon/IBeaconRecord;-><init>()V

    .line 123
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->address:Ljava/lang/String;

    add-int/lit8 p0, v2, 0x14

    .line 125
    aget-byte p0, p1, p0

    and-int/lit16 p0, p0, 0xff

    mul-int/lit16 p0, p0, 0x100

    add-int/lit8 v3, v2, 0x15

    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    add-int/2addr p0, v3

    iput p0, v1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->major:I

    add-int/lit8 p0, v2, 0x16

    .line 127
    aget-byte p0, p1, p0

    and-int/lit16 p0, p0, 0xff

    mul-int/lit16 p0, p0, 0x100

    add-int/lit8 v3, v2, 0x17

    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    add-int/2addr p0, v3

    iput p0, v1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->minor:I

    add-int/lit8 p0, v2, 0x18

    .line 128
    aget-byte p0, p1, p0

    iput p0, v1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->txPower:I

    iput p2, v1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->rssi:I

    const/16 p0, 0x10

    :try_start_0
    new-array p2, p0, [B

    add-int/lit8 v2, v2, 0x4

    const/4 v3, 0x0

    .line 133
    invoke-static {p1, v2, p2, v3, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 134
    invoke-static {p2}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->bytesToHex([B)Ljava/lang/String;

    move-result-object p1

    .line 135
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x8

    .line 136
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xc

    .line 138
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    invoke-virtual {p1, v3, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x14

    .line 142
    invoke-virtual {p1, p0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x20

    .line 144
    invoke-virtual {p1, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->uuid:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 147
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 150
    :goto_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    iput-wide p0, v1, Lio/dcloud/feature/iBeacon/IBeaconRecord;->timeStampMillis:J

    return-object v1

    .line 101
    :cond_0
    aget-byte v5, p1, v2

    and-int/lit16 v7, v5, 0xff

    const/16 v8, 0x2d

    if-ne v7, v8, :cond_1

    add-int/lit8 v7, v2, 0x1

    aget-byte v7, p1, v7

    and-int/lit16 v7, v7, 0xff

    const/16 v8, 0x24

    if-ne v7, v8, :cond_1

    and-int/lit16 v7, v3, 0xff

    const/16 v8, 0xbf

    if-ne v7, v8, :cond_1

    and-int/lit16 v7, v6, 0xff

    const/16 v8, 0x16

    if-ne v7, v8, :cond_1

    return-object v4

    :cond_1
    and-int/lit16 v5, v5, 0xff

    const/16 v7, 0xad

    if-ne v5, v7, :cond_2

    add-int/lit8 v5, v2, 0x1

    .line 107
    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    const/16 v7, 0x77

    if-ne v5, v7, :cond_2

    and-int/lit16 v3, v3, 0xff

    if-nez v3, :cond_2

    and-int/lit16 v3, v6, 0xff

    const/16 v5, 0xc6

    if-ne v3, v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_3
    return-object v4
.end method


# virtual methods
.method public getAccuracy()D
    .locals 9

    iget v0, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->rssi:I

    const/4 v1, -0x1

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    if-ge v0, v1, :cond_3

    iget v1, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->txPower:I

    if-ltz v1, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    iget v4, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->txPower:I

    int-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v4

    iget v4, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->rssi:I

    .line 77
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-double v4, v4

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    rem-double/2addr v4, v6

    const-wide v6, 0x4062c00000000000L    # 150.0

    div-double/2addr v4, v6

    const-wide v6, 0x3feeb851eb851eb8L    # 0.96

    add-double/2addr v4, v6

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpg-double v8, v0, v6

    if-gtz v8, :cond_1

    const-wide v2, 0x4023f5c28f5c28f6L    # 9.98

    .line 79
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    mul-double v0, v0, v4

    return-wide v0

    :cond_1
    const-wide/high16 v6, 0x401e000000000000L    # 7.5

    .line 81
    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide v6, 0x3feccaff6d330942L    # 0.89978

    mul-double v0, v0, v6

    const-wide v6, 0x3fba5e353f7ced91L    # 0.103

    add-double/2addr v0, v6

    mul-double v0, v0, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    cmpl-double v6, v4, v0

    if-nez v6, :cond_2

    return-wide v2

    :cond_2
    return-wide v0

    :cond_3
    :goto_0
    return-wide v2
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getMajor()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->major:I

    return v0
.end method

.method public getMinor()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->minor:I

    return v0
.end method

.method public getRssi()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->rssi:I

    return v0
.end method

.method public getTimeStampMillis()J
    .locals 2

    iget-wide v0, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->timeStampMillis:J

    return-wide v0
.end method

.method public getTxPower()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->txPower:I

    return v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "address"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->address:Ljava/lang/String;

    return-void
.end method

.method public setMajor(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "major"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->major:I

    return-void
.end method

.method public setMinor(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minor"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->minor:I

    return-void
.end method

.method public setRssi(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rssi"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->rssi:I

    return-void
.end method

.method public setTimeStampMillis(J)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "timeStampMillis"
        }
    .end annotation

    iput-wide p1, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->timeStampMillis:J

    return-void
.end method

.method public setTxPower(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "txPower"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->txPower:I

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "uuid"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/IBeaconRecord;->uuid:Ljava/lang/String;

    return-void
.end method
