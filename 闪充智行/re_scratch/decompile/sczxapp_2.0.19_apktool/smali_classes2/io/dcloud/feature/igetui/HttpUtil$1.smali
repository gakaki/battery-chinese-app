.class Lio/dcloud/feature/igetui/HttpUtil$1;
.super Ljava/lang/Object;
.source "HttpUtil.java"

# interfaces
.implements Ldc/squareup/okhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/HttpUtil;->doPost(Ljava/lang/String;Ljava/util/Map;Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lio/dcloud/feature/igetui/HttpUtil$1;->val$callback:Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ldc/squareup/okhttp3/Call;Ljava/io/IOException;)V
    .locals 0

    .line 63
    iget-object p1, p0, Lio/dcloud/feature/igetui/HttpUtil$1;->val$callback:Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;

    if-eqz p1, :cond_0

    .line 64
    invoke-interface {p1, p2}, Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;->onFail(Ljava/lang/Exception;)V

    :cond_0
    return-void
.end method

.method public onResponse(Ldc/squareup/okhttp3/Call;Ldc/squareup/okhttp3/Response;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p2}, Ldc/squareup/okhttp3/Response;->body()Ldc/squareup/okhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Ldc/squareup/okhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 72
    iget-object p2, p0, Lio/dcloud/feature/igetui/HttpUtil$1;->val$callback:Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;

    if-eqz p2, :cond_0

    .line 73
    invoke-interface {p2, p1}, Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;->onSuccess(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
