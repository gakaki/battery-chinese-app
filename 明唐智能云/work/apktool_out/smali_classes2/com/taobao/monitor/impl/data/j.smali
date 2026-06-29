.class public Lcom/taobao/monitor/impl/data/j;
.super Ljava/lang/Object;
.source "SimplePageLoadCalculate.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnDrawListener;
.implements Lcom/taobao/monitor/impl/data/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/data/j$a;
    }
.end annotation


# instance fields
.field private final a:Lcom/taobao/monitor/impl/data/j$a;

.field private b:J

.field private final b:Landroid/os/Handler;

.field private final b:Ljava/lang/Runnable;

.field private final c:Ljava/lang/Runnable;

.field private final d:Landroid/view/View;

.field private volatile d:Z

.field private e:J

.field private f:I

.field private volatile j:Z


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/taobao/monitor/impl/data/j$a;)V
    .locals 3

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/j;->d:Z

    .line 35
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/j;->j:Z

    .line 37
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/taobao/monitor/impl/data/j;->b:Landroid/os/Handler;

    .line 39
    new-instance v1, Lcom/taobao/monitor/impl/data/j$1;

    invoke-direct {v1, p0}, Lcom/taobao/monitor/impl/data/j$1;-><init>(Lcom/taobao/monitor/impl/data/j;)V

    iput-object v1, p0, Lcom/taobao/monitor/impl/data/j;->b:Ljava/lang/Runnable;

    .line 51
    iput v0, p0, Lcom/taobao/monitor/impl/data/j;->f:I

    .line 53
    new-instance v0, Lcom/taobao/monitor/impl/data/j$2;

    invoke-direct {v0, p0}, Lcom/taobao/monitor/impl/data/j$2;-><init>(Lcom/taobao/monitor/impl/data/j;)V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/j;->c:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 71
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/j;->d:Landroid/view/View;

    .line 72
    iput-object p2, p0, Lcom/taobao/monitor/impl/data/j;->a:Lcom/taobao/monitor/impl/data/j$a;

    return-void

    .line 69
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/j;)I
    .locals 2

    .line 21
    iget v0, p0, Lcom/taobao/monitor/impl/data/j;->f:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/taobao/monitor/impl/data/j;->f:I

    return v0
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/j;)J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/taobao/monitor/impl/data/j;->b:J

    return-wide v0
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/j;J)J
    .locals 0

    .line 21
    iput-wide p1, p0, Lcom/taobao/monitor/impl/data/j;->e:J

    return-wide p1
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/j;)Landroid/os/Handler;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/taobao/monitor/impl/data/j;->b:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/j;)Landroid/view/View;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/taobao/monitor/impl/data/j;->d:Landroid/view/View;

    return-object p0
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/j;)Lcom/taobao/monitor/impl/data/j$a;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/taobao/monitor/impl/data/j;->a:Lcom/taobao/monitor/impl/data/j$a;

    return-object p0
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/j;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/j;->h()V

    return-void
.end method

.method static synthetic b(Lcom/taobao/monitor/impl/data/j;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/taobao/monitor/impl/data/j;->f:I

    return p0
.end method

.method static synthetic b(Lcom/taobao/monitor/impl/data/j;)J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/taobao/monitor/impl/data/j;->e:J

    return-wide v0
.end method

.method private h()V
    .locals 2

    .line 108
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/j;->j:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 109
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/j;->j:Z

    .line 110
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j;->b:Landroid/os/Handler;

    new-instance v1, Lcom/taobao/monitor/impl/data/j$4;

    invoke-direct {v1, p0}, Lcom/taobao/monitor/impl/data/j$4;-><init>(Lcom/taobao/monitor/impl/data/j;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 119
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/j;->b:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public e()V
    .locals 5

    .line 100
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j;->a:Lcom/taobao/monitor/impl/data/j$a;

    iget-wide v1, p0, Lcom/taobao/monitor/impl/data/j;->b:J

    invoke-interface {v0, v1, v2}, Lcom/taobao/monitor/impl/data/j$a;->g(J)V

    .line 101
    iget-wide v0, p0, Lcom/taobao/monitor/impl/data/j;->e:J

    iget-wide v2, p0, Lcom/taobao/monitor/impl/data/j;->b:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 102
    iget-object v2, p0, Lcom/taobao/monitor/impl/data/j;->a:Lcom/taobao/monitor/impl/data/j$a;

    const/4 v3, 0x4

    invoke-interface {v2, v3, v0, v1}, Lcom/taobao/monitor/impl/data/j$a;->b(IJ)V

    .line 103
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/j;->stop()V

    :cond_0
    return-void
.end method

.method public execute()V
    .locals 4

    .line 78
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j;->b:Landroid/os/Handler;

    new-instance v1, Lcom/taobao/monitor/impl/data/j$3;

    invoke-direct {v1, p0}, Lcom/taobao/monitor/impl/data/j$3;-><init>(Lcom/taobao/monitor/impl/data/j;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 87
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/j;->b:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onDraw()V
    .locals 4

    .line 124
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/monitor/impl/data/j;->b:J

    const/4 v0, 0x0

    .line 125
    iput v0, p0, Lcom/taobao/monitor/impl/data/j;->f:I

    .line 127
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/j;->b:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 128
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/j;->b:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 129
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j;->b:Landroid/os/Handler;

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/j;->c:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 130
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j;->b:Landroid/os/Handler;

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/j;->c:Ljava/lang/Runnable;

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public stop()V
    .locals 2

    .line 92
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/j;->d:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 93
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/j;->d:Z

    .line 94
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/j;->h()V

    .line 95
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j;->b:Landroid/os/Handler;

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/j;->c:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
