.class public Lcom/taobao/monitor/impl/data/b/b;
.super Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;
.source "FragmentLifecycle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/data/b/b$a;
    }
.end annotation


# static fields
.field private static a:Lcom/taobao/monitor/impl/trace/j;


# instance fields
.field private final c:Landroid/app/Activity;

.field protected map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroidx/fragment/app/Fragment;",
            "Lcom/taobao/monitor/impl/data/b/b$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    sget-object v0, Lcom/taobao/monitor/impl/trace/j;->b:Lcom/taobao/monitor/impl/trace/j;

    sput-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;-><init>()V

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    .line 27
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->c:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public onFragmentActivityCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V
    .locals 6

    .line 82
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentActivityCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V

    .line 83
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentActivityCreated"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p3, 0x0

    const-string v0, "onFragmentActivityCreated"

    aput-object v0, p1, p3

    .line 84
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x1

    aput-object p3, p1, v0

    const-string p3, "FragmentLifecycle"

    invoke-static {p3, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 86
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 88
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->e(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V
    .locals 6

    .line 46
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V

    .line 47
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentAttached"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p3, 0x0

    const-string v0, "onFragmentAttached"

    aput-object v0, p1, p3

    .line 48
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x1

    aput-object p3, p1, v0

    const-string p3, "FragmentLifecycle"

    invoke-static {p3, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 50
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 52
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->b(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V
    .locals 6

    .line 70
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V

    .line 71
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentCreated"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p3, 0x0

    const-string v0, "onFragmentCreated"

    aput-object v0, p1, p3

    .line 72
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x1

    aput-object p3, p1, v0

    const-string p3, "FragmentLifecycle"

    invoke-static {p3, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 74
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 76
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->d(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentDestroyed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 6

    .line 178
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentDestroyed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 179
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentDestroyed"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "onFragmentDestroyed"

    aput-object v1, p1, v0

    .line 180
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    const-string v0, "FragmentLifecycle"

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 183
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->m(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 6

    .line 189
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 190
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentDetached"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "onFragmentDetached"

    aput-object v1, p1, v0

    .line 191
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    const-string v0, "FragmentLifecycle"

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 193
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 195
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->n(Landroidx/fragment/app/Fragment;)V

    .line 197
    :cond_0
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onFragmentPaused(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 6

    .line 130
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentPaused(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 131
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentPaused"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "onFragmentPaused"

    aput-object v1, p1, v0

    .line 132
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    const-string v0, "FragmentLifecycle"

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 134
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 136
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->i(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentPreAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V
    .locals 6

    .line 32
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentPreAttached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/content/Context;)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p3, 0x0

    const-string v0, "onFragmentPreAttached"

    aput-object v0, p1, p3

    .line 33
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x1

    aput-object p3, p1, v0

    const-string p3, "FragmentLifecycle"

    invoke-static {p3, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 34
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentPreAttached"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    .line 36
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-nez p1, :cond_0

    .line 38
    new-instance p1, Lcom/taobao/monitor/impl/data/b/a;

    iget-object p3, p0, Lcom/taobao/monitor/impl/data/b/b;->c:Landroid/app/Activity;

    invoke-direct {p1, p3, p2}, Lcom/taobao/monitor/impl/data/b/a;-><init>(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V

    .line 39
    iget-object p3, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p3, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    :cond_0
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->a(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public onFragmentPreCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V
    .locals 6

    .line 58
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentPreCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V

    .line 59
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentPreCreated"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p3, 0x0

    const-string v0, "onFragmentPreCreated"

    aput-object v0, p1, p3

    .line 60
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x1

    aput-object p3, p1, v0

    const-string p3, "FragmentLifecycle"

    invoke-static {p3, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 62
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 64
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->c(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentResumed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 6

    .line 118
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentResumed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 119
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentResumed"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "onFragmentResumed"

    aput-object v1, p1, v0

    .line 120
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    const-string v0, "FragmentLifecycle"

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 122
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 124
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->h(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentSaveInstanceState(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V
    .locals 6

    .line 154
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentSaveInstanceState(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/os/Bundle;)V

    .line 155
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentSaveInstanceState"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p3, 0x0

    const-string v0, "onFragmentSaveInstanceState"

    aput-object v0, p1, p3

    .line 156
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x1

    aput-object p3, p1, v0

    const-string p3, "FragmentLifecycle"

    invoke-static {p3, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 158
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 160
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->k(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentStarted(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 6

    .line 106
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentStarted(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 107
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentStarted"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "onFragmentStarted"

    aput-object v1, p1, v0

    .line 108
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    const-string v0, "FragmentLifecycle"

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 110
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 112
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->g(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentStopped(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 6

    .line 142
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentStopped(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 143
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentStopped"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "onFragmentStopped"

    aput-object v1, p1, v0

    .line 144
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    const-string v0, "FragmentLifecycle"

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 146
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 148
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->j(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentViewCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;)V
    .locals 6

    .line 94
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentViewCreated(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;Landroid/view/View;Landroid/os/Bundle;)V

    .line 95
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentViewCreated"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p3, 0x0

    const-string p4, "onFragmentViewCreated"

    aput-object p4, p1, p3

    .line 96
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x1

    aput-object p3, p1, p4

    const-string p3, "FragmentLifecycle"

    invoke-static {p3, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 98
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 100
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->f(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method

.method public onFragmentViewDestroyed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 6

    .line 166
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentViewDestroyed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 167
    sget-object v0, Lcom/taobao/monitor/impl/data/b/b;->a:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    const-string v3, "onFragmentViewDestroyed"

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/monitor/impl/trace/j;->a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "onFragmentViewDestroyed"

    aput-object v1, p1, v0

    .line 168
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    const-string v0, "FragmentLifecycle"

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 170
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/b/b;->map:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/monitor/impl/data/b/b$a;

    if-eqz p1, :cond_0

    .line 172
    invoke-interface {p1, p2}, Lcom/taobao/monitor/impl/data/b/b$a;->l(Landroidx/fragment/app/Fragment;)V

    :cond_0
    return-void
.end method
