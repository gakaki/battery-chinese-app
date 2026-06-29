.class public Lcom/g/gysdk/a/ai;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/ai$d;,
        Lcom/g/gysdk/a/ai$c;,
        Lcom/g/gysdk/a/ai$b;,
        Lcom/g/gysdk/a/ai$e;,
        Lcom/g/gysdk/a/ai$a;
    }
.end annotation


# static fields
.field private static final a:Lcom/getui/gtc/base/http/GtHttpClient;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/getui/gtc/base/http/GtHttpClient$Builder;

    invoke-direct {v0}, Lcom/getui/gtc/base/http/GtHttpClient$Builder;-><init>()V

    new-instance v1, Lcom/getui/gtc/base/http/LoggerInterceptor;

    invoke-static {}, Lcom/g/gysdk/a/ap;->a()Lcom/getui/gtc/base/log/Logger;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/getui/gtc/base/http/LoggerInterceptor;-><init>(Lcom/getui/gtc/base/log/Logger;)V

    invoke-virtual {v0, v1}, Lcom/getui/gtc/base/http/GtHttpClient$Builder;->addInterceptor(Lcom/getui/gtc/base/http/Interceptor;)Lcom/getui/gtc/base/http/GtHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getui/gtc/base/http/GtHttpClient$Builder;->build()Lcom/getui/gtc/base/http/GtHttpClient;

    move-result-object v0

    sput-object v0, Lcom/g/gysdk/a/ai;->a:Lcom/getui/gtc/base/http/GtHttpClient;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "requestSync start: serverKey:"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " urlPath\uff1a"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_0
    invoke-static {p3}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    :goto_1
    invoke-static {p0}, Lcom/g/gysdk/a/aj;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestSync ...: try urlServer\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_0

    move-object v1, p3

    goto :goto_2

    :cond_0
    const-string v1, "null"

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/g/gysdk/a/aw;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/getui/gtc/base/http/Request$Builder;->url(Ljava/lang/String;)Lcom/getui/gtc/base/http/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getui/gtc/base/http/Request$Builder;->build()Lcom/getui/gtc/base/http/Request;

    move-result-object v0

    sget-object v1, Lcom/g/gysdk/a/ai;->a:Lcom/getui/gtc/base/http/GtHttpClient;

    invoke-virtual {v1, v0}, Lcom/getui/gtc/base/http/GtHttpClient;->newCall(Lcom/getui/gtc/base/http/Request;)Lcom/getui/gtc/base/http/Call;

    move-result-object v0

    invoke-interface {v0}, Lcom/getui/gtc/base/http/Call;->execute()Lcom/getui/gtc/base/http/Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getui/gtc/base/http/Response;->body()Lcom/getui/gtc/base/http/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getui/gtc/base/http/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    if-eqz p4, :cond_1

    invoke-interface {p4, v0}, Lcom/g/gysdk/a/ai$a;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    if-nez p4, :cond_4

    invoke-static {v0}, Lcom/g/gysdk/a/ai;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_2
    invoke-static {p0, p3}, Lcom/g/gysdk/a/aj;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "requestSync got resp, needSwitchServer, switched and try again"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v0, "requestSync got resp, needSwitchServer, but switch1 failed"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "requestSync needSwitchServer, but switch1 failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    invoke-static {p0, p3}, Lcom/g/gysdk/a/aj;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestSync success, confirmServer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-object v0

    :cond_5
    const-string v0, "requestSync error, no network"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "network is not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    instance-of v1, v0, Ljava/io/IOException;

    if-nez v1, :cond_7

    instance-of v1, v0, Lorg/json/JSONException;

    if-nez v1, :cond_7

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "http response code = "

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    const-string p0, "requestSync other exceptions"

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    throw v0

    :cond_7
    :goto_3
    invoke-static {p0, p3}, Lcom/g/gysdk/a/aj;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_8

    const-string p3, "requestSync exceptions, needSwitchServer, switched and try again"

    goto/16 :goto_0

    :cond_8
    const-string p0, "requestSync exceptions, needSwitchServer, but switch2 failed"

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    throw v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;Lcom/g/gysdk/a/ai$e;)V
    .locals 8

    sget-object v0, Lcom/g/gysdk/a/aq$b;->d:Lcom/g/gysdk/a/aq$b;

    new-instance v1, Lcom/g/gysdk/a/ai$1;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/g/gysdk/a/ai$1;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;Lcom/g/gysdk/a/ai$e;)V

    invoke-static {v0, v1}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static a(Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "errcode"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "errmsg"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "errno"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x0

    return p0

    :catchall_0
    const-string p0, "needSwitchServer \u6570\u636e\u7ed3\u6784\u4e0d\u5408\u6cd5"

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
