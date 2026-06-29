.class public Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;
.super Ljava/lang/Object;
.source "TLogMonitorImpl.java"

# interfaces
.implements Lcom/taobao/tao/log/monitor/TLogMonitor;


# static fields
.field public static BIZ_ERROR_TYPE:Ljava/lang/String; = "TLOG_MONITOR"

.field public static MONITOR_POINTER:Ljava/lang/String; = "TLOG_MONITOR_STAGE"

.field public static PAGE:Ljava/lang/String; = "TLOG_MONITOR"

.field public static TAG:Ljava/lang/String; = "AliHaAdapter.TLogMonitorImpl"

.field public static TLOG_MODEL:Ljava/lang/String; = "TLOG_MONITOR"

.field public static dim_stage:Ljava/lang/String; = "stage"

.field public static mea_errorCount:Ljava/lang/String; = "errorStageCount"

.field public static mea_totalCount:Ljava/lang/String; = "totalStageCount"


# instance fields
.field public mContext:Landroid/content/Context;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mContext:Landroid/content/Context;

    return-void
.end method

.method private buildInfo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 203
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " : "

    .line 204
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private monitorStageError(Ljava/lang/String;)V
    .locals 4

    .line 186
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;->create()Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;

    move-result-object v0

    .line 187
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->dim_stage:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;->setValue(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;

    .line 189
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;->create()Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;

    move-result-object p1

    .line 190
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mea_totalCount:Ljava/lang/String;

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v1, v2, v3}, Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;->setValue(Ljava/lang/String;D)Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;

    .line 191
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mea_errorCount:Ljava/lang/String;

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual {p1, v1, v2, v3}, Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;->setValue(Ljava/lang/String;D)Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;

    .line 192
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->PAGE:Ljava/lang/String;

    sget-object v2, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->MONITOR_POINTER:Ljava/lang/String;

    invoke-static {v1, v2, v0, p1}, Lcom/alibaba/mtl/appmonitor/AppMonitor$Stat;->commit(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;)V

    return-void
.end method

.method private registMonitorStage()V
    .locals 5

    .line 57
    :try_start_0
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/model/DimensionSet;->create()Lcom/alibaba/mtl/appmonitor/model/DimensionSet;

    move-result-object v0

    .line 59
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->dim_stage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/alibaba/mtl/appmonitor/model/DimensionSet;->addDimension(Ljava/lang/String;)Lcom/alibaba/mtl/appmonitor/model/DimensionSet;

    .line 62
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/model/MeasureSet;->create()Lcom/alibaba/mtl/appmonitor/model/MeasureSet;

    move-result-object v1

    .line 64
    sget-object v2, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mea_totalCount:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/alibaba/mtl/appmonitor/model/MeasureSet;->addMeasure(Ljava/lang/String;)Lcom/alibaba/mtl/appmonitor/model/MeasureSet;

    .line 65
    sget-object v2, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mea_errorCount:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/alibaba/mtl/appmonitor/model/MeasureSet;->addMeasure(Ljava/lang/String;)Lcom/alibaba/mtl/appmonitor/model/MeasureSet;

    .line 68
    sget-object v2, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->PAGE:Ljava/lang/String;

    sget-object v3, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->MONITOR_POINTER:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-static {v2, v3, v1, v0, v4}, Lcom/alibaba/mtl/appmonitor/AppMonitor;->register(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/mtl/appmonitor/model/MeasureSet;Lcom/alibaba/mtl/appmonitor/model/DimensionSet;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 70
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public init()V
    .locals 1

    .line 47
    invoke-static {}, Lcom/alibaba/ha/adapter/AliHaAdapter;->getInstance()Lcom/alibaba/ha/adapter/AliHaAdapter;

    move-result-object v0

    iget-object v0, v0, Lcom/alibaba/ha/adapter/AliHaAdapter;->context:Landroid/content/Context;

    iput-object v0, p0, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mContext:Landroid/content/Context;

    .line 48
    invoke-direct {p0}, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->registMonitorStage()V

    return-void
.end method

.method public stageError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, ":"

    .line 120
    :try_start_0
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->TLOG_MODEL:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->buildInfo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->logw(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    new-instance v0, Lcom/alibaba/ha/adapter/service/bizError/BizErrorInfo;

    invoke-direct {v0}, Lcom/alibaba/ha/adapter/service/bizError/BizErrorInfo;-><init>()V

    .line 126
    sget-object v1, Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;->CONTENT:Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->aggregationType:Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;

    .line 127
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->BIZ_ERROR_TYPE:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->businessType:Ljava/lang/String;

    .line 128
    iput-object p1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionCode:Ljava/lang/String;

    .line 129
    iput-object p2, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionId:Ljava/lang/String;

    .line 130
    iput-object p3, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionDetail:Ljava/lang/String;

    const-string p2, "1.0.0.0"

    .line 131
    iput-object p2, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionVersion:Ljava/lang/String;

    .line 133
    iget-object p2, p0, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mContext:Landroid/content/Context;

    invoke-static {p2, v0}, Lcom/alibaba/ha/adapter/service/bizError/BizErrorService;->sendBizError(Landroid/content/Context;Lcom/alibaba/ha/adapter/service/bizError/BizErrorInfo;)V

    .line 141
    invoke-direct {p0, p1}, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->monitorStageError(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 143
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public stageError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 4

    .line 154
    :try_start_0
    sget-object v0, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->TLOG_MODEL:Ljava/lang/String;

    invoke-static {v0, p1, p3}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 155
    invoke-static {}, Lcom/alibaba/ha/adapter/AliHaAdapter;->getInstance()Lcom/alibaba/ha/adapter/AliHaAdapter;

    move-result-object v0

    iget-object v0, v0, Lcom/alibaba/ha/adapter/AliHaAdapter;->context:Landroid/content/Context;

    .line 158
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    new-instance v1, Lcom/alibaba/ha/adapter/service/bizError/BizErrorInfo;

    invoke-direct {v1}, Lcom/alibaba/ha/adapter/service/bizError/BizErrorInfo;-><init>()V

    .line 161
    sget-object v2, Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;->STACK:Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;

    iput-object v2, v1, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->aggregationType:Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;

    .line 162
    sget-object v2, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->BIZ_ERROR_TYPE:Ljava/lang/String;

    iput-object v2, v1, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->businessType:Ljava/lang/String;

    .line 163
    iput-object p1, v1, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionCode:Ljava/lang/String;

    .line 164
    iput-object p2, v1, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionId:Ljava/lang/String;

    const-string p2, "1.0.0.0"

    .line 165
    iput-object p2, v1, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionVersion:Ljava/lang/String;

    .line 166
    iput-object p3, v1, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->throwable:Ljava/lang/Throwable;

    .line 168
    invoke-static {v0, v1}, Lcom/alibaba/ha/adapter/service/bizError/BizErrorService;->sendBizError(Landroid/content/Context;Lcom/alibaba/ha/adapter/service/bizError/BizErrorInfo;)V

    .line 176
    invoke-direct {p0, p1}, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->monitorStageError(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 178
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public stageInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, ":"

    .line 80
    :try_start_0
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->TLOG_MODEL:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->buildInfo(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->logi(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    sget-object v1, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x0

    .line 87
    sget-object p3, Lcom/taobao/tao/log/monitor/TLogStage;->MSG_SEND:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    sget-object p3, Lcom/taobao/tao/log/monitor/TLogStage;->MSG_LOG_UPLOAD:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    goto :goto_0

    .line 93
    :cond_1
    sget-object p3, Lcom/taobao/tao/log/monitor/TLogStage;->MSG_REVEIVE:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, p2

    :goto_0
    if-eqz p1, :cond_3

    .line 100
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;->create()Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;

    move-result-object p2

    .line 101
    sget-object p3, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->dim_stage:Ljava/lang/String;

    invoke-virtual {p2, p3, p1}, Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;->setValue(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;

    .line 103
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;->create()Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;

    move-result-object p1

    .line 104
    sget-object p3, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mea_totalCount:Ljava/lang/String;

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-virtual {p1, p3, v0, v1}, Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;->setValue(Ljava/lang/String;D)Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;

    .line 105
    sget-object p3, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->mea_errorCount:Ljava/lang/String;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, p3, v0, v1}, Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;->setValue(Ljava/lang/String;D)Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;

    .line 107
    sget-object p3, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->PAGE:Ljava/lang/String;

    sget-object v0, Lcom/alibaba/ha/adapter/service/tlog/TLogMonitorImpl;->MONITOR_POINTER:Ljava/lang/String;

    invoke-static {p3, v0, p2, p1}, Lcom/alibaba/mtl/appmonitor/AppMonitor$Stat;->commit(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/mtl/appmonitor/model/DimensionValueSet;Lcom/alibaba/mtl/appmonitor/model/MeasureValueSet;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 110
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method
