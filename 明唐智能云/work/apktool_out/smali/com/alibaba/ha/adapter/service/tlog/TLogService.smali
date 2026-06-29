.class public Lcom/alibaba/ha/adapter/service/tlog/TLogService;
.super Ljava/lang/Object;
.source "TLogService.java"


# static fields
.field public static isValid:Z = false


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "com.taobao.tao.log.TLog"

    .line 20
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const/4 v0, 0x1

    .line 21
    sput-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 23
    sput-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static OpenDebug(Ljava/lang/Boolean;)V
    .locals 1

    .line 31
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 34
    :cond_0
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/taobao/tao/log/TLogInitializer;->setDebugMode(Z)Lcom/taobao/tao/log/TLogInitializer;

    return-void
.end method

.method public static changeAccsServiceId(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 205
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    iput-object p0, v0, Lcom/taobao/tao/log/TLogInitializer;->accsServiceId:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static changeAccsTag(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 215
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    iput-object p0, v0, Lcom/taobao/tao/log/TLogInitializer;->accsTag:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static changeBucketName(Ljava/lang/String;)V
    .locals 1

    .line 42
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    .line 47
    invoke-static {p0}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->changeRemoteDebugOssBucket(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static changeHost(Ljava/lang/String;)V
    .locals 1

    .line 56
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    .line 61
    invoke-static {p0}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->changeRemoteDebugHost(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static changeRasPublishKey(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 225
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/taobao/tao/log/TLogInitializer;->changeRsaPublishKey(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;

    :cond_0
    return-void
.end method

.method public static changeRemoteDebugHost(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 185
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    iput-object p0, v0, Lcom/taobao/tao/log/TLogInitializer;->messageHostName:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static changeRemoteDebugOssBucket(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 195
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    iput-object p0, v0, Lcom/taobao/tao/log/TLogInitializer;->ossBucketName:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static logd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 85
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/taobao/tao/log/TLog;->logd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 137
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/taobao/tao/log/TLog;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 150
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 153
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/taobao/tao/log/TLog;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static logi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 98
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 101
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/taobao/tao/log/TLog;->logi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static logv(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 72
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 75
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/taobao/tao/log/TLog;->logv(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static logw(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 111
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/taobao/tao/log/TLog;->logw(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static logw(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 124
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/taobao/tao/log/TLog;->logw(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static traceLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 162
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 165
    :cond_0
    invoke-static {p0, p1}, Lcom/taobao/tao/log/TLog;->traceLog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static updateLogLevel(Lcom/alibaba/ha/adapter/service/tlog/TLogLevel;)V
    .locals 1

    .line 173
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 176
    :cond_0
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/taobao/tao/log/TLogInitializer;->updateLogLevel(Ljava/lang/String;)V

    return-void
.end method
