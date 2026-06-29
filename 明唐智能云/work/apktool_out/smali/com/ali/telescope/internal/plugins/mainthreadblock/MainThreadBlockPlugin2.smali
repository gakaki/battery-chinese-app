.class public Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "MainThreadBlockPlugin2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;,
        Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$SampleClass;
    }
.end annotation


# instance fields
.field private b:J

.field private g:Ljava/lang/String;

.field private isDestroy:Z

.field private j:Z

.field private k:I

.field private k:Z

.field private l:I

.field private l:Z

.field private mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;


# direct methods
.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->k:I

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Lcom/ali/telescope/base/plugin/ITelescopeContext;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Ljava/lang/String;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->g:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->l:Z

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->l:I

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->j:Z

    return p0
.end method

.method static synthetic c(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->k:Z

    return p0
.end method


# virtual methods
.method public isPaused()Z
    .locals 1

    .line 110
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->l:Z

    return v0
.end method

.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 3

    .line 54
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    const/4 v0, 0x2

    .line 55
    iput v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->boundType:I

    .line 56
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->pluginID:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {p2, v2, v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 57
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->pluginID:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 58
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    if-eqz p3, :cond_0

    const/16 p2, 0x5dc

    const-string v1, "startTime"

    .line 60
    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->k:I

    const/4 p2, 0x0

    const-string v1, "debug"

    .line 61
    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->k:Z

    .line 62
    iget p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->l:I

    const-string v1, "sampleLimitTime"

    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->l:I

    .line 64
    :cond_0
    invoke-static {}, Lcom/ali/telescope/internal/plugins/a;->getLevel()I

    move-result p2

    const/4 p3, 0x3

    if-ne p2, v0, :cond_1

    .line 65
    iget p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->k:I

    mul-int/lit8 p2, p2, 0x3

    div-int/2addr p2, v0

    iput p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->k:I

    goto :goto_0

    .line 66
    :cond_1
    invoke-static {}, Lcom/ali/telescope/internal/plugins/a;->getLevel()I

    move-result p2

    if-ne p2, p3, :cond_2

    .line 67
    iget p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->k:I

    mul-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->k:I

    .line 70
    :cond_2
    :goto_0
    new-instance p2, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;

    invoke-direct {p2, p0, p1}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;-><init>(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;Landroid/app/Application;)V

    .line 88
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-virtual {p3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p3

    if-ne p1, p3, :cond_3

    .line 89
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 91
    :cond_3
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->c()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 129
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    const/4 v0, 0x1

    .line 130
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->isDestroy:Z

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 2

    .line 115
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 117
    check-cast p2, Lcom/ali/telescope/base/event/ActivityEvent;

    .line 118
    iget p1, p2, Lcom/ali/telescope/base/event/ActivityEvent;->subEvent:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 119
    iget-object p1, p2, Lcom/ali/telescope/base/event/ActivityEvent;->target:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->g:Ljava/lang/String;

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 122
    check-cast p2, Lcom/ali/telescope/base/event/AppEvent;

    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->j:Z

    :cond_2
    :goto_1
    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 103
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->b:J

    const/4 p1, 0x1

    .line 105
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->l:Z

    return-void
.end method

.method public onResume(II)V
    .locals 0

    .line 97
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    const/4 p1, 0x0

    .line 98
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;->l:Z

    return-void
.end method
