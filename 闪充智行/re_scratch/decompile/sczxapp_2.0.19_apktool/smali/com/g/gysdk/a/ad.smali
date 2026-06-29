.class public Lcom/g/gysdk/a/ad;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/ad$b;,
        Lcom/g/gysdk/a/ad$a;
    }
.end annotation


# direct methods
.method public static a()Lcom/g/gysdk/a/ad$b;
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/g/gysdk/a/ad$a;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/g/gysdk/a/ad$a;-><init>(Z)V

    invoke-virtual {v1}, Lcom/g/gysdk/a/ad$a;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/getui/gtc/base/http/Request$Builder;

    invoke-direct {v3}, Lcom/getui/gtc/base/http/Request$Builder;-><init>()V

    const-string v4, "POST"

    invoke-virtual {v3, v4}, Lcom/getui/gtc/base/http/Request$Builder;->method(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object v3

    const-string v4, "application/json; charset=utf-8"

    invoke-static {v4}, Lcom/getui/gtc/base/http/MediaType;->parse(Ljava/lang/String;)Lcom/getui/gtc/base/http/MediaType;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/getui/gtc/base/http/RequestBody;->create(Lcom/getui/gtc/base/http/MediaType;Ljava/lang/String;)Lcom/getui/gtc/base/http/RequestBody;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/getui/gtc/base/http/Request$Builder;->body(Lcom/getui/gtc/base/http/RequestBody;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object v1

    const-string v3, "do get_menukey"

    invoke-virtual {v1, v3}, Lcom/getui/gtc/base/http/Request$Builder;->tag(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object v1

    invoke-static {v2}, Lcom/g/gysdk/a/d;->a(Z)Lcom/getui/gtc/base/http/Interceptor;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/getui/gtc/base/http/Request$Builder;->cryptInterceptor(Lcom/getui/gtc/base/http/Interceptor;)Lcom/getui/gtc/base/http/Request$Builder;

    if-eqz v2, :cond_0

    const-string v2, "/v1/gy/ct_login/get_menukey"

    goto :goto_0

    :cond_0
    const-string v2, "/v1/gy/inencrypt/ct_login/get_menukey"

    :goto_0
    const-string v3, "gy.as"

    const/4 v4, -0x1

    invoke-static {v3, v2, v1, v4, v0}, Lcom/g/gysdk/a/ai;->a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/g/gysdk/a/ad$b;

    invoke-direct {v2, v1, v0}, Lcom/g/gysdk/a/ad$b;-><init>(Ljava/lang/String;Lcom/g/gysdk/a/ad$1;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v1

    const-string v2, "get_menukey error"

    invoke-static {v2, v1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method
