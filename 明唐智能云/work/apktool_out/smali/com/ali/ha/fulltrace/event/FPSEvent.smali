.class public Lcom/ali/ha/fulltrace/event/FPSEvent;
.super Ljava/lang/Object;
.source "FPSEvent.java"

# interfaces
.implements Lcom/ali/ha/fulltrace/IReportRawByteEvent;


# instance fields
.field public averageLoadFps:F

.field public averageUseFps:F

.field public time:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    invoke-static {}, Lcom/ali/ha/fulltrace/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/ha/fulltrace/event/FPSEvent;->time:J

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 4

    .line 20
    iget v0, p0, Lcom/ali/ha/fulltrace/event/FPSEvent;->averageLoadFps:F

    invoke-static {v0}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v0

    .line 21
    iget v1, p0, Lcom/ali/ha/fulltrace/event/FPSEvent;->averageUseFps:F

    invoke-static {v1}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [[B

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    .line 22
    invoke-static {v2}, Lcom/ali/ha/fulltrace/ByteUtils;->merge([[B)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lcom/ali/ha/fulltrace/event/FPSEvent;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 32
    sget-short v0, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_FPS:S

    return v0
.end method
