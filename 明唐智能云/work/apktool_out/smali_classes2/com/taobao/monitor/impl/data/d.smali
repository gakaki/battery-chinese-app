.class public Lcom/taobao/monitor/impl/data/d;
.super Ljava/lang/Object;
.source "DrawTimeCollector.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnDrawListener;


# instance fields
.field private a:Lcom/taobao/monitor/impl/trace/i;

.field private b:J

.field private c:I

.field private c:J

.field private d:I

.field private d:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/monitor/impl/data/d;->b:J

    const-wide/16 v0, 0x0

    .line 21
    iput-wide v0, p0, Lcom/taobao/monitor/impl/data/d;->c:J

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lcom/taobao/monitor/impl/data/d;->c:I

    .line 23
    iput v0, p0, Lcom/taobao/monitor/impl/data/d;->d:I

    const-string v0, "ACTIVITY_FPS_DISPATCHER"

    .line 29
    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    .line 30
    instance-of v1, v0, Lcom/taobao/monitor/impl/trace/i;

    if-eqz v1, :cond_0

    .line 31
    check-cast v0, Lcom/taobao/monitor/impl/trace/i;

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/d;->a:Lcom/taobao/monitor/impl/trace/i;

    :cond_0
    return-void
.end method


# virtual methods
.method public f()V
    .locals 2

    .line 36
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/monitor/impl/data/d;->d:J

    return-void
.end method

.method public onDraw()V
    .locals 7

    .line 41
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    .line 42
    iget-wide v2, p0, Lcom/taobao/monitor/impl/data/d;->d:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    return-void

    .line 46
    :cond_0
    iget-wide v2, p0, Lcom/taobao/monitor/impl/data/d;->b:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xc8

    cmp-long v6, v2, v4

    if-gez v6, :cond_4

    .line 48
    iget-wide v4, p0, Lcom/taobao/monitor/impl/data/d;->c:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/taobao/monitor/impl/data/d;->c:J

    .line 49
    iget v4, p0, Lcom/taobao/monitor/impl/data/d;->d:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/taobao/monitor/impl/data/d;->d:I

    const-wide/16 v4, 0x20

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    .line 51
    iget v2, p0, Lcom/taobao/monitor/impl/data/d;->c:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/taobao/monitor/impl/data/d;->c:I

    .line 53
    :cond_1
    iget-wide v2, p0, Lcom/taobao/monitor/impl/data/d;->c:J

    const-wide/16 v4, 0x3e8

    cmp-long v6, v2, v4

    if-lez v6, :cond_4

    .line 54
    iget v2, p0, Lcom/taobao/monitor/impl/data/d;->d:I

    const/16 v3, 0x3c

    if-le v2, v3, :cond_2

    .line 55
    iput v3, p0, Lcom/taobao/monitor/impl/data/d;->d:I

    .line 57
    :cond_2
    iget-object v2, p0, Lcom/taobao/monitor/impl/data/d;->a:Lcom/taobao/monitor/impl/trace/i;

    invoke-static {v2}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 58
    iget-object v2, p0, Lcom/taobao/monitor/impl/data/d;->a:Lcom/taobao/monitor/impl/trace/i;

    iget v3, p0, Lcom/taobao/monitor/impl/data/d;->d:I

    invoke-virtual {v2, v3}, Lcom/taobao/monitor/impl/trace/i;->b(I)V

    .line 59
    iget-object v2, p0, Lcom/taobao/monitor/impl/data/d;->a:Lcom/taobao/monitor/impl/trace/i;

    iget v3, p0, Lcom/taobao/monitor/impl/data/d;->c:I

    invoke-virtual {v2, v3}, Lcom/taobao/monitor/impl/trace/i;->c(I)V

    :cond_3
    const-wide/16 v2, 0x0

    .line 61
    iput-wide v2, p0, Lcom/taobao/monitor/impl/data/d;->c:J

    const/4 v2, 0x0

    .line 62
    iput v2, p0, Lcom/taobao/monitor/impl/data/d;->d:I

    .line 63
    iput v2, p0, Lcom/taobao/monitor/impl/data/d;->c:I

    .line 68
    :cond_4
    iput-wide v0, p0, Lcom/taobao/monitor/impl/data/d;->b:J

    return-void
.end method
