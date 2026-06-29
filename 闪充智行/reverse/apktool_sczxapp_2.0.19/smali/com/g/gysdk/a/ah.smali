.class public Lcom/g/gysdk/a/ah;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lcom/g/gysdk/a/a;)Z
    .locals 6

    const-string v0, "uploadSync failed:"

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "log"

    invoke-virtual {p0}, Lcom/g/gysdk/a/a;->d()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Lcom/getui/gtc/base/http/Request$Builder;

    invoke-direct {v2}, Lcom/getui/gtc/base/http/Request$Builder;-><init>()V

    const-string v3, "POST"

    invoke-virtual {v2, v3}, Lcom/getui/gtc/base/http/Request$Builder;->method(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object v2

    const-string v3, "application/json; charset=utf-8"

    invoke-static {v3}, Lcom/getui/gtc/base/http/MediaType;->parse(Ljava/lang/String;)Lcom/getui/gtc/base/http/MediaType;

    move-result-object v3

    invoke-static {v3, p0}, Lcom/getui/gtc/base/http/RequestBody;->create(Lcom/getui/gtc/base/http/MediaType;Ljava/lang/String;)Lcom/getui/gtc/base/http/RequestBody;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/getui/gtc/base/http/Request$Builder;->body(Lcom/getui/gtc/base/http/RequestBody;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object p0

    const-string v2, "business log"

    invoke-virtual {p0, v2}, Lcom/getui/gtc/base/http/Request$Builder;->tag(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object p0

    invoke-static {v1}, Lcom/g/gysdk/a/d;->a(Z)Lcom/getui/gtc/base/http/Interceptor;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/getui/gtc/base/http/Request$Builder;->cryptInterceptor(Lcom/getui/gtc/base/http/Interceptor;)Lcom/getui/gtc/base/http/Request$Builder;

    const-string v2, "gy.bs"

    const-string v3, "/gylogcenter/json/gyps/v1/type2"

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-static {v2, v3, p0, v4, v5}, Lcom/g/gysdk/a/ai;->a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "success"

    const-string v4, "errcode"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception p0

    const-string v0, "business log error"

    invoke-static {v0, p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method
