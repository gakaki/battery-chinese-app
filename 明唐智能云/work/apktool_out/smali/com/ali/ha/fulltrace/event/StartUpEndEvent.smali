.class public Lcom/ali/ha/fulltrace/event/StartUpEndEvent;
.super Ljava/lang/Object;
.source "StartUpEndEvent.java"

# interfaces
.implements Lcom/ali/ha/fulltrace/IReportEvent;


# instance fields
.field public time:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    invoke-static {}, Lcom/ali/ha/fulltrace/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ali/ha/fulltrace/event/StartUpEndEvent;->time:J

    return-void
.end method


# virtual methods
.method public getTime()J
    .locals 2

    .line 19
    iget-wide v0, p0, Lcom/ali/ha/fulltrace/event/StartUpEndEvent;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 24
    sget-short v0, Lcom/ali/ha/fulltrace/ProtocolConstants;->EVENT_APP_START_UP_END:S

    return v0
.end method
