.class public Lcom/ali/telescope/internal/plugins/f/a;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "ResourceLeakPlugin.java"

# interfaces
.implements Ldalvik/system/CloseGuard$Reporter;


# instance fields
.field private D:J

.field private I:Z

.field private J:Z

.field private Z:I

.field private aa:I

.field private b:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isDebug:Z

.field private j:Ljava/lang/String;

.field private mApplication:Landroid/app/Application;

.field private mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    const/16 v0, 0x14

    .line 40
    iput v0, p0, Lcom/ali/telescope/internal/plugins/f/a;->Z:I

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/f/a;->b:Ljava/util/Set;

    const/4 v0, 0x3

    .line 46
    iput v0, p0, Lcom/ali/telescope/internal/plugins/f/a;->aa:I

    return-void
.end method

.method private m()V
    .locals 3

    .line 97
    new-instance v0, Landroid/os/StrictMode$VmPolicy$Builder;

    invoke-direct {v0}, Landroid/os/StrictMode$VmPolicy$Builder;-><init>()V

    .line 98
    invoke-virtual {v0}, Landroid/os/StrictMode$VmPolicy$Builder;->detectLeakedClosableObjects()Landroid/os/StrictMode$VmPolicy$Builder;

    .line 99
    invoke-virtual {v0}, Landroid/os/StrictMode$VmPolicy$Builder;->detectLeakedSqlLiteObjects()Landroid/os/StrictMode$VmPolicy$Builder;

    .line 100
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x10

    if-lt v1, v2, :cond_0

    .line 101
    invoke-virtual {v0}, Landroid/os/StrictMode$VmPolicy$Builder;->detectLeakedRegistrationObjects()Landroid/os/StrictMode$VmPolicy$Builder;

    .line 103
    :cond_0
    invoke-virtual {v0}, Landroid/os/StrictMode$VmPolicy$Builder;->penaltyLog()Landroid/os/StrictMode$VmPolicy$Builder;

    .line 104
    invoke-virtual {v0}, Landroid/os/StrictMode$VmPolicy$Builder;->build()Landroid/os/StrictMode$VmPolicy;

    move-result-object v0

    invoke-static {v0}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    return-void
.end method

.method private n()V
    .locals 3

    .line 109
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "dalvik.system.CloseGuard"

    const-string v2, "REPORTER"

    invoke-static {v0, v1, v2}, Lcom/ali/telescope/util/f;->a(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    .line 110
    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 112
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 2

    .line 57
    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    .line 58
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->mApplication:Landroid/app/Application;

    .line 59
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/f/a;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    const-string p2, "debug"

    .line 61
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->isDebug:Z

    const/4 p1, 0x3

    const-string p2, "pick_times"

    .line 62
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->aa:I

    .line 64
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "resource_leak_pick_times_"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Lcom/ali/telescope/data/AppConfig;->versionName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->j:Ljava/lang/String;

    .line 65
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/f/a;->mApplication:Landroid/app/Application;

    const-wide/16 v0, 0x0

    invoke-static {p2, p1, v0, v1}, Lcom/ali/telescope/util/i;->a(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->D:J

    .line 67
    iget p3, p0, Lcom/ali/telescope/internal/plugins/f/a;->aa:I

    int-to-long v0, p3

    cmp-long p3, p1, v0

    if-ltz p3, :cond_1

    return-void

    .line 71
    :cond_1
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/f/a;->m()V

    .line 72
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/f/a;->n()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 92
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    const/4 v0, 0x1

    .line 93
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/f/a;->I:Z

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 0

    .line 87
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 82
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    return-void
.end method

.method public onResume(II)V
    .locals 0

    .line 77
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    return-void
.end method

.method public report(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    .line 121
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->I:Z

    if-eqz p1, :cond_0

    return-void

    .line 125
    :cond_0
    iget-boolean p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->J:Z

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 126
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/f/a;->J:Z

    .line 127
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->mApplication:Landroid/app/Application;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/f/a;->j:Ljava/lang/String;

    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/f/a;->D:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-static {p1, v1, v2, v3}, Lcom/ali/telescope/util/i;->a(Landroid/content/Context;Ljava/lang/String;J)V

    .line 130
    :cond_1
    iget p1, p0, Lcom/ali/telescope/internal/plugins/f/a;->Z:I

    if-lez p1, :cond_5

    .line 131
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 134
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/f/a;->b:Ljava/util/Set;

    monitor-enter v2

    .line 135
    :try_start_0
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/f/a;->b:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_2

    .line 136
    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/f/a;->b:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 139
    :goto_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_5

    .line 142
    iget v1, p0, Lcom/ali/telescope/internal/plugins/f/a;->Z:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/ali/telescope/internal/plugins/f/a;->Z:I

    .line 143
    iget-boolean v1, p0, Lcom/ali/telescope/internal/plugins/f/a;->isDebug:Z

    if-eqz v1, :cond_3

    .line 144
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/f/a;->pluginID:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    aput-object p1, v0, v4

    invoke-static {v1, v0}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 146
    :cond_3
    new-instance p1, Lcom/ali/telescope/internal/plugins/f/b;

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v0

    invoke-direct {p1, v0, v1, p2}, Lcom/ali/telescope/internal/plugins/f/b;-><init>(JLjava/lang/Throwable;)V

    .line 148
    iget-boolean p2, p0, Lcom/ali/telescope/internal/plugins/f/a;->isDebug:Z

    if-eqz p2, :cond_4

    .line 149
    invoke-static {}, Lcom/ali/telescope/internal/a/a;->a()Lcom/ali/telescope/internal/a/a;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResourceLeakPlugin"

    const-string v2, "resource leak"

    invoke-virtual {p2, v1, v2, v0, p1}, Lcom/ali/telescope/internal/a/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 151
    :cond_4
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/f/a;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {p2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 139
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_5
    :goto_1
    return-void
.end method
