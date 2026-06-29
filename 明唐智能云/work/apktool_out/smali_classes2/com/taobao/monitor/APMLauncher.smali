.class public Lcom/taobao/monitor/APMLauncher;
.super Ljava/lang/Object;
.source "APMLauncher.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "APMLauncher"

.field private static init:Z = false

.field private static final launchHelper:Lcom/taobao/application/common/data/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    new-instance v0, Lcom/taobao/application/common/data/c;

    invoke-direct {v0}, Lcom/taobao/application/common/data/c;-><init>()V

    sput-object v0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/taobao/application/common/data/c;
    .locals 1

    .line 58
    sget-object v0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    return-object v0
.end method

.method static synthetic access$100()V
    .locals 0

    .line 58
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->initOppoCPUResource()V

    return-void
.end method

.method static synthetic access$200()V
    .locals 0

    .line 58
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->initExecutor()V

    return-void
.end method

.method static synthetic access$300()V
    .locals 0

    .line 58
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->initWeex()V

    return-void
.end method

.method static synthetic access$400()V
    .locals 0

    .line 58
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->initProcessStartTime()V

    return-void
.end method

.method private static firstAsyncMessage()V
    .locals 2

    .line 232
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/APMLauncher$3;

    invoke-direct {v1}, Lcom/taobao/monitor/APMLauncher$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static init(Landroid/app/Application;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 70
    sget-boolean v0, Lcom/taobao/monitor/APMLauncher;->init:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 72
    sput-boolean v0, Lcom/taobao/monitor/APMLauncher;->init:Z

    .line 74
    invoke-static {p0, p1}, Lcom/taobao/monitor/APMLauncher;->initParams(Landroid/app/Application;Ljava/util/Map;)V

    .line 76
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->initHotCold()V

    .line 78
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->initDispatcher()V

    .line 80
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->firstAsyncMessage()V

    .line 82
    invoke-static {p0}, Lcom/taobao/monitor/APMLauncher;->initLifecycle(Landroid/app/Application;)V

    .line 84
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->initHookActivityManager()V

    .line 86
    invoke-static {}, Lcom/taobao/monitor/APMLauncher;->initApmImpl()V

    :cond_0
    return-void
.end method

.method private static initApmImpl()V
    .locals 0

    .line 297
    invoke-static {}, Lcom/taobao/application/common/a;->a()V

    return-void
.end method

.method private static initDispatcher()V
    .locals 2

    .line 253
    new-instance v0, Lcom/taobao/monitor/impl/trace/f;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/f;-><init>()V

    const-string v1, "APPLICATION_LOW_MEMORY_DISPATCHER"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 254
    new-instance v0, Lcom/taobao/monitor/impl/trace/e;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/e;-><init>()V

    const-string v1, "APPLICATION_GC_DISPATCHER"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 257
    new-instance v0, Lcom/taobao/monitor/impl/trace/d;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/d;-><init>()V

    const-string v1, "APPLICATION_BACKGROUND_CHANGED_DISPATCHER"

    .line 258
    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 261
    new-instance v0, Lcom/taobao/monitor/impl/trace/i;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/i;-><init>()V

    const-string v1, "ACTIVITY_FPS_DISPATCHER"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 264
    new-instance v0, Lcom/taobao/monitor/impl/trace/c;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/c;-><init>()V

    .line 265
    new-instance v1, Lcom/taobao/monitor/impl/processor/pageload/e;

    invoke-direct {v1}, Lcom/taobao/monitor/impl/processor/pageload/e;-><init>()V

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/impl/trace/a;->addListener(Ljava/lang/Object;)V

    .line 266
    new-instance v1, Lcom/taobao/monitor/impl/processor/launcher/a;

    invoke-direct {v1}, Lcom/taobao/monitor/impl/processor/launcher/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/impl/trace/a;->addListener(Ljava/lang/Object;)V

    const-string v1, "ACTIVITY_LIFECYCLE_DISPATCHER"

    .line 267
    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 268
    new-instance v0, Lcom/taobao/monitor/impl/trace/b;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/b;-><init>()V

    const-string v1, "ACTIVITY_EVENT_DISPATCHER"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 269
    new-instance v0, Lcom/taobao/monitor/impl/trace/o;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/o;-><init>()V

    const-string v1, "ACTIVITY_USABLE_VISIBLE_DISPATCHER"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 272
    new-instance v0, Lcom/taobao/monitor/impl/trace/l;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/l;-><init>()V

    .line 273
    new-instance v1, Lcom/taobao/monitor/impl/processor/fragmentload/a;

    invoke-direct {v1}, Lcom/taobao/monitor/impl/processor/fragmentload/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/impl/trace/a;->addListener(Ljava/lang/Object;)V

    const-string v1, "FRAGMENT_LIFECYCLE_DISPATCHER"

    .line 274
    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 275
    new-instance v0, Lcom/taobao/monitor/impl/trace/o;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/o;-><init>()V

    const-string v1, "FRAGMENT_USABLE_VISIBLE_DISPATCHER"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 278
    new-instance v0, Lcom/taobao/monitor/impl/trace/m;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/m;-><init>()V

    const-string v1, "IMAGE_STAGE_DISPATCHER"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 281
    invoke-static {}, Lcom/taobao/phenix/lifecycle/PhenixLifeCycleManager;->instance()Lcom/taobao/phenix/lifecycle/PhenixLifeCycleManager;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/impl/data/d/a;

    invoke-direct {v1}, Lcom/taobao/monitor/impl/data/d/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/taobao/phenix/lifecycle/PhenixLifeCycleManager;->addLifeCycle(Lcom/taobao/phenix/lifecycle/IPhenixLifeCycle;)V

    .line 284
    new-instance v0, Lcom/taobao/monitor/impl/trace/n;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/trace/n;-><init>()V

    const-string v1, "NETWORK_STAGE_DISPATCHER"

    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;Lcom/taobao/monitor/impl/trace/IDispatcher;)V

    .line 287
    invoke-static {}, Lcom/taobao/network/lifecycle/NetworkLifecycleManager;->instance()Lcom/taobao/network/lifecycle/NetworkLifecycleManager;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/impl/data/e/a;

    invoke-direct {v1}, Lcom/taobao/monitor/impl/data/e/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/taobao/network/lifecycle/NetworkLifecycleManager;->setLifecycle(Lcom/taobao/network/lifecycle/INetworkLifecycle;)V

    .line 288
    invoke-static {}, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->instance()Lcom/taobao/network/lifecycle/MtopLifecycleManager;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/impl/data/e/a;

    invoke-direct {v1}, Lcom/taobao/monitor/impl/data/e/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->setLifecycle(Lcom/taobao/network/lifecycle/IMtopLifecycle;)V

    return-void
.end method

.method private static initExecutor()V
    .locals 1

    .line 292
    new-instance v0, Lcom/taobao/monitor/impl/data/c/a;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/data/c/a;-><init>()V

    .line 293
    invoke-virtual {v0}, Lcom/taobao/monitor/impl/data/c/a;->execute()V

    return-void
.end method

.method private static initHookActivityManager()V
    .locals 2

    .line 187
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    .line 188
    new-instance v0, Lcom/taobao/monitor/APMLauncher$2;

    invoke-direct {v0}, Lcom/taobao/monitor/APMLauncher$2;-><init>()V

    invoke-static {v0}, Lcom/taobao/monitor/APMLauncher;->runInMain(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private static initHotCold()V
    .locals 4

    .line 156
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/APMLauncher$1;

    invoke-direct {v1}, Lcom/taobao/monitor/APMLauncher$1;-><init>()V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static initLifecycle(Landroid/app/Application;)V
    .locals 1

    .line 177
    new-instance v0, Lcom/taobao/monitor/impl/data/a/b;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/data/a/b;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method private static initOppoCPUResource()V
    .locals 2

    const-string v0, "oppoCPUResource"

    const-string v1, "false"

    .line 226
    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 227
    sput-object v0, Lcom/taobao/monitor/impl/data/GlobalStats;->oppoCPUResource:Ljava/lang/String;

    return-void
.end method

.method private static initParams(Landroid/app/Application;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 91
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->launchStartTime:J

    .line 92
    sget-object v0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    const-string v1, "COLD"

    invoke-virtual {v0, v1}, Lcom/taobao/application/common/data/c;->a(Ljava/lang/String;)V

    .line 93
    sget-object v0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/taobao/application/common/data/c;->e(J)V

    .line 94
    sget-object v0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/taobao/application/common/data/c;->d(J)V

    const-string v0, "appVersion"

    if-eqz p1, :cond_0

    .line 97
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "unknown"

    invoke-static {v1, v2}, Lcom/taobao/monitor/impl/util/e;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->appVersion:Ljava/lang/String;

    const-string v1, "deviceId"

    .line 99
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 100
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 101
    check-cast p1, Ljava/lang/String;

    :try_start_0
    const-string v1, "UTF-8"

    .line 104
    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 108
    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ALI_APM/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/monitor/procedure"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "ALI_APM/device-id/monitor/procedure"

    .line 112
    :goto_0
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/taobao/monitor/impl/common/Global;->setContext(Landroid/content/Context;)Lcom/taobao/monitor/impl/common/Global;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/impl/common/Global;->setNamespace(Ljava/lang/String;)Lcom/taobao/monitor/impl/common/Global;

    .line 114
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object p0

    invoke-virtual {p0}, Lcom/taobao/monitor/impl/common/Global;->context()Landroid/content/Context;

    move-result-object p0

    const/4 p1, 0x0

    const-string v1, "apm"

    .line 115
    invoke-virtual {p0, v1, p1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, ""

    .line 116
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 117
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 119
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    .line 120
    sput-boolean v5, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstInstall:Z

    .line 121
    sput-boolean v5, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstLaunch:Z

    const-string p1, "NEW"

    .line 122
    sput-object p1, Lcom/taobao/monitor/impl/data/GlobalStats;->installType:Ljava/lang/String;

    .line 123
    sget-object p1, Lcom/taobao/monitor/impl/data/GlobalStats;->appVersion:Ljava/lang/String;

    invoke-interface {v3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :goto_1
    const/4 p1, 0x1

    goto :goto_2

    .line 126
    :cond_1
    sput-boolean p1, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstInstall:Z

    .line 127
    sget-object v4, Lcom/taobao/monitor/impl/data/GlobalStats;->appVersion:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v5

    sput-boolean v2, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstLaunch:Z

    const-string v2, "UPDATE"

    .line 128
    sput-object v2, Lcom/taobao/monitor/impl/data/GlobalStats;->installType:Ljava/lang/String;

    .line 129
    sget-boolean v2, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstLaunch:Z

    if-eqz v2, :cond_2

    .line 130
    sget-object p1, Lcom/taobao/monitor/impl/data/GlobalStats;->appVersion:Ljava/lang/String;

    invoke-interface {v3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    :cond_2
    :goto_2
    const-string v0, "LAST_TOP_ACTIVITY"

    .line 135
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastTopActivity:Ljava/lang/String;

    .line 136
    sget-object p0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastTopActivity:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 137
    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    :cond_3
    move v5, p1

    :goto_3
    if-eqz v5, :cond_4

    .line 142
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 145
    :cond_4
    invoke-static {}, Lcom/taobao/application/common/data/c$a;->a()J

    move-result-wide p0

    sput-wide p0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastProcessStartTime:J

    .line 147
    sget-object p0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    sget-boolean p1, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstLaunch:Z

    invoke-virtual {p0, p1}, Lcom/taobao/application/common/data/c;->b(Z)V

    .line 148
    sget-object p0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    sget-boolean p1, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstInstall:Z

    invoke-virtual {p0, p1}, Lcom/taobao/application/common/data/c;->a(Z)V

    .line 149
    sget-object p0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    sget-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->lastProcessStartTime:J

    invoke-virtual {p0, v0, v1}, Lcom/taobao/application/common/data/c;->a(J)V

    .line 151
    new-instance p0, Lcom/taobao/application/common/data/DeviceHelper;

    invoke-direct {p0}, Lcom/taobao/application/common/data/DeviceHelper;-><init>()V

    .line 152
    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/taobao/application/common/data/DeviceHelper;->setMobileModel(Ljava/lang/String;)V

    return-void
.end method

.method private static initProcessStartTime()V
    .locals 7

    .line 207
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 208
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/Process;->getStartUptimeMillis()J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 209
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    sput-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->processStartTime:J

    .line 210
    sget-object v0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    .line 211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/taobao/monitor/impl/data/GlobalStats;->processStartTime:J

    sub-long/2addr v3, v5

    sub-long/2addr v1, v3

    .line 210
    invoke-virtual {v0, v1, v2}, Lcom/taobao/application/common/data/c;->b(J)V

    goto :goto_0

    .line 213
    :cond_0
    invoke-static {}, Lcom/taobao/monitor/impl/util/d;->b()J

    move-result-wide v0

    .line 214
    sget-object v2, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    invoke-virtual {v2, v0, v1}, Lcom/taobao/application/common/data/c;->b(J)V

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 216
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    sub-long/2addr v2, v4

    sput-wide v2, Lcom/taobao/monitor/impl/data/GlobalStats;->processStartTime:J

    goto :goto_0

    .line 218
    :cond_1
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/Process;->getElapsedCpuTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    sput-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->processStartTime:J

    .line 221
    :goto_0
    sget-object v0, Lcom/taobao/monitor/APMLauncher;->launchHelper:Lcom/taobao/application/common/data/c;

    sget-wide v1, Lcom/taobao/monitor/impl/data/GlobalStats;->processStartTime:J

    invoke-virtual {v0, v1, v2}, Lcom/taobao/application/common/data/c;->c(J)V

    return-void
.end method

.method private static initWeex()V
    .locals 2

    .line 181
    sget-boolean v0, Lcom/taobao/monitor/impl/common/DynamicConstants;->needWeex:Z

    if-eqz v0, :cond_0

    .line 182
    invoke-static {}, Lcom/taobao/monitor/performance/APMAdapterFactoryProxy;->instance()Lcom/taobao/monitor/performance/APMAdapterFactoryProxy;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/impl/processor/a/a;

    invoke-direct {v1}, Lcom/taobao/monitor/impl/processor/a/a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/performance/APMAdapterFactoryProxy;->setFactory(Lcom/taobao/monitor/performance/IApmAdapterFactory;)V

    :cond_0
    return-void
.end method

.method private static runInMain(Ljava/lang/Runnable;)V
    .locals 2

    .line 198
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 199
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 201
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 202
    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
