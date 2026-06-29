.class public Lcom/g/gysdk/a/af;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/af$a;
    }
.end annotation


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/String;JLcom/g/gysdk/a/ax;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    sget-object v0, Lcom/g/gysdk/a/d$a;->b:Lcom/g/gysdk/a/d$a;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Lcom/g/gysdk/a/d$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "demo not token_upload"

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Lcom/g/gysdk/a/af$a;

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/g/gysdk/a/af$a;-><init>(Ljava/lang/String;Ljava/lang/String;JLcom/g/gysdk/a/ax;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/g/gysdk/a/af$a;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Lcom/getui/gtc/base/http/Request$Builder;

    invoke-direct {p1}, Lcom/getui/gtc/base/http/Request$Builder;-><init>()V

    const-string p2, "POST"

    invoke-virtual {p1, p2}, Lcom/getui/gtc/base/http/Request$Builder;->method(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object p1

    const-string p2, "application/json; charset=utf-8"

    invoke-static {p2}, Lcom/getui/gtc/base/http/MediaType;->parse(Ljava/lang/String;)Lcom/getui/gtc/base/http/MediaType;

    move-result-object p2

    invoke-static {p2, p0}, Lcom/getui/gtc/base/http/RequestBody;->create(Lcom/getui/gtc/base/http/MediaType;Ljava/lang/String;)Lcom/getui/gtc/base/http/RequestBody;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/getui/gtc/base/http/Request$Builder;->body(Lcom/getui/gtc/base/http/RequestBody;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object p0

    const-string p1, "upload login token"

    invoke-virtual {p0, p1}, Lcom/getui/gtc/base/http/Request$Builder;->tag(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object v2

    const/4 p0, 0x1

    invoke-static {p0}, Lcom/g/gysdk/a/d;->a(Z)Lcom/getui/gtc/base/http/Interceptor;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/getui/gtc/base/http/Request$Builder;->cryptInterceptor(Lcom/getui/gtc/base/http/Interceptor;)Lcom/getui/gtc/base/http/Request$Builder;

    if-eqz p0, :cond_1

    const-string p0, "/v1/gy/ct_login/token_upload"

    goto :goto_0

    :cond_1
    const-string p0, "/v1/gy/inencrypt/ct_login/token_upload"

    :goto_0
    move-object v1, p0

    const-string v0, "gy.as"

    new-instance v5, Lcom/g/gysdk/a/af$1;

    invoke-direct {v5}, Lcom/g/gysdk/a/af$1;-><init>()V

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-static/range {v0 .. v5}, Lcom/g/gysdk/a/ai;->a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;Lcom/g/gysdk/a/ai$e;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    const-string p1, "upload login token error"

    invoke-static {p1, p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
