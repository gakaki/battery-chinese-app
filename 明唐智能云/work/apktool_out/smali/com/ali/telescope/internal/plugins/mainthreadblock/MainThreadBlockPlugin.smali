.class public Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "MainThreadBlockPlugin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$SampleClass;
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
.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)I
    .locals 0

    .line 41
    iget p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->k:I

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)J
    .locals 2

    .line 41
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->b:J

    return-wide v0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Lcom/ali/telescope/base/plugin/ITelescopeContext;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->g:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->l:Z

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)I
    .locals 0

    .line 41
    iget p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->l:I

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->j:Z

    return p0
.end method

.method static synthetic c(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->k:Z

    return p0
.end method


# virtual methods
.method public isPaused()Z
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->l:Z

    return v0
.end method

.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 3

    .line 64
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    const/4 v0, 0x2

    .line 65
    iput v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->boundType:I

    .line 66
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->pluginID:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {p2, v2, v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 67
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->pluginID:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 68
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    if-eqz p3, :cond_0

    const/16 p2, 0x5dc

    const-string v1, "startTime"

    .line 70
    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->k:I

    const/4 p2, 0x0

    const-string v1, "debug"

    .line 71
    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->k:Z

    .line 72
    iget p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->l:I

    const-string v1, "sampleLimitTime"

    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->l:I

    .line 74
    :cond_0
    invoke-static {}, Lcom/ali/telescope/internal/plugins/a;->getLevel()I

    move-result p2

    const/4 p3, 0x3

    if-ne p2, v0, :cond_1

    .line 75
    iget p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->k:I

    mul-int/lit8 p2, p2, 0x3

    div-int/2addr p2, v0

    iput p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->k:I

    goto :goto_0

    .line 76
    :cond_1
    invoke-static {}, Lcom/ali/telescope/internal/plugins/a;->getLevel()I

    move-result p2

    if-ne p2, p3, :cond_2

    .line 77
    iget p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->k:I

    mul-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->k:I

    .line 80
    :cond_2
    :goto_0
    new-instance p2, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$1;

    invoke-direct {p2, p0, p1}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin$1;-><init>(Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;Landroid/app/Application;)V

    .line 98
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-virtual {p3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p3

    if-ne p1, p3, :cond_3

    .line 99
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 101
    :cond_3
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->c()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 140
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    const/4 v0, 0x1

    .line 141
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->isDestroy:Z

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 2

    .line 125
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 127
    check-cast p2, Lcom/ali/telescope/base/event/ActivityEvent;

    .line 128
    iget p1, p2, Lcom/ali/telescope/base/event/ActivityEvent;->subEvent:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 129
    iget-object p1, p2, Lcom/ali/telescope/base/event/ActivityEvent;->target:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->g:Ljava/lang/String;

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 132
    check-cast p2, Lcom/ali/telescope/base/event/AppEvent;

    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->j:Z

    :cond_2
    :goto_1
    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 113
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    .line 114
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->b:J

    const/4 p1, 0x1

    .line 115
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->l:Z

    return-void
.end method

.method public onResume(II)V
    .locals 0

    .line 107
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    const/4 p1, 0x0

    .line 108
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin;->l:Z

    return-void
.end method
