.class public Lcom/g/gysdk/a/w;
.super Lcom/g/gysdk/a/u;


# instance fields
.field protected h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Z


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/g/gysdk/a/u;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V

    return-void
.end method

.method static a(ILjava/lang/String;)Lcom/g/gysdk/a/w;
    .locals 9

    const/4 v0, 0x0

    if-gtz p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/g/gysdk/a/i;->a(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "processId"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    const-string p0, "operatorType"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    const-string v2, "sdkAgent"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    :cond_1
    const-string p1, "accessCode"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "expireTime"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    const-string v4, "auth"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "number"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lcom/g/gysdk/a/w;

    invoke-static {p0}, Lcom/g/gysdk/a/ax;->a(I)Lcom/g/gysdk/a/ax;

    move-result-object p0

    const-string v6, ""

    const-wide/16 v7, -0x1

    invoke-direct {v5, p0, v6, v7, v8}, Lcom/g/gysdk/a/w;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V

    invoke-virtual {v5, p1}, Lcom/g/gysdk/a/w;->a(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Lcom/g/gysdk/a/w;->c(Ljava/lang/String;)V

    invoke-virtual {v5, v2, v3}, Lcom/g/gysdk/a/w;->a(J)V

    invoke-virtual {v5, v1}, Lcom/g/gysdk/a/w;->b(Ljava/lang/String;)V

    sget-object p0, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v5, p0}, Lcom/g/gysdk/a/w;->a(Lcom/g/gysdk/GyErrorCode;)V

    const/4 p0, 0x1

    iput-boolean p0, v5, Lcom/g/gysdk/a/w;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v5

    :catchall_0
    move-exception p0

    const-string p1, "pre from db"

    invoke-static {p1, p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-object v0
.end method

.method static a(ILcom/g/gysdk/a/w;)V
    .locals 4

    if-gtz p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Lcom/g/gysdk/a/w;->k()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "processId"

    iget-object v2, p1, Lcom/g/gysdk/a/w;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "operatorType"

    iget-object v2, p1, Lcom/g/gysdk/a/w;->a:Lcom/g/gysdk/a/ax;

    iget v2, v2, Lcom/g/gysdk/a/ax;->g:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "sdkAgent"

    iget-object v2, p1, Lcom/g/gysdk/a/w;->a:Lcom/g/gysdk/a/ax;

    iget-object v2, v2, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "accessCode"

    iget-object v2, p1, Lcom/g/gysdk/a/w;->f:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "expireTime"

    iget-wide v2, p1, Lcom/g/gysdk/a/w;->g:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "auth"

    iget-object v2, p1, Lcom/g/gysdk/a/w;->h:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "number"

    iget-object p1, p1, Lcom/g/gysdk/a/w;->i:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object p1

    const-string v0, ""

    :goto_1
    invoke-virtual {p1, p0, v0}, Lcom/g/gysdk/a/i;->a(ILjava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string p1, "pre save db"

    invoke-static {p1, p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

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

    iput-object p1, p0, Lcom/g/gysdk/a/w;->i:Ljava/lang/String;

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

.method public c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/w;->h:Ljava/lang/String;

    return-void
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

.method public i()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/w;->i:Ljava/lang/String;

    return-object v0
.end method

.method public j()Z
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/a/w;->j:Z

    return v0
.end method

.method public k()Z
    .locals 6

    invoke-virtual {p0}, Lcom/g/gysdk/a/w;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/g/gysdk/a/w;->a:Lcom/g/gysdk/a/ax;

    sget-object v1, Lcom/g/gysdk/a/ax;->b:Lcom/g/gysdk/a/ax;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a/w;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-wide v0, p0, Lcom/g/gysdk/a/w;->g:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3a98

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public l()Lcom/g/gysdk/b;
    .locals 4

    invoke-virtual {p0}, Lcom/g/gysdk/a/w;->h()Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    invoke-virtual {p0}, Lcom/g/gysdk/a/w;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "accessCode"

    iget-object v2, p0, Lcom/g/gysdk/a/w;->f:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "number"

    iget-object v2, p0, Lcom/g/gysdk/a/w;->i:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "expiredTime"

    iget-wide v2, p0, Lcom/g/gysdk/a/w;->g:J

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

    invoke-virtual {p0}, Lcom/g/gysdk/a/w;->b()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    goto :goto_1

    :cond_1
    sget-object v2, Lcom/g/gysdk/GyCode;->PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

    :goto_1
    iget-object v3, p0, Lcom/g/gysdk/a/w;->e:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    const-string v0, "preLogin"

    iget-object v2, p0, Lcom/g/gysdk/a/w;->c:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/a/w;->a()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "costTime"

    invoke-virtual {v0, v2, v1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/a/w;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/b;->b(Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object v0

    return-object v0
.end method
