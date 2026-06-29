.class public Lcom/taobao/monitor/impl/data/f/a;
.super Ljava/lang/Object;
.source "TrafficTracker.java"


# static fields
.field private static a:[J = null

.field private static j:I = -0x1

.field private static n:Z


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v0, 0x2

    new-array v0, v0, [J

    .line 11
    sput-object v0, Lcom/taobao/monitor/impl/data/f/a;->a:[J

    .line 14
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    sput v0, Lcom/taobao/monitor/impl/data/f/a;->j:I

    .line 15
    sget-object v1, Lcom/taobao/monitor/impl/data/f/a;->a:[J

    invoke-static {v0}, Landroid/net/TrafficStats;->getUidRxBytes(I)J

    move-result-wide v2

    const/4 v0, 0x0

    aput-wide v2, v1, v0

    .line 16
    sget-object v1, Lcom/taobao/monitor/impl/data/f/a;->a:[J

    sget v2, Lcom/taobao/monitor/impl/data/f/a;->j:I

    invoke-static {v2}, Landroid/net/TrafficStats;->getUidTxBytes(I)J

    move-result-wide v2

    const/4 v4, 0x1

    aput-wide v2, v1, v4

    .line 17
    sget-object v1, Lcom/taobao/monitor/impl/data/f/a;->a:[J

    aget-wide v2, v1, v0

    const-wide/16 v5, 0x0

    cmp-long v7, v2, v5

    if-ltz v7, :cond_0

    aget-wide v2, v1, v4

    cmp-long v1, v2, v5

    if-ltz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    sput-boolean v0, Lcom/taobao/monitor/impl/data/f/a;->n:Z

    return-void
.end method

.method public static a()[J
    .locals 5

    .line 24
    sget-boolean v0, Lcom/taobao/monitor/impl/data/f/a;->n:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/taobao/monitor/impl/data/f/a;->j:I

    if-lez v0, :cond_0

    .line 25
    sget-object v1, Lcom/taobao/monitor/impl/data/f/a;->a:[J

    const/4 v2, 0x0

    invoke-static {v0}, Landroid/net/TrafficStats;->getUidRxBytes(I)J

    move-result-wide v3

    aput-wide v3, v1, v2

    .line 26
    sget-object v0, Lcom/taobao/monitor/impl/data/f/a;->a:[J

    const/4 v1, 0x1

    sget v2, Lcom/taobao/monitor/impl/data/f/a;->j:I

    invoke-static {v2}, Landroid/net/TrafficStats;->getUidTxBytes(I)J

    move-result-wide v2

    aput-wide v2, v0, v1

    .line 27
    sget-object v0, Lcom/taobao/monitor/impl/data/f/a;->a:[J

    return-object v0

    .line 29
    :cond_0
    sget-object v0, Lcom/taobao/monitor/impl/data/f/a;->a:[J

    return-object v0
.end method
