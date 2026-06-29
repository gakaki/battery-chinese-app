.class public Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;
.super Ljava/lang/Object;
.source "OnlineMemoryLeak.java"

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

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 5

    .line 38
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;->dimensionValues:Ljava/util/Map;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;->measureValues:Ljava/util/Map;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "activityName"

    .line 42
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v0

    .line 43
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;->dimensionValues:Ljava/util/Map;

    const-string v2, "chain"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v1

    .line 45
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;->measureValues:Ljava/util/Map;

    const-string v3, "leakSize"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [[B

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    .line 47
    invoke-static {v3}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 29
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 33
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_MEMORY_LEAK:S

    return v0
.end method
