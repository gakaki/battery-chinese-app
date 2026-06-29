.class public Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;
.super Ljava/lang/Object;
.source "OnlineBlockOrCloseGuard.java"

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

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 8

    .line 37
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->dimensionValues:Ljava/util/Map;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->measureValues:Ljava/util/Map;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "activityName"

    .line 41
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v0

    .line 42
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->dimensionValues:Ljava/util/Map;

    const-string v2, "threadName"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v1

    .line 43
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->dimensionValues:Ljava/util/Map;

    const-string v3, "typeString"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v2

    .line 44
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->dimensionValues:Ljava/util/Map;

    const-string v4, "stacks"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v3

    .line 46
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->measureValues:Ljava/util/Map;

    const-string v5, "type"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v4

    .line 47
    iget-object v5, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->measureValues:Ljava/util/Map;

    const-string v6, "size"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-static {v5}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v5

    const/4 v6, 0x6

    new-array v6, v6, [[B

    const/4 v7, 0x0

    aput-object v0, v6, v7

    const/4 v0, 0x1

    aput-object v1, v6, v0

    const/4 v0, 0x2

    aput-object v2, v6, v0

    const/4 v0, 0x3

    aput-object v3, v6, v0

    const/4 v0, 0x4

    aput-object v4, v6, v0

    const/4 v0, 0x5

    aput-object v5, v6, v0

    .line 49
    invoke-static {v6}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 32
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_BLOCK_OR_CLOSE_GUARD:S

    return v0
.end method
