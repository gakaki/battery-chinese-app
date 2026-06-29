.class public Lcom/alibaba/ha/adapter/plugin/TLogPlugin;
.super Ljava/lang/Object;
.source "TLogPlugin.java"

# interfaces
.implements Lcom/alibaba/ha/protocol/AliHaPlugin;


# instance fields
.field public enabling:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/alibaba/ha/adapter/plugin/TLogPlugin;->enabling:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 47
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->tlog:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public start(Lcom/alibaba/ha/protocol/AliHaParam;)V
    .locals 14

    .line 52
    iget-object v0, p1, Lcom/alibaba/ha/protocol/AliHaParam;->application:Landroid/app/Application;

    .line 53
    iget-object v2, p1, Lcom/alibaba/ha/protocol/AliHaParam;->context:Landroid/content/Context;

    .line 54
    iget-object v6, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    .line 55
    iget-object v8, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appId:Ljava/lang/String;

    .line 56
    iget-object v1, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appSecret:Ljava/lang/String;

    .line 57
    iget-object v7, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appVersion:Ljava/lang/String;

    .line 58
    iget-object p1, p1, Lcom/alibaba/ha/protocol/AliHaParam;->userNick:Ljava/lang/String;

    .line 59
    invoke-static {v2}, Lcom/alibaba/motu/tbrest/utils/DeviceUtils;->getUtdid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "param is unlegal, tlog plugin start failure "

    const-string v11, "AliHaAdapter"

    if-eqz v2, :cond_4

    if-eqz v6, :cond_4

    if-nez v7, :cond_0

    goto/16 :goto_1

    .line 64
    :cond_0
    sget-object v3, Lcom/taobao/tao/log/LogLevel;->W:Lcom/taobao/tao/log/LogLevel;

    .line 65
    invoke-static {v2}, Lcom/alibaba/motu/tbrest/utils/AppUtils;->getMyProcessNameByAppProcessInfo(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    const-string v4, "DEFAULT"

    :cond_1
    move-object v5, v4

    .line 71
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 72
    new-instance v1, Lcom/alibaba/ha/adapter/service/RandomService;

    invoke-direct {v1}, Lcom/alibaba/ha/adapter/service/RandomService;-><init>()V

    .line 73
    invoke-virtual {v1}, Lcom/alibaba/ha/adapter/service/RandomService;->getRandomNum()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, "8951ae070be6560f4fc1401e90a83a4e"

    :cond_2
    move-object v12, v1

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "init tlog, appKey is "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " appVersion is "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " logLevel is "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " namePrefix is "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object v1, p0, Lcom/alibaba/ha/adapter/plugin/TLogPlugin;->enabling:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    const/4 v13, 0x1

    invoke-virtual {v1, v4, v13}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 84
    :try_start_0
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v1

    const-string v4, "logs"

    invoke-virtual/range {v1 .. v7}, Lcom/taobao/tao/log/TLogInitializer;->builder(Landroid/content/Context;Lcom/taobao/tao/log/LogLevel;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v1

    .line 86
    invoke-virtual {v1, v0}, Lcom/taobao/tao/log/TLogInitializer;->setApplication(Landroid/app/Application;)Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    .line 87
    invoke-virtual {v0, v12}, Lcom/taobao/tao/log/TLogInitializer;->setSecurityKey(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    .line 88
    invoke-virtual {v0, p1}, Lcom/taobao/tao/log/TLogInitializer;->setUserNick(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;

    move-result-object p1

    .line 89
    invoke-virtual {p1, v9}, Lcom/taobao/tao/log/TLogInitializer;->setUtdid(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;

    move-result-object p1

    .line 90
    invoke-virtual {p1, v8}, Lcom/taobao/tao/log/TLogInitializer;->setAppId(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;

    move-result-object p1

    .line 91
    invoke-virtual {p1}, Lcom/taobao/tao/log/TLogInitializer;->init()Lcom/taobao/tao/log/TLogInitializer;

    .line 94
    new-instance p1, Lcom/taobao/tao/log/monitor/DefaultTLogMonitorImpl;

    invoke-direct {p1}, Lcom/taobao/tao/log/monitor/DefaultTLogMonitorImpl;-><init>()V

    .line 95
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/tao/log/TLogInitializer;->settLogMonitor(Lcom/taobao/tao/log/monitor/TLogMonitor;)Lcom/taobao/tao/log/TLogInitializer;

    .line 98
    new-instance p1, Lcom/taobao/android/tlog/uploader/TLogUploader;

    invoke-direct {p1}, Lcom/taobao/android/tlog/uploader/TLogUploader;-><init>()V

    .line 99
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/tao/log/TLogInitializer;->setLogUploader(Lcom/taobao/tao/log/upload/LogUploader;)Lcom/taobao/tao/log/TLogInitializer;

    .line 102
    new-instance p1, Lcom/taobao/android/tlog/message/TLogMessage;

    invoke-direct {p1}, Lcom/taobao/android/tlog/message/TLogMessage;-><init>()V

    .line 103
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/tao/log/TLogInitializer;->setMessageSender(Lcom/taobao/tao/log/message/MessageSender;)Lcom/taobao/tao/log/TLogInitializer;

    .line 106
    new-instance p1, Lcom/alibaba/ha/adapter/service/godeye/GodEyeOnAccurateBootListener;

    invoke-direct {p1}, Lcom/alibaba/ha/adapter/service/godeye/GodEyeOnAccurateBootListener;-><init>()V

    .line 107
    invoke-static {p1}, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->addOnAccurateBootListener(Lcom/ali/telescope/interfaces/OnAccurateBootListener;)V

    .line 110
    new-instance p1, Lcom/alibaba/ha/adapter/service/godeye/GodEyeAppAllInfoListener;

    invoke-direct {p1}, Lcom/alibaba/ha/adapter/service/godeye/GodEyeAppAllInfoListener;-><init>()V

    .line 111
    invoke-static {}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->getInstance()Lcom/taobao/tao/log/godeye/GodeyeInitializer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->registGodEyeAppListener(Lcom/taobao/tao/log/godeye/core/GodEyeAppListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 113
    invoke-static {v11, v10, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_0
    return-void

    .line 61
    :cond_4
    :goto_1
    invoke-static {v11, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
