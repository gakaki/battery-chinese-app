.class public Lcom/ali/ha/fulltrace/event/UsableEvent;
.super Ljava/lang/Object;
.source "UsableEvent.java"

# interfaces
.implements Lcom/ali/ha/fulltrace/IReportRawByteEvent;


# instance fields
.field public duration:F

.field public time:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    invoke-static {}, Lcom/ali/ha/fulltrace/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/ha/fulltrace/event/UsableEvent;->time:J

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 1

    .line 20
    iget v0, p0, Lcom/ali/ha/fulltrace/event/UsableEvent;->duration:F

    invoke-static {v0}, Lcom/ali/ha/fulltrace/ByteUtils;->floatToBytes(F)[B

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/ali/ha/fulltrace/event/UsableEvent;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 30
    sget-short v0, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_USABLE:S

    return v0
.end method
