.class public Lcom/taobao/weex/WXHttpListener;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/taobao/weex/adapter/IWXHttpAdapter$OnHttpListener;


# instance fields
.field private flag:Lcom/taobao/weex/common/WXRenderStrategy;

.field private instance:Lcom/taobao/weex/WXSDKInstance;

.field private isInstanceReady:Z

.field public isPreDownLoadMode:Z

.field private isResponseHasWait:Z

.field private jsonInitData:Ljava/lang/String;

.field private mApmForInstance:Lcom/taobao/weex/performance/WXInstanceApm;

.field private mBundleUrl:Ljava/lang/String;

.field private mLogDetail:Lcom/taobao/weex/utils/tools/LogDetail;

.field private mResponse:Lcom/taobao/weex/common/WXResponse;

.field private mUserTrackAdapter:Lcom/taobao/weex/adapter/IWXUserTrackAdapter;

.field private mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

.field private options:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private pageName:Ljava/lang/String;

.field private startRequestTime:J

.field private traceId:I


# direct methods
.method public constructor <init>(Lcom/taobao/weex/WXSDKInstance;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/taobao/weex/WXHttpListener;->isPreDownLoadMode:Z

    iput-boolean v0, p0, Lcom/taobao/weex/WXHttpListener;->isInstanceReady:Z

    iput-boolean v0, p0, Lcom/taobao/weex/WXHttpListener;->isResponseHasWait:Z

    const-string v0, "downloadBundleJS"

    if-eqz p1, :cond_0

    iget-object v1, p1, Lcom/taobao/weex/WXSDKInstance;->mTimeCalculator:Lcom/taobao/weex/utils/tools/TimeCalculator;

    invoke-virtual {v1, v0}, Lcom/taobao/weex/utils/tools/TimeCalculator;->createLogDetail(Ljava/lang/String;)Lcom/taobao/weex/utils/tools/LogDetail;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mLogDetail:Lcom/taobao/weex/utils/tools/LogDetail;

    :cond_0
    iput-object p1, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-static {}, Lcom/taobao/weex/tracing/WXTracing;->nextId()I

    move-result v1

    iput v1, p0, Lcom/taobao/weex/WXHttpListener;->traceId:I

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getWXPerformance()Lcom/taobao/weex/common/WXPerformance;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getApmForInstance()Lcom/taobao/weex/performance/WXInstanceApm;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mApmForInstance:Lcom/taobao/weex/performance/WXInstanceApm;

    invoke-static {}, Lcom/taobao/weex/WXSDKManager;->getInstance()Lcom/taobao/weex/WXSDKManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKManager;->getIWXUserTrackAdapter()Lcom/taobao/weex/adapter/IWXUserTrackAdapter;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mUserTrackAdapter:Lcom/taobao/weex/adapter/IWXUserTrackAdapter;

    invoke-static {}, Lcom/taobao/weex/tracing/WXTracing;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/taobao/weex/tracing/WXTracing;->newEvent(Ljava/lang/String;Ljava/lang/String;I)Lcom/taobao/weex/tracing/WXTracing$TraceEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getInstanceId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->iid:Ljava/lang/String;

    const-string p1, "Network"

    iput-object p1, v0, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->tname:Ljava/lang/String;

    const-string p1, "B"

    iput-object p1, v0, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->ph:Ljava/lang/String;

    iget p1, p0, Lcom/taobao/weex/WXHttpListener;->traceId:I

    iput p1, v0, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->traceId:I

    invoke-virtual {v0}, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->submit()V

    :cond_1
    return-void
.end method

.method public constructor <init>(Lcom/taobao/weex/WXSDKInstance;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/taobao/weex/WXHttpListener;-><init>(Lcom/taobao/weex/WXSDKInstance;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/weex/WXHttpListener;->startRequestTime:J

    iput-object p2, p0, Lcom/taobao/weex/WXHttpListener;->mBundleUrl:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/taobao/weex/WXSDKInstance;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/taobao/weex/common/WXRenderStrategy;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/taobao/weex/WXSDKInstance;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/taobao/weex/common/WXRenderStrategy;",
            "J)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/taobao/weex/WXHttpListener;-><init>(Lcom/taobao/weex/WXSDKInstance;)V

    iput-object p2, p0, Lcom/taobao/weex/WXHttpListener;->pageName:Ljava/lang/String;

    iput-object p3, p0, Lcom/taobao/weex/WXHttpListener;->options:Ljava/util/Map;

    iput-object p4, p0, Lcom/taobao/weex/WXHttpListener;->jsonInitData:Ljava/lang/String;

    iput-object p5, p0, Lcom/taobao/weex/WXHttpListener;->flag:Lcom/taobao/weex/common/WXRenderStrategy;

    iput-wide p6, p0, Lcom/taobao/weex/WXHttpListener;->startRequestTime:J

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getBundleUrl()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/weex/WXHttpListener;->mBundleUrl:Ljava/lang/String;

    return-void
.end method

.method private didHttpFinish(Lcom/taobao/weex/common/WXResponse;)V
    .locals 6

    const-string v0, "0"

    if-eqz p1, :cond_0

    iget-object v1, p1, Lcom/taobao/weex/common/WXResponse;->originalData:[B

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/taobao/weex/common/WXResponse;->statusCode:Ljava/lang/String;

    const-string v2, "200"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mApmForInstance:Lcom/taobao/weex/performance/WXInstanceApm;

    const-string/jumbo v2, "wxEndDownLoadBundle"

    invoke-virtual {v1, v2}, Lcom/taobao/weex/performance/WXInstanceApm;->onStage(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/taobao/weex/WXHttpListener;->onSuccess(Lcom/taobao/weex/common/WXResponse;)V

    move-object v1, v0

    goto/16 :goto_1

    :cond_0
    sget-object v1, Lcom/taobao/weex/common/WXErrorCode;->WX_DEGRAD_ERR_BUNDLE_CONTENTTYPE_ERROR:Lcom/taobao/weex/common/WXErrorCode;

    invoke-virtual {v1}, Lcom/taobao/weex/common/WXErrorCode;->getErrorCode()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/taobao/weex/common/WXResponse;->statusCode:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    const-string/jumbo v3, "|response.errorMsg=="

    if-eqz v2, :cond_1

    const-string v2, "user intercept: WX_DEGRAD_ERR_BUNDLE_CONTENTTYPE_ERROR"

    invoke-static {v2}, Lcom/taobao/weex/utils/WXLogUtils;->e(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/taobao/weex/common/WXErrorCode;->getErrorCode()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/taobao/weex/common/WXResponse;->errorMsg:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "|instance bundleUrl = \n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v3}, Lcom/taobao/weex/WXSDKInstance;->getBundleUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "|instance requestUrl = \n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/taobao/weex/WXSDKInstance;->requestUrl:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v1, v3}, Lcom/taobao/weex/WXSDKInstance;->onRenderError(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/taobao/weex/WXHttpListener;->onFail(Lcom/taobao/weex/common/WXResponse;)V

    goto :goto_1

    :cond_1
    iget-object v1, p1, Lcom/taobao/weex/common/WXResponse;->originalData:[B

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/taobao/weex/common/WXResponse;->statusCode:Ljava/lang/String;

    const-string v2, "-206"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "user intercept: WX_DEGRAD_ERR_NETWORK_CHECK_CONTENT_LENGTH_FAILED"

    invoke-static {v1}, Lcom/taobao/weex/utils/WXLogUtils;->e(Ljava/lang/String;)V

    sget-object v1, Lcom/taobao/weex/common/WXErrorCode;->WX_DEGRAD_ERR_NETWORK_CHECK_CONTENT_LENGTH_FAILED:Lcom/taobao/weex/common/WXErrorCode;

    invoke-virtual {v1}, Lcom/taobao/weex/common/WXErrorCode;->getErrorCode()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/taobao/weex/common/WXErrorCode;->getErrorCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/taobao/weex/common/WXResponse;->errorMsg:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v2, v1}, Lcom/taobao/weex/WXSDKInstance;->onRenderError(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/taobao/weex/WXHttpListener;->onFail(Lcom/taobao/weex/common/WXResponse;)V

    move-object v1, v2

    goto :goto_1

    :cond_2
    sget-object v1, Lcom/taobao/weex/common/WXErrorCode;->WX_DEGRAD_ERR_NETWORK_BUNDLE_DOWNLOAD_FAILED:Lcom/taobao/weex/common/WXErrorCode;

    invoke-virtual {v1}, Lcom/taobao/weex/common/WXErrorCode;->getErrorCode()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    iget-object v3, p1, Lcom/taobao/weex/common/WXResponse;->errorMsg:Ljava/lang/String;

    goto :goto_0

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/taobao/weex/WXHttpListener;->mApmForInstance:Lcom/taobao/weex/performance/WXInstanceApm;

    const-string/jumbo v0, "wxErrorCode"

    invoke-virtual {p1, v0, v1}, Lcom/taobao/weex/performance/WXInstanceApm;->addProperty(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method private isNet(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "network"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "2g"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "3g"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "4g"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "wifi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "other"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "unknown"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method


# virtual methods
.method protected getInstance()Lcom/taobao/weex/WXSDKInstance;
    .locals 1

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    return-object v0
.end method

.method public onFail(Lcom/taobao/weex/common/WXResponse;)V
    .locals 0

    return-void
.end method

.method public onHeadersReceived(ILjava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getWXStatisticsListener()Lcom/taobao/weex/IWXStatisticsListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getWXStatisticsListener()Lcom/taobao/weex/IWXStatisticsListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/taobao/weex/IWXStatisticsListener;->onHeadersReceived()V

    iget-object p1, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->onHttpStart()V

    :cond_0
    iget-object p1, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lcom/taobao/weex/WXSDKInstance;->responseHeaders:Ljava/util/Map;

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    invoke-interface {p1, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_1
    return-void
.end method

.method public onHttpFinish(Lcom/taobao/weex/common/WXResponse;)V
    .locals 8

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->mLogDetail:Lcom/taobao/weex/utils/tools/LogDetail;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/taobao/weex/utils/tools/LogDetail;->taskEnd()V

    :cond_0
    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getWXStatisticsListener()Lcom/taobao/weex/IWXStatisticsListener;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getWXStatisticsListener()Lcom/taobao/weex/IWXStatisticsListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/taobao/weex/IWXStatisticsListener;->onHttpFinish()V

    :cond_1
    invoke-static {}, Lcom/taobao/weex/tracing/WXTracing;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "downloadBundleJS"

    const/4 v2, -0x1

    invoke-static {v1, v0, v2}, Lcom/taobao/weex/tracing/WXTracing;->newEvent(Ljava/lang/String;Ljava/lang/String;I)Lcom/taobao/weex/tracing/WXTracing$TraceEvent;

    move-result-object v0

    iget v1, p0, Lcom/taobao/weex/WXHttpListener;->traceId:I

    iput v1, v0, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->traceId:I

    const-string v1, "Network"

    iput-object v1, v0, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->tname:Ljava/lang/String;

    const-string v1, "E"

    iput-object v1, v0, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->ph:Ljava/lang/String;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->extParams:Ljava/util/Map;

    if-eqz p1, :cond_2

    iget-object v2, p1, Lcom/taobao/weex/common/WXResponse;->originalData:[B

    if-eqz v2, :cond_2

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "BundleSize"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-virtual {v0}, Lcom/taobao/weex/tracing/WXTracing$TraceEvent;->submit()V

    :cond_3
    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/taobao/weex/WXHttpListener;->startRequestTime:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/taobao/weex/common/WXPerformance;->networkTime:J

    if-eqz p1, :cond_10

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    if-eqz v0, :cond_10

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mApmForInstance:Lcom/taobao/weex/performance/WXInstanceApm;

    invoke-virtual {v1, v0}, Lcom/taobao/weex/performance/WXInstanceApm;->updateRecordInfo(Ljava/util/Map;)V

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    const-string v1, "actualNetworkTime"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    instance-of v2, v0, Ljava/lang/Long;

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_4

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_0

    :cond_4
    move-wide v5, v3

    :goto_0
    iput-wide v5, v1, Lcom/taobao/weex/common/WXPerformance;->actualNetworkTime:J

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    const-string v1, "pureNetworkTime"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    instance-of v2, v0, Ljava/lang/Long;

    if-eqz v2, :cond_5

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_1

    :cond_5
    move-wide v5, v3

    :goto_1
    iput-wide v5, v1, Lcom/taobao/weex/common/WXPerformance;->pureNetworkTime:J

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    const-string v1, "connectionType"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    instance-of v2, v0, Ljava/lang/String;

    const-string v5, ""

    if-eqz v2, :cond_6

    check-cast v0, Ljava/lang/String;

    goto :goto_2

    :cond_6
    move-object v0, v5

    :goto_2
    iput-object v0, v1, Lcom/taobao/weex/common/WXPerformance;->connectionType:Ljava/lang/String;

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    const-string v1, "packageSpendTime"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    instance-of v2, v0, Ljava/lang/Long;

    if-eqz v2, :cond_7

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_3

    :cond_7
    move-wide v6, v3

    :goto_3
    iput-wide v6, v1, Lcom/taobao/weex/common/WXPerformance;->packageSpendTime:J

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    const-string v1, "syncTaskTime"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    instance-of v2, v0, Ljava/lang/Long;

    if-eqz v2, :cond_8

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :cond_8
    iput-wide v3, v1, Lcom/taobao/weex/common/WXPerformance;->syncTaskTime:J

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    const-string v1, "requestType"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_9

    check-cast v0, Ljava/lang/String;

    goto :goto_4

    :cond_9
    const-string v0, "none"

    :goto_4
    iput-object v0, v1, Lcom/taobao/weex/common/WXPerformance;->requestType:Ljava/lang/String;

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    sget-object v1, Lcom/taobao/weex/common/WXPerformance$Dimension;->cacheType:Lcom/taobao/weex/common/WXPerformance$Dimension;

    invoke-virtual {v1}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/taobao/weex/common/WXPerformance;->cacheType:Ljava/lang/String;

    :cond_a
    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->extendParams:Ljava/util/Map;

    const-string/jumbo v1, "zCacheInfo"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mWXPerformance:Lcom/taobao/weex/common/WXPerformance;

    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_b

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    :cond_b
    iput-object v5, v1, Lcom/taobao/weex/common/WXPerformance;->zCacheInfo:Ljava/lang/String;

    iget-object v0, v1, Lcom/taobao/weex/common/WXPerformance;->requestType:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/taobao/weex/WXHttpListener;->isNet(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->mUserTrackAdapter:Lcom/taobao/weex/adapter/IWXUserTrackAdapter;

    if-eqz v0, :cond_10

    new-instance v5, Lcom/taobao/weex/common/WXPerformance;

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getInstanceId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Lcom/taobao/weex/common/WXPerformance;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->mBundleUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    :try_start_0
    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->mBundleUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->clearQuery()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcom/taobao/weex/common/WXPerformance;->args:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->pageName:Ljava/lang/String;

    iput-object v0, v5, Lcom/taobao/weex/common/WXPerformance;->args:Ljava/lang/String;

    :cond_c
    :goto_5
    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->statusCode:Ljava/lang/String;

    const-string v1, "200"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    sget-object v0, Lcom/taobao/weex/common/WXErrorCode;->WX_ERR_JSBUNDLE_DOWNLOAD:Lcom/taobao/weex/common/WXErrorCode;

    invoke-virtual {v0}, Lcom/taobao/weex/common/WXErrorCode;->getErrorCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcom/taobao/weex/common/WXPerformance;->errCode:Ljava/lang/String;

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->errorCode:Ljava/lang/String;

    invoke-virtual {v5, v0}, Lcom/taobao/weex/common/WXPerformance;->appendErrMsg(Ljava/lang/CharSequence;)V

    const-string/jumbo v0, "|"

    invoke-virtual {v5, v0}, Lcom/taobao/weex/common/WXPerformance;->appendErrMsg(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->errorMsg:Ljava/lang/String;

    :goto_6
    invoke-virtual {v5, v0}, Lcom/taobao/weex/common/WXPerformance;->appendErrMsg(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_d
    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->statusCode:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->originalData:[B

    if-eqz v0, :cond_e

    array-length v0, v0

    if-gtz v0, :cond_f

    :cond_e
    sget-object v0, Lcom/taobao/weex/common/WXErrorCode;->WX_ERR_JSBUNDLE_DOWNLOAD:Lcom/taobao/weex/common/WXErrorCode;

    invoke-virtual {v0}, Lcom/taobao/weex/common/WXErrorCode;->getErrorCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcom/taobao/weex/common/WXPerformance;->errCode:Ljava/lang/String;

    iget-object v0, p1, Lcom/taobao/weex/common/WXResponse;->statusCode:Ljava/lang/String;

    invoke-virtual {v5, v0}, Lcom/taobao/weex/common/WXPerformance;->appendErrMsg(Ljava/lang/CharSequence;)V

    const-string/jumbo v0, "|template is null!"

    goto :goto_6

    :cond_f
    sget-object v0, Lcom/taobao/weex/common/WXErrorCode;->WX_SUCCESS:Lcom/taobao/weex/common/WXErrorCode;

    invoke-virtual {v0}, Lcom/taobao/weex/common/WXErrorCode;->getErrorCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcom/taobao/weex/common/WXPerformance;->errCode:Ljava/lang/String;

    :goto_7
    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->mUserTrackAdapter:Lcom/taobao/weex/adapter/IWXUserTrackAdapter;

    if-eqz v1, :cond_10

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "jsDownload"

    const/4 v6, 0x0

    invoke-interface/range {v1 .. v6}, Lcom/taobao/weex/adapter/IWXUserTrackAdapter;->commit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/taobao/weex/common/WXPerformance;Ljava/util/Map;)V

    :cond_10
    iget-boolean v0, p0, Lcom/taobao/weex/WXHttpListener;->isPreDownLoadMode:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lcom/taobao/weex/WXHttpListener;->isInstanceReady:Z

    const-string v1, "test->"

    if-eqz v0, :cond_11

    const-string v0, "DownLoad didHttpFinish on http"

    invoke-static {v1, v0}, Lcom/taobao/weex/utils/WXLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_11
    const-string v0, "DownLoad end before activity created"

    invoke-static {v1, v0}, Lcom/taobao/weex/utils/WXLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/taobao/weex/WXHttpListener;->mResponse:Lcom/taobao/weex/common/WXResponse;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/taobao/weex/WXHttpListener;->isResponseHasWait:Z

    goto :goto_9

    :cond_12
    :goto_8
    invoke-direct {p0, p1}, Lcom/taobao/weex/WXHttpListener;->didHttpFinish(Lcom/taobao/weex/common/WXResponse;)V

    :goto_9
    return-void
.end method

.method public onHttpResponseProgress(I)V
    .locals 2

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getApmForInstance()Lcom/taobao/weex/performance/WXInstanceApm;

    move-result-object v0

    iget-object v0, v0, Lcom/taobao/weex/performance/WXInstanceApm;->extInfo:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string/jumbo v1, "wxLoadedLength"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onHttpStart()V
    .locals 1

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getWXStatisticsListener()Lcom/taobao/weex/IWXStatisticsListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v0}, Lcom/taobao/weex/WXSDKInstance;->getWXStatisticsListener()Lcom/taobao/weex/IWXStatisticsListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/taobao/weex/IWXStatisticsListener;->onHttpStart()V

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->mLogDetail:Lcom/taobao/weex/utils/tools/LogDetail;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/taobao/weex/utils/tools/LogDetail;->taskStart()V

    :cond_0
    return-void
.end method

.method public onHttpUploadProgress(I)V
    .locals 0

    return-void
.end method

.method public onInstanceReady()V
    .locals 2

    iget-boolean v0, p0, Lcom/taobao/weex/WXHttpListener;->isPreDownLoadMode:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/taobao/weex/WXHttpListener;->isInstanceReady:Z

    iget-boolean v0, p0, Lcom/taobao/weex/WXHttpListener;->isResponseHasWait:Z

    if-eqz v0, :cond_1

    const-string v0, "test->"

    const-string v1, "preDownLoad didHttpFinish on ready"

    invoke-static {v0, v1}, Lcom/taobao/weex/utils/WXLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->mResponse:Lcom/taobao/weex/common/WXResponse;

    invoke-direct {p0, v0}, Lcom/taobao/weex/WXHttpListener;->didHttpFinish(Lcom/taobao/weex/common/WXResponse;)V

    :cond_1
    return-void
.end method

.method public onSuccess(Lcom/taobao/weex/common/WXResponse;)V
    .locals 10

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->flag:Lcom/taobao/weex/common/WXRenderStrategy;

    sget-object v1, Lcom/taobao/weex/common/WXRenderStrategy;->DATA_RENDER_BINARY:Lcom/taobao/weex/common/WXRenderStrategy;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    iget-object v1, p0, Lcom/taobao/weex/WXHttpListener;->pageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/taobao/weex/common/WXResponse;->originalData:[B

    iget-object v2, p0, Lcom/taobao/weex/WXHttpListener;->options:Ljava/util/Map;

    iget-object v3, p0, Lcom/taobao/weex/WXHttpListener;->jsonInitData:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/taobao/weex/WXSDKInstance;->render(Ljava/lang/String;[BLjava/util/Map;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v6, Ljava/lang/String;

    iget-object p1, p1, Lcom/taobao/weex/common/WXResponse;->originalData:[B

    invoke-direct {v6, p1}, Ljava/lang/String;-><init>([B)V

    iget-object v4, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    iget-object v5, p0, Lcom/taobao/weex/WXHttpListener;->pageName:Ljava/lang/String;

    iget-object v7, p0, Lcom/taobao/weex/WXHttpListener;->options:Ljava/util/Map;

    iget-object v8, p0, Lcom/taobao/weex/WXHttpListener;->jsonInitData:Ljava/lang/String;

    iget-object v9, p0, Lcom/taobao/weex/WXHttpListener;->flag:Lcom/taobao/weex/common/WXRenderStrategy;

    invoke-virtual/range {v4 .. v9}, Lcom/taobao/weex/WXSDKInstance;->render(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/taobao/weex/common/WXRenderStrategy;)V

    :goto_0
    return-void
.end method

.method public setSDKInstance(Lcom/taobao/weex/WXSDKInstance;)V
    .locals 0

    iput-object p1, p0, Lcom/taobao/weex/WXHttpListener;->instance:Lcom/taobao/weex/WXSDKInstance;

    return-void
.end method
