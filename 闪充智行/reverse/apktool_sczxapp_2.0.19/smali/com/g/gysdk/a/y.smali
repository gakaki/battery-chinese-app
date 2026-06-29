.class public Lcom/g/gysdk/a/y;
.super Lcom/g/gysdk/a/u;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/g/gysdk/a/u;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V

    iput-object p5, p0, Lcom/g/gysdk/a/y;->c:Ljava/lang/String;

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

    invoke-virtual {p0}, Lcom/g/gysdk/a/y;->h()Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/b;

    invoke-virtual {p0}, Lcom/g/gysdk/a/y;->b()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/g/gysdk/GyCode;->VERIFY_ERROR:Lcom/g/gysdk/GyCode;

    :goto_0
    iget-object v3, p0, Lcom/g/gysdk/a/y;->e:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    return-object v1
.end method
