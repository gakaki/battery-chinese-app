.class public Lcom/ali/telescope/internal/plugins/c/b;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "CpuPlugin.java"


# instance fields
.field private a:Ljava/lang/Runnable;

.field a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ali/telescope/internal/plugins/c/c;",
            ">;"
        }
    .end annotation
.end field

.field b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

.field private b:Ljava/lang/Runnable;

.field f:I

.field g:I

.field private g:Z

.field h:I

.field private h:Z

.field i:I

.field private i:Z

.field j:I

.field mApplication:Landroid/app/Application;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    const/16 v0, 0x2710

    .line 35
    iput v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->f:I

    const/16 v0, 0x7d0

    .line 37
    iput v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->g:I

    const/4 v0, 0x5

    .line 38
    iput v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->h:I

    const/4 v0, 0x0

    .line 39
    iput v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->i:I

    const/16 v1, 0x7530

    .line 41
    iput v1, p0, Lcom/ali/telescope/internal/plugins/c/b;->j:I

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/internal/plugins/c/b;->a:Ljava/util/List;

    .line 45
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->g:Z

    .line 46
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->h:Z

    .line 47
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->i:Z

    .line 122
    new-instance v0, Lcom/ali/telescope/internal/plugins/c/b$1;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/c/b$1;-><init>(Lcom/ali/telescope/internal/plugins/c/b;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->a:Ljava/lang/Runnable;

    .line 130
    new-instance v0, Lcom/ali/telescope/internal/plugins/c/b$2;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/c/b$2;-><init>(Lcom/ali/telescope/internal/plugins/c/b;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/c/b;)Ljava/lang/Runnable;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/c/b;->a:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/c/b;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/c/b;->e()V

    return-void
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/c/b;)Ljava/lang/Runnable;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Ljava/lang/Runnable;

    return-object p0
.end method

.method private e()V
    .locals 4

    .line 142
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->g:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->h:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 146
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->i:Z

    .line 147
    invoke-static {}, Lcom/ali/telescope/util/a/a;->a()Lcom/ali/telescope/internal/plugins/c/c;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 150
    new-instance v1, Lcom/ali/telescope/internal/plugins/c/a;

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v2

    invoke-direct {v1, v2, v3, v0}, Lcom/ali/telescope/internal/plugins/c/a;-><init>(JLcom/ali/telescope/internal/plugins/c/c;)V

    .line 151
    iget-object v0, v1, Lcom/ali/telescope/internal/plugins/c/a;->body:[B

    if-eqz v0, :cond_1

    .line 152
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    :cond_1
    const/4 v0, 0x0

    .line 155
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->i:Z

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public isPaused()Z
    .locals 1

    .line 118
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->h:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->i:Z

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

    .line 55
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    .line 56
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/c/b;->mApplication:Landroid/app/Application;

    .line 57
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    if-eqz p3, :cond_0

    const/16 p1, 0x2710

    const-string p2, "foreground_pick_interval"

    .line 60
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/c/b;->f:I

    const/16 p1, 0x7d0

    const-string p2, "major_pick_interval"

    .line 61
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/ali/telescope/internal/plugins/c/b;->g:I

    const-string p2, "major_pick_count"

    .line 62
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/c/b;->h:I

    const/16 p1, 0x7530

    const-string p2, "report_interval"

    .line 63
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/c/b;->j:I

    .line 66
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p2, 0x1

    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/c/b;->pluginID:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 67
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p2, 0x2

    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/c/b;->pluginID:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 69
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/c/b;->a:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 100
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    const/4 v0, 0x1

    .line 101
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->g:Z

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 2

    .line 74
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    .line 75
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/c/b;->g:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 79
    check-cast p2, Lcom/ali/telescope/base/event/ActivityEvent;

    .line 80
    iget p1, p2, Lcom/ali/telescope/base/event/ActivityEvent;->subEvent:I

    if-ne p1, v0, :cond_3

    .line 82
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    .line 85
    check-cast p2, Lcom/ali/telescope/base/event/AppEvent;

    .line 86
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v0, :cond_2

    .line 88
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/c/b;->a:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 89
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 90
    :cond_2
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v1, :cond_3

    .line 92
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/c/b;->b:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 93
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/c/b;->a:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    :goto_0
    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 106
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    const/4 p1, 0x1

    .line 107
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/c/b;->h:Z

    return-void
.end method

.method public onResume(II)V
    .locals 0

    .line 112
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    const/4 p1, 0x0

    .line 113
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/c/b;->h:Z

    return-void
.end method
