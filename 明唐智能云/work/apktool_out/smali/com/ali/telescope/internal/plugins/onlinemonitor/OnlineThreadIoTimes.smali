.class public Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;
.super Ljava/lang/Object;
.source "OnlineThreadIoTimes.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# instance fields
.field public dimensionValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public measureValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field public time:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 14

    .line 40
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->dimensionValues:Ljava/util/Map;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v1, "Thread"

    .line 44
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v0

    .line 45
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->dimensionValues:Ljava/util/Map;

    const-string v2, "Info"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v1

    .line 47
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v3, "DeviceScore"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v2

    .line 48
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v4, "SysScore"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v3

    .line 49
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v5, "PidScore"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v4

    .line 50
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v6, "RWTimes"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-static {v5}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v5

    .line 51
    iget-object v6, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v7, "RTimes"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Double;

    invoke-static {v6}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v6

    .line 52
    iget-object v7, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v8, "WTimes"

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Double;

    invoke-static {v7}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v7

    .line 53
    iget-object v8, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v9, "NetTimes"

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Double;

    invoke-static {v8}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v8

    .line 54
    iget-object v9, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v10, "nice"

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Double;

    invoke-static {v9}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v9

    .line 55
    iget-object v10, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v11, "ioWaitCount"

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Double;

    invoke-static {v10}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v10

    .line 56
    iget-object v11, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    const-string v12, "ioWaitTime"

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Double;

    invoke-static {v11}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v11

    const/16 v12, 0xc

    new-array v12, v12, [[B

    const/4 v13, 0x0

    aput-object v0, v12, v13

    const/4 v0, 0x1

    aput-object v1, v12, v0

    const/4 v0, 0x2

    aput-object v2, v12, v0

    const/4 v0, 0x3

    aput-object v3, v12, v0

    const/4 v0, 0x4

    aput-object v4, v12, v0

    const/4 v0, 0x5

    aput-object v5, v12, v0

    const/4 v0, 0x6

    aput-object v6, v12, v0

    const/4 v0, 0x7

    aput-object v7, v12, v0

    const/16 v0, 0x8

    aput-object v8, v12, v0

    const/16 v0, 0x9

    aput-object v9, v12, v0

    const/16 v0, 0xa

    aput-object v10, v12, v0

    const/16 v0, 0xb

    aput-object v11, v12, v0

    .line 58
    invoke-static {v12}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 35
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_THREAD_IO_TIMES:S

    return v0
.end method
