.class Lcom/taobao/monitor/impl/data/a/a;
.super Lcom/taobao/monitor/impl/data/a;
.source "ActivityDataCollector.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/a/b$a;
.implements Lcom/taobao/monitor/impl/data/a/d$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/data/a<",
        "Landroid/app/Activity;",
        ">;",
        "Lcom/taobao/monitor/impl/data/a/b$a;",
        "Lcom/taobao/monitor/impl/data/a/d$a;"
    }
.end annotation


# instance fields
.field private a:Lcom/taobao/monitor/impl/data/d;

.field private a:Lcom/taobao/monitor/impl/trace/b;

.field private a:Lcom/taobao/monitor/impl/trace/c;

.field private a:Z

.field private final c:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 42
    invoke-direct {p0, p1}, Lcom/taobao/monitor/impl/data/a;-><init>(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    .line 35
    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/b;

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Z

    .line 43
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/a/a;->c:Landroid/app/Activity;

    .line 44
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x10

    if-lt p1, v0, :cond_0

    .line 45
    new-instance p1, Lcom/taobao/monitor/impl/data/d;

    invoke-direct {p1}, Lcom/taobao/monitor/impl/data/d;-><init>()V

    iput-object p1, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/data/d;

    .line 47
    :cond_0
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/a/a;->initDispatcher()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/KeyEvent;)V
    .locals 4

    .line 169
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/b;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 170
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/b;

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/a;->c:Landroid/app/Activity;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/taobao/monitor/impl/trace/b;->a(Landroid/app/Activity;Landroid/view/KeyEvent;J)V

    :cond_0
    return-void
.end method

.method public a(Landroid/view/MotionEvent;)V
    .locals 4

    .line 155
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/b;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/b;

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/a;->c:Landroid/app/Activity;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/taobao/monitor/impl/trace/b;->a(Landroid/app/Activity;Landroid/view/MotionEvent;J)V

    :cond_0
    const/4 v0, 0x3

    .line 158
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/taobao/monitor/impl/data/a/a;->a(IJ)V

    .line 159
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 161
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x10

    if-lt p1, v0, :cond_1

    .line 162
    iget-object p1, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/data/d;

    invoke-virtual {p1}, Lcom/taobao/monitor/impl/data/d;->f()V

    :cond_1
    return-void
.end method

.method protected initDispatcher()V
    .locals 2

    .line 51
    invoke-super {p0}, Lcom/taobao/monitor/impl/data/a;->initDispatcher()V

    const-string v0, "ACTIVITY_LIFECYCLE_DISPATCHER"

    .line 52
    invoke-static {v0}, Lcom/taobao/monitor/impl/common/a;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    .line 53
    instance-of v1, v0, Lcom/taobao/monitor/impl/trace/c;

    if-eqz v1, :cond_0

    .line 54
    check-cast v0, Lcom/taobao/monitor/impl/trace/c;

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    :cond_0
    const-string v0, "ACTIVITY_EVENT_DISPATCHER"

    .line 57
    invoke-static {v0}, Lcom/taobao/monitor/impl/common/a;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    .line 58
    instance-of v1, v0, Lcom/taobao/monitor/impl/trace/b;

    if-eqz v1, :cond_1

    .line 59
    check-cast v0, Lcom/taobao/monitor/impl/trace/b;

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/b;

    :cond_1
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 3

    .line 65
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/a/a;->initDispatcher()V

    .line 66
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/taobao/monitor/impl/trace/c;->a(Landroid/app/Activity;Landroid/os/Bundle;J)V

    :cond_0
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 3

    .line 148
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/c;->e(Landroid/app/Activity;J)V

    :cond_0
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 123
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/c;->c(Landroid/app/Activity;J)V

    .line 125
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_1

    .line 126
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 127
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 128
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/data/d;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_1
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 7

    .line 80
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/c;->b(Landroid/app/Activity;J)V

    .line 84
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 90
    :cond_1
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    .line 95
    :cond_2
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->inBlackList(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 96
    invoke-virtual {p0, v1}, Lcom/taobao/monitor/impl/data/a/a;->a(Landroid/view/View;)V

    .line 99
    :cond_3
    iget-boolean p1, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Z

    if-nez p1, :cond_5

    .line 100
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p1

    const/4 v2, 0x1

    if-eqz p1, :cond_4

    .line 104
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/view/Window$Callback;

    aput-object v6, v4, v5

    new-instance v5, Lcom/taobao/monitor/impl/data/a/d;

    invoke-direct {v5, p1, p0}, Lcom/taobao/monitor/impl/data/a/d;-><init>(Landroid/view/Window$Callback;Lcom/taobao/monitor/impl/data/a/d$a;)V

    invoke-static {v3, v4, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/Window$Callback;

    .line 105
    invoke-virtual {v0, p1}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 107
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 110
    :cond_4
    :goto_0
    iput-boolean v2, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Z

    .line 113
    :cond_5
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x10

    if-lt p1, v0, :cond_6

    .line 115
    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 116
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/data/d;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_6
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 3

    .line 73
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 74
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/c;->a(Landroid/app/Activity;J)V

    :cond_0
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 3

    .line 134
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/g;->a(Lcom/taobao/monitor/impl/trace/IDispatcher;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 135
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->inBlackList(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 137
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/a/a;->e()V

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/a;->a:Lcom/taobao/monitor/impl/trace/c;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/taobao/monitor/impl/trace/c;->d(Landroid/app/Activity;J)V

    .line 141
    :cond_1
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->inBlackList(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 142
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/a/a;->b()V

    :cond_2
    return-void
.end method
