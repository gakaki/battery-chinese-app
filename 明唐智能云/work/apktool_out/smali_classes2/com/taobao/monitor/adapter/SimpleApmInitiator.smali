.class public Lcom/taobao/monitor/adapter/SimpleApmInitiator;
.super Ljava/lang/Object;
.source "SimpleApmInitiator.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final TAG:Ljava/lang/String; = "TBAPMAdapterLaunchers"


# instance fields
.field private apmStartTime:J

.field private cpuStartTime:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->apmStartTime:J

    .line 46
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->cpuStartTime:J

    return-void
.end method

.method private initAPMFunction(Landroid/app/Application;Ljava/util/HashMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 79
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-static {}, Lcom/taobao/monitor/a;->a()Lcom/taobao/monitor/a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/monitor/a;->handler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/impl/common/Global;->setHandler(Landroid/os/Handler;)V

    .line 81
    invoke-direct {p0, p1, p2}, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->initAPMLauncher(Landroid/app/Application;Ljava/util/HashMap;)V

    .line 83
    invoke-direct {p0, p1}, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->initTbRest(Landroid/app/Application;)V

    .line 85
    invoke-direct {p0, p1}, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->initFulltrace(Landroid/app/Application;)V

    .line 87
    invoke-direct {p0}, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->initDataHub()V

    .line 89
    invoke-direct {p0}, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->initLauncherProcedure()V

    .line 91
    invoke-direct {p0}, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->initWebView()V

    return-void
.end method

.method private initAPMLauncher(Landroid/app/Application;Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 245
    invoke-static {p1, p2}, Lcom/taobao/monitor/b;->a(Landroid/content/Context;Ljava/util/Map;)V

    .line 246
    invoke-static {p1, p2}, Lcom/taobao/monitor/APMLauncher;->init(Landroid/app/Application;Ljava/util/Map;)V

    .line 247
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object p1

    new-instance p2, Lcom/taobao/monitor/adapter/SimpleApmInitiator$4;

    invoke-direct {p2, p0}, Lcom/taobao/monitor/adapter/SimpleApmInitiator$4;-><init>(Lcom/taobao/monitor/adapter/SimpleApmInitiator;)V

    invoke-virtual {p1, p2}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setProxy(Lcom/taobao/monitor/impl/processor/pageload/IProcedureManager;)Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    return-void
.end method

.method private initDataHub()V
    .locals 2

    .line 101
    invoke-static {}, Lcom/ali/ha/datahub/DataHub;->getInstance()Lcom/ali/ha/datahub/DataHub;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2;

    invoke-direct {v1, p0}, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2;-><init>(Lcom/taobao/monitor/adapter/SimpleApmInitiator;)V

    invoke-virtual {v0, v1}, Lcom/ali/ha/datahub/DataHub;->init(Lcom/ali/ha/datahub/BizSubscriber;)V

    return-void
.end method

.method private initDeviceEvaluation(Landroid/app/Application;)V
    .locals 2

    .line 67
    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v0

    invoke-static {}, Lcom/ali/ha/fulltrace/FulltraceGlobal;->instance()Lcom/ali/ha/fulltrace/FulltraceGlobal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/ha/fulltrace/FulltraceGlobal;->dumpHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->setUp(Landroid/app/Application;Landroid/os/Handler;)V

    .line 68
    new-instance p1, Lcom/taobao/monitor/adapter/SimpleApmInitiator$1;

    invoke-direct {p1, p0}, Lcom/taobao/monitor/adapter/SimpleApmInitiator$1;-><init>(Lcom/taobao/monitor/adapter/SimpleApmInitiator;)V

    invoke-static {p1}, Lcom/taobao/monitor/a/a;->start(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initFulltrace(Landroid/app/Application;)V
    .locals 1

    .line 267
    new-instance v0, Lcom/taobao/monitor/adapter/SimpleApmInitiator$5;

    invoke-direct {v0, p0, p1}, Lcom/taobao/monitor/adapter/SimpleApmInitiator$5;-><init>(Lcom/taobao/monitor/adapter/SimpleApmInitiator;Landroid/app/Application;)V

    invoke-static {v0}, Lcom/taobao/monitor/a/a;->start(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initLauncherProcedure()V
    .locals 5

    .line 212
    new-instance v0, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    invoke-direct {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;-><init>()V

    const/4 v1, 0x0

    .line 213
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setIndependent(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 214
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setUpload(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 215
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParentNeedStats(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v3, 0x0

    .line 216
    invoke-virtual {v0, v3}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParent(Lcom/taobao/monitor/procedure/IProcedure;)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 217
    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->build()Lcom/taobao/monitor/procedure/ProcedureConfig;

    move-result-object v0

    .line 219
    sget-object v3, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    const-string v4, "/startup"

    invoke-static {v4}, Lcom/taobao/monitor/impl/util/TopicUtils;->getFullTopic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v0}, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->createProcedure(Ljava/lang/String;Lcom/taobao/monitor/procedure/ProcedureConfig;)Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    .line 220
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->begin()Lcom/taobao/monitor/procedure/IProcedure;

    .line 221
    sget-object v3, Lcom/taobao/monitor/a;->a:Lcom/taobao/monitor/procedure/ProcedureManager;

    invoke-virtual {v3, v0}, Lcom/taobao/monitor/procedure/ProcedureManager;->setLauncherProcedure(Lcom/taobao/monitor/procedure/IProcedure;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 223
    new-instance v3, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    invoke-direct {v3}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;-><init>()V

    .line 224
    invoke-virtual {v3, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setIndependent(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v3

    .line 225
    invoke-virtual {v3, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setUpload(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v3

    .line 226
    invoke-virtual {v3, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParentNeedStats(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v3

    .line 227
    invoke-virtual {v3, v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParent(Lcom/taobao/monitor/procedure/IProcedure;)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 228
    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->build()Lcom/taobao/monitor/procedure/ProcedureConfig;

    move-result-object v0

    .line 230
    sget-object v3, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    const-string v4, "/APMSelf"

    invoke-virtual {v3, v4, v0}, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->createProcedure(Ljava/lang/String;Lcom/taobao/monitor/procedure/ProcedureConfig;)Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    .line 231
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->begin()Lcom/taobao/monitor/procedure/IProcedure;

    .line 232
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    if-ne v3, v4, :cond_0

    const/4 v1, 0x1

    .line 233
    :cond_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isMainThread"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 234
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "threadName"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 235
    iget-wide v1, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->apmStartTime:J

    const-string v3, "taskStart"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 236
    iget-wide v1, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->cpuStartTime:J

    const-string v3, "cpuStartTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 237
    invoke-static {}, Lcom/taobao/monitor/adapter/b;->a()V

    .line 238
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "taskEnd"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 239
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v1

    const-string v3, "cpuEndTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 240
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->end()Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method private initTbRest(Landroid/app/Application;)V
    .locals 1

    .line 96
    invoke-static {}, Lcom/taobao/monitor/d/b;->a()Lcom/taobao/monitor/d/b;

    move-result-object p1

    new-instance v0, Lcom/taobao/monitor/adapter/b/c;

    invoke-direct {v0}, Lcom/taobao/monitor/adapter/b/c;-><init>()V

    invoke-virtual {p1, v0}, Lcom/taobao/monitor/d/b;->a(Lcom/taobao/monitor/d/a;)Lcom/taobao/monitor/d/b;

    return-void
.end method

.method private initWebView()V
    .locals 2

    .line 185
    sget-object v0, Lcom/taobao/monitor/impl/data/WebViewProxy;->INSTANCE:Lcom/taobao/monitor/impl/data/WebViewProxy;

    new-instance v1, Lcom/taobao/monitor/adapter/SimpleApmInitiator$3;

    invoke-direct {v1, p0}, Lcom/taobao/monitor/adapter/SimpleApmInitiator$3;-><init>(Lcom/taobao/monitor/adapter/SimpleApmInitiator;)V

    invoke-virtual {v0, v1}, Lcom/taobao/monitor/impl/data/WebViewProxy;->setReal(Lcom/taobao/monitor/impl/data/IWebView;)Lcom/taobao/monitor/impl/data/WebViewProxy;

    return-void
.end method

.method public static setDebug(Z)V
    .locals 0

    .line 63
    invoke-static {p0}, Lcom/taobao/monitor/impl/logger/Logger;->setDebug(Z)V

    return-void
.end method


# virtual methods
.method public init(Landroid/app/Application;Ljava/util/HashMap;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 50
    sget-boolean v0, Lcom/taobao/monitor/adapter/a/a;->a:Z

    const/4 v1, 0x0

    const-string v2, "TBAPMAdapterLaunchers"

    const/4 v3, 0x1

    if-nez v0, :cond_0

    new-array v0, v3, [Ljava/lang/Object;

    const-string v4, "init start"

    aput-object v4, v0, v1

    .line 51
    invoke-static {v2, v0}, Lcom/taobao/monitor/impl/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    sput-boolean v3, Lcom/taobao/monitor/adapter/a/a;->open:Z

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->initAPMFunction(Landroid/app/Application;Ljava/util/HashMap;)V

    .line 54
    invoke-direct {p0, p1}, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->initDeviceEvaluation(Landroid/app/Application;)V

    new-array p1, v3, [Ljava/lang/Object;

    const-string p2, "init end"

    aput-object p2, p1, v1

    .line 55
    invoke-static {v2, p1}, Lcom/taobao/monitor/impl/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 56
    sput-boolean v3, Lcom/taobao/monitor/adapter/a/a;->a:Z

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "apmStartTime:"

    aput-object p2, p1, v1

    .line 59
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator;->apmStartTime:J

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, p1, v3

    invoke-static {v2, p1}, Lcom/taobao/monitor/impl/logger/Logger;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
