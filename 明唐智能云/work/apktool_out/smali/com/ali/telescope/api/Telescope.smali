.class public Lcom/ali/telescope/api/Telescope;
.super Ljava/lang/Object;
.source "Telescope.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/api/Telescope$OnDesignatedActivityName;,
        Lcom/ali/telescope/api/Telescope$TelescopeConfig;
    }
.end annotation


# static fields
.field private static instance:Lcom/ali/telescope/api/Telescope;


# instance fields
.field private application:Landroid/app/Application;

.field private tcontext:Lcom/ali/telescope/internal/c/c;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/app/Application;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lcom/ali/telescope/api/Telescope;->tcontext:Lcom/ali/telescope/internal/c/c;

    .line 41
    iput-object v0, p0, Lcom/ali/telescope/api/Telescope;->application:Landroid/app/Application;

    .line 44
    iput-object p1, p0, Lcom/ali/telescope/api/Telescope;->application:Landroid/app/Application;

    return-void
.end method

.method static synthetic access$500(Lcom/ali/telescope/api/Telescope;)Landroid/app/Application;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/ali/telescope/api/Telescope;->application:Landroid/app/Application;

    return-object p0
.end method

.method public static addOnAccurateBootListener(Lcom/ali/telescope/interfaces/OnAccurateBootListener;)V
    .locals 1

    .line 192
    sget-object v0, Lcom/ali/telescope/api/Telescope;->instance:Lcom/ali/telescope/api/Telescope;

    if-nez v0, :cond_0

    return-void

    .line 193
    :cond_0
    iget-object v0, v0, Lcom/ali/telescope/api/Telescope;->tcontext:Lcom/ali/telescope/internal/c/c;

    invoke-virtual {v0, p0}, Lcom/ali/telescope/internal/c/c;->addOnAccurateBootListener(Lcom/ali/telescope/interfaces/OnAccurateBootListener;)V

    return-void
.end method

.method public static addTelescopeErrorReporter(Lcom/ali/telescope/interfaces/TelescopeErrReporter;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 201
    invoke-static {p0}, Lcom/ali/telescope/internal/report/ErrorReportManager;->addTelescopeErrorReporter(Lcom/ali/telescope/interfaces/TelescopeErrReporter;)V

    :cond_0
    return-void
.end method

.method public static addTelescopeEventDataListener(Lcom/ali/telescope/interfaces/TelescopeEventData;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 212
    invoke-static {p0}, Lcom/ali/telescope/internal/report/SendManager;->addListener(Lcom/ali/telescope/interfaces/TelescopeEventData;)V

    :cond_0
    return-void
.end method

.method private init(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Z
    .locals 2

    .line 77
    invoke-direct {p0, p1}, Lcom/ali/telescope/api/Telescope;->initAppConfig(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)V

    .line 78
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/api/Telescope;->application:Landroid/app/Application;

    invoke-virtual {v0, v1}, Lcom/ali/telescope/data/DeviceInfoManager;->init(Landroid/content/Context;)V

    .line 81
    invoke-direct {p0, p1}, Lcom/ali/telescope/api/Telescope;->loadPluginData(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)V

    .line 82
    new-instance v0, Lcom/ali/telescope/internal/c/c;

    invoke-direct {v0}, Lcom/ali/telescope/internal/c/c;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/api/Telescope;->tcontext:Lcom/ali/telescope/internal/c/c;

    .line 83
    iget-object v0, p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->nameConverter:Lcom/ali/telescope/base/plugin/INameConverter;

    if-eqz v0, :cond_0

    .line 84
    sget-object v0, Lcom/ali/telescope/api/Telescope;->instance:Lcom/ali/telescope/api/Telescope;

    iget-object v0, v0, Lcom/ali/telescope/api/Telescope;->tcontext:Lcom/ali/telescope/internal/c/c;

    iget-object v1, p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->nameConverter:Lcom/ali/telescope/base/plugin/INameConverter;

    invoke-virtual {v0, v1}, Lcom/ali/telescope/internal/c/c;->a(Lcom/ali/telescope/base/plugin/INameConverter;)V

    goto :goto_0

    .line 86
    :cond_0
    sget-object v0, Lcom/ali/telescope/api/Telescope;->instance:Lcom/ali/telescope/api/Telescope;

    iget-object v0, v0, Lcom/ali/telescope/api/Telescope;->tcontext:Lcom/ali/telescope/internal/c/c;

    sget-object v1, Lcom/ali/telescope/base/plugin/INameConverter;->DEFAULT_CONVERTR:Lcom/ali/telescope/base/plugin/INameConverter;

    invoke-virtual {v0, v1}, Lcom/ali/telescope/internal/c/c;->a(Lcom/ali/telescope/base/plugin/INameConverter;)V

    .line 89
    :goto_0
    invoke-direct {p0}, Lcom/ali/telescope/api/Telescope;->initSuperlog()V

    .line 91
    invoke-static {p1}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->access$000(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Landroid/app/Application;

    move-result-object p1

    invoke-static {p1}, Lcom/ali/telescope/internal/report/ErrorReportManager;->initContext(Landroid/content/Context;)V

    .line 93
    new-instance p1, Lcom/ali/telescope/internal/report/ErrReporterListener;

    invoke-direct {p1}, Lcom/ali/telescope/internal/report/ErrReporterListener;-><init>()V

    invoke-static {p1}, Lcom/ali/telescope/api/Telescope;->addTelescopeErrorReporter(Lcom/ali/telescope/interfaces/TelescopeErrReporter;)V

    .line 95
    iget-object p1, p0, Lcom/ali/telescope/api/Telescope;->application:Landroid/app/Application;

    iget-object v0, p0, Lcom/ali/telescope/api/Telescope;->tcontext:Lcom/ali/telescope/internal/c/c;

    invoke-static {p1, v0}, Lcom/ali/telescope/internal/c/b;->a(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;)V

    .line 96
    invoke-static {}, Lcom/ali/telescope/internal/c/a;->a()Ljava/util/Map;

    move-result-object p1

    .line 97
    invoke-static {p1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/util/Map;)V

    .line 98
    invoke-direct {p0, p1}, Lcom/ali/telescope/api/Telescope;->updateAwbPlugin(Ljava/util/Map;)V

    const/4 p1, 0x1

    return p1
.end method

.method private initAppConfig(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)V
    .locals 2

    .line 126
    new-instance v0, Lcom/ali/telescope/data/beans/AppParam;

    invoke-direct {v0}, Lcom/ali/telescope/data/beans/AppParam;-><init>()V

    .line 127
    iget-object v1, p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appKey:Ljava/lang/String;

    iput-object v1, v0, Lcom/ali/telescope/data/beans/AppParam;->appKey:Ljava/lang/String;

    .line 128
    invoke-static {p1}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->access$400(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/data/beans/AppParam;->versionName:Ljava/lang/String;

    .line 129
    iget-object v1, p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->packageName:Ljava/lang/String;

    iput-object v1, v0, Lcom/ali/telescope/data/beans/AppParam;->packageName:Ljava/lang/String;

    .line 130
    sget-object v1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->utdid:Ljava/lang/String;

    iput-object v1, v0, Lcom/ali/telescope/data/beans/AppParam;->utdid:Ljava/lang/String;

    .line 131
    sget-object v1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->imei:Ljava/lang/String;

    sput-object v1, Lcom/ali/telescope/data/beans/AppParam;->imei:Ljava/lang/String;

    .line 132
    sget-object v1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->imsi:Ljava/lang/String;

    sput-object v1, Lcom/ali/telescope/data/beans/AppParam;->imsi:Ljava/lang/String;

    .line 133
    sget-object v1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->channel:Ljava/lang/String;

    sput-object v1, Lcom/ali/telescope/data/beans/AppParam;->channel:Ljava/lang/String;

    .line 134
    iget-object p1, p1, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->isAliyunos:Ljava/lang/Boolean;

    iput-object p1, v0, Lcom/ali/telescope/data/beans/AppParam;->isAliyunos:Ljava/lang/Boolean;

    .line 135
    invoke-static {v0}, Lcom/ali/telescope/data/AppConfig;->init(Lcom/ali/telescope/data/beans/AppParam;)V

    return-void
.end method

.method private initSuperlog()V
    .locals 2

    .line 144
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->b()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/ali/telescope/api/Telescope$1;

    invoke-direct {v1, p0}, Lcom/ali/telescope/api/Telescope$1;-><init>(Lcom/ali/telescope/api/Telescope;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private loadPluginData(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/ali/telescope/api/Telescope;->application:Landroid/app/Application;

    invoke-static {p1}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->access$400(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ali/telescope/internal/c/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static reportTaskEnd(Ljava/lang/String;)V
    .locals 5

    .line 343
    sget-object v0, Lcom/ali/telescope/api/Telescope;->instance:Lcom/ali/telescope/api/Telescope;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/ali/telescope/api/Telescope;->tcontext:Lcom/ali/telescope/internal/c/c;

    if-nez v0, :cond_0

    goto :goto_0

    .line 347
    :cond_0
    invoke-virtual {v0}, Lcom/ali/telescope/internal/c/c;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    new-instance v1, Lcom/ali/telescope/internal/plugins/h/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/ali/telescope/internal/plugins/h/c;-><init>(Ljava/lang/String;JZ)V

    invoke-interface {v0, v1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static reportTaskStart(Ljava/lang/String;)V
    .locals 5

    .line 335
    sget-object v0, Lcom/ali/telescope/api/Telescope;->instance:Lcom/ali/telescope/api/Telescope;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/ali/telescope/api/Telescope;->tcontext:Lcom/ali/telescope/internal/c/c;

    if-nez v0, :cond_0

    goto :goto_0

    .line 339
    :cond_0
    invoke-virtual {v0}, Lcom/ali/telescope/internal/c/c;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    new-instance v1, Lcom/ali/telescope/internal/plugins/h/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x1

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/ali/telescope/internal/plugins/h/c;-><init>(Ljava/lang/String;JZ)V

    invoke-interface {v0, v1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static start(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)V
    .locals 2

    .line 50
    :try_start_0
    invoke-virtual {p0}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->checkValid()V

    .line 52
    new-instance v0, Lcom/ali/telescope/api/Telescope;

    invoke-static {p0}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->access$000(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Landroid/app/Application;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ali/telescope/api/Telescope;-><init>(Landroid/app/Application;)V

    sput-object v0, Lcom/ali/telescope/api/Telescope;->instance:Lcom/ali/telescope/api/Telescope;

    .line 53
    invoke-static {p0}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->access$100(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)I

    move-result v0

    sput v0, Lcom/ali/telescope/util/TelescopeLog;->sLogLevel:I

    .line 54
    invoke-static {p0}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->access$200(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Z

    move-result v0

    sput-boolean v0, Lcom/ali/telescope/util/StrictRuntime;->sStrict:Z

    .line 56
    sget-object v0, Lcom/ali/telescope/api/Telescope;->instance:Lcom/ali/telescope/api/Telescope;

    invoke-direct {v0, p0}, Lcom/ali/telescope/api/Telescope;->init(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)Z

    .line 58
    invoke-static {p0}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->access$300(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 61
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v0, "init"

    const-string v1, "build failed! check your init params."

    .line 62
    invoke-static {v0, v1, p0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private updateAwbPlugin(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ali/telescope/internal/c/a/a;",
            ">;)V"
        }
    .end annotation

    .line 105
    sget-boolean v0, Lcom/ali/telescope/internal/a;->a:Z

    if-eqz v0, :cond_0

    const-string v0, "MainThreadBlockPlugin"

    .line 106
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ali/telescope/internal/c/a/a;

    if-eqz p1, :cond_0

    .line 109
    iget-boolean p1, p1, Lcom/ali/telescope/internal/c/a/a;->d:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public notifyPluginConfigUpdate(Ljava/lang/String;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/ali/telescope/api/Telescope;->application:Landroid/app/Application;

    invoke-static {p1, v0}, Lcom/ali/telescope/internal/c/a;->a(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
