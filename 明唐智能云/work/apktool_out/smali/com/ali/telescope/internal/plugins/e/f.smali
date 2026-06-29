.class public Lcom/ali/telescope/internal/plugins/e/f;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "PageLoadPlugin.java"


# instance fields
.field b:Lcom/ali/telescope/base/plugin/INameConverter;

.field b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

.field d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ali/telescope/internal/plugins/e/g;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/lang/Runnable;

.field j:I

.field mApplication:Landroid/app/Application;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/f;->d:Ljava/util/List;

    const/16 v0, 0x7530

    .line 36
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/f;->j:I

    .line 101
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/f$1;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/e/f$1;-><init>(Lcom/ali/telescope/internal/plugins/e/f;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/f;->f:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/e/f;)Ljava/lang/Runnable;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/e/f;->f:Ljava/lang/Runnable;

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 2

    .line 44
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    .line 45
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/f;->mApplication:Landroid/app/Application;

    .line 46
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/e/f;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    .line 47
    invoke-interface {p2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getNameConverter()Lcom/ali/telescope/base/plugin/INameConverter;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/f;->b:Lcom/ali/telescope/base/plugin/INameConverter;

    if-eqz p3, :cond_0

    const/16 p1, 0x7530

    const-string p2, "report_interval"

    .line 51
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/e/f;->j:I

    .line 55
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/f;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p2, 0x1

    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/e/f;->pluginID:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 56
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/f;->b:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p2, 0x2

    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/e/f;->pluginID:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 59
    new-instance p1, Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/f;->mApplication:Landroid/app/Application;

    invoke-direct {p1, p2, p0}, Lcom/ali/telescope/internal/plugins/e/e;-><init>(Landroid/app/Application;Lcom/ali/telescope/internal/plugins/e/f;)V

    .line 60
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/e/f;->f:Ljava/lang/Runnable;

    iget p3, p0, Lcom/ali/telescope/internal/plugins/e/f;->j:I

    int-to-long v0, p3

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 86
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 2

    .line 65
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 67
    check-cast p2, Lcom/ali/telescope/base/event/ActivityEvent;

    .line 68
    iget p1, p2, Lcom/ali/telescope/base/event/ActivityEvent;->subEvent:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 73
    check-cast p2, Lcom/ali/telescope/base/event/AppEvent;

    .line 74
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v0, :cond_1

    .line 76
    sput-boolean v0, Lcom/ali/telescope/internal/plugins/e/j;->H:Z

    goto :goto_0

    .line 77
    :cond_1
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v1, :cond_2

    const/4 p1, 0x0

    .line 79
    sput-boolean p1, Lcom/ali/telescope/internal/plugins/e/j;->H:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 92
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    return-void
.end method

.method public onResume(II)V
    .locals 0

    .line 97
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    return-void
.end method
