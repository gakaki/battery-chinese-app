.class public Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "IOMonitorPlugin.java"

# interfaces
.implements Llibcore/io/BlockGuardOsWrapper$IOEventListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "IOMonitor"

.field private static isDebug:Z

.field private static isDestroy:Z

.field private static mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

.field private static sMainThread:Ljava/lang/Thread;


# instance fields
.field private threshold:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    sput-object v0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->sMainThread:Ljava/lang/Thread;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    const/16 v0, 0x14

    .line 39
    iput v0, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->threshold:I

    return-void
.end method

.method static synthetic access$000()Lcom/ali/telescope/base/plugin/ITelescopeContext;
    .locals 1

    .line 29
    sget-object v0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    return-object v0
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 29
    sget-boolean v0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->isDebug:Z

    return v0
.end method

.method public static onSqlTime(J)V
    .locals 8

    .line 85
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->sMainThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    sget-boolean v0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->isDestroy:Z

    if-nez v0, :cond_0

    .line 86
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 87
    new-instance v7, Lcom/ali/telescope/internal/plugins/threadio/a;

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v2

    long-to-int v4, p0

    const/4 v5, 0x3

    move-object v1, v7

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/ali/telescope/internal/plugins/threadio/a;-><init>(JIILjava/lang/Throwable;)V

    .line 88
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;

    invoke-direct {v2, v7, p0, p1, v0}, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;-><init>(Lcom/ali/telescope/internal/plugins/threadio/a;JLjava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 2

    .line 45
    const-class v0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;

    invoke-super {p0, p1, p2, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V

    .line 46
    sput-object p2, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->mTelescopeContext:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 p1, 0x0

    if-eqz p3, :cond_0

    const/16 p2, 0x14

    const-string v1, "threshold"

    .line 48
    invoke-virtual {p3, v1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->threshold:I

    const-string p2, "debug"

    .line 49
    invoke-virtual {p3, p2, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    sput-boolean p2, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->isDebug:Z

    .line 51
    :cond_0
    invoke-static {}, Llibcore/io/BlockGuardOsWrapper;->instance()Llibcore/io/BlockGuardOsWrapper;

    move-result-object p2

    invoke-virtual {p2, p0}, Llibcore/io/BlockGuardOsWrapper;->setIOEventListener(Llibcore/io/BlockGuardOsWrapper$IOEventListener;)V

    .line 52
    invoke-static {}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->isSupport()Z

    move-result p2

    if-eqz p2, :cond_1

    :try_start_0
    const-string p2, "onSqlTime"

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Class;

    .line 55
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v1, p3, p1

    invoke-virtual {v0, p2, p3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 56
    iget p2, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->threshold:I

    invoke-static {p2, v0, p1}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->a(ILjava/lang/Class;Ljava/lang/reflect/Method;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 58
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 75
    invoke-super {p0}, Lcom/ali/telescope/base/plugin/Plugin;->onDestroy()V

    const/4 v0, 0x1

    .line 76
    sput-boolean v0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->isDestroy:Z

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 0

    .line 81
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    return-void
.end method

.method public onPause(II)V
    .locals 0

    .line 70
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    return-void
.end method

.method public onReadFromDisk(I)V
    .locals 8

    .line 102
    iget v0, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->threshold:I

    if-le p1, v0, :cond_0

    sget-boolean v0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->isDestroy:Z

    if-nez v0, :cond_0

    .line 103
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->sMainThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    .line 104
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 105
    new-instance v1, Lcom/ali/telescope/internal/plugins/threadio/a;

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v3

    const/4 v6, 0x1

    move-object v2, v1

    move v5, p1

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lcom/ali/telescope/internal/plugins/threadio/a;-><init>(JIILjava/lang/Throwable;)V

    .line 106
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$2;

    invoke-direct {v3, p0, v1, p1, v0}, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$2;-><init>(Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;Lcom/ali/telescope/internal/plugins/threadio/a;ILjava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onResume(II)V
    .locals 0

    .line 65
    invoke-super {p0, p1, p2}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    return-void
.end method

.method public onWriteToDisk(I)V
    .locals 8

    .line 124
    iget v0, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->threshold:I

    if-le p1, v0, :cond_0

    sget-boolean v0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->isDestroy:Z

    if-nez v0, :cond_0

    .line 125
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->sMainThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    .line 126
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 127
    new-instance v1, Lcom/ali/telescope/internal/plugins/threadio/a;

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v3

    const/4 v6, 0x2

    move-object v2, v1

    move v5, p1

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lcom/ali/telescope/internal/plugins/threadio/a;-><init>(JIILjava/lang/Throwable;)V

    .line 128
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;

    invoke-direct {v3, p0, v1, p1, v0}, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;-><init>(Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;Lcom/ali/telescope/internal/plugins/threadio/a;ILjava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
