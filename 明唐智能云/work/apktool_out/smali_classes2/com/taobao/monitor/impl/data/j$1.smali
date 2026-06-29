.class Lcom/taobao/monitor/impl/data/j$1;
.super Ljava/lang/Object;
.source "SimplePageLoadCalculate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/impl/data/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/impl/data/j;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/data/j;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 42
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-static {v0}, Lcom/taobao/monitor/impl/data/j;->a(Lcom/taobao/monitor/impl/data/j;)V

    .line 43
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-static {v0}, Lcom/taobao/monitor/impl/data/j;->a(Lcom/taobao/monitor/impl/data/j;)Lcom/taobao/monitor/impl/data/j$a;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-static {v1}, Lcom/taobao/monitor/impl/data/j;->a(Lcom/taobao/monitor/impl/data/j;)J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/taobao/monitor/impl/data/j$a;->g(J)V

    .line 44
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-static {v0}, Lcom/taobao/monitor/impl/data/j;->b(Lcom/taobao/monitor/impl/data/j;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-static {v2}, Lcom/taobao/monitor/impl/data/j;->a(Lcom/taobao/monitor/impl/data/j;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 45
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-static {v0}, Lcom/taobao/monitor/impl/data/j;->a(Lcom/taobao/monitor/impl/data/j;)Lcom/taobao/monitor/impl/data/j$a;

    move-result-object v0

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-static {v2}, Lcom/taobao/monitor/impl/data/j;->b(Lcom/taobao/monitor/impl/data/j;)J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Lcom/taobao/monitor/impl/data/j$a;->b(IJ)V

    .line 46
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/j$1;->a:Lcom/taobao/monitor/impl/data/j;

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/data/j;->stop()V

    :cond_0
    return-void
.end method
