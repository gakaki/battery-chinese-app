.class public Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;
.super Ljava/lang/Object;
.source "FinishLoadPageEvent.java"

# interfaces
.implements Lcom/ali/ha/fulltrace/IReportRawByteEvent;


# instance fields
.field public cpuUsageOfApp:F

.field public cpuUsageOfDevice:F

.field public duration:F

.field public freeMemory:F

.field public pageName:Ljava/lang/String;

.field public residentMemory:F

.field public time:J

.field public virtualMemory:F


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    invoke-static {}, Lcom/ali/ha/fulltrace/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->time:J

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 10

    .line 26
    iget-object v0, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->pageName:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 27
    :goto_0
    iget-object v2, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->pageName:Ljava/lang/String;

    if-nez v2, :cond_1

    new-array v2, v1, [B

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 28
    :goto_1
    iget v3, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->duration:F

    invoke-static {v3}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v3

    .line 29
    iget v4, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->freeMemory:F

    invoke-static {v4}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v4

    .line 30
    iget v5, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->residentMemory:F

    invoke-static {v5}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v5

    .line 31
    iget v6, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->virtualMemory:F

    invoke-static {v6}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v6

    .line 32
    iget v7, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->cpuUsageOfApp:F

    invoke-static {v7}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v7

    .line 33
    iget v8, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->cpuUsageOfDevice:F

    invoke-static {v8}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v8

    const/16 v9, 0x8

    new-array v9, v9, [[B

    .line 35
    invoke-static {v0}, Lcom/ali/ha/fulltrace/ByteUtils;->int2Bytes(I)[B

    move-result-object v0

    aput-object v0, v9, v1

    const/4 v0, 0x1

    aput-object v2, v9, v0

    const/4 v0, 0x2

    aput-object v3, v9, v0

    const/4 v0, 0x3

    aput-object v4, v9, v0

    const/4 v0, 0x4

    aput-object v5, v9, v0

    const/4 v0, 0x5

    aput-object v6, v9, v0

    const/4 v0, 0x6

    aput-object v7, v9, v0

    const/4 v0, 0x7

    aput-object v8, v9, v0

    invoke-static {v9}, Lcom/ali/ha/fulltrace/ByteUtils;->merge([[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/ali/ha/fulltrace/event/FinishLoadPageEvent;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 45
    sget-short v0, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_FINISH_LOAD_PAGE:S

    return v0
.end method
