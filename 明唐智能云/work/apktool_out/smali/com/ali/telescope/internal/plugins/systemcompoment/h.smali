.class public Lcom/ali/telescope/internal/plugins/systemcompoment/h;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "SystemComponentPlugin.java"

# interfaces
.implements Lcom/ali/telescope/internal/plugins/systemcompoment/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/systemcompoment/h$b;,
        Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;,
        Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;
    }
.end annotation


# instance fields
.field private D:J

.field private J:Z

.field private W:Z

.field private X:Z

.field private aK:I

.field private aL:I

.field private aM:I

.field private aa:I

.field private e:Landroid/os/Handler;

.field private f:Landroid/os/Handler;

.field private g:Landroid/os/Handler;

.field private h:Landroid/os/Handler;

.field private isDebug:Z

.field private isDestroy:Z

.field private j:Ljava/lang/String;

.field private l:Z

.field private mApplication:Landroid/app/Application;

.field private mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 31
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->e:Landroid/os/Handler;

    .line 37
    new-instance v0, Lcom/ali/telescope/internal/plugins/systemcompoment/h$b;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/systemcompoment/h$b;-><init>(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->f:Landroid/os/Handler;

    const/16 v0, 0x1f4

    .line 57
    iput v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aK:I

    const/16 v0, 0x64

    .line 59
    iput v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aL:I

    const/4 v0, 0x2

    .line 61
    iput v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aM:I

    const/4 v0, 0x3

    .line 69
    iput v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aa:I

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aK:I

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Lcom/ali/telescope/base/plugin/ITelescopeContext;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->X:Z

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aL:I

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Landroid/os/Handler;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->f:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->W:Z

    return p0
.end method

.method static synthetic c(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)I
    .locals 0

    .line 31
    iget p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aM:I

    return p0
.end method

.method static synthetic c(Lcom/ali/telescope/internal/plugins/systemcompoment/h;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->isDebug:Z

    return p0
.end method


# virtual methods
.method public a(Lcom/ali/telescope/internal/plugins/systemcompoment/e;)V
    .locals 3

    .line 169
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->isDestroy:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->l:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 172
    :cond_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 173
    iget-boolean v1, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->V:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 174
    iput v2, v0, Landroid/os/Message;->what:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    .line 176
    iput v1, v0, Landroid/os/Message;->what:I

    .line 178
    :goto_0
    iput-boolean v2, p1, Lcom/ali/telescope/internal/plugins/systemcompoment/e;->V:Z

    .line 179
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 180
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->g:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method public isPaused()Z
    .locals 1

    .line 158
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->l:Z

    return v0
.end method

.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 5

    .line 73
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    .line 74
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->mApplication:Landroid/app/Application;

    const/4 v0, 0x7

    .line 75
    iput v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->boundType:I

    const/4 v0, 0x2

    .line 76
    iput v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->priority:I

    .line 77
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p2, 0x3

    if-eqz p3, :cond_0

    const/4 v1, 0x0

    const-string v2, "enable_trace"

    .line 79
    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->W:Z

    const-string v2, "debug"

    .line 80
    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->isDebug:Z

    const-string v2, "strong_hook"

    .line 81
    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->X:Z

    const/16 v1, 0x1f4

    const-string v2, "launch_activity_threshold"

    .line 82
    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aK:I

    const/16 v1, 0x64

    const-string v2, "threshold"

    .line 83
    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aL:I

    const-string v1, "sample_interval"

    .line 84
    invoke-virtual {p3, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aM:I

    const-string v1, "pick_times"

    .line 85
    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p3

    iput p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aa:I

    .line 90
    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "system_comp_pick_times_"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/ali/telescope/data/AppConfig;->versionName:Ljava/lang/String;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->j:Ljava/lang/String;

    .line 91
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->mApplication:Landroid/app/Application;

    const-wide/16 v2, 0x0

    invoke-static {v1, p3, v2, v3}, Lcom/ali/telescope/util/i;->a(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->D:J

    .line 93
    iget p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aa:I

    int-to-long v3, p3

    cmp-long p3, v1, v3

    if-ltz p3, :cond_1

    return-void

    .line 97
    :cond_1
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->pluginID:Ljava/lang/String;

    invoke-interface {p3, v0, v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 99
    invoke-static {}, Lcom/ali/telescope/internal/plugins/a;->getLevel()I

    move-result p3

    if-ne p3, v0, :cond_2

    .line 100
    iget p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aK:I

    mul-int/lit8 p3, p3, 0x3

    div-int/2addr p3, v0

    iput p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aK:I

    .line 101
    iget p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aL:I

    mul-int/lit8 p3, p3, 0x3

    div-int/2addr p3, v0

    iput p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aL:I

    goto :goto_0

    .line 102
    :cond_2
    invoke-static {}, Lcom/ali/telescope/internal/plugins/a;->getLevel()I

    move-result p3

    if-ne p3, p2, :cond_3

    .line 103
    iget p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aK:I

    mul-int/lit8 p3, p3, 0x3

    iput p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aK:I

    .line 104
    iget p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aL:I

    mul-int/lit8 p3, p3, 0x3

    iput p3, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->aL:I

    .line 107
    :cond_3
    :goto_0
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->e:Landroid/os/Handler;

    new-instance p3, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;

    invoke-direct {p3, p0, p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/h$1;-><init>(Lcom/ali/telescope/internal/plugins/systemcompoment/h;Landroid/app/Application;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 123
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "SystemComponent:dispatch"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 125
    new-instance p2, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/h$a;-><init>(Lcom/ali/telescope/internal/plugins/systemcompoment/h;Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->g:Landroid/os/Handler;

    .line 126
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->W:Z

    if-eqz p1, :cond_4

    .line 127
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "SystemComponent:sample"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 129
    new-instance p2, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Lcom/ali/telescope/internal/plugins/systemcompoment/h$c;-><init>(Lcom/ali/telescope/internal/plugins/systemcompoment/h;Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->h:Landroid/os/Handler;

    :cond_4
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 163
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    const/4 v0, 0x1

    .line 164
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->isDestroy:Z

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 4

    .line 135
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    .line 136
    iget p1, p2, Lcom/ali/telescope/base/event/Event;->eventType:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_0

    .line 137
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->J:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 138
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->J:Z

    .line 139
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->mApplication:Landroid/app/Application;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->j:Ljava/lang/String;

    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->D:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-static {p1, p2, v0, v1}, Lcom/ali/telescope/util/i;->a(Landroid/content/Context;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 146
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    const/4 p1, 0x1

    .line 147
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->l:Z

    return-void
.end method

.method public onResume(II)V
    .locals 0

    .line 152
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    const/4 p1, 0x0

    .line 153
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/systemcompoment/h;->l:Z

    return-void
.end method
