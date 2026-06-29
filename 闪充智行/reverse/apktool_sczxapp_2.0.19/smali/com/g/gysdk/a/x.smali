.class public Lcom/g/gysdk/a/x;
.super Lcom/g/gysdk/a/u;


# instance fields
.field private h:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/g/gysdk/a/u;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a()J
    .locals 2

    invoke-super {p0}, Lcom/g/gysdk/a/u;->a()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic a(J)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/g/gysdk/a/u;->a(J)V

    return-void
.end method

.method public bridge synthetic a(Lcom/g/gysdk/GyErrorCode;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/g/gysdk/a/u;->a(Lcom/g/gysdk/GyErrorCode;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/g/gysdk/a/u;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/x;->h:Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic b()Z
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/u;->b()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic c()Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/u;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic d()J
    .locals 2

    invoke-super {p0}, Lcom/g/gysdk/a/u;->d()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic e()Lcom/g/gysdk/a/ax;
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/u;->e()Lcom/g/gysdk/a/ax;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic f()Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/u;->f()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic g()Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/u;->g()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public i()Lcom/g/gysdk/b;
    .locals 4

    invoke-virtual {p0}, Lcom/g/gysdk/a/x;->h()Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    invoke-virtual {p0}, Lcom/g/gysdk/a/x;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "accessCode"

    iget-object v2, p0, Lcom/g/gysdk/a/x;->f:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "phone"

    iget-object v2, p0, Lcom/g/gysdk/a/x;->h:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "expiredTime"

    iget-wide v2, p0, Lcom/g/gysdk/a/x;->g:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {v1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    new-instance v1, Lcom/g/gysdk/b;

    invoke-virtual {p0}, Lcom/g/gysdk/a/x;->b()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    goto :goto_1

    :cond_1
    sget-object v2, Lcom/g/gysdk/GyCode;->PREVERIFY_ERROR:Lcom/g/gysdk/GyCode;

    :goto_1
    iget-object v3, p0, Lcom/g/gysdk/a/x;->e:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    const-string v0, "getAccessCode"

    iget-object v2, p0, Lcom/g/gysdk/a/x;->c:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/a/x;->a()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "costTime"

    invoke-virtual {v0, v2, v1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/a/x;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/b;->b(Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object v0

    return-object v0
.end method
