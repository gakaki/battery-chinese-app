.class public Lcom/ali/telescope/internal/report/ErrorReportManager;
.super Ljava/lang/Object;
.source "ErrorReportManager.java"


# static fields
.field static sContext:Landroid/content/Context;

.field private static sErrorReporter:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ali/telescope/interfaces/TelescopeErrReporter;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adapter(Lcom/ali/telescope/base/report/IReportErrorBean;)V
    .locals 2

    .line 41
    sget-object v0, Lcom/ali/telescope/internal/report/ErrorReportManager;->sErrorReporter:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 42
    sget-object v0, Lcom/ali/telescope/internal/report/ErrorReportManager;->sErrorReporter:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ali/telescope/interfaces/TelescopeErrReporter;

    .line 44
    :try_start_0
    invoke-static {p0, v1}, Lcom/ali/telescope/internal/report/ErrorReportManager;->report(Lcom/ali/telescope/base/report/IReportErrorBean;Lcom/ali/telescope/interfaces/TelescopeErrReporter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 46
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static addTelescopeErrorReporter(Lcom/ali/telescope/interfaces/TelescopeErrReporter;)V
    .locals 1

    .line 26
    sget-object v0, Lcom/ali/telescope/internal/report/ErrorReportManager;->sErrorReporter:Ljava/util/List;

    if-nez v0, :cond_0

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/report/ErrorReportManager;->sErrorReporter:Ljava/util/List;

    .line 29
    :cond_0
    sget-object v0, Lcom/ali/telescope/internal/report/ErrorReportManager;->sErrorReporter:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static initContext(Landroid/content/Context;)V
    .locals 0

    .line 33
    sput-object p0, Lcom/ali/telescope/internal/report/ErrorReportManager;->sContext:Landroid/content/Context;

    return-void
.end method

.method private static report(Lcom/ali/telescope/base/report/IReportErrorBean;Lcom/ali/telescope/interfaces/TelescopeErrReporter;)V
    .locals 4

    .line 53
    new-instance v0, Lcom/ali/telescope/interfaces/ErrReporter;

    invoke-direct {v0}, Lcom/ali/telescope/interfaces/ErrReporter;-><init>()V

    .line 59
    invoke-interface {p0}, Lcom/ali/telescope/base/report/IReportErrorBean;->getErrorType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/interfaces/ErrReporter;->errorType:Ljava/lang/String;

    .line 66
    invoke-interface {p0}, Lcom/ali/telescope/base/report/IReportErrorBean;->getThrowable()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v1, "STACK"

    .line 67
    iput-object v1, v0, Lcom/ali/telescope/interfaces/ErrReporter;->aggregationType:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v1, "CONTENT"

    .line 69
    iput-object v1, v0, Lcom/ali/telescope/interfaces/ErrReporter;->aggregationType:Ljava/lang/String;

    .line 75
    :goto_0
    invoke-interface {p0}, Lcom/ali/telescope/base/report/IReportErrorBean;->getKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/interfaces/ErrReporter;->errorAggregationCode:Ljava/lang/String;

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Lcom/ali/telescope/base/report/IReportErrorBean;->getErrorType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Lcom/ali/telescope/base/report/IReportErrorBean;->getTime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/interfaces/ErrReporter;->errorId:Ljava/lang/String;

    .line 86
    invoke-interface {p0}, Lcom/ali/telescope/base/report/IReportErrorBean;->getBody()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/interfaces/ErrReporter;->errorDetail:Ljava/lang/String;

    .line 91
    invoke-interface {p0}, Lcom/ali/telescope/base/report/IReportErrorBean;->getThrowable()Ljava/lang/Throwable;

    move-result-object p0

    iput-object p0, v0, Lcom/ali/telescope/interfaces/ErrReporter;->throwable:Ljava/lang/Throwable;

    const/4 p0, 0x0

    .line 96
    iput-object p0, v0, Lcom/ali/telescope/interfaces/ErrReporter;->thread:Ljava/lang/Thread;

    const-string p0, "1.0.0.0"

    .line 101
    iput-object p0, v0, Lcom/ali/telescope/interfaces/ErrReporter;->version:Ljava/lang/String;

    const-string p0, "arg1"

    .line 106
    iput-object p0, v0, Lcom/ali/telescope/interfaces/ErrReporter;->arg1:Ljava/lang/String;

    const-string p0, "arg2"

    .line 111
    iput-object p0, v0, Lcom/ali/telescope/interfaces/ErrReporter;->arg2:Ljava/lang/String;

    const-string p0, "arg3"

    .line 116
    iput-object p0, v0, Lcom/ali/telescope/interfaces/ErrReporter;->arg3:Ljava/lang/String;

    .line 119
    sget-object p0, Lcom/ali/telescope/internal/report/ErrorReportManager;->sContext:Landroid/content/Context;

    invoke-interface {p1, p0, v0}, Lcom/ali/telescope/interfaces/TelescopeErrReporter;->report(Landroid/content/Context;Lcom/ali/telescope/interfaces/ErrReporter;)V

    return-void
.end method
