.class public Lcom/taobao/monitor/impl/data/b/a;
.super Lcom/taobao/monitor/impl/data/a;
.source "FragmentDataCollector.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/b/b$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/data/a<",
        "Landroidx/fragment/app/Fragment;",
        ">;",
        "Lcom/taobao/monitor/impl/data/b/b$a;"
    }
.end annotation


# instance fields
.field private a:Lcom/taobao/monitor/impl/trace/l;

.field private final c:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 25
    invoke-direct {p0, p2}, Lcom/taobao/monitor/impl/data/a;-><init>(Ljava/lang/Object;)V

    .line 26
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/b/a;->c:Landroid/app/Activity;

    .line 27
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/b/a;->initDispatcher()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 40
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->p(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public b(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 47
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 48
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->q(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public c(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 55
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->r(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public d(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 61
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 62
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->s(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public e(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->t(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public f(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 75
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 76
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->u(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public g(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 82
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 83
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->v(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public h(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 89
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->w(Landroidx/fragment/app/Fragment;J)V

    .line 93
    :cond_0
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/a;->c:Landroid/app/Activity;

    if-nez p1, :cond_1

    return-void

    .line 96
    :cond_1
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 101
    :cond_2
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_3

    return-void

    .line 104
    :cond_3
    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/data/b/a;->a(Landroid/view/View;)V

    return-void
.end method

.method public i(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 109
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->x(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method protected initDispatcher()V
    .locals 2

    .line 31
    invoke-super {p0}, Lcom/taobao/monitor/impl/data/a;->initDispatcher()V

    const-string v0, "FRAGMENT_LIFECYCLE_DISPATCHER"

    .line 32
    invoke-static {v0}, Lcom/taobao/monitor/impl/common/a;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    .line 33
    instance-of v1, v0, Lcom/taobao/monitor/impl/trace/l;

    if-eqz v1, :cond_0

    .line 34
    check-cast v0, Lcom/taobao/monitor/impl/trace/l;

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    :cond_0
    return-void
.end method

.method public j(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 116
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->y(Landroidx/fragment/app/Fragment;J)V

    .line 119
    :cond_0
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/b/a;->b()V

    return-void
.end method

.method public k(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 124
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 125
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->z(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public l(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 131
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 132
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->A(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public m(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->B(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method

.method public n(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 145
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/b/a;->a:Lcom/taobao/monitor/impl/trace/l;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/l;->C(Landroidx/fragment/app/Fragment;J)V

    :cond_0
    return-void
.end method
