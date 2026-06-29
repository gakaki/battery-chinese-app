.class public Lcom/taobao/monitor/impl/data/a;
.super Ljava/lang/Object;
.source "AbstractDataCollector.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/i$a;
.implements Lcom/taobao/monitor/impl/data/j$a;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/data/i$a;",
        "Lcom/taobao/monitor/impl/data/j$a;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field private a:F

.field private a:Lcom/taobao/monitor/impl/data/f;

.field private a:Lcom/taobao/monitor/impl/trace/o;

.field private final a:Ljava/lang/Runnable;

.field private volatile a:Z

.field private final b:Lcom/taobao/application/common/IPageListener;

.field private b:Lcom/taobao/monitor/impl/data/f;

.field private final b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private b:Z

.field private c:Z

.field private count:I

.field private d:Z

.field private final e:Z

.field private final pageName:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Z

    .line 52
    iput v0, p0, Lcom/taobao/monitor/impl/data/a;->count:I

    const/4 v1, 0x0

    .line 54
    iput v1, p0, Lcom/taobao/monitor/impl/data/a;->a:F

    .line 60
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Z

    .line 62
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->c:Z

    .line 64
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->d:Z

    .line 69
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/IPageListener;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/application/common/IPageListener;

    .line 71
    new-instance v1, Lcom/taobao/monitor/impl/data/a$1;

    invoke-direct {v1, p0}, Lcom/taobao/monitor/impl/data/a$1;-><init>(Lcom/taobao/monitor/impl/data/a;)V

    iput-object v1, p0, Lcom/taobao/monitor/impl/data/a;->a:Ljava/lang/Runnable;

    .line 79
    instance-of v1, p1, Landroid/app/Activity;

    if-nez v1, :cond_1

    instance-of v2, p1, Landroidx/fragment/app/Fragment;

    if-eqz v2, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 82
    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/a;->b:Ljava/lang/Object;

    .line 83
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/data/a;->e:Z

    .line 84
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    .line 85
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/application/common/IPageListener;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v1, p1, v0, v2, v3}, Lcom/taobao/application/common/IPageListener;->onPageChanged(Ljava/lang/String;IJ)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const-string v1, "visibleStart"

    aput-object v1, p1, v0

    const/4 v0, 0x1

    .line 86
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    aput-object v1, p1, v0

    const-string v0, "AbstractDataCollector"

    invoke-static {v0, p1}, Lcom/taobao/monitor/impl/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/a;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/a;->c()V

    return-void
.end method

.method private c()V
    .locals 2

    .line 205
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/data/f;

    if-eqz v0, :cond_4

    .line 206
    monitor-enter p0

    .line 207
    :try_start_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/data/f;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/monitor/impl/data/f;

    if-eqz v0, :cond_3

    .line 208
    :cond_0
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a;->a:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 209
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/data/f;

    if-eqz v0, :cond_1

    .line 210
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/data/f;

    invoke-interface {v0}, Lcom/taobao/monitor/impl/data/f;->stop()V

    .line 212
    :cond_1
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/monitor/impl/data/f;

    if-eqz v0, :cond_2

    .line 213
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/monitor/impl/data/f;

    invoke-interface {v0}, Lcom/taobao/monitor/impl/data/f;->stop()V

    .line 216
    :cond_2
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/a;->d()V

    const/4 v0, 0x0

    .line 217
    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/data/f;

    .line 218
    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/monitor/impl/data/f;

    .line 220
    :cond_3
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_4
    :goto_0
    return-void
.end method

.method private d()V
    .locals 5

    .line 227
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    .line 228
    new-instance v1, Landroid/content/Intent;

    const-string v2, "ACTIVITY_FRAGMENT_VISIBLE_ACTION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 229
    iget-object v2, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    const-string v3, "page_name"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 230
    iget-object v2, p0, Lcom/taobao/monitor/impl/data/a;->b:Ljava/lang/Object;

    instance-of v3, v2, Landroid/app/Activity;

    const-string v4, "type"

    if-eqz v3, :cond_0

    const-string v2, "activity"

    .line 231
    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 232
    :cond_0
    instance-of v2, v2, Landroidx/fragment/app/Fragment;

    if-eqz v2, :cond_1

    const-string v2, "fragment"

    .line 233
    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_1
    const-string v2, "unknown"

    .line 235
    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :goto_0
    const/4 v2, 0x1

    const-string v3, "status"

    .line 237
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 238
    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcastSync(Landroid/content/Intent;)V

    new-array v0, v2, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 239
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "doSendPageFinishedEvent:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "AbstractDataCollector"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private h(J)V
    .locals 5

    .line 187
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->c:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->d:Z

    if-nez v0, :cond_1

    .line 188
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-nez v0, :cond_0

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 189
    iget-object v4, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    aput-object v4, v0, v3

    const-string v3, " visible"

    aput-object v3, v0, v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v0, v2

    const-string v3, "AbstractDataCollector"

    invoke-static {v3, v0}, Lcom/taobao/monitor/impl/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 190
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    iget-object v3, p0, Lcom/taobao/monitor/impl/data/a;->b:Ljava/lang/Object;

    invoke-virtual {v0, v3, v2, p1, p2}, Lcom/taobao/monitor/impl/trace/o;->a(Ljava/lang/Object;IJ)V

    .line 192
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/application/common/IPageListener;

    iget-object v3, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    invoke-interface {v0, v3, v2, p1, p2}, Lcom/taobao/application/common/IPageListener;->onPageChanged(Ljava/lang/String;IJ)V

    .line 193
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/a;->c()V

    .line 194
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/data/a;->c:Z

    :cond_1
    return-void
.end method


# virtual methods
.method public a(F)V
    .locals 11

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "visiblePercent"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 166
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v1, v5

    iget-object v4, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v4, v1, v6

    const-string v4, "AbstractDataCollector"

    invoke-static {v4, v1}, Lcom/taobao/monitor/impl/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 167
    iget v1, p0, Lcom/taobao/monitor/impl/data/a;->a:F

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v7, 0x3f4ccccd    # 0.8f

    const v8, 0x3d4ccccd    # 0.05f

    cmpl-float v1, v1, v8

    if-gtz v1, :cond_0

    cmpl-float v1, p1, v7

    if-lez v1, :cond_3

    .line 168
    :cond_0
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    invoke-static {v1}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 169
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    iget-object v8, p0, Lcom/taobao/monitor/impl/data/a;->b:Ljava/lang/Object;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v1, v8, p1, v9, v10}, Lcom/taobao/monitor/impl/trace/o;->a(Ljava/lang/Object;FJ)V

    :cond_1
    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v3

    .line 171
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v0, v5

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    aput-object v1, v0, v6

    invoke-static {v4, v0}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    cmpl-float v0, p1, v7

    if-lez v0, :cond_2

    .line 174
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/taobao/monitor/impl/data/a;->h(J)V

    .line 175
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/a;->run()V

    .line 177
    :cond_2
    iput p1, p0, Lcom/taobao/monitor/impl/data/a;->a:F

    :cond_3
    return-void
.end method

.method protected a(IJ)V
    .locals 11

    .line 152
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->d:Z

    if-nez v0, :cond_1

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "usable"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 153
    iget-object v2, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "AbstractDataCollector"

    invoke-static {v2, v1}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x3

    new-array v5, v1, [Ljava/lang/Object;

    .line 154
    iget-object v6, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    aput-object v6, v5, v3

    const-string v3, " usable"

    aput-object v3, v5, v4

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v5, v0

    invoke-static {v2, v5}, Lcom/taobao/monitor/impl/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 155
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    iget-object v5, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    iget-object v6, p0, Lcom/taobao/monitor/impl/data/a;->b:Ljava/lang/Object;

    const/4 v7, 0x2

    move v8, p1

    move-wide v9, p2

    invoke-virtual/range {v5 .. v10}, Lcom/taobao/monitor/impl/trace/o;->a(Ljava/lang/Object;IIJ)V

    .line 158
    :cond_0
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/a;->c()V

    .line 159
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/application/common/IPageListener;

    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    invoke-interface {p1, v0, v1, p2, p3}, Lcom/taobao/application/common/IPageListener;->onPageChanged(Ljava/lang/String;IJ)V

    .line 160
    iput-boolean v4, p0, Lcom/taobao/monitor/impl/data/a;->b:Z

    :cond_1
    return-void
.end method

.method protected a(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->d:Z

    .line 120
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Z

    if-nez v0, :cond_2

    .line 121
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a;->b:Ljava/lang/Object;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/taobao/monitor/impl/trace/o;->a(Ljava/lang/Object;J)V

    .line 124
    :cond_0
    new-instance v0, Lcom/taobao/monitor/impl/data/i;

    invoke-direct {v0, p1}, Lcom/taobao/monitor/impl/data/i;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/data/f;

    .line 125
    check-cast v0, Lcom/taobao/monitor/impl/data/i;

    invoke-virtual {v0, p0}, Lcom/taobao/monitor/impl/data/i;->a(Lcom/taobao/monitor/impl/data/i$a;)Lcom/taobao/monitor/impl/data/i;

    .line 126
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/data/f;

    invoke-interface {v0}, Lcom/taobao/monitor/impl/data/f;->execute()V

    .line 129
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->inComplexPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 130
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_1

    .line 131
    new-instance v0, Lcom/taobao/monitor/impl/data/j;

    invoke-direct {v0, p1, p0}, Lcom/taobao/monitor/impl/data/j;-><init>(Landroid/view/View;Lcom/taobao/monitor/impl/data/j$a;)V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/monitor/impl/data/f;

    .line 132
    invoke-interface {v0}, Lcom/taobao/monitor/impl/data/f;->execute()V

    .line 136
    :cond_1
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object p1

    invoke-virtual {p1}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4e20

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 137
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/application/common/IPageListener;

    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->pageName:Ljava/lang/String;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-interface {p1, v0, v3, v1, v2}, Lcom/taobao/application/common/IPageListener;->onPageChanged(Ljava/lang/String;IJ)V

    .line 138
    iput-boolean v3, p0, Lcom/taobao/monitor/impl/data/a;->a:Z

    :cond_2
    return-void
.end method

.method protected b()V
    .locals 1

    .line 146
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/a;->c()V

    .line 148
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->e:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a;->d:Z

    return-void
.end method

.method public b(IJ)V
    .locals 0

    .line 200
    invoke-virtual {p0, p1, p2, p3}, Lcom/taobao/monitor/impl/data/a;->a(IJ)V

    return-void
.end method

.method protected e()V
    .locals 2

    .line 249
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Lcom/taobao/monitor/impl/data/f;

    instance-of v1, v0, Lcom/taobao/monitor/impl/data/j;

    if-eqz v1, :cond_0

    .line 250
    check-cast v0, Lcom/taobao/monitor/impl/data/j;

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/data/j;->e()V

    :cond_0
    return-void
.end method

.method public g(J)V
    .locals 0

    .line 183
    invoke-direct {p0, p1, p2}, Lcom/taobao/monitor/impl/data/a;->h(J)V

    return-void
.end method

.method protected initDispatcher()V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a;->b:Ljava/lang/Object;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    const-string v0, "ACTIVITY_USABLE_VISIBLE_DISPATCHER"

    .line 107
    invoke-static {v0}, Lcom/taobao/monitor/impl/common/a;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "FRAGMENT_USABLE_VISIBLE_DISPATCHER"

    .line 108
    invoke-static {v0}, Lcom/taobao/monitor/impl/common/a;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    .line 109
    :goto_0
    instance-of v1, v0, Lcom/taobao/monitor/impl/trace/o;

    if-eqz v1, :cond_1

    .line 110
    check-cast v0, Lcom/taobao/monitor/impl/trace/o;

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a;->a:Lcom/taobao/monitor/impl/trace/o;

    :cond_1
    return-void
.end method

.method public run()V
    .locals 4

    .line 94
    iget v0, p0, Lcom/taobao/monitor/impl/data/a;->count:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/taobao/monitor/impl/data/a;->count:I

    const/4 v2, 0x2

    if-le v0, v2, :cond_0

    .line 96
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lcom/taobao/monitor/impl/data/a;->a(IJ)V

    return-void

    .line 100
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 101
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x10

    .line 102
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
