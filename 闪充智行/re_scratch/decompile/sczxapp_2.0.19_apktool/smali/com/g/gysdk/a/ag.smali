.class public Lcom/g/gysdk/a/ag;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/ag$b;,
        Lcom/g/gysdk/a/ag$a;
    }
.end annotation


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/a/ax;Ljava/lang/String;)Lcom/g/gysdk/a/ag$b;
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/g/gysdk/a/ag$a;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/g/gysdk/a/ag$a;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/a/ax;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/g/gysdk/a/ag$a;->toString()Ljava/lang/String;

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

    const-string p1, "pn verify"

    invoke-virtual {p0, p1}, Lcom/getui/gtc/base/http/Request$Builder;->tag(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object p0

    const/4 p1, 0x1

    invoke-static {p1}, Lcom/g/gysdk/a/d;->a(Z)Lcom/getui/gtc/base/http/Interceptor;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/getui/gtc/base/http/Request$Builder;->cryptInterceptor(Lcom/getui/gtc/base/http/Interceptor;)Lcom/getui/gtc/base/http/Request$Builder;

    if-eqz p1, :cond_0

    const-string p1, "/v1/gy/ct_login/token_validate"

    goto :goto_0

    :cond_0
    const-string p1, "/v1/gy/inencrypt/ct_login/token_validate"

    :goto_0
    const-string p2, "gy.as"

    const/4 p3, -0x1

    invoke-static {p2, p1, p0, p3, v0}, Lcom/g/gysdk/a/ai;->a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Lcom/g/gysdk/a/ag$b;

    invoke-direct {p1, p0, v0}, Lcom/g/gysdk/a/ag$b;-><init>(Ljava/lang/String;Lcom/g/gysdk/a/ag$1;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p0

    const-string p1, "pn verify error"

    invoke-static {p1, p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method
