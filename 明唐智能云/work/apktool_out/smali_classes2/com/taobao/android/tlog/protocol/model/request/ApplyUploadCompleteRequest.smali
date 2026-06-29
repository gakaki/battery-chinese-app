.class public Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;
.super Lcom/taobao/android/tlog/protocol/model/request/base/LogRequestBase;
.source "ApplyUploadCompleteRequest.java"


# instance fields
.field private TAG:Ljava/lang/String;

.field public remoteFileInfos:[Lcom/taobao/android/tlog/protocol/model/reply/base/RemoteFileInfo;

.field private requestType:Ljava/lang/String;

.field public uploadId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Lcom/taobao/android/tlog/protocol/model/request/base/LogRequestBase;-><init>()V

    const-string v0, "TLOG.Protocol.ApplyUploadCompleteRequest"

    .line 21
    iput-object v0, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->TAG:Ljava/lang/String;

    const-string v0, "REQUEST"

    .line 23
    iput-object v0, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->requestType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public build()Lcom/taobao/android/tlog/protocol/model/RequestResult;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-static {}, Lcom/taobao/android/tlog/protocol/utils/RandomIdUtils;->getRandomId()Ljava/lang/String;

    move-result-object v3

    .line 34
    invoke-static {}, Lcom/taobao/android/tlog/protocol/utils/RandomIdUtils;->getRandomId()Ljava/lang/String;

    move-result-object v4

    .line 35
    invoke-static {}, Lcom/taobao/android/tlog/protocol/utils/RandomIdUtils;->getRandomId()Ljava/lang/String;

    move-result-object v5

    .line 38
    invoke-static {p0, v3, v4}, Lcom/taobao/android/tlog/protocol/model/request/BuilderHelper;->buildRequestHeader(Lcom/taobao/android/tlog/protocol/model/request/base/LogRequestBase;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 41
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 42
    iget-object v2, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->uploadId:Ljava/lang/String;

    if-eqz v2, :cond_0

    const-string v6, "uploadId"

    .line 43
    invoke-virtual {v0, v6, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    :cond_0
    iget-object v2, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->remoteFileInfos:[Lcom/taobao/android/tlog/protocol/model/reply/base/RemoteFileInfo;

    if-eqz v2, :cond_1

    const-string v6, "remoteFileInfos"

    .line 46
    invoke-virtual {v0, v6, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    :cond_1
    iget-object v2, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->tokenType:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 49
    iget-object v2, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->tokenType:Ljava/lang/String;

    const-string v6, "tokenType"

    invoke-virtual {v0, v6, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    :cond_2
    iget-object v2, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->tokenInfo:Lcom/taobao/android/tlog/protocol/model/reply/base/UploadTokenInfo;

    if-eqz v2, :cond_3

    .line 52
    iget-object v2, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->tokenInfo:Lcom/taobao/android/tlog/protocol/model/reply/base/UploadTokenInfo;

    const-string v6, "tokenInfo"

    invoke-virtual {v0, v6, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    :cond_3
    iget-object v2, p0, Lcom/taobao/android/tlog/protocol/model/request/ApplyUploadCompleteRequest;->requestType:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/taobao/android/tlog/protocol/model/request/BuilderHelper;->buildRequestResult(Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/android/tlog/protocol/model/RequestResult;

    move-result-object v0

    return-object v0
.end method
