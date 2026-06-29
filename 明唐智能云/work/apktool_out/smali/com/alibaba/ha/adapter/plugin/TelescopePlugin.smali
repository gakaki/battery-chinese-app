.class public Lcom/alibaba/ha/adapter/plugin/TelescopePlugin;
.super Ljava/lang/Object;
.source "TelescopePlugin.java"

# interfaces
.implements Lcom/alibaba/ha/protocol/AliHaPlugin;


# instance fields
.field public enabling:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/alibaba/ha/adapter/plugin/TelescopePlugin;->enabling:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 41
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->telescope:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public start(Lcom/alibaba/ha/protocol/AliHaParam;)V
    .locals 8

    .line 47
    iget-object v0, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appId:Ljava/lang/String;

    .line 48
    iget-object v1, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    .line 49
    iget-object v2, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appVersion:Ljava/lang/String;

    .line 50
    iget-object v3, p1, Lcom/alibaba/ha/protocol/AliHaParam;->application:Landroid/app/Application;

    .line 51
    iget-object v4, p1, Lcom/alibaba/ha/protocol/AliHaParam;->context:Landroid/content/Context;

    const-string v5, "AliHaAdapter"

    if-eqz v4, :cond_2

    if-eqz v3, :cond_2

    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    if-nez v2, :cond_0

    goto :goto_1

    .line 58
    :cond_0
    invoke-static {v4}, Lcom/alibaba/motu/tbrest/utils/AppUtils;->getMyProcessNameByAppProcessInfo(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 61
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "init telescope, appId is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " appKey is "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " appVersion is "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " package name "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    iget-object v0, p0, Lcom/alibaba/ha/adapter/plugin/TelescopePlugin;->enabling:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 68
    :try_start_0
    new-instance v0, Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    invoke-direct {v0}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;-><init>()V

    .line 69
    invoke-virtual {v0, v3}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->application(Landroid/app/Application;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    move-result-object v0

    const/4 v3, 0x3

    .line 70
    invoke-virtual {v0, v3}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->logLevel(I)Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    move-result-object v0

    .line 71
    invoke-virtual {v0, v7}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->strictMode(Z)Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    move-result-object v0

    .line 72
    invoke-virtual {v0, v1}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appKey(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    move-result-object v0

    .line 73
    invoke-virtual {v0, v2}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->appVersion(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    move-result-object v0

    .line 74
    invoke-virtual {v0, v4}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->packageName(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    move-result-object v0

    sget-object v1, Lcom/ali/telescope/base/plugin/INameConverter;->DEFAULT_CONVERTR:Lcom/ali/telescope/base/plugin/INameConverter;

    .line 75
    invoke-virtual {v0, v1}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->nameConverter(Lcom/ali/telescope/base/plugin/INameConverter;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    move-result-object v0

    iget-object p1, p1, Lcom/alibaba/ha/protocol/AliHaParam;->channel:Ljava/lang/String;

    .line 76
    invoke-virtual {v0, p1}, Lcom/ali/telescope/api/Telescope$TelescopeConfig;->channel(Ljava/lang/String;)Lcom/ali/telescope/api/Telescope$TelescopeConfig;

    move-result-object p1

    .line 77
    invoke-static {p1}, Lcom/ali/telescope/api/Telescope;->start(Lcom/ali/telescope/api/Telescope$TelescopeConfig;)V

    .line 80
    new-instance p1, Lcom/alibaba/ha/adapter/service/telescope/TelescopeDataListener;

    invoke-direct {p1}, Lcom/alibaba/ha/adapter/service/telescope/TelescopeDataListener;-><init>()V

    invoke-static {p1}, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->addTelescopeDataListener(Lcom/ali/telescope/interfaces/TelescopeEventData;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "param is unlegal, telescope plugin start failure "

    .line 82
    invoke-static {v5, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void

    :cond_2
    :goto_1
    const-string p1, "param is unlegal, crashreporter plugin start failure "

    .line 53
    invoke-static {v5, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
