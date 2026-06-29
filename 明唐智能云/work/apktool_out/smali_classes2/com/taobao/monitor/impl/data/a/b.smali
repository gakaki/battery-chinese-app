.class public Lcom/taobao/monitor/impl/data/a/b;
.super Ljava/lang/Object;
.source "ActivityLifecycle.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/data/a/b$a;
    }
.end annotation


# instance fields
.field private final a:Lcom/taobao/application/common/data/b;

.field private final a:Lcom/taobao/monitor/impl/data/a/c;

.field private final b:Landroid/app/Application$ActivityLifecycleCallbacks;

.field private final c:Landroid/app/Application$ActivityLifecycleCallbacks;

.field private count:I

.field private i:I

.field protected map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Lcom/taobao/monitor/impl/data/a/b$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    .line 45
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/application/common/impl/b;->a()Landroid/app/Application$ActivityLifecycleCallbacks;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->b:Landroid/app/Application$ActivityLifecycleCallbacks;

    .line 48
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/application/common/impl/b;->b()Landroid/app/Application$ActivityLifecycleCallbacks;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->c:Landroid/app/Application$ActivityLifecycleCallbacks;

    .line 50
    new-instance v0, Lcom/taobao/monitor/impl/data/a/c;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/data/a/c;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->a:Lcom/taobao/monitor/impl/data/a/c;

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/taobao/monitor/impl/data/a/b;->i:I

    .line 55
    new-instance v0, Lcom/taobao/application/common/data/b;

    invoke-direct {v0}, Lcom/taobao/application/common/data/b;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->a:Lcom/taobao/application/common/data/b;

    .line 58
    iget v1, p0, Lcom/taobao/monitor/impl/data/a/b;->i:I

    invoke-virtual {v0, v1}, Lcom/taobao/application/common/data/b;->a(I)V

    return-void
.end method

.method private c(Ljava/lang/String;)V
    .locals 2

    .line 191
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/impl/data/a/b$1;

    invoke-direct {v1, p0, p1}, Lcom/taobao/monitor/impl/data/a/b$1;-><init>(Lcom/taobao/monitor/impl/data/a/b;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 4

    .line 63
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->a:Lcom/taobao/application/common/data/b;

    iget v1, p0, Lcom/taobao/monitor/impl/data/a/b;->i:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/taobao/monitor/impl/data/a/b;->i:I

    invoke-virtual {v0, v1}, Lcom/taobao/application/common/data/b;->a(I)V

    .line 64
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/data/a/b$a;

    if-nez v0, :cond_0

    .line 66
    sget v0, Lcom/taobao/monitor/impl/data/GlobalStats;->createdPageCount:I

    add-int/2addr v0, v2

    sput v0, Lcom/taobao/monitor/impl/data/GlobalStats;->createdPageCount:I

    .line 67
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    .line 68
    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->activityStatusManager:Lcom/taobao/monitor/impl/data/GlobalStats$a;

    invoke-virtual {v1, v0}, Lcom/taobao/monitor/impl/data/GlobalStats$a;->b(Ljava/lang/String;)V

    .line 69
    new-instance v0, Lcom/taobao/monitor/impl/data/a/a;

    invoke-direct {v0, p1}, Lcom/taobao/monitor/impl/data/a/a;-><init>(Landroid/app/Activity;)V

    .line 70
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    invoke-interface {v0, p1, p2}, Lcom/taobao/monitor/impl/data/a/b$a;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 73
    instance-of v0, p1, Landroidx/fragment/app/FragmentActivity;

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/taobao/monitor/impl/common/DynamicConstants;->needFragment:Z

    if-eqz v0, :cond_0

    .line 74
    move-object v0, p1

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    .line 75
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 76
    new-instance v1, Lcom/taobao/monitor/impl/data/b/b;

    invoke-direct {v1, p1}, Lcom/taobao/monitor/impl/data/b/b;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentManager;->registerFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v3, "onActivityCreated"

    aput-object v3, v0, v1

    .line 79
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "ActivityLifeCycle"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 80
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/application/common/impl/b;->a(Landroid/app/Activity;)V

    .line 81
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->b:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1, p2}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 82
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->c:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1, p2}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "onActivityDestroyed"

    aput-object v2, v0, v1

    .line 174
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "ActivityLifeCycle"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 175
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/data/a/b$a;

    if-eqz v0, :cond_0

    .line 177
    invoke-interface {v0, p1}, Lcom/taobao/monitor/impl/data/a/b$a;->onActivityDestroyed(Landroid/app/Activity;)V

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    iget v0, p0, Lcom/taobao/monitor/impl/data/a/b;->count:I

    if-nez v0, :cond_1

    const-string v0, ""

    .line 181
    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/data/a/b;->c(Ljava/lang/String;)V

    .line 182
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/taobao/application/common/impl/b;->a(Landroid/app/Activity;)V

    .line 185
    :cond_1
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->b:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityDestroyed(Landroid/app/Activity;)V

    .line 186
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->c:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityDestroyed(Landroid/app/Activity;)V

    .line 187
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/a/b;->a:Lcom/taobao/application/common/data/b;

    iget v0, p0, Lcom/taobao/monitor/impl/data/a/b;->i:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/taobao/monitor/impl/data/a/b;->i:I

    invoke-virtual {p1, v0}, Lcom/taobao/application/common/data/b;->a(I)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "onActivityPaused"

    aput-object v2, v0, v1

    .line 126
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "ActivityLifeCycle"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/data/a/b$a;

    if-eqz v0, :cond_0

    .line 129
    invoke-interface {v0, p1}, Lcom/taobao/monitor/impl/data/a/b$a;->onActivityPaused(Landroid/app/Activity;)V

    .line 131
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->b:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityPaused(Landroid/app/Activity;)V

    .line 132
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->c:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityPaused(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "onActivityResumed"

    aput-object v2, v0, v1

    .line 114
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "ActivityLifeCycle"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 115
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/data/a/b$a;

    if-eqz v0, :cond_0

    .line 117
    invoke-interface {v0, p1}, Lcom/taobao/monitor/impl/data/a/b$a;->onActivityResumed(Landroid/app/Activity;)V

    .line 119
    :cond_0
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/application/common/impl/b;->a(Landroid/app/Activity;)V

    .line 120
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->b:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityResumed(Landroid/app/Activity;)V

    .line 121
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->c:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityResumed(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->b:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1, p2}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 169
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->c:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1, p2}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 7

    .line 88
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/data/a/b$a;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onActivityStarted"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 89
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "ActivityLifeCycle"

    invoke-static {v2, v1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 90
    iget v1, p0, Lcom/taobao/monitor/impl/data/a/b;->count:I

    add-int/2addr v1, v4

    iput v1, p0, Lcom/taobao/monitor/impl/data/a/b;->count:I

    if-ne v1, v4, :cond_1

    const-string v1, "APPLICATION_BACKGROUND_CHANGED_DISPATCHER"

    .line 92
    invoke-static {v1}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v1

    .line 93
    instance-of v5, v1, Lcom/taobao/monitor/impl/trace/d;

    if-eqz v5, :cond_0

    .line 94
    check-cast v1, Lcom/taobao/monitor/impl/trace/d;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lcom/taobao/monitor/impl/trace/d;->d(IJ)V

    :cond_0
    new-array v1, v4, [Ljava/lang/Object;

    const-string v4, "background2Foreground"

    aput-object v4, v1, v3

    .line 97
    invoke-static {v2, v1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 98
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/b;->a:Lcom/taobao/monitor/impl/data/a/c;

    invoke-virtual {v1}, Lcom/taobao/monitor/impl/data/a/c;->i()V

    .line 99
    new-instance v1, Lcom/ali/ha/fulltrace/event/ForegroundEvent;

    invoke-direct {v1}, Lcom/ali/ha/fulltrace/event/ForegroundEvent;-><init>()V

    .line 100
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 103
    :cond_1
    sput-boolean v3, Lcom/taobao/monitor/impl/data/GlobalStats;->isBackground:Z

    if-eqz v0, :cond_2

    .line 105
    invoke-interface {v0, p1}, Lcom/taobao/monitor/impl/data/a/b$a;->onActivityStarted(Landroid/app/Activity;)V

    .line 107
    :cond_2
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/application/common/impl/b;->a(Landroid/app/Activity;)V

    .line 108
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->b:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityStarted(Landroid/app/Activity;)V

    .line 109
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->c:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityStarted(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 6

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onActivityStopped"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 137
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "ActivityLifeCycle"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/data/a/b$a;

    if-eqz v0, :cond_0

    .line 140
    invoke-interface {v0, p1}, Lcom/taobao/monitor/impl/data/a/b$a;->onActivityStopped(Landroid/app/Activity;)V

    .line 143
    :cond_0
    iget v0, p0, Lcom/taobao/monitor/impl/data/a/b;->count:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/taobao/monitor/impl/data/a/b;->count:I

    if-nez v0, :cond_2

    .line 145
    sput-boolean v3, Lcom/taobao/monitor/impl/data/GlobalStats;->isBackground:Z

    .line 146
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object v0

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentActivityProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 147
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentFragmentProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    const-string v0, "APPLICATION_BACKGROUND_CHANGED_DISPATCHER"

    .line 149
    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    .line 150
    instance-of v4, v0, Lcom/taobao/monitor/impl/trace/d;

    if-eqz v4, :cond_1

    .line 151
    check-cast v0, Lcom/taobao/monitor/impl/trace/d;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lcom/taobao/monitor/impl/trace/d;->d(IJ)V

    :cond_1
    new-array v0, v3, [Ljava/lang/Object;

    const-string v3, "foreground2Background"

    aput-object v3, v0, v2

    .line 154
    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 155
    new-instance v0, Lcom/ali/ha/fulltrace/event/BackgroundEvent;

    invoke-direct {v0}, Lcom/ali/ha/fulltrace/event/BackgroundEvent;-><init>()V

    .line 156
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    const-string v0, "background"

    .line 157
    sput-object v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidPage:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 158
    sput-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastValidTime:J

    .line 159
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->a:Lcom/taobao/monitor/impl/data/a/c;

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/data/a/c;->j()V

    .line 160
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/data/a/b;->c(Ljava/lang/String;)V

    .line 162
    :cond_2
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->b:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityStopped(Landroid/app/Activity;)V

    .line 163
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/b;->c:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-interface {v0, p1}, Landroid/app/Application$ActivityLifecycleCallbacks;->onActivityStopped(Landroid/app/Activity;)V

    return-void
.end method
