.class public Lcom/alibaba/ha/adapter/service/bizError/BizErrorService;
.super Ljava/lang/Object;
.source "BizErrorService.java"


# static fields
.field public static isValid:Z = false


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "com.alibaba.ha.bizerrorreporter.BizErrorReporter"

    .line 31
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const/4 v0, 0x1

    .line 32
    sput-boolean v0, Lcom/alibaba/ha/adapter/service/bizError/BizErrorService;->isValid:Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 34
    sput-boolean v0, Lcom/alibaba/ha/adapter/service/bizError/BizErrorService;->isValid:Z

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static openSampling(Lcom/alibaba/ha/adapter/Sampling;)V
    .locals 2

    .line 58
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/bizError/BizErrorService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 63
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;->getInstance()Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/alibaba/ha/bizerrorreporter/BizErrorSampling;->valueOf(Ljava/lang/String;)Lcom/alibaba/ha/bizerrorreporter/BizErrorSampling;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;->openSampling(Lcom/alibaba/ha/bizerrorreporter/BizErrorSampling;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "AliHaAdapter"

    const-string v1, "open biz error sampling failure "

    .line 65
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static sendBizError(Landroid/content/Context;Lcom/alibaba/ha/adapter/service/bizError/BizErrorInfo;)V
    .locals 1

    .line 44
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/bizError/BizErrorService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 49
    invoke-static {}, Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;->getInstance()Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;->send(Landroid/content/Context;Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;)V

    :cond_1
    return-void
.end method
