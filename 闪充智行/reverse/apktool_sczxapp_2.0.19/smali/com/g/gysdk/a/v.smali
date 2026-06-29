.class public Lcom/g/gysdk/a/v;
.super Lcom/g/gysdk/a/u;


# instance fields
.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLcom/g/gysdk/a/w;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/g/gysdk/a/u;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V

    if-eqz p5, :cond_0

    iget-object p1, p5, Lcom/g/gysdk/a/w;->c:Ljava/lang/String;

    iput-object p1, p0, Lcom/g/gysdk/a/v;->c:Ljava/lang/String;

    iget-object p1, p5, Lcom/g/gysdk/a/w;->h:Ljava/lang/String;

    iput-object p1, p0, Lcom/g/gysdk/a/v;->h:Ljava/lang/String;

    iget-object p1, p5, Lcom/g/gysdk/a/w;->f:Ljava/lang/String;

    iput-object p1, p0, Lcom/g/gysdk/a/v;->f:Ljava/lang/String;

    iget-wide p1, p5, Lcom/g/gysdk/a/w;->g:J

    iput-wide p1, p0, Lcom/g/gysdk/a/v;->g:J

    invoke-virtual {p5}, Lcom/g/gysdk/a/w;->i()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/v;->i:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/a/ax;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p2, :cond_0

    move-object p2, v0

    :cond_0
    if-nez p4, :cond_1

    move-object p4, v0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "|"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p3, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "|v3|"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p3, Lcom/g/gysdk/a/ax;->g:I

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "||"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p5}, Lcom/g/gysdk/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const-string p2, "[\\s*\t\n\r]"

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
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

.method public i()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/v;->h:Ljava/lang/String;

    return-object v0
.end method

.method public j()Lcom/g/gysdk/b;
    .locals 9

    invoke-virtual {p0}, Lcom/g/gysdk/a/v;->h()Lorg/json/JSONObject;

    move-result-object v1

    :try_start_0
    invoke-virtual {p0}, Lcom/g/gysdk/a/v;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "token"

    iget-object v4, p0, Lcom/g/gysdk/a/v;->f:Ljava/lang/String;

    iget-object v5, p0, Lcom/g/gysdk/a/v;->h:Ljava/lang/String;

    iget-object v6, p0, Lcom/g/gysdk/a/v;->a:Lcom/g/gysdk/a/ax;

    iget-object v7, p0, Lcom/g/gysdk/a/v;->c:Ljava/lang/String;

    iget-object v8, p0, Lcom/g/gysdk/a/v;->i:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v3, p0

    :try_start_1
    invoke-direct/range {v3 .. v8}, Lcom/g/gysdk/a/v;->a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/a/ax;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "expiredTime"

    iget-wide v4, v3, Lcom/g/gysdk/a/v;->g:J

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "data"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_0
    move-object v3, p0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v3, p0

    :goto_0
    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    :goto_1
    new-instance v0, Lcom/g/gysdk/b;

    invoke-virtual {p0}, Lcom/g/gysdk/a/v;->b()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    goto :goto_2

    :cond_1
    sget-object v2, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    :goto_2
    iget-object v4, v3, Lcom/g/gysdk/a/v;->e:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v4, v1}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    const-string v1, "eLogin"

    iget-object v2, v3, Lcom/g/gysdk/a/v;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/a/v;->a()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "costTime"

    invoke-virtual {v0, v2, v1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/a/v;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/b;->b(Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object v0

    return-object v0
.end method
