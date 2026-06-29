.class public Lcom/ali/telescope/internal/report/ErrReporterListener;
.super Ljava/lang/Object;
.source "ErrReporterListener.java"

# interfaces
.implements Lcom/ali/telescope/interfaces/TelescopeErrReporter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public report(Landroid/content/Context;Lcom/ali/telescope/interfaces/ErrReporter;)V
    .locals 5

    .line 30
    :try_start_0
    new-instance v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;

    invoke-direct {v0}, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;-><init>()V

    .line 32
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->errorType:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->businessType:Ljava/lang/String;

    .line 33
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->aggregationType:Ljava/lang/String;

    invoke-static {v1}, Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;->valueOf(Ljava/lang/String;)Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;

    move-result-object v1

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->aggregationType:Lcom/alibaba/ha/bizerrorreporter/module/AggregationType;

    .line 34
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->errorAggregationCode:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionCode:Ljava/lang/String;

    .line 35
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->errorId:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionId:Ljava/lang/String;

    .line 36
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->errorDetail:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionDetail:Ljava/lang/String;

    .line 37
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->throwable:Ljava/lang/Throwable;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->throwable:Ljava/lang/Throwable;

    .line 38
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->thread:Ljava/lang/Thread;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->thread:Ljava/lang/Thread;

    .line 39
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->version:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionVersion:Ljava/lang/String;

    .line 40
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->arg1:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionArg1:Ljava/lang/String;

    .line 41
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->arg2:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionArg2:Ljava/lang/String;

    .line 42
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->arg3:Ljava/lang/String;

    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionArg3:Ljava/lang/String;

    .line 44
    iget-object v1, p2, Lcom/ali/telescope/interfaces/ErrReporter;->args:Ljava/util/Map;

    if-eqz v1, :cond_1

    .line 45
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 46
    iget-object p2, p2, Lcom/ali/telescope/interfaces/ErrReporter;->args:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 47
    iget-object v3, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionArgs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 49
    :cond_0
    iput-object v1, v0, Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;->exceptionArgs:Ljava/util/Map;

    .line 53
    :cond_1
    invoke-static {}, Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;->getInstance()Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Lcom/alibaba/ha/bizerrorreporter/BizErrorReporter;->send(Landroid/content/Context;Lcom/alibaba/ha/bizerrorreporter/module/BizErrorModule;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 55
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
