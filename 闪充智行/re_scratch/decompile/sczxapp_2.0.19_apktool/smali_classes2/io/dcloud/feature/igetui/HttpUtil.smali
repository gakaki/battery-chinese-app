.class public Lio/dcloud/feature/igetui/HttpUtil;
.super Ljava/lang/Object;
.source "HttpUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static doPost(Ljava/lang/String;Ljava/util/Map;Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;",
            ")V"
        }
    .end annotation

    .line 32
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "url empty"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, p0}, Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;->onFail(Ljava/lang/Exception;)V

    return-void

    .line 38
    :cond_0
    new-instance v0, Ldc/squareup/okhttp3/OkHttpClient;

    invoke-direct {v0}, Ldc/squareup/okhttp3/OkHttpClient;-><init>()V

    invoke-virtual {v0}, Ldc/squareup/okhttp3/OkHttpClient;->newBuilder()Ldc/squareup/okhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xa

    .line 39
    invoke-virtual {v0, v2, v3, v1}, Ldc/squareup/okhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Ldc/squareup/okhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 40
    invoke-virtual {v0, v2, v3, v1}, Ldc/squareup/okhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Ldc/squareup/okhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 41
    invoke-virtual {v0, v2, v3, v1}, Ldc/squareup/okhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Ldc/squareup/okhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 42
    invoke-virtual {v0, v2, v3, v1}, Ldc/squareup/okhttp3/OkHttpClient$Builder;->callTimeout(JLjava/util/concurrent/TimeUnit;)Ldc/squareup/okhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Ldc/squareup/okhttp3/OkHttpClient$Builder;->build()Ldc/squareup/okhttp3/OkHttpClient;

    move-result-object v0

    .line 45
    new-instance v1, Ldc/squareup/okhttp3/FormBody$Builder;

    invoke-direct {v1}, Ldc/squareup/okhttp3/FormBody$Builder;-><init>()V

    if-eqz p1, :cond_1

    .line 47
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 48
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Ldc/squareup/okhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Ldc/squareup/okhttp3/FormBody$Builder;

    goto :goto_0

    .line 51
    :cond_1
    invoke-virtual {v1}, Ldc/squareup/okhttp3/FormBody$Builder;->build()Ldc/squareup/okhttp3/FormBody;

    move-result-object p1

    .line 53
    new-instance v1, Ldc/squareup/okhttp3/Request$Builder;

    invoke-direct {v1}, Ldc/squareup/okhttp3/Request$Builder;-><init>()V

    .line 54
    invoke-virtual {v1, p0}, Ldc/squareup/okhttp3/Request$Builder;->url(Ljava/lang/String;)Ldc/squareup/okhttp3/Request$Builder;

    move-result-object p0

    .line 55
    invoke-virtual {p0, p1}, Ldc/squareup/okhttp3/Request$Builder;->post(Ldc/squareup/okhttp3/RequestBody;)Ldc/squareup/okhttp3/Request$Builder;

    move-result-object p0

    .line 56
    invoke-virtual {p0}, Ldc/squareup/okhttp3/Request$Builder;->build()Ldc/squareup/okhttp3/Request;

    move-result-object p0

    .line 58
    invoke-virtual {v0, p0}, Ldc/squareup/okhttp3/OkHttpClient;->newCall(Ldc/squareup/okhttp3/Request;)Ldc/squareup/okhttp3/Call;

    move-result-object p0

    .line 59
    new-instance p1, Lio/dcloud/feature/igetui/HttpUtil$1;

    invoke-direct {p1, p2}, Lio/dcloud/feature/igetui/HttpUtil$1;-><init>(Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;)V

    invoke-interface {p0, p1}, Ldc/squareup/okhttp3/Call;->enqueue(Ldc/squareup/okhttp3/Callback;)V

    return-void
.end method

.method public static doPostSync(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 83
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    return-object v1

    .line 88
    :cond_0
    new-instance v0, Ldc/squareup/okhttp3/OkHttpClient;

    invoke-direct {v0}, Ldc/squareup/okhttp3/OkHttpClient;-><init>()V

    .line 90
    new-instance v2, Ldc/squareup/okhttp3/FormBody$Builder;

    invoke-direct {v2}, Ldc/squareup/okhttp3/FormBody$Builder;-><init>()V

    if-eqz p1, :cond_1

    .line 92
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 93
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Ldc/squareup/okhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Ldc/squareup/okhttp3/FormBody$Builder;

    goto :goto_0

    .line 96
    :cond_1
    invoke-virtual {v2}, Ldc/squareup/okhttp3/FormBody$Builder;->build()Ldc/squareup/okhttp3/FormBody;

    move-result-object p1

    .line 98
    new-instance v2, Ldc/squareup/okhttp3/Request$Builder;

    invoke-direct {v2}, Ldc/squareup/okhttp3/Request$Builder;-><init>()V

    .line 99
    invoke-virtual {v2, p0}, Ldc/squareup/okhttp3/Request$Builder;->url(Ljava/lang/String;)Ldc/squareup/okhttp3/Request$Builder;

    move-result-object p0

    .line 100
    invoke-virtual {p0, p1}, Ldc/squareup/okhttp3/Request$Builder;->post(Ldc/squareup/okhttp3/RequestBody;)Ldc/squareup/okhttp3/Request$Builder;

    move-result-object p0

    .line 101
    invoke-virtual {p0}, Ldc/squareup/okhttp3/Request$Builder;->build()Ldc/squareup/okhttp3/Request;

    move-result-object p0

    .line 103
    invoke-virtual {v0, p0}, Ldc/squareup/okhttp3/OkHttpClient;->newCall(Ldc/squareup/okhttp3/Request;)Ldc/squareup/okhttp3/Call;

    move-result-object p0

    .line 105
    :try_start_0
    invoke-interface {p0}, Ldc/squareup/okhttp3/Call;->execute()Ldc/squareup/okhttp3/Response;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v1

    .line 109
    :cond_2
    invoke-virtual {p0}, Ldc/squareup/okhttp3/Response;->body()Ldc/squareup/okhttp3/ResponseBody;

    move-result-object p0

    invoke-virtual {p0}, Ldc/squareup/okhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 111
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return-object v1
.end method
