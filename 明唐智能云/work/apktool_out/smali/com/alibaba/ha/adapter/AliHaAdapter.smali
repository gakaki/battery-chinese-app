.class public Lcom/alibaba/ha/adapter/AliHaAdapter;
.super Ljava/lang/Object;
.source "AliHaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alibaba/ha/adapter/AliHaAdapter$InstanceCreater;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "AliHaAdapter"

.field public static final mHAOSSBucketName:Ljava/lang/String; = "emasha-online"

.field public static final mHATLogHost:Ljava/lang/String; = "tlog-emas.aliyuncs.com"

.field public static final mUniversalHost:Ljava/lang/String; = "adash-emas.cn-hangzhou.aliyuncs.com"


# instance fields
.field public context:Landroid/content/Context;

.field public plugins:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/alibaba/ha/adapter/Plugin;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->context:Landroid/content/Context;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/alibaba/ha/adapter/AliHaAdapter$1;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/alibaba/ha/adapter/AliHaAdapter;-><init>()V

    return-void
.end method

.method private buildParam(Lcom/alibaba/ha/adapter/AliHaConfig;)Lcom/alibaba/ha/protocol/AliHaParam;
    .locals 3

    .line 321
    new-instance v0, Lcom/alibaba/ha/protocol/AliHaParam;

    invoke-direct {v0}, Lcom/alibaba/ha/protocol/AliHaParam;-><init>()V

    .line 322
    iget-object v1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->application:Landroid/app/Application;

    iput-object v1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->application:Landroid/app/Application;

    .line 323
    iget-object v1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->context:Landroid/content/Context;

    iput-object v1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->context:Landroid/content/Context;

    .line 324
    iget-object v1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appKey:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    .line 325
    iget-object v1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appSecret:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->appSecret:Ljava/lang/String;

    .line 326
    iget-object v1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->isAliyunos:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 327
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "@aliyunos"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->appId:Ljava/lang/String;

    goto :goto_0

    .line 329
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "@android"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->appId:Ljava/lang/String;

    .line 331
    :goto_0
    iget-object v1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appVersion:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->appVersion:Ljava/lang/String;

    .line 332
    iget-object v1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->channel:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->channel:Ljava/lang/String;

    .line 333
    iget-object p1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->userNick:Ljava/lang/String;

    iput-object p1, v0, Lcom/alibaba/ha/protocol/AliHaParam;->userNick:Ljava/lang/String;

    return-object v0
.end method

.method private changeTLogBucketName()V
    .locals 1

    const-string v0, "emasha-online"

    .line 426
    invoke-static {v0}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->changeBucketName(Ljava/lang/String;)V

    return-void
.end method

.method private changeTLogHost()V
    .locals 1

    const-string v0, "tlog-emas.aliyuncs.com"

    .line 422
    invoke-static {v0}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->changeHost(Ljava/lang/String;)V

    return-void
.end method

.method private getBizId()Ljava/lang/String;
    .locals 4

    .line 279
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->crashreporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ha-crash"

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 283
    :goto_0
    iget-object v1, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v2, Lcom/alibaba/ha/adapter/Plugin;->apm:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "_"

    if-eqz v1, :cond_2

    .line 284
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    .line 285
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 287
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "ha-apm"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 290
    :cond_2
    iget-object v1, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v3, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 291
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_3

    .line 292
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 294
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "ha-tlog"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4
    return-object v0
.end method

.method public static declared-synchronized getInstance()Lcom/alibaba/ha/adapter/AliHaAdapter;
    .locals 2

    const-class v0, Lcom/alibaba/ha/adapter/AliHaAdapter;

    monitor-enter v0

    .line 60
    :try_start_0
    invoke-static {}, Lcom/alibaba/ha/adapter/AliHaAdapter$InstanceCreater;->access$100()Lcom/alibaba/ha/adapter/AliHaAdapter;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private initAppStatus(Lcom/alibaba/ha/adapter/AliHaConfig;)V
    .locals 3

    .line 301
    invoke-direct {p0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->getBizId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 303
    iget-object v1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->application:Landroid/app/Application;

    invoke-static {v1}, Lcom/alibaba/ha/adapter/service/appstatus/AppStatusRegHelper;->registeActivityLifecycleCallbacks(Landroid/app/Application;)V

    .line 305
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "_aliyun_biz_id"

    .line 306
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    invoke-static {}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->getInstance()Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    move-result-object v0

    .line 308
    iget-object p1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->application:Landroid/app/Application;

    invoke-virtual {v0, p1, v1}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->init(Landroid/app/Application;Ljava/util/Map;)V

    .line 310
    invoke-static {v0}, Lcom/alibaba/ha/adapter/service/appstatus/AppStatusRegHelper;->registerAppStatusCallbacks(Lcom/alibaba/ha/adapter/service/appstatus/AppStatusCallbacks;)V

    :cond_0
    return-void
.end method

.method private isLegal(Lcom/alibaba/ha/adapter/AliHaConfig;)Ljava/lang/Boolean;
    .locals 4

    const/4 v0, 0x0

    .line 345
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "AliHaAdapter"

    if-nez p1, :cond_0

    const-string p1, "config is null "

    .line 344
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 348
    :cond_0
    iget-object v2, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->application:Landroid/app/Application;

    if-nez v2, :cond_1

    const-string p1, "application is null "

    .line 349
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 352
    :cond_1
    iget-object v2, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->context:Landroid/content/Context;

    if-nez v2, :cond_2

    const-string p1, "context is null "

    .line 353
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 356
    :cond_2
    iget-object v2, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appKey:Ljava/lang/String;

    if-eqz v2, :cond_5

    iget-object v2, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appSecret:Ljava/lang/String;

    if-eqz v2, :cond_5

    iget-object v2, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appVersion:Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_0

    .line 362
    :cond_3
    iget-object v2, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v3, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->rsaPublicKey:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string p1, "rsaPublicKey is empty "

    .line 363
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 368
    :cond_4
    iget-object p1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->context:Landroid/content/Context;

    iput-object p1, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->context:Landroid/content/Context;

    const/4 p1, 0x1

    .line 370
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 357
    :cond_5
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "config is unlegal, ha plugin start failure  appKey is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " appVersion is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " appSecret is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->appSecret:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private printPluginAdded(Ljava/lang/String;)V
    .locals 2

    .line 375
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "plugin "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " in plugin list, add success! "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AliHaAdapter"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private startWithPlugin(Lcom/alibaba/ha/adapter/AliHaConfig;Lcom/alibaba/ha/adapter/Plugin;)Ljava/lang/Boolean;
    .locals 2

    .line 144
    invoke-direct {p0, p1}, Lcom/alibaba/ha/adapter/AliHaAdapter;->isLegal(Lcom/alibaba/ha/adapter/AliHaConfig;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    .line 145
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v0, :cond_0

    return-object v1

    .line 148
    :cond_0
    invoke-direct {p0, p1}, Lcom/alibaba/ha/adapter/AliHaAdapter;->buildParam(Lcom/alibaba/ha/adapter/AliHaConfig;)Lcom/alibaba/ha/protocol/AliHaParam;

    move-result-object p1

    .line 149
    invoke-static {p2}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 151
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/ha/core/AliHaCore;->startWithPlugin(Lcom/alibaba/ha/protocol/AliHaParam;Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    const/4 p1, 0x1

    .line 152
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v1
.end method


# virtual methods
.method public addPlugin(Lcom/alibaba/ha/adapter/Plugin;)V
    .locals 2

    if-eqz p1, :cond_4

    .line 67
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "plugin add to list success, plugin name is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AliHaAdapter"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v0, p1}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    :cond_0
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->crashreporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v0, p1}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 76
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 77
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    :cond_1
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 81
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    :cond_2
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 85
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v1, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    :cond_3
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->apm:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v0, p1}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 91
    iget-object p1, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->networkmonitor:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 92
    iget-object p1, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->networkmonitor:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    return-void
.end method

.method public changeAppSecretKey(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 467
    invoke-static {}, Lcom/alibaba/motu/tbrest/SendService;->getInstance()Lcom/alibaba/motu/tbrest/SendService;

    move-result-object v0

    iput-object p1, v0, Lcom/alibaba/motu/tbrest/SendService;->appSecret:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public changeHost(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 416
    invoke-static {p1}, Lcom/alibaba/ha/adapter/service/crash/CrashService;->changeHost(Ljava/lang/String;)V

    .line 417
    invoke-static {}, Lcom/alibaba/motu/tbrest/SendService;->getInstance()Lcom/alibaba/motu/tbrest/SendService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/alibaba/motu/tbrest/SendService;->changeHost(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public openDebug(Ljava/lang/Boolean;)V
    .locals 0

    .line 383
    invoke-static {p1}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->OpenDebug(Ljava/lang/Boolean;)V

    .line 384
    invoke-static {p1}, Lcom/alibaba/ha/adapter/service/apm/APMService;->openDebug(Ljava/lang/Boolean;)V

    return-void
.end method

.method public openHttp(Ljava/lang/Boolean;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 444
    invoke-static {}, Lcom/alibaba/motu/tbrest/SendService;->getInstance()Lcom/alibaba/motu/tbrest/SendService;

    move-result-object v0

    iput-object p1, v0, Lcom/alibaba/motu/tbrest/SendService;->openHttp:Ljava/lang/Boolean;

    :cond_0
    return-void
.end method

.method public openPublishEmasHa()V
    .locals 1

    const-string v0, "adash-emas.cn-hangzhou.aliyuncs.com"

    .line 454
    invoke-virtual {p0, v0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->changeHost(Ljava/lang/String;)V

    .line 455
    invoke-direct {p0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->changeTLogHost()V

    .line 456
    invoke-direct {p0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->changeTLogBucketName()V

    return-void
.end method

.method public removePlugin(Lcom/alibaba/ha/adapter/Plugin;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "plugin remove from list success, plugin name is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AliHaAdapter"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setBootPath([Ljava/lang/String;J)V
    .locals 0

    .line 435
    invoke-static {p1, p2, p3}, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->setBootPath([Ljava/lang/String;J)V

    return-void
.end method

.method public start(Lcom/alibaba/ha/adapter/AliHaConfig;)Ljava/lang/Boolean;
    .locals 11

    const-string v0, "AliHaAdapter"

    .line 176
    invoke-direct {p0, p1}, Lcom/alibaba/ha/adapter/AliHaAdapter;->isLegal(Lcom/alibaba/ha/adapter/AliHaConfig;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    .line 177
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    if-nez v1, :cond_0

    return-object v3

    .line 180
    :cond_0
    invoke-virtual {p0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->openPublishEmasHa()V

    .line 182
    invoke-direct {p0, p1}, Lcom/alibaba/ha/adapter/AliHaAdapter;->buildParam(Lcom/alibaba/ha/adapter/AliHaConfig;)Lcom/alibaba/ha/protocol/AliHaParam;

    move-result-object v1

    .line 185
    :try_start_0
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->crashreporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 186
    new-instance v4, Lcom/alibaba/ha/adapter/plugin/CrashReporterPlugin;

    invoke-direct {v4}, Lcom/alibaba/ha/adapter/plugin/CrashReporterPlugin;-><init>()V

    .line 187
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v1, v4}, Lcom/alibaba/ha/core/AliHaCore;->startWithPlugin(Lcom/alibaba/ha/protocol/AliHaParam;Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    goto :goto_0

    .line 189
    :cond_1
    invoke-static {}, Lcom/alibaba/motu/tbrest/SendService;->getInstance()Lcom/alibaba/motu/tbrest/SendService;

    move-result-object v4

    iget-object v5, v1, Lcom/alibaba/ha/protocol/AliHaParam;->context:Landroid/content/Context;

    iget-object v6, v1, Lcom/alibaba/ha/protocol/AliHaParam;->appId:Ljava/lang/String;

    iget-object v7, v1, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    iget-object v8, v1, Lcom/alibaba/ha/protocol/AliHaParam;->appVersion:Ljava/lang/String;

    iget-object v9, v1, Lcom/alibaba/ha/protocol/AliHaParam;->channel:Ljava/lang/String;

    iget-object v10, v1, Lcom/alibaba/ha/protocol/AliHaParam;->userNick:Ljava/lang/String;

    invoke-virtual/range {v4 .. v10}, Lcom/alibaba/motu/tbrest/SendService;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    invoke-static {}, Lcom/alibaba/motu/tbrest/SendService;->getInstance()Lcom/alibaba/motu/tbrest/SendService;

    move-result-object v4

    iget-object v5, v1, Lcom/alibaba/ha/protocol/AliHaParam;->appSecret:Ljava/lang/String;

    iput-object v5, v4, Lcom/alibaba/motu/tbrest/SendService;->appSecret:Ljava/lang/String;

    .line 193
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "init send service success, appId is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/alibaba/ha/protocol/AliHaParam;->appId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " appKey is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " appVersion is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/alibaba/ha/protocol/AliHaParam;->appVersion:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " channel is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/alibaba/ha/protocol/AliHaParam;->channel:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " userNick is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/alibaba/ha/protocol/AliHaParam;->userNick:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :goto_0
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->ut:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 200
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->ut:Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object v4

    .line 201
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/alibaba/ha/core/AliHaCore;->registPlugin(Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    goto :goto_1

    .line 203
    :cond_2
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->ut:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/alibaba/ha/adapter/AliHaAdapter;->printPluginAdded(Ljava/lang/String;)V

    .line 206
    :goto_1
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 207
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object v4

    .line 208
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/alibaba/ha/core/AliHaCore;->registPlugin(Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    goto :goto_2

    .line 210
    :cond_3
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/alibaba/ha/adapter/AliHaAdapter;->printPluginAdded(Ljava/lang/String;)V

    .line 213
    :goto_2
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->onlineMonitor:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 214
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->onlineMonitor:Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object v4

    .line 215
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/alibaba/ha/core/AliHaCore;->registPlugin(Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    goto :goto_3

    .line 217
    :cond_4
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->onlineMonitor:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/alibaba/ha/adapter/AliHaAdapter;->printPluginAdded(Ljava/lang/String;)V

    .line 220
    :goto_3
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 221
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object v4

    .line 222
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/alibaba/ha/core/AliHaCore;->registPlugin(Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    goto :goto_4

    .line 224
    :cond_5
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/alibaba/ha/adapter/AliHaAdapter;->printPluginAdded(Ljava/lang/String;)V

    .line 227
    :goto_4
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 228
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object v4

    .line 229
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/alibaba/ha/core/AliHaCore;->registPlugin(Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    .line 230
    iget-object v4, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->rsaPublicKey:Ljava/lang/String;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->changeRasPublishKey(Ljava/lang/String;)V

    goto :goto_5

    .line 232
    :cond_6
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/alibaba/ha/adapter/AliHaAdapter;->printPluginAdded(Ljava/lang/String;)V

    .line 235
    :goto_5
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 236
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object v4

    .line 237
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/alibaba/ha/core/AliHaCore;->registPlugin(Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    goto :goto_6

    .line 239
    :cond_7
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/alibaba/ha/adapter/AliHaAdapter;->printPluginAdded(Ljava/lang/String;)V

    .line 242
    :goto_6
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->apm:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 243
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->apm:Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object v4

    .line 244
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/alibaba/ha/core/AliHaCore;->registPlugin(Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    .line 247
    :cond_8
    iget-object v4, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v5, Lcom/alibaba/ha/adapter/Plugin;->networkmonitor:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 248
    sget-object v4, Lcom/alibaba/ha/adapter/Plugin;->networkmonitor:Lcom/alibaba/ha/adapter/Plugin;

    invoke-static {v4}, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;->createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;

    move-result-object v4

    .line 249
    instance-of v5, v4, Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;

    if-eqz v5, :cond_9

    .line 250
    move-object v5, v4

    check-cast v5, Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;

    iget-object v6, p1, Lcom/alibaba/ha/adapter/AliHaConfig;->rsaPublicKey:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;->setRsaPublishKey(Ljava/lang/String;)V

    .line 252
    :cond_9
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/alibaba/ha/core/AliHaCore;->registPlugin(Lcom/alibaba/ha/protocol/AliHaPlugin;)V

    .line 256
    :cond_a
    invoke-static {}, Lcom/alibaba/ha/core/AliHaCore;->getInstance()Lcom/alibaba/ha/core/AliHaCore;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/alibaba/ha/core/AliHaCore;->start(Lcom/alibaba/ha/protocol/AliHaParam;)V

    .line 259
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0xe

    const/4 v6, 0x1

    if-lt v4, v5, :cond_b

    .line 260
    iget-object v1, v1, Lcom/alibaba/ha/protocol/AliHaParam;->application:Landroid/app/Application;

    new-instance v2, Lcom/alibaba/ha/adapter/service/activity/AdapterActivityLifeCycle;

    invoke-direct {v2}, Lcom/alibaba/ha/adapter/service/activity/AdapterActivityLifeCycle;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_7

    :cond_b
    const-string v1, "build version %s not suppert, registerActivityLifecycleCallbacks failed"

    :try_start_1
    new-array v4, v6, [Ljava/lang/Object;

    .line 262
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 263
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    .line 262
    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    :goto_7
    invoke-direct {p0, p1}, Lcom/alibaba/ha/adapter/AliHaAdapter;->initAppStatus(Lcom/alibaba/ha/adapter/AliHaConfig;)V

    .line 269
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string v1, "start plugin error "

    .line 271
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v3
.end method

.method public startCrashReport(Lcom/alibaba/ha/adapter/AliHaConfig;)Z
    .locals 1

    .line 162
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->crashreporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {p0, v0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->addPlugin(Lcom/alibaba/ha/adapter/Plugin;)V

    .line 163
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {p0, v0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->addPlugin(Lcom/alibaba/ha/adapter/Plugin;)V

    .line 164
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {p0, v0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->addPlugin(Lcom/alibaba/ha/adapter/Plugin;)V

    .line 165
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {p0, v0}, Lcom/alibaba/ha/adapter/AliHaAdapter;->addPlugin(Lcom/alibaba/ha/adapter/Plugin;)V

    .line 167
    invoke-virtual {p0, p1}, Lcom/alibaba/ha/adapter/AliHaAdapter;->start(Lcom/alibaba/ha/adapter/AliHaConfig;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public startWithPlugins(Lcom/alibaba/ha/adapter/AliHaConfig;Ljava/util/List;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/alibaba/ha/adapter/AliHaConfig;",
            "Ljava/util/List<",
            "Lcom/alibaba/ha/adapter/Plugin;",
            ">;)",
            "Ljava/lang/Boolean;"
        }
    .end annotation

    .line 115
    invoke-direct {p0, p1}, Lcom/alibaba/ha/adapter/AliHaAdapter;->isLegal(Lcom/alibaba/ha/adapter/AliHaConfig;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 116
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    if-eqz p2, :cond_3

    .line 119
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 120
    iget-object v0, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 122
    iget-object p2, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->crashreporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 123
    :cond_1
    sget-object p2, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {p0, p2}, Lcom/alibaba/ha/adapter/AliHaAdapter;->addPlugin(Lcom/alibaba/ha/adapter/Plugin;)V

    .line 126
    :cond_2
    iget-object p2, p0, Lcom/alibaba/ha/adapter/AliHaAdapter;->plugins:Ljava/util/List;

    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->crashreporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 127
    sget-object p2, Lcom/alibaba/ha/adapter/Plugin;->watch:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {p0, p2}, Lcom/alibaba/ha/adapter/AliHaAdapter;->addPlugin(Lcom/alibaba/ha/adapter/Plugin;)V

    .line 128
    sget-object p2, Lcom/alibaba/ha/adapter/Plugin;->bizErrorReporter:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {p0, p2}, Lcom/alibaba/ha/adapter/AliHaAdapter;->addPlugin(Lcom/alibaba/ha/adapter/Plugin;)V

    .line 133
    :cond_3
    invoke-virtual {p0, p1}, Lcom/alibaba/ha/adapter/AliHaAdapter;->start(Lcom/alibaba/ha/adapter/AliHaConfig;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public updateChannel(Ljava/lang/String;)V
    .locals 0

    .line 407
    invoke-static {p1}, Lcom/alibaba/ha/adapter/service/crash/CrashService;->updateChannel(Ljava/lang/String;)V

    return-void
.end method

.method public updateUserNick(Ljava/lang/String;)V
    .locals 0

    .line 399
    invoke-static {p1}, Lcom/alibaba/ha/adapter/service/crash/CrashService;->updateUserNick(Ljava/lang/String;)V

    return-void
.end method

.method public updateVersion(Ljava/lang/String;)V
    .locals 0

    .line 391
    invoke-static {p1}, Lcom/alibaba/ha/adapter/service/crash/CrashService;->updateApppVersion(Ljava/lang/String;)V

    return-void
.end method
