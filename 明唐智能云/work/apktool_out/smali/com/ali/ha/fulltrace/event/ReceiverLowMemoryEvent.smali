.class public Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;
.super Ljava/lang/Object;
.source "ReceiverLowMemoryEvent.java"

# interfaces
.implements Lcom/ali/ha/fulltrace/IReportRawByteEvent;


# instance fields
.field public level:F

.field public time:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-static {}, Lcom/ali/ha/fulltrace/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;->time:J

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 1

    .line 19
    iget v0, p0, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;->level:F

    invoke-static {v0}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 29
    sget-short v0, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_RECEIVE_MEMORY_WARN:S

    return v0
.end method
