.class public Lcom/mtxny/ibms/bean/BmsInfo;
.super Ljava/lang/Object;
.source "BmsInfo.java"


# static fields
.field private static sInstance:Lcom/mtxny/ibms/bean/BmsInfo;


# instance fields
.field public accLoad:S

.field public addFlag2:I

.field public addflag:I

.field public bat1OvPtTmp:S

.field public bat1OvReTmp:S

.field public bat1Tmp:S

.field public bat1UnPtTmp:S

.field public bat1UnReTmp:S

.field public bat2OvPtTmp:S

.field public bat2OvReTmp:S

.field public bat2Tmp:S

.field public bat2UnPtTmp:S

.field public bat2UnReTmp:S

.field public batNum:I

.field public batType:I

.field public blanceCur:I

.field public blanceInfo:I

.field public blanceState:I

.field public blanceSwith:I

.field public blanceType:I

.field public blanceVolt:I

.field public btName:Ljava/lang/String;

.field public carJumpstarter:S

.field public carJumpstarterFlag:S

.field public chCur:I

.field public chOvCurDtL1:I

.field public chOvCurDtL2:I

.field public chOvCurDtL3:I

.field public chOvCurNum:I

.field public chOvCurRtL1:I

.field public chOvCurRtL2:I

.field public chOvCurRtL3:I

.field public chOvPtCurL1:I

.field public chOvPtCurL2:I

.field public chOvPtCurL3:I

.field public chOvTmpNum:I

.field public chPtNum:I

.field public chPtState:I

.field public chPtVolt:I

.field public chReVolt:I

.field public chRelayState:S

.field public chSwith:I

.field public chUnTmpNum:I

.field public dChCur:I

.field public dChOvCurDtL1:I

.field public dChOvCurDtL2:I

.field public dChOvCurDtL3:I

.field public dChOvCurNum:I

.field public dChOvCurRtL1:I

.field public dChOvCurRtL2:I

.field public dChOvCurRtL3:I

.field public dChOvPtCurL1:I

.field public dChOvPtCurL2:I

.field public dChOvPtCurL3:I

.field public dChOvTmpNum:I

.field public dChPtNum:I

.field public dChPtState:I

.field public dChPtVolt:I

.field public dChReVolt:I

.field public dChSwith:I

.field public dChUnTmpNum:I

.field public dchRelayState:S

.field public deviceId:[B

.field public epoState:I

.field public ext1OvPtTmp:S

.field public ext1OvReTmp:S

.field public ext1Tmp:S

.field public ext1UnPtTmp:S

.field public ext1UnReTmp:S

.field public ext2OvPtTmp:S

.field public ext2OvReTmp:S

.field public ext2Tmp:S

.field public ext2UnPtTmp:S

.field public ext2UnReTmp:S

.field public fcDate:[B

.field public fcInfo:[B

.field public gpsCount:I

.field public gpsFixed:I

.field public gsmSingal:I

.field public iccid:[B

.field public imei:[B

.field public ipInfo:[B

.field public isBleConnect:Z

.field public isBtConnect:Z

.field public lightP:S

.field public loopNum:I

.field public lowSocMode:I

.field public lowSocValue:I

.field public lowTmpPtState:I

.field public mosOvPtTmp:S

.field public mosOvReTmp:S

.field public mosTmp:S

.field public mosUnPtTmp:S

.field public mosUnReTmp:S

.field public netState:I

.field public ovNum:I

.field public pdmodLoad:I

.field public preHeat:S

.field public protocolCharge:B

.field public relayState:S

.field public sChPtVolt:I

.field public sChReVolt:I

.field public sDchPtVolt:I

.field public sDchReVolt:I

.field public sDifVoltPt:I

.field public sOvNum:I

.field public sUvNum:I

.field public sVoltDifH:I

.field public sVoltH:I

.field public sVoltL:I

.field public secChPtVolt:I

.field public secDchPtVolt:I

.field public sharkhand:B

.field public shortPtNum:I

.field public shortPtState:I

.field public simState:I

.field public soc:I

.field public standCap:I

.field public standCapSet:I

.field public standCur:I

.field public strBtCode:Ljava/lang/String;

.field public surSoc:I

.field public surSocWarn:I

.field public tempCount:I

.field public type:I

.field public uvNum:I

.field public version:[B

.field public volt:I

.field public voltArray:[B

.field public warnFlag1:I

.field public warnFlag2:I

.field public warnInfo:I

.field public warnInfoHard:I

.field public workState:I


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->isBtConnect:Z

    .line 21
    iput-boolean v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->isBleConnect:Z

    .line 22
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->type:I

    const-string v1, ""

    .line 23
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->btName:Ljava/lang/String;

    const/16 v2, 0x11

    new-array v2, v2, [B

    .line 26
    iput-object v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->imei:[B

    const/16 v2, 0x14

    new-array v2, v2, [B

    .line 27
    iput-object v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->iccid:[B

    const/16 v2, 0xc

    new-array v2, v2, [B

    .line 28
    iput-object v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->deviceId:[B

    const/16 v2, 0x80

    new-array v2, v2, [B

    .line 68
    iput-object v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->voltArray:[B

    .line 157
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarter:S

    .line 158
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarterFlag:S

    .line 160
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->relayState:S

    .line 162
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chRelayState:S

    .line 164
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dchRelayState:S

    .line 166
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->preHeat:S

    .line 167
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->accLoad:S

    .line 169
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->lightP:S

    .line 171
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnFlag1:I

    .line 172
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnFlag2:I

    .line 174
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->strBtCode:Ljava/lang/String;

    const/4 v1, -0x1

    .line 175
    iput-byte v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sharkhand:B

    .line 176
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addflag:I

    .line 177
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addFlag2:I

    .line 178
    iput-byte v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->protocolCharge:B

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/mtxny/ibms/bean/BmsInfo;
    .locals 2

    const-class v0, Lcom/mtxny/ibms/bean/BmsInfo;

    monitor-enter v0

    .line 14
    :try_start_0
    sget-object v1, Lcom/mtxny/ibms/bean/BmsInfo;->sInstance:Lcom/mtxny/ibms/bean/BmsInfo;

    if-nez v1, :cond_0

    .line 15
    new-instance v1, Lcom/mtxny/ibms/bean/BmsInfo;

    invoke-direct {v1}, Lcom/mtxny/ibms/bean/BmsInfo;-><init>()V

    sput-object v1, Lcom/mtxny/ibms/bean/BmsInfo;->sInstance:Lcom/mtxny/ibms/bean/BmsInfo;

    .line 17
    :cond_0
    sget-object v1, Lcom/mtxny/ibms/bean/BmsInfo;->sInstance:Lcom/mtxny/ibms/bean/BmsInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public getBmsSetingInfo()[B
    .locals 23

    move-object/from16 v0, p0

    const/16 v1, 0x400

    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte v2, v1, v2

    const/4 v3, 0x1

    aput-byte v3, v1, v3

    const/4 v4, 0x2

    aput-byte v3, v1, v4

    .line 1628
    iget v5, v0, Lcom/mtxny/ibms/bean/BmsInfo;->batType:I

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    const/4 v6, 0x3

    aput-byte v5, v1, v6

    const/4 v5, 0x4

    aput-byte v2, v1, v5

    const/4 v7, 0x5

    aput-byte v4, v1, v7

    const/4 v8, 0x6

    aput-byte v3, v1, v8

    .line 1634
    iget v9, v0, Lcom/mtxny/ibms/bean/BmsInfo;->batNum:I

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    const/4 v10, 0x7

    aput-byte v9, v1, v10

    const/16 v9, 0x8

    aput-byte v2, v1, v9

    const/16 v11, 0x9

    aput-byte v6, v1, v11

    const/16 v12, 0xa

    aput-byte v4, v1, v12

    .line 1640
    iget v13, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sChPtVolt:I

    shr-int/lit8 v14, v13, 0x8

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    const/16 v15, 0xb

    aput-byte v14, v1, v15

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    const/16 v14, 0xc

    aput-byte v13, v1, v14

    const/16 v13, 0xd

    aput-byte v2, v1, v13

    const/16 v16, 0xe

    aput-byte v5, v1, v16

    const/16 v17, 0xf

    aput-byte v4, v1, v17

    .line 1647
    iget v6, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sChReVolt:I

    shr-int/lit8 v3, v6, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v18, 0x10

    aput-byte v3, v1, v18

    and-int/lit16 v3, v6, 0xff

    int-to-byte v3, v3

    const/16 v6, 0x11

    aput-byte v3, v1, v6

    const/16 v3, 0x12

    aput-byte v2, v1, v3

    const/16 v19, 0x13

    aput-byte v7, v1, v19

    const/16 v20, 0x14

    aput-byte v4, v1, v20

    .line 1654
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sDchPtVolt:I

    shr-int/lit8 v5, v7, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    const/16 v21, 0x15

    aput-byte v5, v1, v21

    and-int/lit16 v5, v7, 0xff

    int-to-byte v5, v5

    const/16 v7, 0x16

    aput-byte v5, v1, v7

    const/16 v5, 0x17

    aput-byte v2, v1, v5

    const/16 v5, 0x18

    aput-byte v8, v1, v5

    const/16 v7, 0x19

    aput-byte v4, v1, v7

    .line 1661
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sDchReVolt:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v22, 0x1a

    aput-byte v8, v1, v22

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x1b

    aput-byte v7, v1, v8

    const/16 v7, 0x1c

    aput-byte v2, v1, v7

    const/16 v7, 0x1d

    aput-byte v10, v1, v7

    const/16 v7, 0x1e

    aput-byte v4, v1, v7

    .line 1668
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sDifVoltPt:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v22, 0x1f

    aput-byte v8, v1, v22

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x20

    aput-byte v7, v1, v8

    const/16 v7, 0x21

    aput-byte v2, v1, v7

    const/16 v7, 0x22

    aput-byte v9, v1, v7

    const/16 v7, 0x23

    aput-byte v4, v1, v7

    .line 1675
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtVolt:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x24

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x25

    aput-byte v7, v1, v8

    const/16 v7, 0x26

    aput-byte v2, v1, v7

    const/16 v7, 0x27

    aput-byte v11, v1, v7

    const/16 v7, 0x28

    aput-byte v4, v1, v7

    .line 1682
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chReVolt:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x29

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x2a

    aput-byte v7, v1, v8

    const/16 v7, 0x2b

    aput-byte v2, v1, v7

    const/16 v7, 0x2c

    aput-byte v12, v1, v7

    const/16 v7, 0x2d

    aput-byte v4, v1, v7

    .line 1689
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtVolt:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x2e

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x2f

    aput-byte v7, v1, v8

    const/16 v7, 0x30

    aput-byte v2, v1, v7

    const/16 v7, 0x31

    aput-byte v15, v1, v7

    const/16 v7, 0x32

    aput-byte v4, v1, v7

    .line 1696
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChReVolt:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x33

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x34

    aput-byte v7, v1, v8

    const/16 v7, 0x35

    aput-byte v2, v1, v7

    const/16 v7, 0x36

    aput-byte v14, v1, v7

    const/16 v7, 0x37

    aput-byte v4, v1, v7

    .line 1703
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->secChPtVolt:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x38

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x39

    aput-byte v7, v1, v8

    const/16 v7, 0x3a

    aput-byte v2, v1, v7

    const/16 v7, 0x3b

    aput-byte v13, v1, v7

    const/16 v7, 0x3c

    aput-byte v4, v1, v7

    .line 1710
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->secDchPtVolt:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x3d

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x3e

    aput-byte v7, v1, v8

    const/16 v7, 0x3f

    aput-byte v2, v1, v7

    const/16 v7, 0x40

    aput-byte v16, v1, v7

    const/16 v7, 0x41

    aput-byte v3, v1, v7

    .line 1717
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL1:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x42

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x43

    aput-byte v7, v1, v8

    .line 1719
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL1:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x44

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x45

    aput-byte v7, v1, v8

    .line 1721
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL1:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x46

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x47

    aput-byte v7, v1, v8

    .line 1724
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL2:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x48

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x49

    aput-byte v7, v1, v8

    .line 1726
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL2:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x4a

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x4b

    aput-byte v7, v1, v8

    .line 1728
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL2:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x4c

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x4d

    aput-byte v7, v1, v8

    .line 1731
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL3:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x4e

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x4f

    aput-byte v7, v1, v8

    .line 1733
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL3:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x50

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x51

    aput-byte v7, v1, v8

    .line 1735
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL3:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x52

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x53

    aput-byte v7, v1, v8

    const/16 v7, 0x54

    aput-byte v2, v1, v7

    const/16 v7, 0x55

    aput-byte v17, v1, v7

    const/16 v7, 0x56

    aput-byte v3, v1, v7

    .line 1742
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL1:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x57

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x58

    aput-byte v7, v1, v8

    .line 1744
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL1:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x59

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x5a

    aput-byte v7, v1, v8

    .line 1746
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL1:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x5b

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x5c

    aput-byte v7, v1, v8

    .line 1749
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL2:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x5d

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x5e

    aput-byte v7, v1, v8

    .line 1751
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL2:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x5f

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x60

    aput-byte v7, v1, v8

    .line 1753
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL2:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x61

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x62

    aput-byte v7, v1, v8

    .line 1756
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL3:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x63

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x64

    aput-byte v7, v1, v8

    .line 1758
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL3:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x65

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x66

    aput-byte v7, v1, v8

    .line 1760
    iget v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL3:I

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x67

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x68

    aput-byte v7, v1, v8

    const/16 v7, 0x69

    aput-byte v2, v1, v7

    const/16 v7, 0x6a

    aput-byte v18, v1, v7

    const/16 v7, 0x28

    const/16 v8, 0x6b

    aput-byte v7, v1, v8

    .line 1768
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->mosOvPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x6c

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x6d

    aput-byte v7, v1, v8

    .line 1770
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->mosOvReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x6e

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x6f

    aput-byte v7, v1, v8

    .line 1772
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->mosUnPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x70

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x71

    aput-byte v7, v1, v8

    .line 1774
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->mosUnReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x72

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x73

    aput-byte v7, v1, v8

    .line 1777
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1OvPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x74

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x75

    aput-byte v7, v1, v8

    .line 1779
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1OvReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x76

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x77

    aput-byte v7, v1, v8

    .line 1781
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1UnPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x78

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x79

    aput-byte v7, v1, v8

    .line 1783
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1UnReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x7a

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x7b

    aput-byte v7, v1, v8

    .line 1786
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2OvPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x7c

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x7d

    aput-byte v7, v1, v8

    .line 1788
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2OvReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x7e

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x7f

    aput-byte v7, v1, v8

    .line 1790
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2UnPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x80

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x81

    aput-byte v7, v1, v8

    .line 1792
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2UnReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x82

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x83

    aput-byte v7, v1, v8

    .line 1795
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1OvPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x84

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x85

    aput-byte v7, v1, v8

    .line 1797
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1OvReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x86

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x87

    aput-byte v7, v1, v8

    .line 1799
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1UnPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x88

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x89

    aput-byte v7, v1, v8

    .line 1801
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1UnReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x8a

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x8b

    aput-byte v7, v1, v8

    .line 1804
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2OvPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x8c

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x8d

    aput-byte v7, v1, v8

    .line 1806
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2OvReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x8e

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x8f

    aput-byte v7, v1, v8

    .line 1808
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2UnPtTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x90

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x91

    aput-byte v7, v1, v8

    .line 1810
    iget-short v7, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2UnReTmp:S

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    const/16 v9, 0x92

    aput-byte v8, v1, v9

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x93

    aput-byte v7, v1, v8

    const/16 v7, 0x94

    aput-byte v2, v1, v7

    const/16 v7, 0x95

    aput-byte v6, v1, v7

    const/16 v6, 0x96

    const/4 v7, 0x4

    aput-byte v7, v1, v6

    .line 1817
    iget v6, v0, Lcom/mtxny/ibms/bean/BmsInfo;->standCapSet:I

    shr-int/lit8 v7, v6, 0x18

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x97

    aput-byte v7, v1, v8

    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x98

    aput-byte v7, v1, v8

    shr-int/lit8 v7, v6, 0x8

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/16 v8, 0x99

    aput-byte v7, v1, v8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/16 v7, 0x9a

    aput-byte v6, v1, v7

    const/16 v6, 0x9b

    aput-byte v2, v1, v6

    const/16 v6, 0x9c

    aput-byte v3, v1, v6

    const/16 v3, 0x9d

    aput-byte v4, v1, v3

    .line 1826
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->standCur:I

    shr-int/lit8 v6, v3, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/16 v7, 0x9e

    aput-byte v6, v1, v7

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v6, 0x9f

    aput-byte v3, v1, v6

    const/16 v3, 0xa0

    aput-byte v2, v1, v3

    const/16 v3, 0xa1

    aput-byte v19, v1, v3

    const/16 v3, 0xa2

    const/4 v6, 0x1

    aput-byte v6, v1, v3

    .line 1833
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceSwith:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v6, 0xa3

    aput-byte v3, v1, v6

    const/16 v3, 0xa4

    aput-byte v2, v1, v3

    const/16 v3, 0x14

    const/16 v6, 0xa5

    aput-byte v3, v1, v6

    const/16 v3, 0xa6

    aput-byte v4, v1, v3

    .line 1839
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceVolt:I

    shr-int/lit8 v6, v3, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/16 v7, 0xa7

    aput-byte v6, v1, v7

    and-int/lit16 v6, v3, 0xff

    int-to-byte v6, v6

    const/16 v7, 0xa8

    aput-byte v6, v1, v7

    const/16 v6, 0xa9

    aput-byte v2, v1, v6

    const/16 v6, 0x15

    const/16 v7, 0xaa

    aput-byte v6, v1, v7

    const/16 v6, 0xab

    aput-byte v4, v1, v6

    shr-int/lit8 v6, v3, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/16 v7, 0xac

    aput-byte v6, v1, v7

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v6, 0xad

    aput-byte v3, v1, v6

    const/16 v3, 0xae

    aput-byte v2, v1, v3

    const/16 v3, 0x16

    const/16 v6, 0xaf

    aput-byte v3, v1, v6

    const/16 v3, 0xb0

    const/4 v6, 0x1

    aput-byte v6, v1, v3

    .line 1853
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chSwith:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v6, 0xb1

    aput-byte v3, v1, v6

    const/16 v3, 0xb2

    aput-byte v2, v1, v3

    const/16 v3, 0x17

    const/16 v6, 0xb3

    aput-byte v3, v1, v6

    const/16 v3, 0xb4

    const/4 v6, 0x1

    aput-byte v6, v1, v3

    .line 1859
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChSwith:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v7, 0xb5

    aput-byte v3, v1, v7

    const/16 v3, 0xb6

    aput-byte v2, v1, v3

    const/16 v3, 0xb7

    aput-byte v5, v1, v3

    const/16 v3, 0xb8

    aput-byte v6, v1, v3

    .line 1865
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->surSocWarn:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v5, 0xb9

    aput-byte v3, v1, v5

    const/16 v3, 0xba

    aput-byte v2, v1, v3

    const/16 v3, 0x19

    const/16 v5, 0xbb

    aput-byte v3, v1, v5

    const/16 v3, 0xbc

    const/4 v5, 0x1

    aput-byte v5, v1, v3

    .line 1870
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->tempCount:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v5, 0xbd

    aput-byte v3, v1, v5

    const/16 v3, 0xbe

    aput-byte v2, v1, v3

    const/16 v3, 0x1c

    const/16 v5, 0xbf

    aput-byte v3, v1, v5

    const/16 v3, 0xc0

    const/4 v5, 0x1

    aput-byte v5, v1, v3

    .line 1875
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->lowSocMode:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v5, 0xc1

    aput-byte v3, v1, v5

    const/16 v3, 0xc2

    aput-byte v2, v1, v3

    const/16 v3, 0x1d

    const/16 v5, 0xc3

    aput-byte v3, v1, v5

    const/16 v3, 0xc4

    const/4 v5, 0x1

    aput-byte v5, v1, v3

    .line 1880
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->lowSocValue:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v5, 0xc5

    aput-byte v3, v1, v5

    const/16 v3, 0xc6

    aput-byte v2, v1, v3

    const/16 v3, 0x20

    const/16 v5, 0xc7

    aput-byte v3, v1, v5

    const/16 v3, 0xc8

    const/4 v5, 0x1

    aput-byte v5, v1, v3

    .line 1885
    iget v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->pdmodLoad:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/16 v6, 0xc9

    aput-byte v3, v1, v6

    const/16 v3, 0xd1

    new-array v3, v3, [B

    const/16 v6, -0x1e

    aput-byte v6, v3, v2

    int-to-byte v6, v2

    aput-byte v6, v3, v5

    int-to-byte v5, v2

    aput-byte v5, v3, v4

    int-to-byte v4, v2

    const/4 v5, 0x3

    aput-byte v4, v3, v5

    const/16 v4, 0xd1

    int-to-byte v4, v4

    const/4 v5, 0x4

    aput-byte v4, v3, v5

    int-to-byte v4, v2

    const/4 v5, 0x5

    aput-byte v4, v3, v5

    const/16 v4, 0xca

    int-to-byte v4, v4

    const/4 v5, 0x6

    aput-byte v4, v3, v5

    const/16 v4, 0xca

    .line 1896
    invoke-static {v1, v2, v3, v10, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3
.end method

.method public getBmsStateInfo()[B
    .locals 23

    move-object/from16 v0, p0

    const/16 v1, 0x400

    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte v2, v1, v2

    const/16 v3, -0x56

    const/4 v4, 0x1

    aput-byte v3, v1, v4

    const/4 v3, 0x2

    const/4 v5, 0x4

    aput-byte v5, v1, v3

    .line 1227
    iget v6, v0, Lcom/mtxny/ibms/bean/BmsInfo;->warnInfo:I

    shr-int/lit8 v7, v6, 0x18

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/4 v8, 0x3

    aput-byte v7, v1, v8

    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v1, v5

    shr-int/lit8 v7, v6, 0x8

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/4 v9, 0x5

    aput-byte v7, v1, v9

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/4 v7, 0x6

    aput-byte v6, v1, v7

    const/4 v6, 0x7

    aput-byte v2, v1, v6

    const/16 v10, 0x8

    aput-byte v4, v1, v10

    const/16 v11, 0x9

    aput-byte v4, v1, v11

    .line 1236
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->batType:I

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    const/16 v13, 0xa

    aput-byte v12, v1, v13

    const/16 v12, 0xb

    aput-byte v2, v1, v12

    const/16 v14, 0xc

    aput-byte v3, v1, v14

    const/16 v15, 0xd

    aput-byte v4, v1, v15

    .line 1242
    iget v15, v0, Lcom/mtxny/ibms/bean/BmsInfo;->workState:I

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    const/16 v16, 0xe

    aput-byte v15, v1, v16

    const/16 v15, 0xf

    aput-byte v2, v1, v15

    const/16 v17, 0x10

    aput-byte v8, v1, v17

    const/16 v18, 0x11

    aput-byte v4, v1, v18

    .line 1248
    iget v8, v0, Lcom/mtxny/ibms/bean/BmsInfo;->batNum:I

    and-int/lit16 v15, v8, 0xff

    int-to-byte v15, v15

    const/16 v19, 0x12

    aput-byte v15, v1, v19

    const/16 v15, 0x13

    aput-byte v2, v1, v15

    const/16 v20, 0x14

    aput-byte v5, v1, v20

    mul-int/lit8 v8, v8, 0x2

    int-to-byte v8, v8

    const/16 v20, 0x15

    aput-byte v8, v1, v20

    const/16 v8, 0x16

    const/4 v15, 0x0

    .line 1254
    :goto_0
    iget v14, v0, Lcom/mtxny/ibms/bean/BmsInfo;->batNum:I

    if-ge v15, v14, :cond_0

    add-int/lit8 v14, v8, 0x1

    .line 1255
    iget-object v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->voltArray:[B

    mul-int/lit8 v21, v15, 0x2

    aget-byte v22, v12, v21

    aput-byte v22, v1, v8

    add-int/lit8 v8, v14, 0x1

    add-int/lit8 v21, v21, 0x1

    .line 1256
    aget-byte v12, v12, v21

    aput-byte v12, v1, v14

    add-int/lit8 v15, v15, 0x1

    const/16 v12, 0xb

    goto :goto_0

    :cond_0
    add-int/lit8 v12, v8, 0x1

    .line 1260
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1261
    aput-byte v9, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1262
    aput-byte v3, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1263
    iget v14, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltH:I

    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    aput-byte v15, v1, v12

    add-int/lit8 v12, v8, 0x1

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    .line 1264
    aput-byte v14, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1267
    aput-byte v2, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1268
    aput-byte v7, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1269
    aput-byte v3, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1270
    iget v14, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltL:I

    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    aput-byte v15, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    .line 1271
    aput-byte v14, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1274
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1275
    aput-byte v6, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1276
    aput-byte v3, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1277
    iget v14, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltDifH:I

    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    aput-byte v15, v1, v12

    add-int/lit8 v12, v8, 0x1

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    .line 1278
    aput-byte v14, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1281
    aput-byte v2, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1282
    aput-byte v10, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1283
    aput-byte v5, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1284
    iget v14, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sOvNum:I

    shr-int/lit8 v15, v14, 0x18

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    aput-byte v15, v1, v8

    add-int/lit8 v8, v12, 0x1

    shr-int/lit8 v15, v14, 0x10

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    .line 1285
    aput-byte v15, v1, v12

    add-int/lit8 v12, v8, 0x1

    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    int-to-byte v15, v15

    .line 1286
    aput-byte v15, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    .line 1287
    aput-byte v14, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1290
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    .line 1291
    aput-byte v11, v1, v12

    add-int/lit8 v11, v8, 0x1

    .line 1292
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1293
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->sUvNum:I

    shr-int/lit8 v14, v12, 0x18

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    aput-byte v14, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v14, v12, 0x10

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    .line 1294
    aput-byte v14, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v14, v12, 0x8

    and-int/lit16 v14, v14, 0xff

    int-to-byte v14, v14

    .line 1295
    aput-byte v14, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1296
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1299
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1300
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1301
    aput-byte v3, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1302
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->volt:I

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1303
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1306
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0xb

    .line 1307
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1308
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1309
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ovNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1310
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1311
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1312
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1315
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0xc

    .line 1316
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1317
    aput-byte v5, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1318
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->uvNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1319
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1320
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1321
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1324
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0xd

    .line 1325
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1326
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1327
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chCur:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1328
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1329
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1330
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1333
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1334
    aput-byte v16, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1335
    aput-byte v5, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1336
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1337
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1338
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1339
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1342
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0xf

    .line 1343
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1344
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1345
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChCur:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1346
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1347
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1348
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1351
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1352
    aput-byte v17, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1353
    aput-byte v5, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1354
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1355
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1356
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1357
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1360
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1361
    aput-byte v18, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1362
    aput-byte v4, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1363
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtState:I

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1366
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1367
    aput-byte v19, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1368
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1369
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1370
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1371
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1372
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1375
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x13

    .line 1376
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1377
    aput-byte v4, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1378
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtState:I

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1381
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x14

    .line 1382
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1383
    aput-byte v5, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1384
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1385
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1386
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1387
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1390
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x15

    .line 1391
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1392
    aput-byte v4, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1393
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->shortPtState:I

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1396
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x16

    .line 1397
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1398
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1399
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->shortPtNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1400
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1401
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1402
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1405
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x17

    .line 1406
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1407
    aput-byte v4, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1408
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceType:I

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1411
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x18

    .line 1412
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1413
    aput-byte v4, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1414
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceState:I

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1417
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x19

    .line 1418
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1419
    aput-byte v5, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1420
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceInfo:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1421
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1422
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1423
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1426
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x1a

    .line 1427
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1428
    aput-byte v3, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1429
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->loopNum:I

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1430
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1433
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x1b

    .line 1434
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1435
    aput-byte v3, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1436
    iget-short v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->mosTmp:S

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1437
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1440
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x1c

    .line 1441
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1442
    aput-byte v3, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1443
    iget-short v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1Tmp:S

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1444
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1447
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x1d

    .line 1448
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1449
    aput-byte v3, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1450
    iget-short v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2Tmp:S

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1451
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1454
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x1e

    .line 1455
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1456
    aput-byte v3, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1457
    iget-short v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1Tmp:S

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1458
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1461
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x1f

    .line 1462
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1463
    aput-byte v3, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1464
    iget-short v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2Tmp:S

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1465
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1468
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x20

    .line 1469
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1470
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1471
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvTmpNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1472
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1473
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1474
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1477
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x21

    .line 1478
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1479
    aput-byte v5, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1480
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chUnTmpNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1481
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1482
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1483
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1486
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x22

    .line 1487
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1488
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1489
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvTmpNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1490
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1491
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1492
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1495
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x23

    .line 1496
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1497
    aput-byte v5, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1498
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dChUnTmpNum:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1499
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1500
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1501
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1504
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x24

    .line 1505
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1506
    aput-byte v5, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1507
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->standCap:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1508
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1509
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1510
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1513
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x25

    .line 1514
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1515
    aput-byte v5, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1516
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->surSoc:I

    shr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1517
    aput-byte v13, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 1518
    aput-byte v13, v1, v8

    add-int/lit8 v8, v11, 0x1

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1519
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1522
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x26

    .line 1523
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1524
    aput-byte v4, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1525
    iget v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->soc:I

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1528
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, 0x27

    .line 1529
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1530
    iget-object v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->fcDate:[B

    array-length v13, v12

    int-to-byte v13, v13

    aput-byte v13, v1, v8

    .line 1531
    array-length v8, v12

    invoke-static {v12, v2, v1, v11, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1532
    iget-object v8, v0, Lcom/mtxny/ibms/bean/BmsInfo;->fcDate:[B

    array-length v8, v8

    add-int/2addr v11, v8

    add-int/lit8 v8, v11, 0x1

    .line 1535
    aput-byte v2, v1, v11

    add-int/lit8 v11, v8, 0x1

    const/16 v12, 0x28

    .line 1536
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1537
    iget-object v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->fcInfo:[B

    array-length v13, v12

    int-to-byte v13, v13

    aput-byte v13, v1, v11

    .line 1538
    array-length v11, v12

    invoke-static {v12, v2, v1, v8, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1539
    iget-object v11, v0, Lcom/mtxny/ibms/bean/BmsInfo;->fcInfo:[B

    array-length v11, v11

    add-int/2addr v8, v11

    .line 1542
    iget-short v11, v0, Lcom/mtxny/ibms/bean/BmsInfo;->relayState:S

    if-lez v11, :cond_1

    add-int/lit8 v12, v8, 0x1

    .line 1543
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    const/16 v13, 0x60

    .line 1544
    aput-byte v13, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1545
    aput-byte v4, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 1546
    aput-byte v11, v1, v12

    .line 1549
    :cond_1
    iget-short v11, v0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarter:S

    if-lez v11, :cond_2

    add-int/lit8 v12, v8, 0x1

    .line 1550
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    const/16 v13, 0x61

    .line 1551
    aput-byte v13, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1552
    aput-byte v3, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 1553
    aput-byte v11, v1, v12

    add-int/lit8 v11, v8, 0x1

    .line 1554
    iget-short v12, v0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarterFlag:S

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v8

    move v8, v11

    .line 1557
    :cond_2
    iget-short v11, v0, Lcom/mtxny/ibms/bean/BmsInfo;->accLoad:S

    if-lez v11, :cond_3

    add-int/lit8 v12, v8, 0x1

    .line 1558
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    const/16 v13, 0x62

    .line 1559
    aput-byte v13, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1560
    aput-byte v4, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 1561
    aput-byte v11, v1, v12

    .line 1564
    :cond_3
    iget-short v11, v0, Lcom/mtxny/ibms/bean/BmsInfo;->preHeat:S

    if-lez v11, :cond_4

    add-int/lit8 v12, v8, 0x1

    .line 1565
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    const/16 v13, 0x63

    .line 1566
    aput-byte v13, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1567
    aput-byte v4, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 1568
    aput-byte v11, v1, v12

    .line 1571
    :cond_4
    iget-short v11, v0, Lcom/mtxny/ibms/bean/BmsInfo;->dchRelayState:S

    if-lez v11, :cond_5

    add-int/lit8 v12, v8, 0x1

    .line 1572
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    const/16 v13, 0x64

    .line 1573
    aput-byte v13, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1574
    aput-byte v4, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 1575
    aput-byte v11, v1, v12

    .line 1578
    :cond_5
    iget-short v11, v0, Lcom/mtxny/ibms/bean/BmsInfo;->chRelayState:S

    if-lez v11, :cond_6

    add-int/lit8 v12, v8, 0x1

    .line 1579
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    const/16 v13, 0x65

    .line 1580
    aput-byte v13, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1581
    aput-byte v4, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 1582
    aput-byte v11, v1, v12

    .line 1586
    :cond_6
    iget-short v11, v0, Lcom/mtxny/ibms/bean/BmsInfo;->lightP:S

    if-lez v11, :cond_7

    add-int/lit8 v12, v8, 0x1

    .line 1587
    aput-byte v2, v1, v8

    add-int/lit8 v8, v12, 0x1

    const/16 v13, 0x66

    .line 1588
    aput-byte v13, v1, v12

    add-int/lit8 v12, v8, 0x1

    .line 1589
    aput-byte v4, v1, v8

    add-int/lit8 v8, v12, 0x1

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 1590
    aput-byte v11, v1, v12

    :cond_7
    add-int/lit8 v11, v8, 0x1

    .line 1594
    aput-byte v2, v1, v8

    add-int/lit8 v8, v11, 0x1

    const/16 v12, -0x51

    .line 1595
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    .line 1596
    aput-byte v10, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1597
    iget v10, v0, Lcom/mtxny/ibms/bean/BmsInfo;->warnFlag1:I

    shr-int/lit8 v12, v10, 0x18

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v12, v10, 0x10

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1598
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v12, v10, 0x8

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1599
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    .line 1600
    aput-byte v10, v1, v8

    add-int/lit8 v8, v11, 0x1

    .line 1601
    iget v10, v0, Lcom/mtxny/ibms/bean/BmsInfo;->warnFlag2:I

    shr-int/lit8 v12, v10, 0x18

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    shr-int/lit8 v12, v10, 0x10

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1602
    aput-byte v12, v1, v8

    add-int/lit8 v8, v11, 0x1

    shr-int/lit8 v12, v10, 0x8

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1603
    aput-byte v12, v1, v11

    add-int/lit8 v11, v8, 0x1

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    .line 1604
    aput-byte v10, v1, v8

    add-int/lit8 v8, v11, 0x7

    .line 1607
    new-array v10, v8, [B

    const/16 v12, -0x1f

    .line 1609
    aput-byte v12, v10, v2

    shr-int/lit8 v12, v8, 0x18

    and-int/lit16 v12, v12, 0xff

    int-to-byte v12, v12

    .line 1610
    aput-byte v12, v10, v4

    shr-int/lit8 v4, v8, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 1611
    aput-byte v4, v10, v3

    shr-int/lit8 v3, v8, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    const/4 v4, 0x3

    .line 1612
    aput-byte v3, v10, v4

    and-int/lit16 v3, v8, 0xff

    int-to-byte v3, v3

    .line 1613
    aput-byte v3, v10, v5

    shr-int/lit8 v3, v11, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    .line 1614
    aput-byte v3, v10, v9

    and-int/lit16 v3, v11, 0xff

    int-to-byte v3, v3

    .line 1615
    aput-byte v3, v10, v7

    .line 1616
    invoke-static {v1, v2, v10, v6, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v10
.end method

.method public getBmsStateInfoE9()[B
    .locals 10

    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 1163
    iget-short v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->relayState:S

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-lez v1, :cond_0

    aput-byte v5, v0, v5

    const/16 v7, 0x60

    aput-byte v7, v0, v6

    aput-byte v6, v0, v4

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, v0, v3

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1170
    :goto_0
    iget-short v7, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarter:S

    if-lez v7, :cond_1

    add-int/lit8 v8, v1, 0x1

    .line 1171
    aput-byte v5, v0, v1

    add-int/lit8 v1, v8, 0x1

    const/16 v9, 0x61

    .line 1172
    aput-byte v9, v0, v8

    add-int/lit8 v8, v1, 0x1

    .line 1173
    aput-byte v4, v0, v1

    add-int/lit8 v1, v8, 0x1

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    .line 1174
    aput-byte v7, v0, v8

    add-int/lit8 v7, v1, 0x1

    .line 1175
    iget-short v8, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarterFlag:S

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v0, v1

    move v1, v7

    .line 1178
    :cond_1
    iget-short v7, p0, Lcom/mtxny/ibms/bean/BmsInfo;->accLoad:S

    if-lez v7, :cond_2

    add-int/lit8 v8, v1, 0x1

    .line 1179
    aput-byte v5, v0, v1

    add-int/lit8 v1, v8, 0x1

    const/16 v9, 0x62

    .line 1180
    aput-byte v9, v0, v8

    add-int/lit8 v8, v1, 0x1

    .line 1181
    aput-byte v6, v0, v1

    add-int/lit8 v1, v8, 0x1

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    .line 1182
    aput-byte v7, v0, v8

    .line 1185
    :cond_2
    iget-short v7, p0, Lcom/mtxny/ibms/bean/BmsInfo;->preHeat:S

    if-lez v7, :cond_3

    add-int/lit8 v8, v1, 0x1

    .line 1186
    aput-byte v5, v0, v1

    add-int/lit8 v1, v8, 0x1

    const/16 v9, 0x63

    .line 1187
    aput-byte v9, v0, v8

    add-int/lit8 v8, v1, 0x1

    .line 1188
    aput-byte v6, v0, v1

    add-int/lit8 v1, v8, 0x1

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    .line 1189
    aput-byte v7, v0, v8

    .line 1192
    :cond_3
    iget-short v7, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dchRelayState:S

    if-lez v7, :cond_4

    add-int/lit8 v8, v1, 0x1

    .line 1193
    aput-byte v5, v0, v1

    add-int/lit8 v1, v8, 0x1

    const/16 v9, 0x64

    .line 1194
    aput-byte v9, v0, v8

    add-int/lit8 v8, v1, 0x1

    .line 1195
    aput-byte v6, v0, v1

    add-int/lit8 v1, v8, 0x1

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    .line 1196
    aput-byte v7, v0, v8

    .line 1199
    :cond_4
    iget-short v7, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chRelayState:S

    if-lez v7, :cond_5

    add-int/lit8 v8, v1, 0x1

    .line 1200
    aput-byte v5, v0, v1

    add-int/lit8 v1, v8, 0x1

    const/16 v9, 0x65

    .line 1201
    aput-byte v9, v0, v8

    add-int/lit8 v8, v1, 0x1

    .line 1202
    aput-byte v6, v0, v1

    add-int/lit8 v1, v8, 0x1

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    .line 1203
    aput-byte v7, v0, v8

    :cond_5
    add-int/lit8 v7, v1, 0x7

    .line 1206
    new-array v8, v7, [B

    const/16 v9, -0x17

    .line 1208
    aput-byte v9, v8, v5

    shr-int/lit8 v9, v7, 0x18

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    .line 1209
    aput-byte v9, v8, v6

    shr-int/lit8 v6, v7, 0x10

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    .line 1210
    aput-byte v6, v8, v4

    shr-int/lit8 v4, v7, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 1211
    aput-byte v4, v8, v3

    const/4 v3, 0x5

    and-int/lit16 v4, v7, 0xff

    int-to-byte v4, v4

    .line 1212
    aput-byte v4, v8, v2

    const/4 v2, 0x6

    shr-int/lit8 v4, v1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 1213
    aput-byte v4, v8, v3

    and-int/lit16 v3, v1, 0xff

    int-to-byte v3, v3

    .line 1214
    aput-byte v3, v8, v2

    const/4 v2, 0x7

    .line 1215
    invoke-static {v0, v5, v8, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v8
.end method

.method public getBmsStateInfoEE()[B
    .locals 13

    const/16 v0, 0x400

    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte v1, v0, v1

    const/16 v2, -0x57

    const/4 v3, 0x1

    aput-byte v2, v0, v3

    const/16 v2, 0x8

    const/4 v4, 0x2

    aput-byte v2, v0, v4

    .line 1119
    iget-byte v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->protocolCharge:B

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    const/4 v6, 0x3

    aput-byte v5, v0, v6

    .line 1120
    iget-byte v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sharkhand:B

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    const/4 v7, 0x4

    aput-byte v5, v0, v7

    const/4 v5, 0x5

    aput-byte v1, v0, v5

    const/4 v8, 0x6

    aput-byte v1, v0, v8

    .line 1123
    iget v9, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addflag:I

    shr-int/lit8 v10, v9, 0x18

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    const/4 v11, 0x7

    aput-byte v10, v0, v11

    shr-int/lit8 v10, v9, 0x10

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    aput-byte v10, v0, v2

    shr-int/lit8 v10, v9, 0x8

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    const/16 v12, 0x9

    aput-byte v10, v0, v12

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    const/16 v10, 0xa

    aput-byte v9, v0, v10

    .line 1127
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "---getBmsStateInfoEE addflag="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addflag:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "nettest"

    invoke-static {v10, v9}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v9, 0xb

    aput-byte v1, v0, v9

    const/16 v9, -0x55

    const/16 v10, 0xc

    aput-byte v9, v0, v10

    const/16 v9, 0xd

    aput-byte v7, v0, v9

    .line 1132
    iget v9, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addFlag2:I

    and-int/lit16 v10, v9, 0xff

    int-to-byte v10, v10

    const/16 v12, 0xe

    aput-byte v10, v0, v12

    const/16 v10, 0xf

    aput-byte v1, v0, v10

    const/16 v10, 0x10

    aput-byte v1, v0, v10

    const/16 v10, 0x11

    aput-byte v1, v0, v10

    const/16 v10, 0x12

    aput-byte v1, v0, v10

    const/16 v10, -0x54

    const/16 v12, 0x13

    aput-byte v10, v0, v12

    const/16 v10, 0x14

    aput-byte v7, v0, v10

    shr-int/lit8 v10, v9, 0x18

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    const/16 v12, 0x15

    aput-byte v10, v0, v12

    shr-int/lit8 v10, v9, 0x10

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    const/16 v12, 0x16

    aput-byte v10, v0, v12

    shr-int/lit8 v2, v9, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    const/16 v9, 0x17

    aput-byte v2, v0, v9

    const/16 v2, 0x18

    aput-byte v1, v0, v2

    const/16 v2, 0x20

    new-array v9, v2, [B

    const/16 v10, -0x12

    aput-byte v10, v9, v1

    int-to-byte v10, v1

    aput-byte v10, v9, v3

    int-to-byte v3, v1

    aput-byte v3, v9, v4

    int-to-byte v3, v1

    aput-byte v3, v9, v6

    int-to-byte v2, v2

    aput-byte v2, v9, v7

    int-to-byte v2, v1

    aput-byte v2, v9, v5

    const/16 v2, 0x19

    int-to-byte v3, v2

    aput-byte v3, v9, v8

    .line 1154
    invoke-static {v0, v1, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v9
.end method

.method public resetBmsInfo()V
    .locals 3

    const/4 v0, 0x0

    .line 1901
    iput-boolean v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->isBtConnect:Z

    .line 1902
    iput-boolean v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->isBleConnect:Z

    const/16 v1, 0x11

    new-array v1, v1, [B

    .line 1904
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->imei:[B

    const/16 v1, 0x14

    new-array v1, v1, [B

    .line 1905
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->iccid:[B

    const/16 v1, 0xc

    new-array v1, v1, [B

    .line 1906
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->deviceId:[B

    .line 1907
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->simState:I

    .line 1908
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gsmSingal:I

    .line 1909
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->netState:I

    .line 1910
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gpsCount:I

    .line 1911
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gpsFixed:I

    .line 1912
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->epoState:I

    const/16 v1, 0x40

    new-array v1, v1, [B

    .line 1913
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ipInfo:[B

    .line 1914
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnInfo:I

    .line 1916
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->volt:I

    .line 1917
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->soc:I

    .line 1918
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtState:I

    .line 1919
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtState:I

    .line 1920
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chCur:I

    .line 1921
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChCur:I

    .line 1922
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosTmp:S

    .line 1923
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->standCap:I

    .line 1924
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->surSoc:I

    .line 1925
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1Tmp:S

    .line 1926
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2Tmp:S

    .line 1927
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1Tmp:S

    .line 1928
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2Tmp:S

    .line 1929
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceState:I

    .line 1930
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceType:I

    .line 1931
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->loopNum:I

    .line 1932
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batNum:I

    .line 1933
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batType:I

    .line 1934
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->workState:I

    .line 1935
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->shortPtState:I

    const/16 v1, 0x10

    new-array v1, v1, [B

    .line 1936
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->fcDate:[B

    const/16 v1, 0x80

    new-array v2, v1, [B

    .line 1937
    iput-object v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->version:[B

    new-array v2, v1, [B

    .line 1938
    iput-object v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->fcInfo:[B

    .line 1939
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltH:I

    .line 1940
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltL:I

    .line 1941
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltDifH:I

    .line 1942
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceInfo:I

    new-array v1, v1, [B

    .line 1943
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->voltArray:[B

    .line 1945
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chSwith:I

    .line 1946
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChSwith:I

    .line 1948
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sOvNum:I

    .line 1949
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sUvNum:I

    .line 1950
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ovNum:I

    .line 1951
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->uvNum:I

    .line 1952
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurNum:I

    .line 1953
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurNum:I

    .line 1954
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtNum:I

    .line 1955
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtNum:I

    .line 1956
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvTmpNum:I

    .line 1957
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chUnTmpNum:I

    .line 1958
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvTmpNum:I

    .line 1959
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChUnTmpNum:I

    .line 1960
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->shortPtNum:I

    .line 1963
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sChPtVolt:I

    .line 1964
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sChReVolt:I

    .line 1965
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sDchPtVolt:I

    .line 1966
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sDchReVolt:I

    .line 1967
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sDifVoltPt:I

    .line 1968
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtVolt:I

    .line 1969
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chReVolt:I

    .line 1970
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtVolt:I

    .line 1971
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChReVolt:I

    .line 1972
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->secChPtVolt:I

    .line 1973
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->secDchPtVolt:I

    .line 1974
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->standCapSet:I

    .line 1975
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->standCur:I

    .line 1976
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceSwith:I

    .line 1977
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceVolt:I

    .line 1978
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceCur:I

    .line 1981
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->surSocWarn:I

    .line 1984
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosOvPtTmp:S

    .line 1985
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosOvReTmp:S

    .line 1986
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosUnPtTmp:S

    .line 1987
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosUnReTmp:S

    .line 1989
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1OvPtTmp:S

    .line 1990
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1OvReTmp:S

    .line 1991
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1UnPtTmp:S

    .line 1992
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1UnReTmp:S

    .line 1993
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2OvPtTmp:S

    .line 1994
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2OvReTmp:S

    .line 1995
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2UnPtTmp:S

    .line 1996
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2UnReTmp:S

    .line 1997
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1OvPtTmp:S

    .line 1998
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1OvReTmp:S

    .line 1999
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1UnPtTmp:S

    .line 2000
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1UnReTmp:S

    .line 2001
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2OvPtTmp:S

    .line 2002
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2OvReTmp:S

    .line 2003
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2UnPtTmp:S

    .line 2004
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2UnReTmp:S

    .line 2007
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL1:I

    .line 2008
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL1:I

    .line 2009
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL1:I

    .line 2010
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL2:I

    .line 2011
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL2:I

    .line 2012
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL2:I

    .line 2013
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL3:I

    .line 2014
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL3:I

    .line 2015
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL3:I

    .line 2017
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL1:I

    .line 2018
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL1:I

    .line 2019
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL1:I

    .line 2020
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL2:I

    .line 2021
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL2:I

    .line 2022
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL2:I

    .line 2023
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL3:I

    .line 2024
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL3:I

    .line 2025
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL3:I

    .line 2027
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarter:S

    .line 2028
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarterFlag:S

    .line 2030
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->relayState:S

    .line 2031
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dchRelayState:S

    .line 2032
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chRelayState:S

    .line 2034
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->preHeat:S

    .line 2035
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->accLoad:S

    .line 2036
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->lightP:S

    .line 2037
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnFlag1:I

    .line 2038
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnFlag2:I

    const-string v1, ""

    .line 2039
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->btName:Ljava/lang/String;

    .line 2041
    iput-object v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->strBtCode:Ljava/lang/String;

    const/4 v1, -0x1

    .line 2042
    iput-byte v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sharkhand:B

    .line 2043
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addflag:I

    .line 2044
    iput v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addFlag2:I

    .line 2045
    iput-byte v1, p0, Lcom/mtxny/ibms/bean/BmsInfo;->protocolCharge:B

    return-void
.end method

.method public resetDeviceId()V
    .locals 1

    const/16 v0, 0xc

    new-array v0, v0, [B

    .line 181
    iput-object v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->deviceId:[B

    const/4 v0, 0x0

    .line 182
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarter:S

    .line 183
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarterFlag:S

    .line 184
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->relayState:S

    .line 185
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chRelayState:S

    .line 186
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dchRelayState:S

    .line 187
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->preHeat:S

    .line 188
    iput-short v0, p0, Lcom/mtxny/ibms/bean/BmsInfo;->accLoad:S

    return-void
.end method

.method public setBmsSettingInfo([BI)V
    .locals 8

    const/4 v0, 0x1

    .line 744
    aget-byte v1, p1, v0

    const/4 v2, 0x2

    aget-byte v3, p1, v2

    invoke-static {v1, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v1

    const/16 v3, 0x1100

    if-ne v1, v3, :cond_5

    const/4 v1, 0x4

    .line 749
    aget-byte v3, p1, v1

    const/4 v4, 0x5

    aget-byte v4, p1, v4

    invoke-static {v3, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v3

    if-lt v3, p2, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x6

    :goto_0
    add-int/lit8 v4, p2, -0x1

    if-ge v3, v4, :cond_5

    .line 755
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    add-int/lit8 v3, v3, 0x2

    const/16 v5, 0x1c

    if-eq v4, v5, :cond_4

    const/16 v5, 0x1d

    if-eq v4, v5, :cond_3

    const/16 v5, 0x20

    if-eq v4, v5, :cond_2

    packed-switch v4, :pswitch_data_0

    .line 951
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    if-gtz v4, :cond_1

    return-void

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :pswitch_0
    add-int/lit8 v3, v3, 0x1

    .line 932
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->tempCount:I

    goto/16 :goto_3

    :pswitch_1
    add-int/lit8 v3, v3, 0x1

    .line 927
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->surSocWarn:I

    goto/16 :goto_3

    :pswitch_2
    add-int/lit8 v3, v3, 0x1

    .line 922
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChSwith:I

    goto/16 :goto_3

    :pswitch_3
    add-int/lit8 v3, v3, 0x1

    .line 917
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chSwith:I

    goto/16 :goto_3

    :pswitch_4
    add-int/lit8 v3, v3, 0x1

    .line 912
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceCur:I

    goto/16 :goto_2

    :pswitch_5
    add-int/lit8 v3, v3, 0x1

    .line 907
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceVolt:I

    goto/16 :goto_2

    :pswitch_6
    add-int/lit8 v3, v3, 0x1

    .line 902
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceSwith:I

    goto/16 :goto_3

    :pswitch_7
    add-int/lit8 v3, v3, 0x1

    .line 897
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->standCur:I

    goto/16 :goto_2

    :pswitch_8
    add-int/lit8 v3, v3, 0x1

    .line 892
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->standCapSet:I

    add-int/2addr v3, v1

    goto/16 :goto_0

    .line 860
    :pswitch_9
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 863
    aget-byte v5, p1, v3

    add-int/lit8 v6, v3, 0x1

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    int-to-short v5, v5

    iput-short v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosOvPtTmp:S

    add-int/lit8 v5, v3, 0x2

    .line 864
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x3

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    int-to-short v5, v5

    iput-short v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosOvReTmp:S

    add-int/lit8 v5, v3, 0x4

    .line 865
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x5

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    int-to-short v5, v5

    iput-short v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosUnPtTmp:S

    add-int/lit8 v5, v3, 0x6

    .line 866
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x7

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    int-to-short v5, v5

    iput-short v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosUnReTmp:S

    add-int/lit8 v5, v3, 0x8

    .line 868
    aget-byte v6, p1, v5

    add-int/lit8 v7, v5, 0x1

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1OvPtTmp:S

    add-int/lit8 v6, v5, 0x2

    .line 869
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x3

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1OvReTmp:S

    add-int/lit8 v6, v5, 0x4

    .line 870
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x5

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1UnPtTmp:S

    add-int/lit8 v6, v5, 0x6

    .line 871
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x7

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1UnReTmp:S

    add-int/lit8 v5, v5, 0x8

    .line 873
    aget-byte v6, p1, v5

    add-int/lit8 v7, v5, 0x1

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2OvPtTmp:S

    add-int/lit8 v6, v5, 0x2

    .line 874
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x3

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2OvReTmp:S

    add-int/lit8 v6, v5, 0x4

    .line 875
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x5

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2UnPtTmp:S

    add-int/lit8 v6, v5, 0x6

    .line 876
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x7

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2UnReTmp:S

    add-int/lit8 v5, v5, 0x8

    .line 878
    aget-byte v6, p1, v5

    add-int/lit8 v7, v5, 0x1

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1OvPtTmp:S

    add-int/lit8 v6, v5, 0x2

    .line 879
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x3

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1OvReTmp:S

    add-int/lit8 v6, v5, 0x4

    .line 880
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x5

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1UnPtTmp:S

    add-int/lit8 v6, v5, 0x6

    .line 881
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x7

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1UnReTmp:S

    add-int/lit8 v5, v5, 0x8

    .line 883
    aget-byte v6, p1, v5

    add-int/lit8 v7, v5, 0x1

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2OvPtTmp:S

    add-int/lit8 v6, v5, 0x2

    .line 884
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x3

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2OvReTmp:S

    add-int/lit8 v6, v5, 0x4

    .line 885
    aget-byte v6, p1, v6

    add-int/lit8 v7, v5, 0x5

    aget-byte v7, p1, v7

    invoke-static {v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v6

    int-to-short v6, v6

    iput-short v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2UnPtTmp:S

    add-int/lit8 v6, v5, 0x6

    .line 886
    aget-byte v6, p1, v6

    add-int/lit8 v5, v5, 0x7

    aget-byte v5, p1, v5

    invoke-static {v6, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    int-to-short v5, v5

    iput-short v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2UnReTmp:S

    goto/16 :goto_1

    .line 843
    :pswitch_a
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 845
    aget-byte v5, p1, v3

    add-int/lit8 v6, v3, 0x1

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL1:I

    add-int/lit8 v5, v3, 0x2

    .line 846
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x3

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL1:I

    add-int/lit8 v5, v3, 0x4

    .line 847
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x5

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL1:I

    add-int/lit8 v5, v3, 0x6

    .line 849
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x7

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL2:I

    add-int/lit8 v5, v3, 0x8

    .line 850
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x9

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL2:I

    add-int/lit8 v5, v3, 0xa

    .line 851
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0xb

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL2:I

    add-int/lit8 v5, v3, 0xc

    .line 853
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0xd

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvPtCurL3:I

    add-int/lit8 v5, v3, 0xe

    .line 854
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0xf

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurDtL3:I

    add-int/lit8 v5, v3, 0x10

    .line 855
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x11

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurRtL3:I

    goto/16 :goto_1

    .line 824
    :pswitch_b
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 827
    aget-byte v5, p1, v3

    add-int/lit8 v6, v3, 0x1

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL1:I

    add-int/lit8 v5, v3, 0x2

    .line 828
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x3

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL1:I

    add-int/lit8 v5, v3, 0x4

    .line 829
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x5

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL1:I

    add-int/lit8 v5, v3, 0x6

    .line 831
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x7

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL2:I

    add-int/lit8 v5, v3, 0x8

    .line 832
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x9

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL2:I

    add-int/lit8 v5, v3, 0xa

    .line 833
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0xb

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL2:I

    add-int/lit8 v5, v3, 0xc

    .line 835
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0xd

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvPtCurL3:I

    add-int/lit8 v5, v3, 0xe

    .line 836
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0xf

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurDtL3:I

    add-int/lit8 v5, v3, 0x10

    .line 837
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x11

    aget-byte v6, p1, v6

    invoke-static {v5, v6}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurRtL3:I

    :goto_1
    add-int/2addr v3, v4

    goto/16 :goto_0

    :pswitch_c
    add-int/lit8 v3, v3, 0x1

    .line 820
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->secDchPtVolt:I

    goto/16 :goto_2

    :pswitch_d
    add-int/lit8 v3, v3, 0x1

    .line 815
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->secChPtVolt:I

    goto/16 :goto_2

    :pswitch_e
    add-int/lit8 v3, v3, 0x1

    .line 810
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChReVolt:I

    goto/16 :goto_2

    :pswitch_f
    add-int/lit8 v3, v3, 0x1

    .line 805
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtVolt:I

    goto :goto_2

    :pswitch_10
    add-int/lit8 v3, v3, 0x1

    .line 800
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chReVolt:I

    goto :goto_2

    :pswitch_11
    add-int/lit8 v3, v3, 0x1

    .line 795
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtVolt:I

    goto :goto_2

    :pswitch_12
    add-int/lit8 v3, v3, 0x1

    .line 790
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sDifVoltPt:I

    goto :goto_2

    :pswitch_13
    add-int/lit8 v3, v3, 0x1

    .line 785
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sDchReVolt:I

    goto :goto_2

    :pswitch_14
    add-int/lit8 v3, v3, 0x1

    .line 780
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sDchPtVolt:I

    goto :goto_2

    :pswitch_15
    add-int/lit8 v3, v3, 0x1

    .line 775
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sChReVolt:I

    goto :goto_2

    :pswitch_16
    add-int/lit8 v3, v3, 0x1

    .line 770
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sChPtVolt:I

    :goto_2
    add-int/2addr v3, v2

    goto/16 :goto_0

    :pswitch_17
    add-int/lit8 v3, v3, 0x1

    .line 765
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batNum:I

    goto :goto_3

    :pswitch_18
    add-int/lit8 v3, v3, 0x1

    .line 760
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batType:I

    :goto_3
    add-int/2addr v3, v0

    goto/16 :goto_0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 947
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->pdmodLoad:I

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 942
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->lowSocValue:I

    goto :goto_3

    :cond_4
    add-int/lit8 v3, v3, 0x1

    .line 937
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->lowSocMode:I

    goto :goto_3

    :cond_5
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setBmsSettingInfoHard([BI)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_0
    :goto_0
    add-int/lit8 v2, p2, -0x1

    if-ge v1, v2, :cond_e

    .line 968
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    add-int/lit8 v1, v1, 0x2

    const/4 v3, 0x2

    if-eq v2, v0, :cond_d

    if-eq v2, v3, :cond_c

    const/4 v4, 0x5

    if-eq v2, v4, :cond_b

    const/4 v4, 0x6

    if-eq v2, v4, :cond_a

    const/16 v4, 0xc

    if-eq v2, v4, :cond_9

    const v4, 0xd100

    if-eq v2, v4, :cond_8

    const/16 v4, 0xe

    if-eq v2, v4, :cond_7

    const/16 v4, 0xf

    if-eq v2, v4, :cond_6

    const/16 v4, 0x11

    if-eq v2, v4, :cond_5

    const/16 v4, 0x12

    if-eq v2, v4, :cond_4

    const/16 v4, 0x20

    if-eq v2, v4, :cond_3

    const/16 v4, 0x21

    if-eq v2, v4, :cond_2

    packed-switch v2, :pswitch_data_0

    .line 1101
    aget-byte v2, p1, v1

    if-gtz v2, :cond_1

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v1, v2

    goto :goto_0

    :pswitch_0
    add-int/lit8 v1, v1, 0x1

    .line 1035
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    int-to-short v2, v2

    iput-short v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1UnPtTmp:S

    goto/16 :goto_2

    :pswitch_1
    add-int/lit8 v1, v1, 0x1

    .line 1030
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    int-to-short v2, v2

    iput-short v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosOvReTmp:S

    goto/16 :goto_2

    :pswitch_2
    add-int/lit8 v1, v1, 0x1

    .line 1025
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batNum:I

    goto :goto_1

    :pswitch_3
    add-int/lit8 v1, v1, 0x1

    .line 1020
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->surSocWarn:I

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 1045
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batType:I

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 1040
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    int-to-short v2, v2

    iput-short v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1UnReTmp:S

    goto/16 :goto_2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    .line 1015
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChSwith:I

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    .line 1010
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chSwith:I

    :goto_1
    add-int/2addr v1, v0

    goto/16 :goto_0

    :cond_6
    add-int/lit8 v1, v1, 0x1

    .line 1005
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    int-to-short v2, v2

    iput-short v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1OvReTmp:S

    goto :goto_2

    :cond_7
    add-int/lit8 v1, v1, 0x1

    .line 1000
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    int-to-short v2, v2

    iput-short v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1OvPtTmp:S

    goto :goto_2

    .line 1096
    :cond_8
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v0, :cond_0

    return-void

    :cond_9
    add-int/lit8 v1, v1, 0x1

    .line 995
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    int-to-short v2, v2

    iput-short v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosOvPtTmp:S

    goto :goto_2

    :cond_a
    add-int/lit8 v1, v1, 0x1

    .line 988
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChReVolt:I

    goto :goto_2

    :cond_b
    add-int/lit8 v1, v1, 0x1

    .line 983
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chReVolt:I

    goto :goto_2

    :cond_c
    add-int/lit8 v1, v1, 0x1

    .line 978
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtVolt:I

    goto :goto_2

    :cond_d
    add-int/lit8 v1, v1, 0x1

    .line 973
    aget-byte v2, p1, v1

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p1, v4

    invoke-static {v2, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtVolt:I

    :goto_2
    add-int/2addr v1, v3

    goto/16 :goto_0

    :cond_e
    return-void

    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setBmsStateInfo([BI)V
    .locals 9

    const/4 v0, 0x1

    .line 197
    aget-byte v1, p1, v0

    const/4 v2, 0x2

    aget-byte v3, p1, v2

    invoke-static {v1, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v1

    const/16 v3, 0x1100

    if-ne v1, v3, :cond_6

    const/4 v1, 0x4

    .line 203
    aget-byte v3, p1, v1

    const/4 v4, 0x5

    aget-byte v4, p1, v4

    invoke-static {v3, v4}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v3

    add-int/2addr v3, v0

    if-eq v3, p2, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x6

    :goto_0
    add-int/lit8 v4, p2, -0x1

    if-ge v3, v4, :cond_6

    .line 209
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    add-int/lit8 v3, v3, 0x2

    const/16 v5, 0x3a

    const/4 v6, 0x0

    if-eq v4, v5, :cond_5

    const/16 v5, 0x50

    if-eq v4, v5, :cond_4

    const/16 v5, 0xaa

    if-eq v4, v5, :cond_3

    const/16 v5, 0xaf

    if-eq v4, v5, :cond_2

    packed-switch v4, :pswitch_data_0

    packed-switch v4, :pswitch_data_1

    packed-switch v4, :pswitch_data_2

    packed-switch v4, :pswitch_data_3

    .line 564
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    if-gtz v4, :cond_1

    return-void

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_3

    :pswitch_0
    add-int/lit8 v3, v3, 0x1

    .line 559
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addFlag2:I

    .line 560
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "--------sendBmsInfoEE  addFlag2="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addFlag2:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "bttest"

    invoke-static {v5, v4}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_1
    add-int/lit8 v3, v3, 0x1

    .line 553
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addflag:I

    or-int/lit8 v4, v4, 0x8

    .line 554
    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->addflag:I

    goto/16 :goto_1

    :pswitch_2
    add-int/lit8 v3, v3, 0x1

    .line 548
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    iput-byte v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sharkhand:B

    goto/16 :goto_4

    :pswitch_3
    add-int/lit8 v3, v3, 0x1

    .line 543
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    iput-byte v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->protocolCharge:B

    goto/16 :goto_4

    :pswitch_4
    add-int/lit8 v3, v3, 0x1

    .line 522
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->lightP:S

    goto/16 :goto_4

    :pswitch_5
    add-int/lit8 v3, v3, 0x1

    .line 512
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chRelayState:S

    goto/16 :goto_4

    :pswitch_6
    add-int/lit8 v3, v3, 0x1

    .line 517
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dchRelayState:S

    goto/16 :goto_4

    :pswitch_7
    add-int/lit8 v3, v3, 0x1

    .line 507
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->preHeat:S

    goto/16 :goto_4

    :pswitch_8
    add-int/lit8 v3, v3, 0x1

    .line 502
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->accLoad:S

    goto/16 :goto_4

    :pswitch_9
    add-int/lit8 v3, v3, 0x1

    .line 496
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarter:S

    add-int/lit8 v4, v3, 0x1

    .line 497
    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->carJumpstarterFlag:S

    goto/16 :goto_2

    :pswitch_a
    add-int/lit8 v3, v3, 0x1

    .line 491
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->relayState:S

    goto/16 :goto_4

    .line 468
    :pswitch_b
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 470
    new-array v5, v4, [B

    iput-object v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ipInfo:[B

    .line 471
    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_3

    .line 461
    :pswitch_c
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 463
    new-array v5, v4, [B

    iput-object v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->version:[B

    .line 464
    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_3

    .line 453
    :pswitch_d
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 455
    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gpsFixed:I

    add-int/lit8 v5, v3, 0x1

    .line 456
    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gpsCount:I

    add-int/lit8 v5, v3, 0x2

    .line 457
    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->epoState:I

    goto/16 :goto_3

    :pswitch_e
    add-int/lit8 v3, v3, 0x1

    .line 449
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->netState:I

    goto/16 :goto_4

    :pswitch_f
    add-int/lit8 v3, v3, 0x1

    .line 444
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gsmSingal:I

    goto/16 :goto_4

    :pswitch_10
    add-int/lit8 v3, v3, 0x1

    .line 439
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->simState:I

    goto/16 :goto_4

    .line 432
    :pswitch_11
    aget-byte v4, p1, v3

    add-int/lit8 v3, v3, 0x1

    .line 434
    iget-object v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->iccid:[B

    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_3

    .line 426
    :pswitch_12
    aget-byte v4, p1, v3

    add-int/lit8 v3, v3, 0x1

    .line 428
    iget-object v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->imei:[B

    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_3

    .line 419
    :pswitch_13
    aget-byte v4, p1, v3

    add-int/lit8 v3, v3, 0x1

    .line 421
    new-array v5, v4, [B

    iput-object v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->fcInfo:[B

    .line 422
    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_3

    .line 412
    :pswitch_14
    aget-byte v4, p1, v3

    add-int/lit8 v3, v3, 0x1

    .line 414
    new-array v5, v4, [B

    iput-object v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->fcDate:[B

    .line 415
    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_3

    :pswitch_15
    add-int/lit8 v3, v3, 0x1

    .line 408
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->soc:I

    goto/16 :goto_4

    :pswitch_16
    add-int/lit8 v3, v3, 0x1

    .line 403
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->surSoc:I

    goto/16 :goto_1

    :pswitch_17
    add-int/lit8 v3, v3, 0x1

    .line 398
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->standCap:I

    goto/16 :goto_1

    :pswitch_18
    add-int/lit8 v3, v3, 0x1

    .line 393
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChUnTmpNum:I

    goto/16 :goto_1

    :pswitch_19
    add-int/lit8 v3, v3, 0x1

    .line 388
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvTmpNum:I

    goto/16 :goto_1

    :pswitch_1a
    add-int/lit8 v3, v3, 0x1

    .line 383
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chUnTmpNum:I

    goto/16 :goto_1

    :pswitch_1b
    add-int/lit8 v3, v3, 0x1

    .line 378
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvTmpNum:I

    goto/16 :goto_1

    :pswitch_1c
    add-int/lit8 v3, v3, 0x1

    .line 373
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext2Tmp:S

    goto/16 :goto_2

    :pswitch_1d
    add-int/lit8 v3, v3, 0x1

    .line 368
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ext1Tmp:S

    goto/16 :goto_2

    :pswitch_1e
    add-int/lit8 v3, v3, 0x1

    .line 363
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat2Tmp:S

    goto/16 :goto_2

    :pswitch_1f
    add-int/lit8 v3, v3, 0x1

    .line 358
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1Tmp:S

    goto/16 :goto_2

    :pswitch_20
    add-int/lit8 v3, v3, 0x1

    .line 353
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    int-to-short v4, v4

    iput-short v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosTmp:S

    goto/16 :goto_2

    :pswitch_21
    add-int/lit8 v3, v3, 0x1

    .line 348
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->loopNum:I

    goto/16 :goto_2

    :pswitch_22
    add-int/lit8 v3, v3, 0x1

    .line 343
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceInfo:I

    goto/16 :goto_1

    :pswitch_23
    add-int/lit8 v3, v3, 0x1

    .line 338
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceState:I

    goto/16 :goto_4

    :pswitch_24
    add-int/lit8 v3, v3, 0x1

    .line 333
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceType:I

    goto/16 :goto_4

    :pswitch_25
    add-int/lit8 v3, v3, 0x1

    .line 328
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->shortPtNum:I

    goto/16 :goto_1

    :pswitch_26
    add-int/lit8 v3, v3, 0x1

    .line 323
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->shortPtState:I

    goto/16 :goto_4

    :pswitch_27
    add-int/lit8 v3, v3, 0x1

    .line 318
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtNum:I

    goto/16 :goto_1

    :pswitch_28
    add-int/lit8 v3, v3, 0x1

    .line 313
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtState:I

    goto/16 :goto_4

    :pswitch_29
    add-int/lit8 v3, v3, 0x1

    .line 308
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtNum:I

    goto/16 :goto_1

    :pswitch_2a
    add-int/lit8 v3, v3, 0x1

    .line 303
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtState:I

    goto/16 :goto_4

    :pswitch_2b
    add-int/lit8 v3, v3, 0x1

    .line 298
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChOvCurNum:I

    goto/16 :goto_1

    :pswitch_2c
    add-int/lit8 v3, v3, 0x1

    .line 288
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChCur:I

    goto/16 :goto_1

    :pswitch_2d
    add-int/lit8 v3, v3, 0x1

    .line 293
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chOvCurNum:I

    goto/16 :goto_1

    :pswitch_2e
    add-int/lit8 v3, v3, 0x1

    .line 281
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chCur:I

    goto :goto_1

    :pswitch_2f
    add-int/lit8 v3, v3, 0x1

    .line 276
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->uvNum:I

    goto :goto_1

    :pswitch_30
    add-int/lit8 v3, v3, 0x1

    .line 271
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ovNum:I

    goto :goto_1

    :pswitch_31
    add-int/lit8 v3, v3, 0x1

    .line 266
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->volt:I

    goto :goto_2

    :pswitch_32
    add-int/lit8 v3, v3, 0x1

    .line 261
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sUvNum:I

    goto :goto_1

    :pswitch_33
    add-int/lit8 v3, v3, 0x1

    .line 256
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sOvNum:I

    :goto_1
    add-int/2addr v3, v1

    goto/16 :goto_0

    :pswitch_34
    add-int/lit8 v3, v3, 0x1

    .line 251
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltDifH:I

    goto :goto_2

    :pswitch_35
    add-int/lit8 v3, v3, 0x1

    .line 246
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltL:I

    goto :goto_2

    :pswitch_36
    add-int/lit8 v3, v3, 0x1

    .line 241
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v5}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->sVoltH:I

    :goto_2
    add-int/2addr v3, v2

    goto/16 :goto_0

    .line 233
    :pswitch_37
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 235
    iget-object v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->voltArray:[B

    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_3
    add-int/2addr v3, v4

    goto/16 :goto_0

    :pswitch_38
    add-int/lit8 v3, v3, 0x1

    .line 229
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batNum:I

    goto :goto_4

    :pswitch_39
    add-int/lit8 v3, v3, 0x1

    .line 224
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->workState:I

    goto :goto_4

    :pswitch_3a
    add-int/lit8 v3, v3, 0x1

    .line 219
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batType:I

    :goto_4
    add-int/2addr v3, v0

    goto/16 :goto_0

    .line 526
    :cond_2
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 528
    aget-byte v5, p1, v3

    add-int/lit8 v6, v3, 0x1

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x2

    aget-byte v7, p1, v7

    add-int/lit8 v8, v3, 0x3

    aget-byte v8, p1, v8

    invoke-static {v5, v6, v7, v8}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntUnSigned(BBBB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnFlag1:I

    add-int/lit8 v5, v3, 0x4

    .line 529
    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x5

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x6

    aget-byte v7, p1, v7

    add-int/lit8 v8, v3, 0x7

    aget-byte v8, p1, v8

    invoke-static {v5, v6, v7, v8}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntUnSigned(BBBB)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnFlag2:I

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 214
    aget-byte v4, p1, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v3, 0x2

    aget-byte v6, p1, v6

    add-int/lit8 v7, v3, 0x3

    aget-byte v7, p1, v7

    invoke-static {v4, v5, v6, v7}, Lcom/mtxny/ibms/util/ByteUtil;->fourBytes2IntSigned(BBBB)I

    move-result v4

    iput v4, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnInfo:I

    goto/16 :goto_1

    .line 533
    :cond_4
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 535
    new-array v5, v4, [B

    .line 536
    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 537
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v5}, Ljava/lang/String;-><init>([B)V

    iput-object v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->strBtCode:Ljava/lang/String;

    .line 538
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "btcode="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/mtxny/ibms/bean/BmsInfo;->strBtCode:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "bletest"

    invoke-static {v6, v5}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 475
    :cond_5
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v3, v3, 0x1

    .line 477
    iget-object v5, p0, Lcom/mtxny/ibms/bean/BmsInfo;->deviceId:[B

    invoke-static {p1, v3, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_3

    :cond_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x31
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x60
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x8e
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setBmsStateInfoHard([BI)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_0
    :goto_0
    add-int/lit8 v2, p2, -0x1

    if-ge v1, v2, :cond_9

    .line 580
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    add-int/lit8 v1, v1, 0x2

    if-eq v2, v0, :cond_8

    const/16 v3, 0x3a

    const/4 v4, 0x0

    if-eq v2, v3, :cond_7

    const/16 v3, 0xaa

    if-eq v2, v3, :cond_6

    const v3, 0xd200

    if-eq v2, v3, :cond_5

    const/4 v3, 0x3

    if-eq v2, v3, :cond_4

    const/4 v3, 0x4

    if-eq v2, v3, :cond_3

    const/4 v3, 0x5

    if-eq v2, v3, :cond_2

    packed-switch v2, :pswitch_data_0

    const/16 v3, 0x80

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    .line 726
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    if-gtz v2, :cond_1

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    .line 708
    :pswitch_0
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v1, v1, 0x1

    .line 710
    new-array v3, v2, [B

    iput-object v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->ipInfo:[B

    .line 711
    invoke-static {p1, v1, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_1

    .line 701
    :pswitch_1
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v1, v1, 0x1

    new-array v3, v3, [B

    .line 703
    iput-object v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->version:[B

    .line 704
    invoke-static {p1, v1, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    .line 693
    :pswitch_2
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v1, v1, 0x1

    .line 695
    aget-byte v3, p1, v1

    and-int/lit16 v3, v3, 0xff

    iput v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gpsFixed:I

    add-int/lit8 v3, v1, 0x1

    .line 696
    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    iput v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gpsCount:I

    add-int/lit8 v3, v1, 0x2

    .line 697
    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    iput v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->epoState:I

    goto :goto_1

    :pswitch_3
    add-int/lit8 v1, v1, 0x1

    .line 689
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->netState:I

    goto/16 :goto_3

    :pswitch_4
    add-int/lit8 v1, v1, 0x1

    .line 684
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->gsmSingal:I

    goto/16 :goto_3

    :pswitch_5
    add-int/lit8 v1, v1, 0x1

    .line 679
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->simState:I

    goto/16 :goto_3

    .line 672
    :pswitch_6
    aget-byte v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    .line 674
    iget-object v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->iccid:[B

    invoke-static {p1, v1, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    .line 666
    :pswitch_7
    aget-byte v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    .line 668
    iget-object v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->imei:[B

    invoke-static {p1, v1, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    :pswitch_8
    add-int/lit8 v1, v1, 0x1

    .line 662
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->lowTmpPtState:I

    goto/16 :goto_3

    :pswitch_9
    add-int/lit8 v1, v1, 0x1

    .line 657
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->soc:I

    goto/16 :goto_3

    .line 649
    :pswitch_a
    aget-byte v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    new-array v3, v3, [B

    .line 651
    iput-object v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->fcInfo:[B

    .line 652
    invoke-static {p1, v1, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_1
    add-int/2addr v1, v2

    goto/16 :goto_0

    :pswitch_b
    add-int/lit8 v1, v1, 0x1

    .line 610
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->standCap:I

    goto/16 :goto_2

    :pswitch_c
    add-int/lit8 v1, v1, 0x1

    .line 645
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    int-to-short v2, v2

    iput-short v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->mosTmp:S

    goto/16 :goto_2

    :pswitch_d
    add-int/lit8 v1, v1, 0x1

    .line 640
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    int-to-short v2, v2

    iput-short v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->bat1Tmp:S

    goto :goto_2

    :pswitch_e
    add-int/lit8 v1, v1, 0x1

    .line 635
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->loopNum:I

    goto :goto_2

    :pswitch_f
    add-int/lit8 v1, v1, 0x1

    .line 630
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->blanceType:I

    goto/16 :goto_3

    :pswitch_10
    add-int/lit8 v1, v1, 0x1

    .line 625
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChPtState:I

    goto :goto_3

    :pswitch_11
    add-int/lit8 v1, v1, 0x1

    .line 620
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chPtState:I

    goto :goto_3

    :pswitch_12
    add-int/lit8 v1, v1, 0x1

    .line 615
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->shortPtState:I

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 605
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->dChCur:I

    goto :goto_2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 600
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->chCur:I

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    .line 595
    aget-byte v2, p1, v1

    add-int/lit8 v3, v1, 0x1

    aget-byte v3, p1, v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v2

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->volt:I

    :goto_2
    add-int/lit8 v1, v1, 0x2

    goto/16 :goto_0

    .line 721
    :cond_5
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    if-ne v2, v0, :cond_0

    return-void

    :cond_6
    add-int/lit8 v1, v1, 0x1

    .line 590
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->warnInfoHard:I

    goto :goto_3

    .line 715
    :cond_7
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v1, v1, 0x1

    .line 717
    iget-object v3, p0, Lcom/mtxny/ibms/bean/BmsInfo;->deviceId:[B

    invoke-static {p1, v1, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_1

    :cond_8
    add-int/lit8 v1, v1, 0x1

    .line 585
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/mtxny/ibms/bean/BmsInfo;->batNum:I

    :goto_3
    add-int/2addr v1, v0

    goto/16 :goto_0

    :cond_9
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xd
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x31
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
