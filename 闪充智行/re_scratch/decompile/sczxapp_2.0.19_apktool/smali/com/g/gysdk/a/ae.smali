.class public Lcom/g/gysdk/a/ae;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/ae$a;,
        Lcom/g/gysdk/a/ae$c;,
        Lcom/g/gysdk/a/ae$b;
    }
.end annotation


# direct methods
.method public static a(Z)Lcom/g/gysdk/a/ae$c;
    .locals 5

    const-string v0, "do register isLite="

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lcom/g/gysdk/a/ae$b;

    invoke-direct {v2, p0}, Lcom/g/gysdk/a/ae$b;-><init>(Z)V

    invoke-virtual {v2}, Lcom/g/gysdk/a/ae$b;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/getui/gtc/base/http/Request$Builder;

    invoke-direct {v3}, Lcom/getui/gtc/base/http/Request$Builder;-><init>()V

    const-string v4, "POST"

    invoke-virtual {v3, v4}, Lcom/getui/gtc/base/http/Request$Builder;->method(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object v3

    const-string v4, "application/json; charset=utf-8"

    invoke-static {v4}, Lcom/getui/gtc/base/http/MediaType;->parse(Ljava/lang/String;)Lcom/getui/gtc/base/http/MediaType;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/getui/gtc/base/http/RequestBody;->create(Lcom/getui/gtc/base/http/MediaType;Ljava/lang/String;)Lcom/getui/gtc/base/http/RequestBody;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/getui/gtc/base/http/Request$Builder;->body(Lcom/getui/gtc/base/http/RequestBody;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/getui/gtc/base/http/Request$Builder;->tag(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Z)Lcom/getui/gtc/base/http/Interceptor;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/getui/gtc/base/http/Request$Builder;->cryptInterceptor(Lcom/getui/gtc/base/http/Interceptor;)Lcom/getui/gtc/base/http/Request$Builder;

    if-eqz v0, :cond_0

    const-string v0, "/v2/gy/register"

    goto :goto_0

    :cond_0
    const-string v0, "/v1/gy/inencrypt/register"

    :goto_0
    const-string v2, "gy.as"

    const/4 v3, -0x1

    invoke-static {v2, v0, p0, v3, v1}, Lcom/g/gysdk/a/ai;->a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/g/gysdk/a/ae$c;

    invoke-direct {v0, p0, v1}, Lcom/g/gysdk/a/ae$c;-><init>(Ljava/lang/String;Lcom/g/gysdk/a/ae$1;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    const-string v0, "register error"

    invoke-static {v0, p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method static synthetic a()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/ae;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static b()Ljava/lang/String;
    .locals 4

    const-string v0, "dim-2-1-1-1"

    invoke-static {v0}, Lcom/g/gysdk/a/am;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "A-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/g/gysdk/a/d;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
