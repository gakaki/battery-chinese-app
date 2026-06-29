.class public Lcom/ali/telescope/internal/plugins/memleak/b;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "MemoryLeakPlugin.java"


# instance fields
.field private a:Ljava/io/File;

.field private a:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/io/File;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private c:Landroid/os/Handler;

.field private c:Ljava/lang/Runnable;

.field private d:Ljava/lang/Runnable;

.field private e:Ljava/lang/Runnable;

.field private m:I

.field private m:Z

.field private mApplication:Landroid/app/Application;

.field private mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

.field private n:Z

.field private volatile o:Z

.field private p:Z

.field private q:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->b:Ljava/util/List;

    .line 57
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->a:Ljava/util/WeakHashMap;

    const/16 v0, 0xe

    .line 73
    iput v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->m:I

    .line 159
    new-instance v0, Lcom/ali/telescope/internal/plugins/memleak/b$1;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/memleak/b$1;-><init>(Lcom/ali/telescope/internal/plugins/memleak/b;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Ljava/lang/Runnable;

    .line 205
    new-instance v0, Lcom/ali/telescope/internal/plugins/memleak/b$2;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/memleak/b$2;-><init>(Lcom/ali/telescope/internal/plugins/memleak/b;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->d:Ljava/lang/Runnable;

    .line 246
    new-instance v0, Lcom/ali/telescope/internal/plugins/memleak/b$3;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/memleak/b$3;-><init>(Lcom/ali/telescope/internal/plugins/memleak/b;)V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->e:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/memleak/b;)Landroid/app/Application;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->mApplication:Landroid/app/Application;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/memleak/b;)Landroid/os/Handler;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/memleak/b;)Lcom/ali/telescope/base/plugin/ITelescopeContext;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/io/File;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->b:Ljava/io/File;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/lang/Runnable;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->e:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/util/WeakHashMap;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->a:Ljava/util/WeakHashMap;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/memleak/b;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->m:Z

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/memleak/b;Z)Z
    .locals 0

    .line 41
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->o:Z

    return p1
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/io/File;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->a:Ljava/io/File;

    return-object p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/lang/Runnable;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->d:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/memleak/b;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->q:Z

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/memleak/b;Z)Z
    .locals 0

    .line 41
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->q:Z

    return p1
.end method

.method static synthetic c(Lcom/ali/telescope/internal/plugins/memleak/b;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->n:Z

    return p0
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    .line 271
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    .line 272
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "watchedObject : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "MemoryLeak"

    invoke-static {v2, v1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 273
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->b:Ljava/util/List;

    new-instance v2, Lcom/ali/telescope/internal/plugins/memleak/KeyedWeakReference;

    invoke-direct {v2, p1, v0}, Lcom/ali/telescope/internal/plugins/memleak/KeyedWeakReference;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public isPaused()Z
    .locals 1

    .line 156
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->p:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->o:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 4

    if-eqz p3, :cond_0

    .line 85
    iget v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->m:I

    const-string v1, "interval_days"

    invoke-virtual {p3, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p3

    iput p3, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->m:I

    .line 87
    :cond_0
    new-instance p3, Ljava/io/File;

    invoke-virtual {p1}, Landroid/app/Application;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "dump.hprof"

    invoke-direct {p3, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->a:Ljava/io/File;

    .line 88
    new-instance p3, Ljava/io/File;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/Application;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "leak_result.txt"

    invoke-direct {p3, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->b:Ljava/io/File;

    const/4 p3, 0x1

    .line 89
    iput p3, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->priority:I

    .line 90
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->mApplication:Landroid/app/Application;

    .line 91
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    .line 93
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p2

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2710

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string p2, "last_memleak_time"

    .line 96
    invoke-static {p1, p2, v0, v1}, Lcom/ali/telescope/util/i;->a(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide p1

    sub-long/2addr v0, p1

    const-wide/16 p1, 0x0

    cmp-long v2, v0, p1

    if-eqz v2, :cond_1

    .line 97
    iget p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->m:I

    int-to-long p1, p1

    const-wide/32 v2, 0x15180

    mul-long p1, p1, v2

    cmp-long v2, v0, p1

    if-gez v2, :cond_1

    return-void

    .line 101
    :cond_1
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p2, 0x2

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->pluginID:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 102
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->pluginID:Ljava/lang/String;

    invoke-interface {p1, p3, p2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->registerBroadcast(ILjava/lang/String;)V

    .line 104
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Landroid/os/Handler;

    .line 105
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->d:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 108
    const-class p1, Lcom/ali/telescope/internal/plugins/memleak/KeyedWeakReference;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const/4 v0, 0x1

    .line 150
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->m:Z

    .line 151
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->d:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 117
    check-cast p2, Lcom/ali/telescope/base/event/ActivityEvent;

    .line 119
    iget p1, p2, Lcom/ali/telescope/base/event/ActivityEvent;->subEvent:I

    const/4 v1, 0x6

    if-ne p1, v1, :cond_2

    .line 120
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->a:Ljava/util/WeakHashMap;

    iget-object p2, p2, Lcom/ali/telescope/base/event/ActivityEvent;->target:Landroid/app/Activity;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne p1, v2, :cond_2

    .line 123
    check-cast p2, Lcom/ali/telescope/base/event/AppEvent;

    .line 124
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v1, :cond_1

    .line 125
    iput-boolean v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->n:Z

    goto :goto_0

    .line 126
    :cond_1
    iget p1, p2, Lcom/ali/telescope/base/event/AppEvent;->subEvent:I

    if-ne p1, v2, :cond_2

    .line 127
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->n:Z

    .line 128
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Landroid/os/Handler;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->e:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 135
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    .line 136
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Landroid/os/Handler;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->d:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    .line 137
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->p:Z

    return-void
.end method

.method public onResume(II)V
    .locals 2

    .line 142
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    .line 143
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Landroid/os/Handler;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->d:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 144
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->c:Landroid/os/Handler;

    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->d:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x0

    .line 145
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b;->p:Z

    return-void
.end method
