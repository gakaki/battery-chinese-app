.class public Lcom/ali/telescope/internal/plugins/d/b;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "MemoryPlugin.java"


# instance fields
.field private a:Ljava/lang/Runnable;

.field private b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ali/telescope/internal/plugins/d/c;",
            ">;"
        }
    .end annotation
.end field

.field private g:Z

.field private h:Z

.field private i:Z

.field private j:I

.field private mApplication:Landroid/app/Application;

.field private n:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    const/16 v0, 0xbb8

    .line 30
    iput v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->n:I

    const v0, 0xd6d8

    .line 31
    iput v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->j:I

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->c:Ljava/util/List;

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->g:Z

    .line 36
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->h:Z

    .line 37
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->i:Z

    .line 107
    new-instance v0, Lcom/ali/telescope/internal/plugins/d/b$1;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/d/b$1;-><init>(Lcom/ali/telescope/internal/plugins/d/b;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->a:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/d/b;)I
    .locals 0

    .line 22
    iget p0, p0, Lcom/ali/telescope/internal/plugins/d/b;->n:I

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/d/b;)Ljava/lang/Runnable;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/d/b;->a:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/d/b;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/d/b;->f()V

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/d/b;)Z
    .locals 0

    .line 22
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/d/b;->g:Z

    return p0
.end method

.method private f()V
    .locals 4

    .line 119
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->g:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->h:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 122
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->i:Z

    .line 123
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->mApplication:Landroid/app/Application;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/d/d;->a(Landroid/content/Context;)Lcom/ali/telescope/internal/plugins/d/c;

    move-result-object v0

    const/4 v1, 0x0

    .line 124
    iput-boolean v1, p0, Lcom/ali/telescope/internal/plugins/d/b;->i:Z

    if-eqz v0, :cond_1

    .line 126
    new-instance v1, Lcom/ali/telescope/internal/plugins/d/a;

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v2

    invoke-direct {v1, v2, v3, v0}, Lcom/ali/telescope/internal/plugins/d/a;-><init>(JLcom/ali/telescope/internal/plugins/d/c;)V

    .line 127
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public isPaused()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->h:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->i:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 0

    .line 45
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    .line 46
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/d/b;->mApplication:Landroid/app/Application;

    .line 47
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/d/b;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    if-eqz p3, :cond_0

    const/16 p1, 0xbb8

    const-string p2, "pick_interval"

    .line 50
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/d/b;->n:I

    const p1, 0xd6d8

    const-string p2, "report_interval"

    .line 51
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/d/b;->j:I

    .line 54
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/d/b;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p2, 0x1

    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/d/b;->pluginID:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 55
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/d/b;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p2, 0x2

    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/d/b;->pluginID:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 57
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/d/b;->a:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 74
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    const/4 v0, 0x1

    .line 75
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->g:Z

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 2

    .line 80
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    .line 81
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/d/b;->g:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    .line 91
    check-cast p2, Lcom/ali/telescope/base/event/AppEvent;

    .line 92
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v0, :cond_2

    .line 94
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/d/b;->a:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 95
    :cond_2
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v1, :cond_3

    .line 97
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/d/b;->a:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    :goto_0
    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 62
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    const/4 p1, 0x1

    .line 63
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/d/b;->h:Z

    return-void
.end method

.method public onResume(II)V
    .locals 0

    .line 68
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    const/4 p1, 0x0

    .line 69
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/d/b;->h:Z

    return-void
.end method
