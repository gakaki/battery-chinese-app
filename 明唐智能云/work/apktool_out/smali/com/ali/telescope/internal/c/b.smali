.class public Lcom/ali/telescope/internal/c/b;
.super Ljava/lang/Object;
.source "PluginManager.java"


# static fields
.field private static volatile a:Landroid/app/Application;

.field private static volatile a:Lcom/ali/telescope/base/plugin/ITelescopeContext;

.field private static b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ali/telescope/base/plugin/Plugin;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Z

.field private static c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/c/b;->b:Ljava/util/Map;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/c/b;->c:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/c/b;->d:Ljava/util/Map;

    return-void
.end method

.method static synthetic a()Landroid/app/Application;
    .locals 1

    .line 41
    sget-object v0, Lcom/ali/telescope/internal/c/b;->a:Landroid/app/Application;

    return-object v0
.end method

.method public static a()Lcom/ali/telescope/base/plugin/ITelescopeContext;
    .locals 1

    .line 192
    sget-object v0, Lcom/ali/telescope/internal/c/b;->a:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Lcom/ali/telescope/base/plugin/Plugin;
    .locals 1

    .line 146
    sget-object v0, Lcom/ali/telescope/internal/c/b;->b:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ali/telescope/base/plugin/Plugin;

    return-object p0
.end method

.method public static a()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/ali/telescope/base/plugin/Plugin;",
            ">;"
        }
    .end annotation

    .line 142
    sget-object v0, Lcom/ali/telescope/internal/c/b;->b:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized a(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;)V
    .locals 3

    const-class v0, Lcom/ali/telescope/internal/c/b;

    monitor-enter v0

    .line 59
    :try_start_0
    sget-boolean v1, Lcom/ali/telescope/internal/c/b;->b:Z

    if-nez v1, :cond_0

    .line 60
    sput-object p0, Lcom/ali/telescope/internal/c/b;->a:Landroid/app/Application;

    .line 61
    sput-object p1, Lcom/ali/telescope/internal/c/b;->a:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const-string p0, "CpuPlugin"

    .line 63
    const-class p1, Lcom/ali/telescope/internal/plugins/c/b;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "MemoryPlugin"

    .line 64
    const-class p1, Lcom/ali/telescope/internal/plugins/d/b;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "SmoothPlugin"

    .line 65
    const-class p1, Lcom/ali/telescope/internal/plugins/g/b;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "AppEventDetectPlugin"

    .line 66
    const-class p1, Lcom/ali/telescope/internal/plugins/b/c;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "MemoryLeakPlugin"

    .line 67
    const-class p1, Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "SystemComponentPlugin"

    .line 69
    const-class p1, Lcom/ali/telescope/internal/plugins/systemcompoment/h;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "PageLoadPlugin"

    .line 70
    const-class p1, Lcom/ali/telescope/internal/plugins/e/f;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "StartPrefPlugin"

    .line 73
    const-class p1, Lcom/ali/telescope/internal/plugins/h/b;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "MainThreadIoPlugin"

    .line 74
    const-class p1, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "ResourceLeakPlugin"

    .line 75
    const-class p1, Lcom/ali/telescope/internal/plugins/f/a;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "UploadPlugin"

    .line 76
    const-class p1, Lcom/ali/telescope/internal/plugins/i/a;

    invoke-static {p0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;)V

    const/4 p0, 0x1

    .line 77
    sput-boolean p0, Lcom/ali/telescope/internal/c/b;->b:Z

    .line 79
    new-instance p0, Lcom/ali/telescope/internal/plugins/a/a;

    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/a/a;-><init>()V

    sget-object p1, Lcom/ali/telescope/internal/c/b;->a:Landroid/app/Application;

    sget-object v1, Lcom/ali/telescope/internal/c/b;->a:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v1, v2}, Lcom/ali/telescope/internal/plugins/a/a;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1

    .line 84
    sget-object v0, Lcom/ali/telescope/internal/c/b;->d:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/Class;Lorg/json/JSONObject;)V
    .locals 1

    .line 115
    invoke-static {}, Lcom/ali/telescope/internal/c/b;->c()V

    .line 116
    new-instance v0, Lcom/ali/telescope/internal/c/b$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/ali/telescope/internal/c/b$1;-><init>(Ljava/lang/String;Ljava/lang/Class;Lorg/json/JSONObject;)V

    const-string p1, "StartPrefPlugin"

    .line 134
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 135
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 137
    :cond_0
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public static a(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    .line 107
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.ali.telescope."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 108
    invoke-static {p0, v0, p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 110
    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static a(Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ali/telescope/internal/c/a/a;",
            ">;)V"
        }
    .end annotation

    .line 88
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 89
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 90
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ali/telescope/internal/c/a/a;

    .line 91
    iget-object v2, v1, Lcom/ali/telescope/internal/c/a/a;->name:Ljava/lang/String;

    invoke-static {v2}, Lcom/ali/telescope/internal/c/a;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-boolean v2, v1, Lcom/ali/telescope/internal/c/a/a;->d:Z

    if-eqz v2, :cond_0

    .line 92
    iget-object v2, v1, Lcom/ali/telescope/internal/c/a/a;->name:Ljava/lang/String;

    invoke-static {v2}, Lcom/ali/telescope/base/plugin/PluginIDContant;->isOuterPlugin(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 93
    iget-object v2, v1, Lcom/ali/telescope/internal/c/a/a;->name:Ljava/lang/String;

    iget-object v1, v1, Lcom/ali/telescope/internal/c/a/a;->b:Lorg/json/JSONObject;

    invoke-static {v2, v1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_0

    .line 94
    :cond_1
    sget-object v2, Lcom/ali/telescope/internal/c/b;->d:Ljava/util/Map;

    iget-object v3, v1, Lcom/ali/telescope/internal/c/a/a;->name:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 95
    iget-object v2, v1, Lcom/ali/telescope/internal/c/a/a;->name:Ljava/lang/String;

    sget-object v3, Lcom/ali/telescope/internal/c/b;->d:Ljava/util/Map;

    iget-object v4, v1, Lcom/ali/telescope/internal/c/a/a;->name:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Class;

    iget-object v1, v1, Lcom/ali/telescope/internal/c/a/a;->b:Lorg/json/JSONObject;

    invoke-static {v2, v3, v1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;Ljava/lang/Class;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 97
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The plugin ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lcom/ali/telescope/internal/c/a/a;->name:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] is not supported!"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v3

    const-string v1, "PLUGIN_MANAGER"

    invoke-static {v1, v2}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method static synthetic b()Lcom/ali/telescope/base/plugin/ITelescopeContext;
    .locals 1

    .line 41
    sget-object v0, Lcom/ali/telescope/internal/c/b;->a:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    return-object v0
.end method

.method static synthetic b()Ljava/util/Map;
    .locals 1

    .line 41
    sget-object v0, Lcom/ali/telescope/internal/c/b;->b:Ljava/util/Map;

    return-object v0
.end method

.method private static declared-synchronized c()V
    .locals 3

    const-class v0, Lcom/ali/telescope/internal/c/b;

    monitor-enter v0

    .line 150
    :try_start_0
    sget-boolean v1, Lcom/ali/telescope/internal/c/b;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 153
    monitor-exit v0

    return-void

    .line 151
    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "please call init first"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
